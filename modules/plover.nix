{ pkgs, inputs, ... }: {
  users.users.salira.packages = [
    (inputs.plover-flake.packages.${pkgs.system}.plover.withPlugins (ps: with ps; [
      plover-lapwing-aio 
    ]))
    # inputs.plover-flake.packages.x86_64-linux.plover-full
  ];

  users.users.salira.extraGroups = [ "dialout" "input" ];
  services.udev.extraRules = ''
    # hid_listen
    SUBSYSTEM=="hidraw", KERNELS=="*:9000:0001.*", MODE="0666"
    KERNEL=="uinput", GROUP="input", MODE="0666", OPTIONS+="static_node=uinput"
  '';
}
