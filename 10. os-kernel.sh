# Cybersecurity for programmers
# https://www.youtube.com/watch?v=ln-2mKDdXm0

# linux - data engineering 4hrs course
# https://www.youtube.com/watch?v=RsTeDuC6xHY

# OSINT Hacker 
# Open Source Intelligence
# https://www.youtube.com/watch?v=UW92Ys-LsLU 
# https://www.youtube.com/watch?v=KW6rqsZer8c 

# tar.gz file

# OOM killer 
# what if linux runs out of memory
# linux kernel mechanism - kills one or more processes & frees memory to keep the system running
# PID - Process ID
# Modern web browsers usually spawn multiple processes at once, each with its own PID
# pgrep chrome 
# Linux sometimes overcommit memory - a 8GB RAM can allocates 12GB memory 
# Linux gives each process an oom_score | Higher the score kill immediately
# ps -aux -> copy the PID -> cat /proc/pid-copied/oom_score -> score as output
# we can influence process's oom_score using oom_score_adj | OOM score Adjustment
# echo -200 > proc/pid-copied/oom_score_adj | to override the kernel's default assumption that biggest memory user = best process to kill
# check oom logs -> grep -i kill /var/log/messages*

# .deb file

# .exe file

# .zip file

# .rpm file

# Linux Architecture includes - User Space [Shell, Application], Kernel Space [System Calls], Hardware [SSD, RAM, CPU]
# • User space (terminal before security/boarding). You act freely on your own—buying coffee, rearranging your bag, checking your ticket. If you spill your coffee, only your day gets messy; the rest of the airport keeps running (just like a crashing app only kills itself).
# • System call (the boarding gate). You cannot just walk onto the tarmac and start flying the plane. You hand over your boarding pass and bag at a single, controlled checkpoint, and staff verify your ticket and weight limits before letting anything cross.
# • Kernel space (flight crew and air traffic control). Once your request crosses the gate, you sit back and lose direct control. The pilots and controllers schedule runways, route around other flights, and manage fuel across every passenger on board.
# • Hardware (the actual aircraft, engines, and runway). The destination city is closer to the result of your trip (like a saved file or a rendered frame). The physical hardware is the jet itself—engines, wings, landing gear, and tarmac—which is the only thing that actually burns fuel and moves weight through the air, and only the crew (kernel) is allowed to touch its controls.

# Terminal is where you write your commands
# ZSH vs Bash vs Fish - shells


# encryption
Plain text -> encrypted to -> cipher text
Data is converted using a key
The key is used to decrypt to read 
Keep information confidential
AES - advanced encryption algorithms | symmetrical - both side same key used
RSA - Rivest–Shamir–Adleman | asymmetrical algorithm - both side different key used

# hashing
Data is converted into a fixed size value
Cannot be decrypted back to original value
used to verify data integrity

# ------------------------------------------
tig -> git log --oneline -> commit id copy 



Inspect -> Network Tab -> search m3u8 -> copy request url -> 
ffmpeg 



# Adobe Copy Replica
# https://getartcraft.com/download
# artcraft-launcher-0.3.2-linux-x86_64



# Automatic background backup loop for .bashrc
if ! pgrep -f "inotifywait.*\.bashrc" > /dev/null; then
    (
        while inotifywait -e close_write "$HOME/.bashrc" &>/dev/null; do
            mkdir -p "$HOME/.bahsrc-backup-files"
            cp "$HOME/.bashrc" "$HOME/.bahsrc-backup-files/.bashrc-$(date +%Y%m%d-%H%M%S)"
        done
    ) & disown
fi

bash.sh
while true; do
    mapfile -t WALLPAPERS < <(
        find "$WALLPAPER_DIR" -maxdepth 1 -type f \
        \( -iname "*.jpg" \
           -o -iname "*.jpeg" \
           -o -iname "*.png" \
           -o -iname "*.webp" \) \
        | shuf
    )

    if [ ${#WALLPAPERS[@]} -eq 0 ]; then
        echo "No wallpapers found in $WALLPAPER_DIR"
        exit 1
    fi

    for wallpaper in "${WALLPAPERS[@]}"; do

        # Avoid showing the same wallpaper twice in a row
        if [ "$wallpaper" = "$LAST_WALLPAPER" ] && [ ${#WALLPAPERS[@]} -gt 1 ]; then
            continue
        fi

        echo "Setting wallpaper: $wallpaper"

        gsettings set org.gnome.desktop.background picture-uri "file://$wallpaper"
        gsettings set org.gnome.desktop.background picture-uri-dark "file://$wallpaper"

        LAST_WALLPAPER="$wallpaper"

        sleep "$INTERVAL"
    done
done

File System in Linux


Linux Boot Steps

Files & Directory Permissions

Users & Groups


Process & Process Management


Bash Zsh Sh

Pipes Redirection

Linux Commands

history - show all past commands entered in the terminal
history -c => clear all history in current session
history -d command-number => delete the specific command
history -d 1823-1850 => we can give range to delete
history -w => save the latest command history to .bash_history to ~/ folder 

Grep sed alok

Environment Variables

Startup applications

SSH- Secure Shell

git & Git workflow

TCP IP Fundamentals

Curl


Wget 


ss ip dig 


Logs Journal ctl

Verbose

Systemd systemctl

http https

process PIP Process trees

pkill

update upgrade autoremove full-upgrade

apt snap apt-get flatpak ppa