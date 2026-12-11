function ac-parkour --description "Launch Cheat Engine with the AC Origins Climbpass table"
    set -l appid 582160
    set -l ce "/mnt/gaming-disk/SteamLibrary/steamapps/compatdata/$appid/pfx/drive_c/Program Files/Cheat Engine/cheatengine-x86_64.exe"
    set -l table 'Z:\\home\\ramen\\Dev\\ACOriginsClimbpass1.62.CT'

    if not pgrep -fi "acorigins.exe" >/dev/null
        echo "AC Origins isn't running. Start the game and load your save first."
        return 1
    end

    protontricks-launch --appid $appid "$ce" "$table" >/dev/null 2>&1 &
    disown
    echo "Cheat Engine launched with the Climbpass table."
end
