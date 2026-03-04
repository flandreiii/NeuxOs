#!/bin/bash
# ============================================================
#   NeuxOs v1.0 - Created by flandreiii
#   Compatible with Termux (Android) & iOS (a-Shell/iSH)
# ============================================================

# ── Colors & Styles ─────────────────────────────────────────
RESET="\033[0m"
BOLD="\033[1m"
DIM="\033[2m"
ITALIC="\033[3m"
BLINK="\033[5m"

BLACK="\033[30m"
RED="\033[31m"
GREEN="\033[32m"
YELLOW="\033[33m"
BLUE="\033[34m"
MAGENTA="\033[35m"
CYAN="\033[36m"
WHITE="\033[37m"

BRIGHT_RED="\033[91m"
BRIGHT_GREEN="\033[92m"
BRIGHT_YELLOW="\033[93m"
BRIGHT_BLUE="\033[94m"
BRIGHT_MAGENTA="\033[95m"
BRIGHT_CYAN="\033[96m"
BRIGHT_WHITE="\033[97m"

BG_BLACK="\033[40m"
BG_RED="\033[41m"
BG_MAGENTA="\033[45m"
BG_CYAN="\033[46m"

# ── Config ───────────────────────────────────────────────────
OS_NAME="NeuxOs"
OS_VERSION="1.0.0"
OS_CODENAME="Phantom"
OS_CREATOR="flandreiii"
HOSTNAME="neux"
CURRENT_USER="${USER:-user}"
HOME_DIR="${HOME:-/home/$CURRENT_USER}"
CURRENT_DIR="$HOME_DIR"
HISTORY_FILE="$HOME_DIR/.neux_history"
touch "$HISTORY_FILE" 2>/dev/null

# ── Utility Functions ────────────────────────────────────────
clear_screen() { clear; }

print_color() {
    echo -e "$1$2${RESET}"
}

print_banner() {
    clear_screen
    echo ""
    echo -e "${BRIGHT_CYAN}${BOLD}"
    echo "  ███╗   ██╗███████╗██╗   ██╗██╗  ██╗ ██████╗ ███████╗"
    echo "  ████╗  ██║██╔════╝██║   ██║╚██╗██╔╝██╔═══██╗██╔════╝"
    echo "  ██╔██╗ ██║█████╗  ██║   ██║ ╚███╔╝ ██║   ██║███████╗"
    echo "  ██║╚██╗██║██╔══╝  ██║   ██║ ██╔██╗ ██║   ██║╚════██║"
    echo "  ██║ ╚████║███████╗╚██████╔╝██╔╝ ██╗╚██████╔╝███████║"
    echo "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ ╚══════╝"
    echo -e "${RESET}"
    echo -e "  ${BRIGHT_MAGENTA}${BOLD}▓▒░ ${OS_NAME} v${OS_VERSION} [${OS_CODENAME}] ░▒▓${RESET}"
    echo -e "  ${DIM}${CYAN}by ${OS_CREATOR} — Linux-based Phantom Shell${RESET}"
    echo ""
    echo -e "  ${BG_BLACK}${BRIGHT_CYAN}  ⚡ Type ${BOLD}help${RESET}${BG_BLACK}${BRIGHT_CYAN} to see all commands  ${RESET}"
    echo ""
    echo -e "  ${DIM}${MAGENTA}──────────────────────────────────────────────────────${RESET}"

    # System info bar
    local dt
    dt=$(date "+%Y-%m-%d %H:%M:%S")
    local kernel
    kernel=$(uname -r 2>/dev/null || echo "mobile-kernel")
    local arch
    arch=$(uname -m 2>/dev/null || echo "arm64")

    echo -e "  ${BRIGHT_GREEN}⬡${RESET} ${BOLD}HOST:${RESET}   ${BRIGHT_WHITE}${HOSTNAME}${RESET}"
    echo -e "  ${BRIGHT_GREEN}⬡${RESET} ${BOLD}USER:${RESET}   ${BRIGHT_CYAN}${CURRENT_USER}${RESET}"
    echo -e "  ${BRIGHT_GREEN}⬡${RESET} ${BOLD}KERNEL:${RESET} ${BRIGHT_YELLOW}${kernel}${RESET}"
    echo -e "  ${BRIGHT_GREEN}⬡${RESET} ${BOLD}ARCH:${RESET}   ${BRIGHT_MAGENTA}${arch}${RESET}"
    echo -e "  ${BRIGHT_GREEN}⬡${RESET} ${BOLD}TIME:${RESET}   ${WHITE}${dt}${RESET}"
    echo -e "  ${DIM}${MAGENTA}──────────────────────────────────────────────────────${RESET}"
    echo ""
}

