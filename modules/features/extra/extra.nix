# Extra features that don't need to be cared for much
{ moduleWithSystem, inputs, ... }: {
	flake.modules.homeManager.extra = { pkgs, ... }: {
		gtk = {
			enable = true;
			iconTheme = {
				name = "Fluent";
				package = pkgs.fluent-icon-theme;
			};
		};
		programs.readline = {
			enable = true;
			includeSystemConfig = true;
			variables = {
				editing-mode = "vi";
			};
			bindings = {
				"\\C-h" = "backward-kill-word";
				"\\e[A" = "history-search-backward";
				"\\e[B" = "history-search-forward";
				# "\ee" = "edit-and-execute-command";
			};
		};
	};

	flake.modules.nixos.extra = moduleWithSystem({ pkgs, self', ... }: {
		programs = {
			zoxide.enable = true;
			bash = {
				shellAliases = {
					z = "zoxide";
					ls = "eza -lh --group-directories-first --icons=auto";
					lsa = "ls -la";
				};
			};
		};


		services = {
			gvfs.enable = true;
		};

		xdg.mime = {
			enable = true;
			defaultApplications = let
				image = "imv.desktop";

				video = "mpv.desktop";
			in {
				  # images
				"image/png"     = image;
				"image/jpeg"    = image;
				"image/gif"     = image;
				"image/webp"    = image;
				"image/bmp"     = image;
				"image/tiff"    = image;
				"image/svg+xml" = image;
				"image/avif"    = image;
				"image/heic"    = image;

				# video
				"video/mp4"        = video;
				"video/x-matroska" = video;
				"video/webm"       = video;
				"video/quicktime"  = video;
				"video/x-msvideo"  = video;
				"video/mpeg"       = video;
				"video/ogg"        = video;
				"video/x-flv"      = video;
			};
		};

		environment.systemPackages = [
			pkgs.nautilus
			pkgs.glib
			pkgs.tree
			pkgs.just
			pkgs.imv
			pkgs.mpv
			pkgs.lf
			pkgs.nnn
			pkgs.nh
			pkgs.zoxide
			pkgs.wiremix
			pkgs.htop
			pkgs.bat
			pkgs.fastfetch
			pkgs.eza
			pkgs.wl-clipboard
			pkgs.opencode
			(pkgs.qutebrowser.overridePythonAttrs (old: {
				dependencies = (old.dependencies or []) ++ [ pkgs.python3Packages.adblock ];
			}))
			pkgs.proton-vpn-cli
			pkgs.woomer
			pkgs.feishin
			(pkgs.gimp-with-plugins.override {
				plugins = [
					pkgs.gimpPlugins.gmic
				];
			})
			pkgs.playerctl
			pkgs.p7zip
			pkgs.unar
			pkgs.matcha
			pkgs.motrix

			self'.packages.zalo

			pkgs.fluent-icon-theme
			pkgs.gnome-disk-utility
			pkgs.baobab
		];


		environment.pathsToLink = [
			"/share/icons"
			"/share/pixmaps"
		];
	});


	perSystem = { config, self', inputs', pkgs, system, ... }: {
		# packages.zen-browser = inputs'.zen-browser.packages.default;
		# packages.limusic = inputs'.limusic.packages.default;
		packages.zalo = inputs'.zalo.packages.default;
	};
}
