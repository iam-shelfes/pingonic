local curses = require("curses")

-- MAIN UI

local handle = io.popen("stty size")
local rows = handle:read("*n")
local cols = handle:read("*n")
handle:close()


-- INIT
os.setlocale("")
local stdscr = curses.initscr()
curses.cbreak()
curses.curs_set(0)
curses.start_color()
curses.use_default_colors()
curses.init_pair(1, curses.COLOR_GREEN, -1)
curses.init_pair(2, curses.COLOR_RED, -1)

local height = rows
local width = cols
local top = 0
local left = 0

local header_row = math.max(5, math.floor(height * 0.15))
local split_col = math.floor(width / 3)


local main = curses.newwin(height, width, top, left)
main:attron(curses.A_DIM)

main:box(0, 0)

main:move(header_row, 1)
main:hline(curses.ACS_HLINE, width - 2)
main:move(1, split_col)
main:vline(curses.ACS_VLINE, height - 2)


-- JUNCTION
main:move(0, split_col)
main:addch(curses.ACS_TTEE)
main:move(height - 1, split_col)
main:addch(curses.ACS_BTEE)
main:move(header_row, 0)
main:addch(curses.ACS_LTEE)
main:move(header_row, width - 1)
main:addch(curses.ACS_RTEE)
main:move(header_row, split_col)
main:addch(curses.ACS_PLUS)

main:attroff(curses.A_DIM)


-- BUTTONS
local btn_top = 1 + math.floor((header_row - 1 - 2) / 2)
local minus_col = split_col - 6
local plus_col = split_col - 11

main:attron(curses.color_pair(1))
main:attron(curses.A_BOLD)
main:mvaddstr(btn_top, plus_col, "▄█▄")
main:mvaddstr(btn_top + 1, plus_col, " ▀ ")
main:attroff(curses.A_BOLD)
main:attroff(curses.color_pair(1))

main:attron(curses.color_pair(2))
main:attron(curses.A_BOLD)
main:mvaddstr(btn_top, minus_col, "▄▄▄")
main:attroff(curses.A_BOLD)
main:attroff(curses.color_pair(2))


stdscr:refresh()
main:refresh()
main:getch()

curses.endwin()