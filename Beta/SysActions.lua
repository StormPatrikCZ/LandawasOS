-- Variables
print("Loading vars...")
local choice
local reboot_re
local input_name
local type_install
sleep(0.1)

-- Startup
term.clear()
term.setCursorPos(1,1)
sleep(0.1)

-- Ask
print("Sys actions V1.1")
print("1 = Update\n2 = Uninstall os\n3 = Clear old files\n4 = Rename computer")
choice = read()

if choice == "1" then
    print("Select branch (R = Release, B = Beta):")
    type_install = string.upper(read())

    -- Beta install
    if type_install == "B" then
        print("Deleting old System apps...")

        -- Files delete
        print("Deleting old startup.lua")
        fs.delete("startup.lua")
        sleep(0.1)
        print("Deleting old SysActions.lua")
        fs.delete("SysActions.lua")
        sleep(0.1)
        print("Deleting old shell.lua")
        fs.delete("shell.lua")
        sleep(0.1)
        term.clear()
        
        -- Delete Notice
        term.setTextColor(green)
        print("Old files have been deleted")
        print("Updating System Apps...")
        term.setTextColor(white)
        
        -- Files download
        print("Downloading startup.lua...")
        shell.run("wget https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Beta/start/startup.lua startup.lua")
        sleep(0.1)
        print("Downloading SysActions.lua")
        shell.run("wget https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Beta/tools/SysActions.lua SysActions.lua")
        sleep(0.1)
        print("Downloading shell.lua")
        shell.run("wget https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Beta/start/shell.lua shell.lua")
        sleep(0.1)
        term.setTextColor(green)
        print("Your system is up to date!")
        term.setTextColor(white)

    -- Release install
    elseif type_install == "R" then
        print("Deleting old System apps...")

        -- Files delete
        fs.delete("startup.lua")
        fs.delete("SysActions.lua")
        fs.delete("programs.lua")
        fs.delete("shell.lua")
        fs.delete("commands.lua")
        term.clear()
        
        -- Delete Notice
        term.setTextColor(green)
        print("Old files have been deleted")
        print("Updating System Apps...")
        term.setTextColor(white)
        
        -- Files download
        shell.run("wget https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Programs/startup.lua startup.lua")
        shell.run("wget https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Programs/SysActions.lua SysActions.lua")
        shell.run("wget https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Programs/programs.lua programs.lua")
        shell.run("wget https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Programs/shell.lua shell.lua")
        shell.run("wget https://raw.githubusercontent.com/m0d2r/LandawasOS/main/Programs/commands.lua commands.lua")
        term.setTextColor(green)
        print("Your system is up to date!")
        term.setTextColor(white)

    else
        term.setTextColor(red)
        print("Update canceled. Invalid Option...")
        term.setTextColor(white)
        return
    end

    -- Reboot
    print("Restart Y/N:")
    reboot_re = string.lower(read())
    if reboot_re == "y" then
        os.reboot()
    else
        term.setTextColor(red)
        print("Restart Canceled.")
        term.setTextColor(white)
    end

-- Uninstall
elseif choice == "2" then
    print("Uninstaller")
    print("Do you want to uninstall LandaWasOS? (Y/N): ")
    choice = string.lower(read())

    if choice == "y" then
        fs.delete("startup.lua")
        fs.delete("commands.lua")
        fs.delete("programs.lua")
        fs.delete("shell.lua")
        fs.delete("SysActions.lua")
        print("Uninstalled!")
    else
        print("Uninstallation canceled")
    end

-- System clean up
elseif choice == "3" then
    term.setCursorPos(1,1)
    term.clear()
    
    print(line)
    print("Do you want to clean your system? (Y/N):")
    choice = string.lower(read())

    -- clean
    if choice == "y" then
        print("Cleaning unused files from updates...")
        fs.delete("cleaner.lua")
        fs.delete("install.lua")
        fs.delete("startupBeta.lua")
        fs.delete("uninstall.lua")

        print("System has been cleaned.")
        print(line)
    else
        print("Operation canceled")
        print(line)
    end

-- System name
elseif choice == "4" then
    print("New name: ")
    input_name = read()
    if input_name ~= "" then
        os.setComputerLabel(input_name)
        print("Computer renamed to: " .. input_name)
    else
        print("Name cannot be applied, cannot be empty...")
    end
    
else
    print("Invalid operation, select a correct number.")
end