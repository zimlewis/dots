{
	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
		import-tree.url = "github:denful/import-tree";
		flake-parts.url = "github:hercules-ci/flake-parts";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		stylix = {
			url = "github:danth/stylix";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		zalo = {
			url = "github:VN-Linux-Family/zalo-for-linux";
		};
		sonora.url = "github:sonorahq/sonora/nightly";
	};

	outputs = inputs: inputs.flake-parts.lib.mkFlake {
		inputs = inputs;
	} (
		inputs.import-tree ./modules
	);
}