print_prompt() {
    local short_dir
    short_dir="${CURRENT_DIR/#$HOME_DIR/\~}"
    echo -ne "${BRIGHT_MAGENTA}${BOLD}[${RESET}${BRIGHT_CYAN}${CURRENT_USER}${BRIGHT_MAGENTA}@${BRIGHT_GREEN}${HOSTNAME}${RESET}${BRIGHT_MAGENTA}]${RESET} ${BRIGHT_YELLOW}${short_dir}${RESET} ${BRIGHT_RED}❯${BRIGHT_MAGENTA}❯${BRIGHT_CYAN}❯${RESET} "
}

neux_help() {
    echo ""
    echo -e "${BRIGHT_CYAN}${BOLD}╔══════════════════════════════════════════════════════╗${RESET}"
    echo -e "${BRIGHT_CYAN}${BOLD}║         NeuxOs Command Reference — v${OS_VERSION}            ║${RESET}"
    echo -e "${BRIGHT_CYAN}${BOLD}╚══════════════════════════════════════════════════════╝${RESET}"
    echo ""

    echo -e "${BRIGHT_MAGENTA}${BOLD}  ── Navigation ──────────────────────────────────────${RESET}"
    echo -e "  ${BRIGHT_GREEN}ls${RESET}              List files in current directory"
    echo -e "  ${BRIGHT_GREEN}cd [dir]${RESET}        Change directory"
    echo -e "  ${BRIGHT_GREEN}pwd${RESET}             Print working directory"
    echo -e "  ${BRIGHT_GREEN}tree${RESET}            Show directory tree"
    echo ""

    echo -e "${BRIGHT_MAGENTA}${BOLD}  ── File Operations ──────────────────────────────────${RESET}"
    echo -e "  ${BRIGHT_GREEN}cat [file]${RESET}      View file contents"
    echo -e "  ${BRIGHT_GREEN}touch [file]${RESET}    Create empty file"
    echo -e "  ${BRIGHT_GREEN}mkdir [dir]${RESET}     Create directory"
    echo -e "  ${BRIGHT_GREEN}rm [file]${RESET}       Remove file"
    echo -e "  ${BRIGHT_GREEN}cp [src] [dst]${RESET}  Copy file"
    echo -e "  ${BRIGHT_GREEN}mv [src] [dst]${RESET}  Move/rename file"
    echo ""

    echo -e "${BRIGHT_MAGENTA}${BOLD}  ── System Tools ─────────────────────────────────────${RESET}"
    echo -e "  ${BRIGHT_GREEN}sysinfo${RESET}         Detailed system information"
    echo -e "  ${BRIGHT_GREEN}neofetch${RESET}        NeuxOs neofetch-style display"
    echo -e "  ${BRIGHT_GREEN}top${RESET}             Running processes"
    echo -e "  ${BRIGHT_GREEN}disk${RESET}            Disk usage"
    echo -e "  ${BRIGHT_GREEN}mem${RESET}             Memory usage"
    echo -e "  ${BRIGHT_GREEN}net${RESET}             Network info"
    echo -e "  ${BRIGHT_GREEN}uptime${RESET}          System uptime"
    echo ""

    echo -e "${BRIGHT_MAGENTA}${BOLD}  ── NeuxOs Extras ────────────────────────────────────${RESET}"
    echo -e "  ${BRIGHT_GREEN}banner${RESET}          Redisplay boot banner"
    echo -e "  ${BRIGHT_GREEN}matrix${RESET}          Matrix rain effect"
    echo -e "  ${BRIGHT_GREEN}hack${RESET}            Hacker animation"
    echo -e "  ${BRIGHT_GREEN}glitch${RESET}          Glitch text effect"
    echo -e "  ${BRIGHT_GREEN}colortest${RESET}       Show color palette"
    echo -e "  ${BRIGHT_GREEN}cal${RESET}             Calendar"
    echo -e "  ${BRIGHT_GREEN}history${RESET}         Command history"
    echo -e "  ${BRIGHT_GREEN}echo [text]${RESET}     Print text"
    echo -e "  ${BRIGHT_GREEN}whoami${RESET}          Current user info"
    echo -e "  ${BRIGHT_GREEN}date${RESET}            Current date & time"
    echo -e "  ${BRIGHT_GREEN}clear${RESET}           Clear screen"
    echo -e "  ${BRIGHT_GREEN}exit / quit${RESET}     Exit NeuxOs"
    echo ""
    echo -e "${DIM}${CYAN}  NeuxOs passes unknown commands to your system shell.${RESET}"
    echo ""
}

