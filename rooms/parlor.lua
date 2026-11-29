-- THE HOLLOW HOUSE - Parlor
-- Room contribution: Jashuva Thaddi
return {
    name = "Parlor",
    description = "Black candles surround a round table inscribed with symbols. " ..
                  "The air grows colder near an empty chair.",
    items = {},
    things = {
        candles = "The black candles flicker, although the air is still.",
        symbols = "The inscription reads: The stopped clock remembers the cellar combination. Read its hour and minutes together.",
        chair = "Someone scratched a warning into the chair: Find the brass key before trying the strongbox."
    },
    exits = { east = "foyer" },
    locks = {}
}
