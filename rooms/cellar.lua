-- THE HOLLOW HOUSE - Cellar
-- Room contribution: Jashuva Thaddi
return {
    name = "Cellar",
    description = "Damp stone steps lead to a boiler that thumps like a heartbeat. " ..
                  "An iron strongbox has both a brass lock and a combination dial.",
    items = {},
    things = {
        boiler = "The boiler rattles. It is too hot to touch.",
        strongbox = "A brass lock secures the dial. Use the brass key, then enter the three-digit combination.",
        wall = "A bricked-up doorway leads nowhere. The stairs are the only way back."
    },
    exits = { up = "dining" },
    locks = {},
    puzzle = {
        object = "strongbox",
        key = "brass key",
        code = "315",
        reward = "iron key"
    }
}
