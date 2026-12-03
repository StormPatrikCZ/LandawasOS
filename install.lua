-- variables
local reboot_re
local type_install
local Floppy_Install
local Floppy_copy

-- Floppy install variable
local files = {
    "startup.lua",
    "shell.lua",
    "commands.lua",
    "programs.lua",
    "SysActions.lua",
}

-- color variables
local white = colors.white
local green = colors.green
local red = colors.red

-- Overwrite existing files
local function download(url, filename)
    if fs.exists(filename) then
        fs.delete(filename)
    end
    shell.run("wget", url, filename) -- Fixed 'name' to 'filename'
end

-- settings
os.setComputerLabel("Landawas Operating System")

-- Clear
term.clear()
term.setCursorPos(1,1)

-- information
print("installer version: 0.7.1")
sleep(3)

print("select install type:\nr = Release (6,08 kB)\nb = Beta (8,73kB)\nx = Exit")

type_install = string.lower(read())

term.clear()
term.setCursorPos(1,1)

-- Release install
if type_install == "r" then

    -- set base url (added missing opening quote)
    local baseurl = "https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Programs/"
    
    for _, file in ipairs(files) do
        download(baseurl .. file, file)
    end

    -- Computer Label
    os.setComputerLabel("Landawas Operating System")

    -- Notice
    term.clear()
    term.setCursorPos(1,1)
    term.setTextColor(green)
    print("LandawasOS has been installed successfully")
    term.setTextColor(white)
    sleep(1)

-- Beta
elseif type_install == "b" then
    term.clear()
    print("Warning: These programs are for testing")
    sleep(2)

    -- set base url (added missing opening quote)
    local baseurl = "https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Beta/"
    for _, file in ipairs(files) do
        download(baseurl .. file, file)
    end

    os.setComputerLabel("Landawas Operating System (BETA)")

    -- Copy to floppy
    print("Install to floppy disk? (Y/N):")
    Floppy_copy = string.lower(read())
    
    if Floppy_copy == "y" then
        if not fs.exists("disk") then
            term.setTextColor(red)
            print("Error: No floppy disk detected!")
            term.setTextColor(white)
        else
            print("Before installing please backup your data. Continue? (Y/N):")
            Floppy_Install = string.lower(read())

            if Floppy_Install == "y" then
                for _, file in ipairs(files) do
                    if fs.exists(file) then
                        if fs.exists("disk/" .. file) then
                            fs.delete("disk/" .. file)
                        end
                        fs.copy(file, "disk/" .. file)
                    end
                end
                term.setTextColor(green)
                print("Installed to disk!")
                term.setTextColor(white)
            end
        end
    end

-- exit install
elseif type_install == "x" then
    print("Installation canceled.")
    return

else
    term.setTextColor(red)
    print("Invalid option selected.")
    term.setTextColor(white)
    return
end -- Closed the main if/elseif block properly!

-- Reboot prompt
print("\nRestart Y/N:")
reboot_re = string.lower(read())
if reboot_re == "y" then
    os.reboot()
else
    print("reboot stopped")
end