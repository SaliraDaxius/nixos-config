{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    plover-flake.url = "github:openstenoproject/plover-flake";
  };

  outputs = { self, nixpkgs,  ... }@inputs: {

    nixosConfigurations.theseus = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [ 
        ./common-configuration.nix
	./hosts/theseus/hardware-configuration.nix
        ./modules/plover.nix
        ./modules/nvim.nix
	./modules/niri.nix
      ];
    }; 

    nixosConfigurations.hazel = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./common-configuration.nix
	./hosts/hazel/hardware-configuration.nix
	./modules/plover.nix
	./modules/nvim.nix
	./modules/niri.nix
      ];
    };
    
  };
}
