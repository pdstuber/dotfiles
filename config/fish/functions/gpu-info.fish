function gpu-info --description "Show Apple silicon GPU driver versions and the macOS installation date"
    if test (uname -s) != Darwin
        echo "gpu-info requires macOS on Apple silicon." >&2
        return 1
    end

    # Use the active accelerator, as macOS ships bundles for multiple GPUs.
    set -l gpu (/usr/sbin/ioreg -r -c AGXAccelerator -d 1 -l -w 0)
    set -l driver (string match -m 1 -rg '"CFBundleIdentifier" = "com\.apple\.(AGX[^"]+)"' -- $gpu)
    if test -z "$driver"
        echo "Could not identify an active Apple AGX GPU." >&2
        return 1
    end
    set -l metal (string match -m 1 -rg '"MetalPluginName" = "([^"]+)"' -- $gpu)
    set -l model (string match -m 1 -rg '"model" = "([^"]+)"' -- $gpu)
    set -l cores (string match -m 1 -rg '"gpu-core-count" = ([0-9]+)' -- $gpu)
    test -n "$model"; or set model "Apple GPU"
    test -z "$cores"; or set model "$model ($cores cores)"

    # Match the current OS receipt, regardless of the System Settings language.
    set -l os (sw_vers -productVersion)
    set -l build (sw_vers -buildVersion)
    set -l stamp (plutil -convert xml1 -o - /Library/Receipts/InstallHistory.plist 2>/dev/null |
        awk -F '[<>]' -v name="macOS $os" '
            $2 == "dict" { stamp = ""; matches = 0 }
            $2 == "date" { stamp = $3 }
            $2 == "string" && $3 == name { matches = 1 }
            $2 == "/dict" && matches && stamp > latest { latest = stamp }
            END { print latest }')
    set -l installed unavailable
    if test -n "$stamp"
        set -l utc (string replace -r 'Z$' '+0000' -- "$stamp")
        set installed (/bin/date -j -f '%Y-%m-%dT%H:%M:%S%z' "$utc" '+%Y-%m-%d %H:%M:%S %Z' 2>/dev/null; or echo unavailable)
    end

    printf '%-22s %s\n' GPU "$model" macOS "$os ($build)" "macOS installed" "$installed"
    echo
    set -l chip (string replace -r '^AGX' '' -- "$driver")
    set -l labels "GPU driver" "Metal driver" "GPU firmware bundle" "GPU family driver"
    set -l bundles "$driver.kext" "$metal.bundle" "AGXFirmwareKext"$chip"RTBuddy.kext" IOGPUFamily.kext
    for i in 1 2 3 4
        set -l plist "/System/Library/Extensions/$bundles[$i]/Contents/Info.plist"
        # The firmware bundle can use 1 as its build number. Read the release version.
        if set -l release (plutil -extract CFBundleShortVersionString raw "$plist" 2>/dev/null)
            printf '%-22s %s  (%s)\n' "$labels[$i]" "$release" (path change-extension '' "$bundles[$i]")
        else
            printf '%-22s %s\n' "$labels[$i]" unavailable
        end
    end
end
