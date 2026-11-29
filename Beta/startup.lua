-- True global variables accessible everywhere via _G
_G.white = colors.white
_G.green = colors.green
_G.red = colors.red

_G.sys_name = "LandaWasOS"
_G.sys_version = "Build: 32"
_G.sys_autor = "By m0d2r"

-- Short vars
_G.line = "---------------------------------------------------"

-- Doenload SysActions.lua
term.setCursorPos(1,1)
print("Updating SysActions.lua...")
shell.run("delete SysActions.lua")
shell.run("wget https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Beta/tools/SysActions.lua SysActions.lua")
term.clear()

-- StartUp
term.setCursorPos(1,1)
print(line)
term.setTextColor(green)
print("Welcome to ", sys_name)
term.setCursorPos(1,16)
print(line)

-- Start Shell
shell.run("shell.lua")