{ ... }: {
  networking.hostName = "theseus"; # Define your hostname.

  nixpkgs.config.allowUnfreePackages = [
    "nvidia-x11"
    "nvidia-settings"
  ];
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  hardware.nvidia.open = true;
  services.xserver.videoDrivers = [ "nvidia" "modesetting" "fbdev" ];
}
