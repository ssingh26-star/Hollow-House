/* The Hollow House: embed Lua and expose a colored-print function. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <lua.h>
#include <lauxlib.h>
#include <lualib.h>

#ifdef _WIN32
#include <windows.h>
#endif

/* Enable ANSI colors on modern Windows consoles, or use a compatible terminal. */
static int color_enabled(void) {
    const char *term = getenv("TERM");
    if (getenv("NO_COLOR") || (term && strcmp(term, "dumb") == 0))
        return 0;
#ifdef _WIN32
    HANDLE output = GetStdHandle(STD_OUTPUT_HANDLE);
    DWORD mode;
    if (GetConsoleMode(output, &mode))
        return SetConsoleMode(output, mode | ENABLE_VIRTUAL_TERMINAL_PROCESSING) != 0;
    /* MSYS2/mintty can support ANSI output even without a Windows console handle. */
    return term && *term;
#else
    return 1;
#endif
}

/* Lua calls print_colored(text, color); arguments are read from the Lua stack. */
static int print_colored(lua_State *L) {
    size_t length;
    const char *text = luaL_checklstring(L, 1, &length);
    const char *color = luaL_optstring(L, 2, "cyan");
    const char *escape = NULL;

    if (strcmp(color, "cyan") == 0)       escape = "\033[36m";
    else if (strcmp(color, "green") == 0) escape = "\033[32m";
    else if (strcmp(color, "yellow") == 0) escape = "\033[33m";
    else if (strcmp(color, "red") == 0)   escape = "\033[31m";

    /* Reset the color afterward so prompts and other text remain readable. */
    int colored = escape && color_enabled();
    if (colored) fputs(escape, stdout);
    fwrite(text, 1, length, stdout);
    if (colored) fputs("\033[0m", stdout);
    fputc('\n', stdout);
    return 0;  /* No Lua return values. */
}

int main(void) {
    /* Create an interpreter and load the standard Lua libraries (including require). */
    lua_State *L = luaL_newstate();
    if (!L) {
        fputs("Could not create a Lua interpreter.\n", stderr);
        return EXIT_FAILURE;
    }
    luaL_openlibs(L);
    lua_register(L, "print_colored", print_colored);

    /* Loading main.lua should define start_game, not launch the game yet. */
    lua_pushboolean(L, 1);
    lua_setglobal(L, "HOLLOW_HOUSE_EMBEDDED");

    int status = EXIT_FAILURE;
    if (luaL_dofile(L, "main.lua") != LUA_OK) {
        fprintf(stderr, "Could not load main.lua: %s\n", lua_tostring(L, -1));
        goto cleanup;
    }

    /* Push start_game onto the stack and invoke it with a protected Lua call. */
    lua_getglobal(L, "start_game");
    if (!lua_isfunction(L, -1)) {
        fputs("main.lua must define start_game().\n", stderr);
        goto cleanup;
    }
    if (lua_pcall(L, 0, 0, 0) != LUA_OK) {
        fprintf(stderr, "Game error: %s\n", lua_tostring(L, -1));
        goto cleanup;
    }
    status = EXIT_SUCCESS;

cleanup:
    /* Release the interpreter and all Lua-managed resources on every exit path. */
    lua_close(L);
    return status;
}