neux_neofetch() {
    local kernel arch uptime_val shell_name
    kernel=$(uname -r 2>/dev/null || echo "mobile-kernel")
    arch=$(uname -m 2>/dev/null || echo "arm64")
    uptime_val=$(uptime -p 2>/dev/null || uptime 2>/dev/null | awk '{print $3, $4}' || echo "unknown")
    shell_name=$(basename "${SHELL:-bash}")

    echo ""
    echo -e "${BRIGHT_CYAN}${BOLD}         .·:''''''':·.${RESET}"
    echo -e "${BRIGHT_CYAN}${BOLD}       .:·  NeuxOs  ·:.${RESET}    ${BRIGHT_WHITE}${BOLD}${CURRENT_USER}${RESET}${DIM}@${RESET}${BRIGHT_GREEN}${BOLD}${HOSTNAME}${RESET}"
    echo -e "${BRIGHT_CYAN}${BOLD}      /   ░▒▓██████▓▒░  \\${RESET}   ${DIM}─────────────────────${RESET}"
    echo -e "${BRIGHT_MAGENTA}${BOLD}     |   ░▒▓████████▓▒░  |${RESET}  ${BRIGHT_GREEN}OS:${RESET}      ${OS_NAME} v${OS_VERSION} ${OS_CODENAME}"
    echo -e "${BRIGHT_MAGENTA}${BOLD}     |   ░▒▓██████████▒░ |${RESET}  ${BRIGHT_GREEN}CREATOR:${RESET} ${OS_CREATOR}"
    echo -e "${BRIGHT_CYAN}${BOLD}      \   ░▒▓████████▓▒░  /${RESET}   ${BRIGHT_GREEN}KERNEL:${RESET}  ${kernel}"
    echo -e "${BRIGHT_CYAN}${BOLD}       ':·   ·'·'·   ·:''${RESET}    ${BRIGHT_GREEN}ARCH:${RESET}    ${arch}"
    echo -e "${BRIGHT_CYAN}${BOLD}         '·:........:·'${RESET}      ${BRIGHT_GREEN}SHELL:${RESET}   ${shell_name}"
    echo -e "                               ${BRIGHT_GREEN}UPTIME:${RESET}  ${uptime_val}"
    echo -e "                               ${BRIGHT_GREEN}TERM:${RESET}    ${TERM:-xterm}"
    echo ""
    echo -e "  ${BG_BLACK}${RED}   ${RESET}${BG_BLACK}${GREEN}   ${RESET}${BG_BLACK}${YELLOW}   ${RESET}${BG_BLACK}${BLUE}   ${RESET}${BG_BLACK}${MAGENTA}   ${RESET}${BG_BLACK}${CYAN}   ${RESET}${BG_BLACK}${WHITE}   ${RESET}"
    echo ""
}

