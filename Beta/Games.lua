-- preload...
print("Preloading colors...")
local red = colors.red
local green = colors.green
local white = colors.white
sleep(0.1)

print("Preloading Variables...")
local clear = term.clear
local color = term.setTextColor
local cursorpos = term.setCursorPos
local Install_game = ""
sleep(0.1)

-- Games
print("Checking games list")
print("1. Doom by: Xella37")
write("Select a game to install: ")
Install_game = read()

if Install_game == "1" then
    shell.run("pastebin run xLC8mABU")
    shell.run("doom.lua")