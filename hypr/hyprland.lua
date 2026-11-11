
-- Hyprland Settings


package.path = package.path .. ";" .. os.getenv("HOME") .. "/.config/hypr/conf.d/?.lua"
require("env")
require("monitors")
require("appearance")
require("binds")
require("input")
require("misc")
require("apps")
