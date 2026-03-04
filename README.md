# NeuxOs v1.0 [Phantom]
> *A Kali-inspired phantom shell OS experience for Termux & iOS terminals*
> **Created by flandreiii**

---

## What is NeuxOs?

**NeuxOs** is a custom shell-based operating system experience written in pure Bash. It runs on top of your existing Linux environment and replaces your standard terminal session with a fully themed, feature-rich interactive shell — styled after Kali Linux but pushed further with a darker, more aggressive cyberpunk aesthetic.

It was built to work seamlessly on:
- 📱 **Termux** (Android)
- 🍎 **iOS terminals** — a-Shell, iSH

---

## Installation

### Termux (Android)
```bash
# Download the script
chmod +x neuxos.sh
bash neuxos.sh
```

### iOS — a-Shell / iSH
```bash
chmod +x neuxos.sh
sh neuxos.sh
```

### Auto-launch on startup (Termux)
Add this to your `~/.bashrc` or `~/.zshrc`:
```bash
bash ~/neuxos.sh
```

---

## Features

### 🖥️ Boot Experience
- Full **ASCII art logo** for NeuxOs rendered at launch
- Live **system info bar** showing hostname, user, kernel, arch, and time
- Kali-inspired but more stylized color palette: **cyan × magenta × green**

### 💻 Custom Prompt
```
[user@neux] ~/dir ❯❯❯
```
Triple-chevron prompt with color-coded user, host, and path — always showing your current location.

### 📁 File System Commands
| Command | Description |
|---|---|
| `ls [dir]` | List directory contents |
| `cd [dir]` | Change directory |
| `pwd` | Print working directory |
| `tree [dir]` | Visual directory tree |
| `cat [file]` | View file contents |
| `touch [file]` | Create empty file |
| `mkdir [dir]` | Create directory |
| `rm [file]` | Remove file (with confirmation) |
| `cp [src] [dst]` | Copy file or directory |
| `mv [src] [dst]` | Move or rename |

### ⚙️ System Tools
| Command | Description |
|---|---|
| `sysinfo` | Full system overview |
| `neofetch` | NeuxOs-style neofetch display |
| `disk` | Disk usage |
| `mem` | Memory usage |
| `net` | Network info & IP addresses |
| `top` | Running processes |
| `uptime` | System uptime |

### ⚡ NeuxOs Extras
| Command | Description |
|---|---|
| `matrix` | Animated matrix rain (Japanese chars + binary) |
| `hack` | Cinematic hacker simulation sequence |
| `glitch [text]` | Glitch text effect with random color corruption |
| `colortest` | Full terminal color palette display |
| `banner` | Redisplay the boot splash screen |
| `history` | View saved command history (last 100) |
| `whoami` | Detailed identity card |

### 🔄 System Passthrough
Any command NeuxOs doesn't recognize is passed directly to your underlying system shell — so you never lose access to your real tools like `python`, `git`, `curl`, etc.

---

## Design Philosophy

NeuxOs was designed with three goals:

1. **Look cooler than Kali** — deeper colors, more stylized prompt, cinematic extras
2. **Work anywhere mobile** — no dependencies beyond `bash`/`sh`, no root required
3. **Feel like a real OS** — persistent history, confirmation prompts, clean error messages

The color scheme uses ANSI escape codes only, making it compatible with virtually any modern terminal emulator on Android or iOS.

---

## File Structure

```
neuxos.sh          ← The entire OS in a single shell script
~/.neux_history    ← Auto-created command history file
```

---

## Compatibility Notes

| Platform | Shell | Status |
|---|---|---|
| Termux (Android) | bash | ✅ Full support |
| a-Shell (iOS) | sh/bash | ✅ Full support |
| iSH (iOS) | ash/bash | ✅ Full support |
| Linux desktop | bash | ✅ Full support |
| macOS Terminal | bash/zsh | ✅ Full support |

> Some commands like `top`, `ip`, and `/proc/meminfo` depend on your platform. NeuxOs handles missing tools gracefully with fallbacks.

---

## Credits

| Field | Value |
|---|---|
| **OS Name** | NeuxOs |
| **Version** | 1.0.0 |
| **Codename** | Phantom |
| **Creator** | flandreiii |
| **Built with** | Pure Bash (POSIX-compatible) |
| **Inspired by** | Kali Linux |

---

*Stay phantom.*
