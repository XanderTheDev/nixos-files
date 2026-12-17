{ system, inputs, config, lib, pkgs, username, ... }:
let
  version = lib.trivial.release;
  codename = lib.trivial.codeName;
  capitalize = s:
    (lib.strings.toUpper (lib.strings.substring 0 1 s))
    + (lib.strings.substring 1 (builtins.stringLength s - 1) s);
  brotherPkgs = import inputs.brother-mfc6490cw-src {
    system = system;
    config.allowUnfree = true;
  };
in {
  networking.networkmanager.enable = true;

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    libusb1
    stdenv.cc.cc.lib
  ];

  zramSwap = {
    enable = true;
    memoryPercent = 100;
  };

  nix.settings = {
    accept-flake-config = true;
    substituters = [
      "https://cache.nixos.org"
      "https://nix-community.cachix.org"
      "https://cache.lantian.pub/lantian"
    ];
    trusted-public-keys = [
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
    trusted-users = [
      "${username}"
      "root"
    ];
    keep-outputs = false;
    keep-derivations = false;
    eval-cache = true;
  };

  ### open port for i2pd
  networking.firewall.allowedUDPPorts = [ 23166 ];
  networking.firewall.allowedTCPPorts = [ 23166 ];

  services.i2pd = {
          enable = true;
          enableIPv6 = false;
          bandwidth = 25000; 
          share = 80;   
          address = "127.0.0.1";  # bind address for local services

          port = 23166;

          outTunnels = {
              postman-pop3 = {
                enable = true;
                address = "127.0.0.1";
                port = 7660;
                destination = "pop.postman.i2p";
              };

              postman-smtp = {
                enable = true;
                address = "127.0.0.1";
                port = 7659;
                destination = "smtp.postman.i2p";
              };
          };

          proto = {
            http = {
              enable = true;
              address = "127.0.0.1";
              port = 7070;
            };
            httpProxy = {
              enable = true;
              address = "127.0.0.1";
              port = 4444;
            };
            socksProxy = {
              enable = true;
              address = "127.0.0.1";
              port = 4447;
            };
            sam = {
              enable = true;
              address = "127.0.0.1";
              port = 7656;
            };
            i2cp = {
              enable = true;
              address = "127.0.0.1";
              port = 7654;
            };
          };
  };

  networking.firewall.enable = true;
  networking.firewall.checkReversePath = false;

  time.timeZone = "Europe/Amsterdam";

  environment.etc."os-release".text = lib.mkForce ''
    NAME="XDOS"
    ID=nixos
    PRETTY_NAME="XDOS ${version}"
    VERSION="${version}"
    VERSION_ID="${version}"
  '';

  programs.ssh.startAgent = true;

  services.xserver = {
    enable = true;
    xkb = {
      layout = "us";
      variant = "intl";
      options = "";
    };
  };

  services.minidlna = {
    enable = true;
    openFirewall = true;
    settings = {
      friendly_name = "Xander DLNA";
      media_dir = [
        "V,/srv/media/Movies"
        "A,/srv/media/Music"
        "P,/srv/media/Pictures"
      ];
      inotify = "yes";
      notify_interval = 900;
      log_level = "info";
      wide_links = "yes";
    };
  };

  programs.hyprland.enable = true;
  security.pam.services.hyprlock = {};
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  environment.variables = {
    EDITOR = "vim";
    WAYLAND_DISPLAY = "wayland-0";
  };

  services.printing = {
    enable = true;
    drivers = [ brotherPkgs.brother-mfc6490cw ];
  };

  hardware.printers.ensurePrinters = [{
    name = "Brother_MFC-6490CW";
    location = "Home";
    deviceUri = "socket://192.168.178.33";
    model = "brmfc6490cw.ppd";
  }];

  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };

  services.udisks2.enable = true;
  services.pulseaudio.enable = false;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

    # Smaller quantum = less drift accumulates per buffer before AEC3 can
    # correct for it. 256 @ 48kHz is a safe, low-latency default; drop to
    # 128 only if your Pi/box can keep up without xruns.
    extraConfig.pipewire."99-lowlatency" = {
      "context.properties" = {
        "default.clock.rate" = 48000;
        "default.clock.quantum" = 256;
        "default.clock.min-quantum" = 256;
        "default.clock.max-quantum" = 256;
      };
    };

    extraConfig.pipewire."99-echo-cancel" = {
      "context.modules" = [
        {
          name = "libpipewire-module-echo-cancel";
          args = {
            "capture.props" = {
              "node.name" = "reSpeaker_AEC_Capture";
              "target.object" = "alsa_input.usb-Seeed_Studio_reSpeaker_XVF3800_4-Mic_Array_114993701262400685-00.analog-stereo";
              "audio.rate" = 48000;
              "audio.channels" = 1;
              "audio.position" = [ "MONO" ];
            };
            "playback.props" = {
              "node.name" = "USB_Speaker_AEC_Playback";
              "target.object" = "alsa_output.usb-Jieli_Technology_UACDemoV1.0_4150353131373114-00.analog-stereo";
              "audio.rate" = 48000;
            };
            "aec.args" = {
              "webrtc.gain_control" = true;
              "webrtc.extended_filter" = true;
              "webrtc.noise_suppression" = true;
              "webrtc.high_pass_filter" = true;
              "webrtc.delay_agnostic" = true;
              "webrtc.experimental_agc" = true;
            };
          };
        }
      ];
    };
  };

  services.blueman.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };
      Policy.AutoEnable = true;
    };
  };

  security.rtkit.enable = true;
  security.polkit.enable = true;
  services.libinput.enable = true;

  users.users.${username} = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [ "docker" "wheel" "networkmanager" "libvirtd" "wireshark" "dialout" ];
    packages = with pkgs; [];
  };

  programs.zsh.enable = true;
  services.upower.enable = true;
}
