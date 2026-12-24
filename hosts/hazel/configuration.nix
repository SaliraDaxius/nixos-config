{ pkgs, ... }: {
  networking.hostName = "hazel"; # Define your hostname.

  environment.systemPackages = [
    pkgs.brightnessctl
  ];
}
