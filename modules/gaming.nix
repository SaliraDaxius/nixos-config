{ nixpkgs, ... }: {
  nixpkgs.config.allowUnfree = true;

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  programs = {
    steam = {
      enable = true;
    };
  };
}
