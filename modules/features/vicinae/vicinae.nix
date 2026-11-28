{ ... }: {
	flake.modules.homeManager.vicinae = { pkgs, ... }: {
		xdg.configFile."vicinae".source = ./config;
	};

	flake.modules.nixos.vicinae = { pkgs, ... }: {
	    environment.systemPackages = [
			pkgs.vicinae
		];
	};
}
