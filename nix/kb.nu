# Build, flash and draw the Go60 config. Installed by this repo's Home Manager module, which fills in the checkout's path.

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

# Draw every layer of the keymap to keymap-drawer/go60.svg
def "main draw" [] {
  let out = ($dir | path join keymap-drawer)
  mkdir $out
  ^$keymap parse --zmk-keymap ($dir | path join go60 go60.keymap) | save --force ($out | path join go60.yaml)
  ^$keymap draw ($out | path join go60.yaml) | save --force ($out | path join go60.svg)
  $out | path join go60.svg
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
