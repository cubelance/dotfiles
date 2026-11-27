
-- Hyprland Settings


package.path = package.path .. ";" .. os.getenv("HOME") .. "/.config/hypr/conf.d/?.lua"

require("monitors")
require("apps")
require("env")
require("appearance")
require("misc")
require("input")
require("binds")
require("rules")
