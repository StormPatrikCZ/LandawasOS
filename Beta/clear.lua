-- Information
print("Clearing unused programs...")

-- Delete process
fs.delete("programs.lua")
fs.delete("commands.lua")
fs.delete("install.lua")
fs.delete("startupBeta.lua")
fs.delete("uninstall.lua")
fs.delete("cleaner.lua")

-- Information about completion
textutils.slowPrint("The script has finished Cleaning your system...")