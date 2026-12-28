{
  config,
  pkgs,
  ...
}: let
in {
  imports = [
    ./niri
    ./screenlock
    ./theming
    ./fonts.nix
    ./greeter.nix
    ./sound.nix
    ./disks.nix
    ../src/quickshell
  ];

  # If an error occurs in any of the scripts here, the nixos-activation service will break
  system.userActivationScripts = {};

  environment = {
    variables = {
      NIXOS_OZONE_WL = "1";
      SDL_VIDEODRIVER = "wayland";
      QT_QPA_PLATFORM = "wayland;xcb";
      GSETTINGS_SCHEMA_DIR = "${pkgs.gnome.nixos-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas/";
    };
    sessionVariables = {
      QT_QPA_PLATFORMTHEME = "qtengine";
      XDG_SESSION_TYPE = "wayland";
    };
  };

  # Power management
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  security.polkit.enable = true;
  # Autostarts gnome polkit
  # Needed for apps that require sudo permissions (i.e. gnome-disks)
  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "polkit-gnome-authentication-agent-1";
    wantedBy = ["graphical-session.target"];
    wants = ["graphical-session.target"];
    after = ["graphical-session.target"];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };

  users.users.${config.leaf-shell.user}.packages = with pkgs; [
    xdg-utils # needed for discord/vesktop to open web links in default browser
    usbutils
    coreutils
    acpi # Battery
    lm_sensors #
    brightnessctl
    bluez
    wirelesstools
    pipewire
    pulseaudio
    alsa-utils
    pamixer
    pavucontrol
    wl-clipboard
    glib
    gnome.nixos-gsettings-overrides # For gsettings theming
    jaq
    gojq
    socat
    ripgrep
    jq
    bc
    wlsunset
    unzip
    gvfs # for network file browsing
    dig
    libnotify
    p7zip
    #satty
    grim
    ddcutil
    ddcui
    cage # wayland compositor for greeter
    dconf-editor
  ];
}
