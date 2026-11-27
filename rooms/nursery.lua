
-- THE HOLLOW HOUSE
-- Nursery
-- Created by: Ahmad Atris

return {
    name = "Nursery",

    description = "A rocking horse creaks on its own beside a silent music box. " ..
                  "Tiny footprints lead toward the attic stairs.",

    items = {
        "teddy bear"
    },

    things = {
        ["rocking horse"] = "The horse rocks even though no one is touching it.",
        ["music box"] = "An old music box. Its melody may hide a secret."
    },

    exits = {
        down = "foyer",
        up = "attic"
    },

    locks = {}
}
