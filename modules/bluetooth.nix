{ pkgs, ... }: {
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  environment.systemPackages = with pkgs; [
    bluetui
  ];

  services.blueman.enable = true;
}
