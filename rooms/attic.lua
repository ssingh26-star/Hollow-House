
-- THE HOLLOW HOUSE
-- Attic
-- Created by: Ahmad Atris

return {
    name = "Attic",

    description = "Sheet-covered furniture fills the dusty attic. " ..
                  "An old locked trunk sits beneath a broken window.",

    items = {
        "old coin"
    },

    things = {
        trunk = "An old trunk with a combination lock.",
        window = "The ground is too far below to escape."
    },

    exits = {
        down = "nursery"
    },

    locks = {}
}
