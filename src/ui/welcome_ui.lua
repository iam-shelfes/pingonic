local center = require("src/tools/center_tool")
local socket = require("socket")
os.execute("clear")


-- FUNCTION SCREEN
local function main()
    center("")
    center("")
    center([[ /$$$$$$$  /$$                                         /$$          ]])
    center([[| $$__  $$|__/                                        |__/          ]])
    center([[| $$  \ $$ /$$ /$$$$$$$   /$$$$$$   /$$$$$$  /$$$$$$$  /$$  /$$$$$$$]])
    center([[| $$$$$$$/| $$| $$__  $$ /$$__  $$ /$$__  $$| $$__  $$| $$ /$$_____/]])
    center([[| $$____/ | $$| $$  \ $$| $$  \ $$| $$  \ $$| $$  \ $$| $$| $$      ]])
    center([[| $$      | $$| $$  | $$| $$  | $$| $$  | $$| $$  | $$| $$| $$      ]])
    center([[| $$      | $$| $$  | $$|  $$$$$$$|  $$$$$$/| $$  | $$| $$|  $$$$$$$]])
    center([[|__/      |__/|__/  |__/ \____  $$ \______/ |__/  |__/|__/ \_______/]])
    center([[                         /$$  \ $$                                  ]])
    center([[                        |  $$$$$$/                                  ]])
    center([[                         \______/                                   ]])
    center("")
    center("")
end

-- EXECUTE
main()
socket.sleep(4)

dofile("src/ui/main_ui.lua")
