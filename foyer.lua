
-- ============================================================
-- THE HOLLOW HOUSE
-- Foyer Room
-- Created by: Shreya Singh
-- ============================================================

return {
    name = "Foyer",

    description = "A dusty entrance hall. A grandfather clock stands by the stairs.\nThe front door is to the north.",

    items = {},

    things = {
        clock = "The clock has stopped. Both hands point to 3:15.",
    },

    exits = {
        east = "dining",
        west = "parlor",
        up = "nursery",
        north = "outside",
    },

    locks = {
        north = "iron key",
    },
}
