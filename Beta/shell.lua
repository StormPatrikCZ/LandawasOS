-- Information
term.clear()
term.setCursorPos(1, 16)
print("You can use 'programs' to show list of programs...")
sleep(1)

term.clear()
term.setCursorPos(1, 1)

-- Shell Loop
while true do
    -- User prompt (uses _G variables from startup.lua, with safe fallbacks)
    term.setTextColor(_G.green or colors.green)
    write(_G.sys_name or "LandaWasOS")
    term.setTextColor(_G.white or colors.white)
    write(" > ")

    local input = read()

    -- System info
    if input == "fetch" then
        write("OS: ")
        term.setTextColor(_G.green)
        print(_G.sys_name)
        term.setTextColor(_G.white)
        print("BETA VERSION NOT RECOMMENDED FOR NORMAL USE")
        write(_G.sys_version .. " ")
        term.setTextColor(_G.green)
        print(_G.sys_autor)
        term.setTextColor(_G.white)
        sleep(1)

    -- Program list
    elseif input == "programs" then
        print("List of installed programs (3)")
        print("programs.lua\nSysActions.lua\nGames.lua")

    -- Commands list
    elseif input == "commands" then
        print("List of system commands (6).")
        print("commands - full list of commands.")
        print("programs - Full list of programs.")
        print("clean - Cleans your system for you.")
        print("fetch - Shows information about the system.")
        print("exit - exits custom shell.")
        print("power - Shows power options.")

    -- Power options
    elseif input == "power" then
        print("Power options:\n1. r - reboot\n2. s - shutdown\n3. c - cancel")
        local power_input = string.lower(read())
        
        if power_input == "r" then
            term.setTextColor(_G.green)
            print("Your computer is Rebooting...")
            sleep(1)
            os.reboot()
        elseif power_input == "s" then 
            term.setTextColor(_G.green)
            print("Your computer is shutting down...")
            sleep(1)
            os.shutdown()
        elseif power_input == "c" then
            print("Canceled!")
        else
            print("Incorrect option!")
        end
        term.setTextColor(_G.white)

    -- Credits
    elseif input == "credits" then
        print("Created by:\nStormPatrikCZ\nTesters:\nMedas_cz45")

    -- Exit
    elseif input == "exit" then
        print("Returning to the classic shell...")
        break

    -- Run external programs or catch unknown commands
    elseif input ~= "" then
        if not shell.run(input) then
            print("Invalid option. Type 'commands' for help!")
        end
    end
end