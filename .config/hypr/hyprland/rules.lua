hl.window_rule({ float = true, match = { class = "^(jetbrains-studio)(.*)$" } })
hl.window_rule({ center = true, match = { class = "^(jetbrains-studio)(.*)$" } })

local file_dialog_titles = {
	"^([Oo]pen( File| Folder| Directory| Project)?)(.*)$",
	"^([Ss]elect( a)? (File|Folder|Directory|Location))(.*)$",
	"^([Cc]hoose (File|Folder|Directory|Location))(.*)$",
	"^([Pp]ick (File|Folder|Directory|Location))(.*)$",
	"^([Ss]ave( As| File)?)(.*)$",
	"^([Ii]mport)(.*)$",
	"^([Ee]xport)(.*)$",
	"^(Library)(.*)$",
	"^(File Upload)(.*)$",
}

for _, title in ipairs(file_dialog_titles) do
	hl.window_rule({ center = true, match = { title = title } })
	hl.window_rule({ float = true, match = { title = title } })
end

local file_dialog_classes = {
	"^(hyprland-share-picker)(.*)$",
	"^(xdg-desktop-portal-gtk)(.*)$",
	"^(xdg-desktop-portal-kde)(.*)$",
	"^(org\\.kde\\.kdialog)(.*)$",
	"^(zenity)(.*)$",
	"^(yad)(.*)$",
}

for _, class in ipairs(file_dialog_classes) do
	hl.window_rule({ center = true, match = { class = class } })
	hl.window_rule({ float = true, match = { class = class } })
end

-- Picture-in-Picture
hl.window_rule({ float = true, match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" } })
hl.window_rule({ keep_aspect_ratio = true, match = { title = "^(Picture(-| )in(-| )[Pp]icture)$" } })
hl.window_rule({
	move = { "window_w * 0.73", "window_w * 0.72" },
	match = { title = "^(Picture(-| )in(-| )[Pp]icture)$" },
})
hl.window_rule({
	size = { "monitor_w * 0.25", "monitor_h * 0.25" },
	match = { title = "^(Picture(-| )in(-| )[Pp]icture)$" },
})
hl.window_rule({ float = true, match = { title = "^(Picture(-| )in(-| )[Pp]icture)$" } })
hl.window_rule({ pin = true, match = { title = "^(Picture(-| )in(-| )[Pp]icture)$" } })

-- Tearing
hl.window_rule({ immediate = true, match = { class = ".*\\.exe" } })
hl.window_rule({ immediate = true, match = { class = "(steam_app)" } })

hl.workspace_rule({ workspace = "special:special", gaps_out = 30 })

-- ######## Layer rules ########
hl.layer_rule({ match = { namespace = ".*" }, xray = true })
hl.layer_rule({ match = { namespace = "walker" }, no_anim = true })
hl.layer_rule({ match = { namespace = "selection" }, no_anim = true })
hl.layer_rule({ match = { namespace = "overview" }, no_anim = true })
hl.layer_rule({ match = { namespace = "anyrun" }, no_anim = true })
hl.layer_rule({ match = { namespace = "indicator.*" }, no_anim = true })
hl.layer_rule({ match = { namespace = "osk" }, no_anim = true })
hl.layer_rule({ match = { namespace = "hyprpicker" }, no_anim = true })
hl.layer_rule({ match = { namespace = "noanim" }, no_anim = true })
hl.layer_rule({ match = { namespace = "gtk-layer-shell" }, blur = true })
hl.layer_rule({ match = { namespace = "gtk-layer-shell" }, ignore_alpha = 0 })
hl.layer_rule({ match = { namespace = "launcher" }, blur = true })
hl.layer_rule({ match = { namespace = "launcher" }, ignore_alpha = 0.5 })
hl.layer_rule({ match = { namespace = "rofi" }, blur = true })
hl.layer_rule({ match = { namespace = "rofi" }, xray = false })
hl.layer_rule({ match = { namespace = "rofi" }, ignore_alpha = 0.5 })
hl.layer_rule({ match = { namespace = "notifications" }, blur = true })
hl.layer_rule({ match = { namespace = "notifications" }, ignore_alpha = 0.69 })
hl.layer_rule({ match = { namespace = "logout_dialog" }, blur = true })
hl.layer_rule({ match = { namespace = "sideleft.*" }, animation = "slide left" })
hl.layer_rule({ match = { namespace = "sideright.*" }, animation = "slide right" })
hl.layer_rule({ match = { namespace = "session[0-9]*" }, blur = true })
hl.layer_rule({ match = { namespace = "bar[0-9]*" }, blur = true })
hl.layer_rule({ match = { namespace = "bar[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ match = { namespace = "barcorner.*" }, blur = true })
hl.layer_rule({ match = { namespace = "barcorner.*" }, ignore_alpha = 0.6 })
hl.layer_rule({ match = { namespace = "dock[0-9]*" }, blur = true })
hl.layer_rule({ match = { namespace = "dock[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ match = { namespace = "overview[0-9]*" }, blur = true })
hl.layer_rule({ match = { namespace = "overview[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ match = { namespace = "cheatsheet[0-9]*" }, blur = true })
hl.layer_rule({ match = { namespace = "cheatsheet[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ match = { namespace = "sideright[0-9]*" }, blur = true })
hl.layer_rule({ match = { namespace = "sideright[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ match = { namespace = "sideleft[0-9]*" }, blur = true })
hl.layer_rule({ match = { namespace = "sideleft[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ match = { namespace = "osk[0-9]*" }, blur = true })
hl.layer_rule({ match = { namespace = "osk[0-9]*" }, ignore_alpha = 0.6 })
hl.layer_rule({ match = { namespace = "gtk4-layer-shell" }, no_anim = true })
