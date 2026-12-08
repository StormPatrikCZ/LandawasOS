-- True global variables accessible everywhere via _G
print("Loading colors...")
_G.white = colors.white
_G.green = colors.green
_G.red = colors.red
sleep(0.1)

print("Loading system variables...")
_G.sys_name = "LandaWasOS"
_G.sys_version = "Build: 38"
_G.sys_autor = "By m0d2r"
sleep(0.1)

-- Short vars
print("Loading variables...")
_G.line = "---------------------------------------------------"
sleep(0.1)

-- Doenload SysActions.lua
term.setCursorPos(1,1)
print("Updating SysActions.lua...")
sleep(0.1)
fs.delete("SysActions.lua")
shell.run("wget https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Beta/tools/SysActions.lua SysActions.lua")
print("Is now Up to date...")
sleep(0.1)
term.clear()

-- Start Shell
shell.run("shell.lua")