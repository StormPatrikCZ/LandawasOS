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
sleep(0.1)

-- Load games
print("Loading games...")
sleep(0.1)
color(green)

-- Everything is ready
print("Everything is loaded and ready...")
color(white)
sleep(0.1)

clear()
cursorpos(1,1)
print("Welcome to the Games hub")
print("There is no games to play for now...")
print("Check for updates and try again...")