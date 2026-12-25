{ pkgs, ... }: {
  networking.hostName = "hazel"; # Define your hostname.

  environment.systemPackages = [
    pkgs.brightnessctl
  ];

  nixpkgs.config.allowUnfreePackages = [
    "nvidia-x11"
    "nvidia-settings"
  ];
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  services.xserver.videoDrivers = [ "nvidia" "modesetting" "fbdev" ];
  hardware.nvidia.open = true;

  environment.systemPackages = with pkgs; [
    brightnessctl
  ];
}