neux_sysinfo() {
    echo ""
    echo -e "${BRIGHT_CYAN}${BOLD}╔══ System Information ══════════════════════════════╗${RESET}"

    echo -e "${BRIGHT_GREEN}  OS:${RESET}       ${OS_NAME} v${OS_VERSION} (${OS_CODENAME})"
    echo -e "${BRIGHT_GREEN}  Creator:${RESET}  ${OS_CREATOR}"
    echo -e "${BRIGHT_GREEN}  Kernel:${RESET}   $(uname -r 2>/dev/null || echo 'N/A')"
    echo -e "${BRIGHT_GREEN}  Arch:${RESET}     $(uname -m 2>/dev/null || echo 'N/A')"
    echo -e "${BRIGHT_GREEN}  Node:${RESET}     $(uname -n 2>/dev/null || echo 'N/A')"
    echo -e "${BRIGHT_GREEN}  Shell:${RESET}    ${SHELL:-/bin/bash}"
    echo -e "${BRIGHT_GREEN}  Date:${RESET}     $(date)"
    echo -e "${BRIGHT_GREEN}  Uptime:${RESET}   $(uptime 2>/dev/null | sed 's/.*up //' | sed 's/,.*//' || echo 'N/A')"

    # Disk
    local disk_info
    disk_info=$(df -h / 2>/dev/null | tail -1 || df -h 2>/dev/null | tail -1)
    if [ -n "$disk_info" ]; then
        local used avail
        used=$(echo "$disk_info" | awk '{print $3}')
        avail=$(echo "$disk_info" | awk '{print $4}')
        echo -e "${BRIGHT_GREEN}  Disk:${RESET}     Used: ${used} | Free: ${avail}"
    fi

    # Memory
    if [ -f /proc/meminfo ]; then
        local total free
        total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
        free=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
        total_mb=$((total / 1024))
        free_mb=$((free / 1024))
        used_mb=$((total_mb - free_mb))
        echo -e "${BRIGHT_GREEN}  RAM:${RESET}      ${used_mb}MB used / ${total_mb}MB total"
    fi

    echo -e "${BRIGHT_CYAN}${BOLD}╚════════════════════════════════════════════════════╝${RESET}"
    echo ""
}

neux_disk() {
    echo ""
    echo -e "${BRIGHT_CYAN}${BOLD}  ── Disk Usage ──────────────────────────────────────${RESET}"
    df -h 2>/dev/null || echo "  Disk info unavailable."
    echo ""
}

neux_mem() {
    echo ""
    echo -e "${BRIGHT_CYAN}${BOLD}  ── Memory Usage ────────────────────────────────────${RESET}"
    if [ -f /proc/meminfo ]; then
        grep -E "MemTotal|MemFree|MemAvailable|SwapTotal|SwapFree" /proc/meminfo | \
        while read -r line; do
            echo -e "  ${BRIGHT_GREEN}$(echo "$line" | awk '{print $1}')${RESET} $(echo "$line" | awk '{print $2, $3}')"
        done
    else
        echo "  Memory info unavailable."
    fi
    echo ""
}

neux_net() {
    echo ""
    echo -e "${BRIGHT_CYAN}${BOLD}  ── Network Info ─────────────────────────────────────${RESET}"
    if command -v ip &>/dev/null; then
        ip addr show 2>/dev/null | grep -E "inet |inet6 " | \
        awk '{print "  " $1, $2}' | \
        while read -r line; do
            echo -e "  ${BRIGHT_GREEN}IP:${RESET} $line"
        done
    elif command -v ifconfig &>/dev/null; then
        ifconfig 2>/dev/null | grep -E "inet " | awk '{print $2}' | \
        while read -r ip; do
            echo -e "  ${BRIGHT_GREEN}IP:${RESET} $ip"
        done
    else
        echo "  Network info unavailable."
    fi
    echo ""
}

neux_ls() {
    local target="${1:-$CURRENT_DIR}"
    echo ""
    if [ -d "$target" ]; then
        echo -e "${BRIGHT_CYAN}${BOLD}  ── $target ──${RESET}"
        ls --color=always -lah "$target" 2>/dev/null || \
        ls -lah "$target" 2>/dev/null || \
        ls "$target" 2>/dev/null
    else
        echo -e "  ${BRIGHT_RED}Error:${RESET} Directory not found: $target"
    fi
    echo ""
}

