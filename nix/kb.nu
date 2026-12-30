# Build, flash, draw and export the Go60 config. Installed by this repo's Home Manager module, which fills in the checkout's path.

const dir = "@configDir@"
const keymap = "@keymap@"

# Manage the Go60 keyboard config (run `kb <command> --help` for details)
def main [] {
  help main
}

# Build the firmware from the checkout (uncommitted changes to tracked files included) and print the path of go60.uf2
def "main build" [] {
  let result = ($dir | path join result)
  ^nix build $"($dir)#firmware" --out-link $result
  $result | path join go60.uf2
}

# Build the firmware, then flash both halves: put each half in bootloader mode when asked
def "main flash" [] {
  let uf2 = (main build)
  for half in [first second] {
    print $"Put the ($half) half in bootloader mode..."
    let drive = (wait-for-drive)
    print $"Flashing ($drive)"
    # The half reboots as soon as it has the file, which can make the copy report an error even though it worked
    try { ^cp $uf2 $drive }
    wait-until-gone $drive
    print $"Flashed the ($half) half"
  }
}

# Draw every layer of the keymap to keymap-drawer/go60.svg and the combos to keymap-drawer/combos.svg, with the labels in keymap-drawer/config.yaml
def "main draw" [] {
  let out = ($dir | path join keymap-drawer)
  let config = ($out | path join config.yaml)
  ^$keymap --config $config parse --zmk-keymap ($dir | path join go60 go60.keymap) | save --force ($out | path join go60.yaml)
  # Keys only: combos drawn between keys cover the key labels
  ^$keymap --config $config draw --keys-only ($out | path join go60.yaml) | save --force ($out | path join go60.svg)
  # Combos as their own picture: one small flat keyboard per combo with the pressed keys highlighted. The temporary config is written as JSON (valid YAML) because `to yaml` leaves a bare `=` that PyYAML rejects
  let combo_config = (mktemp --tmpdir --suffix .yaml)
  open $config | upsert draw_config.separate_combo_diagrams true | upsert draw_config.combo_diagrams_scale 2 | upsert draw_config.draw_key_sides false | to json | save --force $combo_config
  ^$keymap --config $combo_config draw ($out | path join go60.yaml) --combos-only --select-layers HRM_macOS | save --force ($out | path join combos.svg)
  rm $combo_config
  [($out | path join go60.svg) ($out | path join combos.svg)]
}

# Export the keymap's layers to export/go60.json in MoErgo's layout format, for training tools that take a MoErgo layout upload (moosytype, GridFlux, CORTEX, Galactic Keystroke)
def "main export" [] {
  let keymap = (
    open --raw ($dir | path join go60 go60.keymap)
    | str replace --all --regex '(?s)/\*.*?\*/' ''
    | str replace --all --regex '//[^\n]*' ''
  )
  # Each layer node inside the `keymap` node, e.g. `layer_Symbol { bindings = < &kp A ... >; };`. Only that node is searched, since other nodes (like combos) also have bindings.
  let layers = (
    $keymap
    | split row --regex 'compatible\s*=\s*"zmk,keymap"'
    | get 1?
    | default ''
    | parse --regex '(?:^|\s)(?<node>\w+)\s*\{[^{}]*?bindings\s*=\s*<(?<bindings>[^>]*)>'
    | insert name {|layer| $layer.node | str replace --regex '^layer_' '' }
  )
  if ($layers | is-empty) { error make { msg: "Found no layers with bindings in go60.keymap" } }
  # Layer numbers by name, from the keymap's `#define LAYER_Symbol 4` lines, so layer keys show numbers as in MoErgo's JSON
  let numbers = ($keymap | parse --regex '#define\s+(?<name>\w+)\s+(?<number>\d+)' | reduce --fold {} {|define, numbers| $numbers | upsert $define.name $define.number })

  let out = ($dir | path join export)
  mkdir $out
  {
    keyboard: "go60"
    title: "go60.keymap"
    layer_names: ($layers | get name)
    layers: ($layers | each {|layer| $layer.bindings | split-bindings | each {|binding| $binding | to-key $numbers } })
  } | to json | save --force ($out | path join go60.json)
  $out | path join go60.json
}

# Split a layer's bindings into one list of tokens per key: each key starts with an `&behavior` token
def split-bindings []: string -> list<list<string>> {
  split row --regex '\s+' | where {|token| $token != '' } | reduce --fold [] {|token, keys|
    if ($token | str starts-with '&') {
      $keys | append [[$token]]
    } else {
      $keys | update (($keys | length) - 1) {|key| $key | append $token }
    }
  }
}

# One key's tokens, e.g. [&mt LCTRL A], as a MoErgo key: {value: "&mt", params: [{value: "LCTRL"}, {value: "A"}]}
def to-key [numbers: record]: list<string> -> record {
  let behavior = ($in | first)
  let params = ($in | skip 1 | each {|token| $numbers | get --optional $token | default $token })
  # Undo what MoErgo's editor generates for its own behaviours, so keys read as in its JSON: `&magic LAYER_Magic 0` is `&magic`, `&td_LAYER_Keypad` is `&layer 6`, `&sys_reset` is `&reset`
  let layer = ($behavior | parse --regex '^&td_(?<name>LAYER_\w+)$')
  let key = if $behavior == '&magic' {
    {value: '&magic', params: []}
  } else if ($layer | is-not-empty) and ($layer.0.name in $numbers) {
    {value: '&layer', params: [($numbers | get $layer.0.name)]}
  } else if $behavior == '&sys_reset' {
    {value: '&reset', params: $params}
  } else {
    {value: $behavior, params: $params}
  }
  {value: $key.value, params: ($key.params | each {|token| to-param $token })}
}

# A parameter, with modifier functions nested the way MoErgo does: LS(N4) becomes {value: "LS", params: [{value: "N4"}]}
def to-param [token: string]: nothing -> record {
  let call = ($token | parse --regex '^(?<name>[A-Za-z_][A-Za-z0-9_]*)\((?<inner>.*)\)$')
  if ($call | is-empty) {
    {value: $token, params: []}
  } else {
    {value: $call.0.name, params: [(to-param $call.0.inner)]}
  }
}

# Mounted drives of UF2 bootloaders (a keyboard half in bootloader mode shows up as one)
def uf2-drives [] {
  ls /Volumes | where type == dir | get name | where {|d| $d | path join INFO_UF2.TXT | path exists }
}

def wait-for-drive [] {
  loop {
    let drives = (uf2-drives)
    if ($drives | is-not-empty) { return ($drives | first) }
    sleep 500ms
  }
}

def wait-until-gone [drive: string] {
  while ($drive | path exists) { sleep 500ms }
}
