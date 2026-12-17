{ username, inputs, config, pkgs, lib, ... }:

with inputs;
with lib;
with config.stylix.fonts; let
   colors = config.lib.stylix.colors.withHashtag;
in {

  # Setting style of waybar and importing settings
  programs.waybar = with lib;{
	enable = true;
	package = pkgs.waybar;
	style = concatStrings [ ''
	* {
    /* `otf-font-awesome` is required to be installed for icons */
    font-family: "FiraCode Nerd Font", "Font Awesome", Roboto, Helvetica, Arial, sans-serif;
    font-size: 16px;
}

window#waybar {
    background-color: transparent;
    color: #ffffff;
    transition-property: background-color;
    transition-duration: 0.5s;
}

window#waybar.hidden {
    opacity: 0.5;
}

/*
window#waybar.empty {
    background-color: transparent;
}
window#waybar.solo {
    background-color: #FFFFFF;
}
*/

window#waybar.termite {
    background-color: rgba(0, 0, 0, 0);
}

window#waybar.chromium {
    background-color: #000000;
    border: none;
}

button {
    /* Use box-shadow instead of border so the text isn't offset */
    box-shadow: inset 0 -3px transparent;
    /* Avoid rounded borders under each button name */
    border: none;
    border-radius: 0;
}

/* https://github.com/Alexays/Waybar/wiki/FAQ#the-workspace-buttons-have-a-strange-hover-effect */
button:hover {
    background: inherit;
}

#workspaces button {
    border-radius: 0px;
    box-shadow:
        2px 0 4px rgba(100, 100, 100, 0.3),
        -2px 0 4px rgba(100, 100, 100, 0.3);
    border-bottom: 2px solid #${config.stylix.base16Scheme.base0D};
    padding-right: 8px;
    padding-left: 8px;
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#workspaces button:last-child {
    box-shadow: none;
}

#workspaces button:last-child {
    box-shadow: -2px 0 4px rgba(100, 100, 100, 0.3);
    border-right: 2px solid #${config.stylix.base16Scheme.base0D};
    border-bottom-right-radius: 23px;
}

#workspaces button:hover {
    background: #${config.stylix.base16Scheme.base01};
}

#workspaces button.urgent {
    background-color: #eb4d4b;
}

#mode {
    background-color: #64727D;
    border-bottom: 5px solid #ffffff;
}

#clock {
    border-radius: 23px;
    border: 2px solid #${config.stylix.base16Scheme.base0D};
    margin-top: 5px;
    margin-bottom: 5px;
    padding-right: 14px;
    padding-left: 14px;
}
#custom-audio-brightness {
    border-radius: 23px;
    border: 2px solid #${config.stylix.base16Scheme.base0D};
    margin-top: 5px;
    margin-bottom: 5px;
    padding-right: 14px;
    padding-left: 14px;
}
#battery {
    border-radius: 0px 23px 23px 0px;
    box-shadow: -2px 0 4px rgba(100, 100, 100, 0.3);
    border-top: 2px solid #${config.stylix.base16Scheme.base0D};
    border-right: 2px solid #${config.stylix.base16Scheme.base0D};
    border-bottom: 2px solid #${config.stylix.base16Scheme.base0D};
    margin-top: 5px;
    margin-bottom: 5px;
    padding-right: 17px;
    padding-left: 12px;
}
#cpu {
    border-radius: 23px 0px 0px 23px;
    border-left: 2px solid #${config.stylix.base16Scheme.base0D};
    border-right: 0px solid #${config.stylix.base16Scheme.base0D};
    border-bottom: 2px solid #${config.stylix.base16Scheme.base0D};
    border-top: 2px solid #${config.stylix.base16Scheme.base0D};
    margin-top: 5px;
    margin-bottom: 5px;
    padding-right: 20px;
    padding-left: 15px;
    box-shadow: 
        2px 0 4px rgba(100, 100, 100, 0.3);
}
#custom-power_button {
    border-radius: 23px;
    border: 2px solid #${config.stylix.base16Scheme.base0D};
    margin-top: 5px;
    margin-bottom: 5px;
    padding-right: 16px;
    padding-left: 13px;
}
#memory {
    border-radius: 5px;
    margin-top: 5px;
    margin-bottom: 5px;
    padding-right: 5px;
    padding-left: 5px;
}
#disk,
#temperature {
    border-radius: 0px;
    box-shadow: 
        2px 0 4px rgba(100, 100, 100, 0.3),
        -2px 0 4px rgba(100, 100, 100, 0.3);
    border-top: 2px solid #${config.stylix.base16Scheme.base0D};
    border-bottom: 2px solid #${config.stylix.base16Scheme.base0D};
    margin-top: 5px;
    margin-bottom: 5px;
    padding-right: 12px;
    padding-left: 12px;
}
#backlight {
    box-shadow: -2px 0 4px rgba(100, 100, 100, 0.3);
    border-radius: 0px 23px 23px 0px;
    border-top: 2px solid #${config.stylix.base16Scheme.base0D};
    border-bottom: 2px solid #${config.stylix.base16Scheme.base0D};
    border-right: 2px solid #${config.stylix.base16Scheme.base0D};
    margin-top: 5px;
    margin-bottom: 5px;
    padding-right: 12px;
    padding-left: 9px;
}
#network {
    margin-top: 5px;
    margin-bottom: 5px;
    padding-right: 21px;
    padding-left: 13px;
    
    box-shadow: 
        2px 0 4px rgba(100, 100, 100, 0.3);
    border-radius: 23px 0px 0px 23px;
    border-left: 2px solid #${config.stylix.base16Scheme.base0D};
    border-right: 0px solid #${config.stylix.base16Scheme.base0D};
    border-bottom: 2px solid #${config.stylix.base16Scheme.base0D};
    border-top: 2px solid #${config.stylix.base16Scheme.base0D};
}    
#pulseaudio {
    border-radius: 23px 0px 0px 23px;
    border-top: 2px solid #${config.stylix.base16Scheme.base0D};
    border-bottom: 2px solid #${config.stylix.base16Scheme.base0D};
    border-left: 2px solid #${config.stylix.base16Scheme.base0D};
    box-shadow: 2px 0 4px rgba(100, 100, 100, 0.3);
    margin-top: 5px;
    margin-bottom: 5px;
    padding-right: 15px;
    padding-left: 15px;
}
#wireplumber,
#custom-media,
#tray {
    margin-top: 5px;
    margin-bottom: 5px;
    padding-right: 15px;
    padding-left: 15px;

    border-radius: 0px 23px 23px 0px;
    box-shadow: -2px 0 4px rgba(100, 100, 100, 0.3);
    border-top: 2px solid #${config.stylix.base16Scheme.base0D};
    border-right: 2px solid #${config.stylix.base16Scheme.base0D};
    border-left: 0px solid #${config.stylix.base16Scheme.base0D};
    border-bottom: 2px solid #${config.stylix.base16Scheme.base0D};
}
#mode,
#idle_inhibitor,
#scratchpad,
#mpd {
    padding: 0 15px;
    color: #ffffff;
}

