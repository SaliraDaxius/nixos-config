{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    niri
    mako # notification daemon
    waybar # taskbar
    polkit # for authentication/security
    swaybg # wallpaper
    rofi # launcher
    tofi # the one you can make pretty
  ];
} 
