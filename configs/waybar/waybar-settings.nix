{
    layer = "top"; # Waybar at top layer
    position = "top"; # Waybar position (top|bottom|left|right)
    height = 48; # Waybar height (to be removed for auto height)
    spacing = 0; # Gaps between modules (4px)
    modules-left = ["hyprland/workspaces" "custom/space" "hyprland/window" "custom/space" "wlr/taskbar" "custom/space"];
    modules-center = [];
    modules-right = [
	"custom/audio-brightness"
        "custom/space"
        #"pulseaudio"
        #"backlight"
        #"custom/space"
	"clock"
	"custom/space"
	"cpu"
	"temperature"
	"battery"
	"custom/space"
	"network"
	"tray"
	"custom/space"
	"custom/power_button"
	"custom/space"
	];
   
    "custom/audio-brightness" = {
          format = "󰕾 󰃠";
          tooltip = false;
          on-click = "audio-brightness-applet --vertical-anchor top --anchor right --margin-top 0 --margin-side 500 --animation slide --slide-direction top --animation-duration 25";
    };

    #"group/laptop" = {
#	orientation = "horizontal";
#	modules = ["pulseaudio" "backlight"];
 #   };
    "custom/power_button" = {
	orientation = "horizontal";
	format = "⏻";
	on-click = "wlogout";
    };
    "custom/space" = {
	orientation = "horizontal";
	format = " ";
    };
   # "group/hardware" = {
#	orientation = "horizontal";
#	modules = ["cpu" "temperature" "battery"];
 #   };	
    "tray" = {
        # icon-size = 21;
        spacing = 10;
    };
    "clock" = {
        # timezone = "America/New_York";
	interval = 1;
	format = "{:%T}";
        tooltip-format = "{:%a %d %B / %T}";
        format-alt = "{:%a %d %B}";
    };
    "cpu" = {
        format = "{usage}% ";
        tooltip = true;
    };
    "memory" = {
        format = "{}% ";
    };
    "temperature" = {
        thermal-zone = 0;
        # hwmon-path = "/sys/class/hwmon/hwmon2/temp1_input";
        critical-threshold = 80;
        # format-critical = "{temperatureC}°C {icon}";
        format = "{temperatureC}°C {icon}";
        format-icons = [
	#""
	""
	#""
	];
    };
    # "backlight" = {
    #     device = "acpi_video1";
    #     format = "{percent}% {icon}";
    #     format-icons = ["☼" "☼" "𖤓" "𖤓" "☀︎" "☀︎" "🔆" "☀️" "🌞"];
    # };
    "battery" = {
        states = {
            # good = 95;
            warning = 30;
            critical = 15;
        };
        format = "{capacity}% {icon}";
        format-charging = "{capacity}%  ";
        format-plugged = "{capacity}% ";
        # format-good = ""; # An empty format will hide the module
        # format-full = "";
        format-icons = ["" "" "" "" ""];
    };
    "network" = {
        # interface = "wlp2*"; # (Optional) To force the use of this interface
        format-wifi = "{essid} ";
        format-ethernet = "{ipaddr}/{cidr} ";
        format-linked = "{ifname} (No IP) ";
        format-disconnected = "Disconnected ⚠";
    };
	#    "pulseaudio" = {
	#        # scroll-step = 1; # %, can be a float
	# format = "{volume}% {icon}";
	#        format-bluetooth = "{volume}% {icon} {format_source}";
	#        format-bluetooth-muted = " {icon} {format_source}";
	#        format-icons = {
	#            default = ["" "" ""];
	#        };
	#        on-click = "bash -c 'pgrep pavucontrol-qt >/dev/null && pkill pavucontrol-qt || pavucontrol-qt &'";
	#    };
#    "custom/media" = {
#        format = "{icon} {}";
#        return-type = "json";
#        max-length = 40;
#        format-icons = {
#            spotify = "";
#            default = "🎜";
#        };
#        escape = true;
#        exec = "$HOME/.config/waybar/mediaplayer.py 2> /dev/null"; # Script in resources folder
#        # exec = "$HOME/.config/waybar/mediaplayer.py --player spotify 2> /dev/null"; # Filter player based on name
#    };
}