neux_cd() {
    local target="${1:-$HOME_DIR}"
    # Expand ~ manually
    target="${target/#\~/$HOME_DIR}"
    if [ -d "$target" ]; then
        CURRENT_DIR=$(cd "$target" && pwd)
        cd "$CURRENT_DIR" 2>/dev/null
    else
        echo -e "  ${BRIGHT_RED}Error:${RESET} No such directory: $target"
    fi
}

neux_cat() {
    if [ -z "$1" ]; then
        echo -e "  ${BRIGHT_RED}Usage:${RESET} cat [file]"
        return
    fi
    local file="${1/#\~/$HOME_DIR}"
    if [ -f "$file" ]; then
        echo ""
        echo -e "${BRIGHT_CYAN}${BOLD}  ── $file ──${RESET}"
        cat "$file"
        echo ""
    else
        echo -e "  ${BRIGHT_RED}Error:${RESET} File not found: $file"
    fi
}

neux_touch() {
    if [ -z "$1" ]; then
        echo -e "  ${BRIGHT_RED}Usage:${RESET} touch [file]"
        return
    fi
    touch "$1" 2>/dev/null && echo -e "  ${BRIGHT_GREEN}✔${RESET} Created: $1" || echo -e "  ${BRIGHT_RED}✘${RESET} Failed."
}

neux_mkdir() {
    if [ -z "$1" ]; then
        echo -e "  ${BRIGHT_RED}Usage:${RESET} mkdir [dir]"
        return
    fi
    mkdir -p "$1" 2>/dev/null && echo -e "  ${BRIGHT_GREEN}✔${RESET} Created: $1" || echo -e "  ${BRIGHT_RED}✘${RESET} Failed."
}

neux_rm() {
    if [ -z "$1" ]; then
        echo -e "  ${BRIGHT_RED}Usage:${RESET} rm [file]"
        return
    fi
    echo -ne "  ${BRIGHT_YELLOW}⚠ Remove '$1'? [y/N]:${RESET} "
    read -r confirm
    if [[ "$confirm" =~ ^[Yy]$ ]]; then
        rm -rf "$1" 2>/dev/null && echo -e "  ${BRIGHT_GREEN}✔${RESET} Removed: $1" || echo -e "  ${BRIGHT_RED}✘${RESET} Failed."
    else
        echo -e "  ${DIM}Cancelled.${RESET}"
    fi
}

neux_cp() {
    if [ -z "$1" ] || [ -z "$2" ]; then
        echo -e "  ${BRIGHT_RED}Usage:${RESET} cp [src] [dst]"
        return
    fi
    cp -r "$1" "$2" 2>/dev/null && echo -e "  ${BRIGHT_GREEN}✔${RESET} Copied: $1 → $2" || echo -e "  ${BRIGHT_RED}✘${RESET} Failed."
}

neux_mv() {
    if [ -z "$1" ] || [ -z "$2" ]; then
        echo -e "  ${BRIGHT_RED}Usage:${RESET} mv [src] [dst]"
        return
    fi
    mv "$1" "$2" 2>/dev/null && echo -e "  ${BRIGHT_GREEN}✔${RESET} Moved: $1 → $2" || echo -e "  ${BRIGHT_RED}✘${RESET} Failed."
}

