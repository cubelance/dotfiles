

 -------------------------------
 ---- ENVIRONMENT VARIABLES ----
 -------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/En    vironment-variables/


hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
-- Feed the application catalog system to Qt applications
hl.env("XDG_MENU_PREFIX", "arch-")
-- Force Dolphin to read theme catalogs from qt6ct / kvantum
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("HYPRCURSOR_THEME", "catppuccin-mocha-peach-cursors")
hl.env("XCURSOR_THEME","catppuccin-mocha-peach-cursors")
