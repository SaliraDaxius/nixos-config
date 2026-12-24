{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    mako # notification daemon
    polkit # for authentication/security
    swaybg # wallpaper
    rofi # launcher
    tofi # the one you can make pretty
  ];

  # gimme desktop
  programs.niri.enable = true;

  # Login manager
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  home-manager.users.salira = {
    xdg.configFile = {
      "niri/config.kdl".source = ../assets/configs/niri.kdl;

      # Waybar styling from
      # https://gist.github.com/nalakawula/c888bf832277d008cee11cacbe92d0db
      "waybar/config.jsonc".source = ../assets/configs/waybar.jsonc;
      "waybar/style.css".source = ../assets/configs/waybar.css;
    };

    programs = {
      waybar = {
        enable = true;
      };
    };
  };
} 