neux_tree() {
    local dir="${1:-$CURRENT_DIR}"
    echo ""
    if command -v tree &>/dev/null; then
        tree --dirsfirst -C "$dir" 2>/dev/null
    else
        # Fallback tree
        local depth=0
        _tree_fallback() {
            local d="$1" indent="$2"
            for item in "$d"/*; do
                [ -e "$item" ] || continue
                local name
                name=$(basename "$item")
                if [ -d "$item" ]; then
                    echo -e "${indent}${BRIGHT_CYAN}${BOLD}▸ ${name}/${RESET}"
                    _tree_fallback "$item" "${indent}  "
                else
                    echo -e "${indent}${WHITE}· ${name}${RESET}"
                fi
            done
        }
        echo -e "${BRIGHT_CYAN}${BOLD}${dir}${RESET}"
        _tree_fallback "$dir" "  "
    fi
    echo ""
}

neux_whoami() {
    echo ""
    echo -e "  ${BRIGHT_CYAN}${BOLD}Identity Card${RESET}"
    echo -e "  ${BRIGHT_GREEN}User:${RESET}    ${CURRENT_USER}"
    echo -e "  ${BRIGHT_GREEN}Host:${RESET}    ${HOSTNAME}"
    echo -e "  ${BRIGHT_GREEN}OS:${RESET}      ${OS_NAME} v${OS_VERSION}"
    echo -e "  ${BRIGHT_GREEN}Creator:${RESET} ${OS_CREATOR}"
    echo -e "  ${BRIGHT_GREEN}UID:${RESET}     $(id -u 2>/dev/null || echo 'N/A')"
    echo -e "  ${BRIGHT_GREEN}Groups:${RESET}  $(id -Gn 2>/dev/null || echo 'N/A')"
    echo ""
}

neux_colortest() {
    echo ""
    echo -e "${BRIGHT_CYAN}${BOLD}  ── NeuxOs Color Palette ─────────────────────────────${RESET}"
    echo ""
    for color in 30 31 32 33 34 35 36 37; do
        echo -ne "  \033[${color}m ■ normal  \033[1;${color}m ■ bold  \033[0m"
    done
    echo ""
    echo ""
    for color in 90 91 92 93 94 95 96 97; do
        echo -ne "  \033[${color}m ■ bright  \033[1;${color}m ■ bold  \033[0m"
    done
    echo -e "\n"
}

neux_matrix() {
    echo -e "${BRIGHT_GREEN}${BOLD}"
    local cols
    cols=$(tput cols 2>/dev/null || echo 80)
    local chars="アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲン01"
    local charlen=${#chars}
    echo -e "  ${BRIGHT_GREEN}${BOLD}[Matrix rain — press ENTER to stop]${RESET}"
    echo ""
    for i in $(seq 1 40); do
        local line=""
        for j in $(seq 1 $((cols / 3))); do
            local idx=$(( RANDOM % charlen ))
            line+="${chars:$idx:1} "
        done
        echo -e "${BRIGHT_GREEN}$line${RESET}"
        sleep 0.04
    done
    echo -e "${RESET}"
}

neux_hack() {
    local msgs=(
        "Initializing NeuxOs exploit framework..."
        "Scanning target: 192.168.1.0/24..."
        "Port scan: 22 [SSH] 80 [HTTP] 443 [HTTPS] 8080 [PROXY]"
        "Launching payload encoder..."
        "Bypassing firewall ruleset [iptables v1.8.7]..."
        "Injecting shellcode buffer 0xDEADBEEF..."
        "SSH brute-force: Trying rockyou.txt (14M entries)..."
        "SUCCESS — root@target obtained."
        "Exfiltrating /etc/shadow..."
        "Covering tracks: wiping /var/log/auth.log..."
        "Establishing persistent backdoor on port 31337..."
        "Mission complete. Phantom mode active."
    )
    echo ""
    echo -e "${BRIGHT_GREEN}${BOLD}  ── NeuxOs Hack Simulation ───────────────────────────${RESET}"
    echo ""
    for msg in "${msgs[@]}"; do
        echo -ne "  ${BRIGHT_GREEN}[>]${RESET} "
        # Typewriter effect
        for ((i=0; i<${#msg}; i++)); do
            echo -ne "${msg:$i:1}"
            sleep 0.015
        done
        echo ""
        sleep 0.2
    done
    echo ""
    echo -e "  ${BRIGHT_RED}${BOLD}[ THIS IS FICTION — Educational/Aesthetic Only ]${RESET}"
    echo ""
}

neux_glitch() {
    local text="${*:-NeuxOs}"
    local glitchchars="▓░▒█▄▀■□▪▫"
    echo ""
    for i in $(seq 1 8); do
        local out=""
        for ((j=0; j<${#text}; j++)); do
            if (( RANDOM % 4 == 0 )); then
                local gc=${glitchchars:$((RANDOM % ${#glitchchars})):1}
                out+="\033[9${((RANDOM % 7 + 1))}m${gc}\033[0m"
            else
                out+="\033[9${((RANDOM % 7 + 1))}m${text:$j:1}\033[0m"
            fi
        done
        echo -e "  $out"
        sleep 0.07
    done
    echo -e "  ${BRIGHT_CYAN}${BOLD}${text}${RESET}"
    echo ""
}

neux_history() {
    echo ""
    echo -e "${BRIGHT_CYAN}${BOLD}  ── Command History ─────────────────────────────────${RESET}"
    if [ -f "$HISTORY_FILE" ]; then
        local n=1
        while IFS= read -r line; do
            echo -e "  ${DIM}${n}${RESET}  ${line}"
            ((n++))
        done < "$HISTORY_FILE"
    else
        echo "  (empty)"
    fi
    echo ""
}

neux_exit() {
    echo ""
    echo -e "  ${BRIGHT_MAGENTA}${BOLD}▓▒░ Thank you for using ${OS_NAME} v${OS_VERSION} ░▒▓${RESET}"
    echo -e "  ${DIM}${CYAN}by ${OS_CREATOR} — Stay phantom.${RESET}"
    echo ""
    exit 0
}

save_history() {
    echo "$1" >> "$HISTORY_FILE" 2>/dev/null
    # Keep last 100
    if [ -f "$HISTORY_FILE" ]; then
        local count
        count=$(wc -l < "$HISTORY_FILE" 2>/dev/null || echo 0)
        if (( count > 100 )); then
            tail -100 "$HISTORY_FILE" > "${HISTORY_FILE}.tmp" && mv "${HISTORY_FILE}.tmp" "$HISTORY_FILE"
        fi
    fi
}

# ── Main Loop ────────────────────────────────────────────────
print_banner

while true; do
    print_prompt
    IFS= read -r input
    [ $? -ne 0 ] && neux_exit  # Handle Ctrl+D

    input="$(echo "$input" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
    [ -z "$input" ] && continue

    save_history "$input"

    # Parse command and args
    cmd=$(echo "$input" | awk '{print $1}')
    args=$(echo "$input" | cut -d' ' -f2-)
    [ "$args" = "$cmd" ] && args=""

    case "$cmd" in
        help|--help|-h)         neux_help ;;
        neofetch|nfetch|fetch)  neux_neofetch ;;
        sysinfo|info)           neux_sysinfo ;;
        banner|boot|splash)     print_banner ;;
        ls|dir)                 neux_ls $args ;;
        cd)                     neux_cd $args ;;
        pwd)                    echo -e "  ${BRIGHT_CYAN}${CURRENT_DIR}${RESET}" ;;
        cat)                    neux_cat $args ;;
        touch)                  neux_touch $args ;;
        mkdir)                  neux_mkdir $args ;;
        rm)                     neux_rm $args ;;
        cp)                     neux_cp $args ;;
        mv)                     neux_mv $args ;;
        tree)                   neux_tree $args ;;
        whoami|id)              neux_whoami ;;
        disk|df)                neux_disk ;;
        mem|memory|free)        neux_mem ;;
        net|network|ip)         neux_net ;;
        top|ps)                 top 2>/dev/null || ps aux 2>/dev/null ;;
        uptime)                 uptime ;;
        date|time)              date ;;
        cal|calendar)           cal 2>/dev/null || echo "  $(date '+%B %Y')" ;;
        history)                neux_history ;;
        echo)                   echo -e "  ${BRIGHT_WHITE}${args}${RESET}" ;;
        colortest|colors)       neux_colortest ;;
        matrix)                 neux_matrix ;;
        hack|hacker)            neux_hack ;;
        glitch)                 neux_glitch $args ;;
        clear|cls)              clear_screen ;;
        exit|quit|bye|logout)   neux_exit ;;
        version|--version|-v)
            echo -e "  ${BRIGHT_CYAN}${OS_NAME} v${OS_VERSION} [${OS_CODENAME}] by ${OS_CREATOR}${RESET}" ;;
        *)
            # Pass to system shell
            echo -e "  ${DIM}${CYAN}[neux] Executing via system shell...${RESET}"
            eval "$input" 2>&1 || echo -e "  ${BRIGHT_RED}[!]${RESET} Command failed or not found: ${BOLD}${cmd}${RESET}"
            ;;
    esac
done
