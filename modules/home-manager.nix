{ pkgs, config, ... }: {
  home-manager = {
    backupFileExtension = "backup";

    users.salira = {
      home.stateVersion = "26.05";
      xdg.configFile."niri/config.kdl".source = ../assets/configs/niri.kdl;
    };
  };
}
