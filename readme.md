# LandaWasOS

## About

**LandaWasOS** is a custom operating system designed for [ComputerCraft: Tweaked](https://tweaked.cc) — a Minecraft mod that adds programmable computers. It provides a user-friendly shell environment with built-in system utilities and an easy installation process.

> ⚠️ **Note:** This project is still under active development. New features and improvements may not be released frequently—please keep that in mind.

## Features

- **Fast & Lightweight** — Minimal resource usage, optimized for performance
- **Built-in Utilities** — SysActions, Commands, and more
- **Easy Installation** — One-command installer or manual setup
- **User-Friendly Shell** — Simple CLI interface for navigating the system
- **Auto-Updates** — Keep your system up to date with a single command

## System Requirements

- **Minecraft** (1.20.x or matching your CC:T version)
- **[ComputerCraft: Tweaked](https://www.curseforge.com/minecraft/mc-mods/cc-tweaked)** installed
- **Advanced Computer** recommended for the best experience

## Included Apps

| Command | Description |
| :--- | :--- |
| `clean` | Remove old update files and free up disk space |
| `update` | Update LandaWasOS to the latest version |
| `commands` | List all installed system commands |
| `installer` | Guided installation wizard for new users |

## Installation

### Quick Install (Recommended)

1. Start your ComputerCraft computer.
2. Run the following command directly in the terminal:
   ```sh
   wget run https://raw.githubusercontent.com/m0d2r/LandawasOS/main/install.lua
   ```
3. Follow the on-screen installer prompts to finish setting up LandaWasOS.

*(Alternatively, if `wget run` is disabled in your config, run `lua` and enter: `shell.run("wget https://raw.githubusercontent.com/m0d2r/LandawasOS/main/install.lua install.lua"); shell.run("install.lua")`)*

### Manual Install

1. Start your computer and type `id` to check your Computer ID number (write it down).
2. Shut down the computer (`shutdown`) and exit your Minecraft world.
3. Download the latest `.zip` release from this repository.
4. Open your Minecraft game folder and navigate to `saves/<Your World Name>/computercraft/computer/<Your Computer ID>/`.
5. Copy the downloaded `.zip` file into that folder and extract its contents there.
6. Load back into your world and turn on your computer.

## Star History

<img width="2604" height="2604" alt="Star History Chart" src="https://github.com/user-attachments/assets/ccc8f8fd-a53b-47b3-a66a-118c1e20a599" />
