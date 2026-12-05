{
  pkgs,
  inputs,
  lib,
  config,
  ...
}: {
  programs.niri.enable = true;
  #programs.niri.package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.default;
  systemd.user.services.niri = {
    serviceConfig = {
      # lib.mkForce appears to be needed
      ExecStart = lib.mkForce [
        "" # Unset the previous command since ExecStart commands will stack via systemd drop-in
        # --session is needed since niri sets env vars within it's own systemd service scope.  Other services that
        # are started separately may depend on one of these variables being set, so this flag will import the variables
        # into the global systemd environment.
        "${config.programs.niri.package}/bin/niri --session --config ${./config}/config.kdl"
      ];
    };
    # Systemd unit override by added to nix artifiact like /nix/store/...-user-units/niri.service.d/overrides.conf
    #environment = {
    #  #NIRI_CONFIG = ./config/config.kdl; // Someting doesn't seem to work for this approach
    #};
  };

  # systemctl status --user xdg-desktop-portal-gnome
  /*
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      kdePackages.xdg-desktop-portal-kde
    ];
    config = {
      common.default = [ "kde" ];
    };
  };
  */

  environment = {
    systemPackages = with pkgs; [
      xwayland-satellite # For xwayland support in niri
    ];
  };

  /*
  hjem.users.eXia = {
    enable = true;
    files = {
      ".config/niri" = {
        #source = ./config;
        source = "/home/eXia/NixOS/modules/system/desktop-environments/leaf/niri/config/"; # For development
        clobber = true;
      };
    };
  };
  */
}
