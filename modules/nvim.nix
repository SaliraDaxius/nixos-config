{ pkgs, ... }: {
  users.users.salira.packages = with pkgs; [
    neovim
  ];
}
