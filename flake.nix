{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";

      # Keep home-manager's nixpkgs aligned with ours so it doesn't duplicate everything
      inputs.nixpkgs.follows = "nixpkgs"; 
    };
    plover-flake.url = "github:openstenoproject/plover-flake";
  };

  outputs = { self, nixpkgs,  ... }@inputs: {

    nixosConfigurations.theseus = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [ 
        ./common-configuration.nix
	./hosts/theseus/hardware-configuration.nix
	./hosts/theseus/configuration.nix
	./hosts/theseus/sunshine.nix
        ./modules/plover.nix
        ./modules/nvim.nix
	./modules/niri.nix
        ./modules/home-manager.nix
	inputs.home-manager.nixosModules.home-manager
	./modules/gaming.nix
	./modules/bluetooth.nix
	./modules/noctalia.nix
      ];
    }; 

    nixosConfigurations.hazel = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./common-configuration.nix
	./hosts/hazel/hardware-configuration.nix
	./hosts/hazel/configuration.nix
	./hosts/hazel/moonlight.nix
	./modules/plover.nix
	./modules/nvim.nix
	./modules/niri.nix
	./modules/home-manager.nix
	inputs.home-manager.nixosModules.home-manager
	./modules/gaming.nix
	./modules/bluetooth.nix
	./modules/noctalia.nix
	./modules/slskd.nix
      ];
    };
    
  };
}
