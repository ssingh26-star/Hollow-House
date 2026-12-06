-- ============================================================
-- THE HOLLOW HOUSE - shared game engine
-- Run from the project directory: lua main.lua
-- ============================================================

-- Load the existing room modules without changing their files.
local rooms = {
    foyer = require("rooms.foyer"),
    dining = require("rooms.dining room"),
    nursery = require("rooms.nursery"),
    attic = require("rooms.attic"),
    parlor = require("rooms.parlor"),
    cellar = require("rooms.cellar")
}

local current = "foyer"
local inventory = {}
local puzzleState = {}
local running = true

-- Keep puzzle progress separate from the room definitions.
for id, room in pairs(rooms) do
    if room.puzzle then
        puzzleState[id] = { unlocked = false, solved = false }
    end
end

local function sortedKeys(t)
    local keys = {}
    for key in pairs(t) do
        keys[#keys + 1] = key
    end
    table.sort(keys)
    return keys
end

local function list(values)
    return #values > 0 and table.concat(values, ", ") or "none"
end

local function look()
    local room = rooms[current]
    print("\n" .. room.name)
    print(room.description)
    print("Exits: " .. list(sortedKeys(room.exits)))
    print("Objects: " .. list(sortedKeys(room.things)))
    print("Items: " .. list(room.items))
end

local function go(direction)
    local room = rooms[current]
    local destination = room.exits[direction]
    if not destination then
        print("You cannot go that way.")
        return
    end

    local key = room.locks[direction]
    if key and not inventory[key] then
        print("That exit is locked. You need the " .. key .. ".")
        return
    end

    if destination == "outside" then
        print("The front door opens. You escaped The Hollow House!")
        print("YOU WIN!")
        running = false
        return
    end

    current = destination
    look()
end

local function take(item)
    local items = rooms[current].items
    for i, name in ipairs(items) do
        if name == item then
            table.remove(items, i)
            inventory[item] = true
            print("Collected: " .. item .. ".")
            return
        end
    end
    print("That item is not here.")
end

local function examine(object)
    local room = rooms[current]
    local puzzle = room.puzzle
    if puzzle and object == puzzle.object then
        local state = puzzleState[current]
        if state.solved then
            print("The " .. object .. " is open.")
            return
        elseif state.unlocked then
            print("The dial is free. Enter the three-digit code.")
            return
        end
    end
    print(room.things[object] or "That object is not here.")
end

local function use(item)
    if not inventory[item] then
        print("You do not have that item.")
        return
    end

    local room = rooms[current]
    local puzzle = room.puzzle
    if puzzle and item == puzzle.key then
        local state = puzzleState[current]
        if state.solved then
            print("The " .. puzzle.object .. " is already open.")
        elseif state.unlocked then
            print("The brass lock is already unlocked. Enter the code.")
        else
            state.unlocked = true
            print("The brass lock clicks open. Enter the three-digit code.")
        end
        return
    end

    -- Exit locks use inventory possession; go checks the key again.
    for _, direction in ipairs(sortedKeys(room.locks)) do
        if room.locks[direction] == item then
            print("The " .. item .. " fits. Type go " .. direction .. " to open the exit.")
            return
        end
    end
    print("You cannot use that item here.")
end

local function enterCode(code)
    local room = rooms[current]
    local puzzle = room.puzzle
    if not puzzle then
        print("There is no active code puzzle in this room.")
        return
    end
    local state = puzzleState[current]
    if state.solved then
        print("The " .. puzzle.object .. " is already open.")
    elseif not state.unlocked then
        print("Unlock the brass lock before entering a code.")
    elseif code ~= puzzle.code then
        print("Incorrect combination. The dial does not move.")
    else
        state.solved = true
        room.items[#room.items + 1] = puzzle.reward
        print("The " .. puzzle.object .. " opens! Take the " .. puzzle.reward .. " inside.")
    end
end

local function help()
    print([[Commands:
  look              Describe the current room
  go <direction>    Move to another room
  take <item>       Collect an item
  examine <object>  Inspect an object
  use <item>        Use an inventory item
  code <number>     Enter a combination
  inventory         List collected items
  help              Show commands
  quit              End the game]])
end

-- Command dispatch keeps the main loop short and easy to extend.
local commands = {
    look = look,
    go = go,
    take = take,
    examine = examine,
    use = use,
    code = enterCode,
    inventory = function()
        print("Inventory: " .. list(sortedKeys(inventory)))
    end,
    help = help,
    quit = function()
        print("Game ended.")
        running = false
    end
}

print("THE HOLLOW HOUSE")
print("Find the iron key and escape. Type help for commands.")
look()

while running do
    io.write("\n> ")
    io.flush()
    local input = io.read("*l")
    if not input then break end

    local command, argument = input:lower():match("^%s*(%S+)%s*(.-)%s*$")
    if command then
        local action = commands[command]
        if action then
            action(argument)
        else
            print("Unknown command. Type help for commands.")
        end
    end
end
