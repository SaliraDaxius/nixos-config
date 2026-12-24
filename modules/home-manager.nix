{ pkgs, config, ... }: {
  home-manager = {
    backupFileExtension = "backup";

    users.salira = {
      home.stateVersion = "26.05";
      
    };
  };
}
