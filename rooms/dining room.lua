
-- ============================================================
-- THE HOLLOW HOUSE
-- Dining Room
-- Created by: Shreya Singh
-- ============================================================

return {
    name = "Dining Room",

    description = "A long table set for a dinner nobody finished.\nA trapdoor in the floor leads down.",

    items = {
        "brass key",
    },

    things = {
        table = "Dusty plates and a small brass key.",
    },

    exits = {
        west = "foyer",
        down = "cellar",
    },

    locks = {},
}
