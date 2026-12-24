{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    mako # notification daemon
    waybar # taskbar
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
} 