#window {
    color: #${config.stylix.base16Scheme.base05};
}

#workspaces {
    margin: 0 6px;
}

/* If workspaces is the leftmost module, omit left margin */
.modules-left > widget:first-child > #workspaces {
    margin-left: 0;
}

/* If workspaces is the rightmost module, omit right margin */
.modules-right > widget:last-child > #workspaces {
    margin-right: 0;
}

#clock {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#custom-audio-brightness {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#battery {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#battery.charging, #battery.plugged {
    color: #${config.stylix.base16Scheme.base05};
    background-color: #${config.stylix.base16Scheme.base00};
}

@keyframes blink {
    to {
        background-color: #ffffff;
        color: #000000;
    }
}

#battery.critical:not(.charging) {
    background-color: #${config.stylix.base16Scheme.base0A};
    color: #${config.stylix.base16Scheme.base05};
    animation-name: blink;
    animation-duration: 0.5s;
    animation-timing-function: linear;
    animation-iteration-count: infinite;
    animation-direction: alternate;
}

label:focus {
    background-color: #000000;
}

#cpu {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#custom-power_button {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#memory {
    background-color: #${config.stylix.base16Scheme.base00};
}

#disk {
    background-color: #282a36;
}

#backlight {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#network {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#network.disconnected {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#pulseaudio {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#pulseaudio.muted {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#wireplumber {
    background-color: #282a36;
    color: #ffffff;
}

#wireplumber.muted {
    background-color: #282a36;
}

#custom-media {
    background-color: #66cc99;
    color: #2a5c45;
    min-width: 150px;
}

#custom-media.custom-spotify {
    background-color: #66cc99;
}

#custom-media.custom-vlc {
    background-color: #ffa000;
}

#temperature {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#temperature.critical {
    background-color: #${config.stylix.base16Scheme.base08};
    color: #${config.stylix.base16Scheme.base05};
}

#tray {
    background-color: #${config.stylix.base16Scheme.base00};
    color: #${config.stylix.base16Scheme.base05};
}

#tray > .passive {
    -gtk-icon-effect: dim;
}

#tray > .needs-attention {
    -gtk-icon-effect: highlight;
    background-color: #eb4d4b;
}

#idle_inhibitor {
    background-color: #2d3436;
}

#idle_inhibitor.activated {
    background-color: #ecf0f1;
    color: #2d3436;
}

#mpd {
    background-color: #66cc99;
    color: #2a5c45;
}

#mpd.disconnected {
    background-color: #f53c3c;
}

#mpd.stopped {
    background-color: #90b1b1;
}

#mpd.paused {
    background-color: #51a37a;
}

#language {
    background: #00b093;
    color: #740864;
    padding: 0 5px;
    margin: 0 5px;
    min-width: 16px;
}

#keyboard-state {
    background: #97e1ad;
    color: #000000;
    padding: 0 0px;
    margin: 0 5px;
    min-width: 16px;
}

#keyboard-state > label {
    padding: 0 5px;
}

#keyboard-state > label.locked {
    background: rgba(0, 0, 0, 0.2);
}

#scratchpad {
    background: rgba(0, 0, 0, 0.2);
}

#scratchpad.empty {
	background-color: transparent;
}

	'' ];
	settings = [ ./waybar-settings.nix ];
  };

}
