{ nixpkgs, ... }: {
  nixpkgs.config.allowUnfreePackages = [
    "steam"
    "steam-unwrapped"
  ];

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  programs = {
    steam = {
      enable = true;
    };
  };
}
