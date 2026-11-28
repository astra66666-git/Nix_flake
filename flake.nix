{
description = "NixOs Astra";
inputs = {
	# Stable NixOs
	nixpkgs.url = "github:NixOs/nixpkgs/nixos-26.05";
	# Unstable packages
	nixpkgs-unstable.url = "github:NixOs/nixpkgs/nixos-unstable";
	# Home Manager follows stable
	home-manager = {
		url = "github:nix-community/home-manager/release-26.05";
		inputs.nixpkgs.follows = "nixpkgs";
		};
	# Noctalia Shell
	noctalia.url = "github:noctalia-dev/noctalia";
	};
outputs = inputs@{ self, nixpkgs, nixpkgs-unstable, home-manager, ... }:
let
	system = "x86_64-linux";
	unstablePkgs = import nixpkgs-unstable {
		inherit system;
		config.allowUnfree = true;
		};
in
	{
	nixosConfigurations.nixos-astra = nixpkgs.lib.nixosSystem {
		inherit system;
		specialArgs = {
			inherit inputs unstablePkgs;
		};
	modules = [
		./configuration.nix
		home-manager.nixosModules.home-manager
		{
		home-manager = {
			useGlobalPkgs = true;
			useUserPackages = true;
			extraSpecialArgs = {
				inherit inputs unstablePkgs;
				};
			users.astra = import ./home.nix;
			backupFileExtension = "backup";
		};
	}
	];
	};
	};
}
