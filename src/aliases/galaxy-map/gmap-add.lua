-- Parse the arguments: gmap add <name> <x> <y> [image]
local args = matches[2]
local parsedArgs = splitargs(args)

if #parsedArgs < 3 then
  lotj.galaxyMap.log("<red>Usage: gmap add <system name> <x> <y> [image]")
  lotj.galaxyMap.log("Example: gmap add \"Unknown System\" -50 75 space_station")
  return
end

local name = parsedArgs[1]
local x = parsedArgs[2]
local y = parsedArgs[3]

local image = nil
if parsedArgs[4] then
  local option = lotj.galaxyMap.findManualSystemImage(parsedArgs[4])
  if not option then
    lotj.galaxyMap.log("<red>Unknown image '"..parsedArgs[4].."'. Type <yellow>gmap<red> to see the available images.")
    return
  end
  image = option.file
end

lotj.galaxyMap.addManualSystem(name, x, y, image)
