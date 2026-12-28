local curses = require("curses")



-- GET TERMINAL SIZE
local handle = io.popen("stty size")
local rows = handle:read("*n")
local cols = handle:read("*n")
handle:close()



-- INIT
local stdscr = curses.initscr()
curses.cbreak()



-- WINDOW SIZE
local height = rows
local width = cols
local top = 0
local left = 0



-- WINDOW
local main = curses.newwin(height, width, top, left)
main:box(0, 0)
main:mvaddstr(1, 2, "chetos")


stdscr:refresh()
main:refresh()
main:getch()




-- EXIT
curses.endwin()

-- continue


