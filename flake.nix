{
	description = "Lock command-line buffers";

	inputs = {
		flake-parts = {
			type = "github";
			owner = "hercules-ci";
			repo = "flake-parts";
		};
		nixpkgs = {
			type = "github";
			owner = "NixOS";
			repo = "nixpkgs";
			ref = "nixos-unstable";
		};
	};

	outputs = inputs @ {flake-parts, ...}:
		flake-parts.lib.mkFlake {inherit inputs;} {
			systems = ["x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin"];
			perSystem = {
				self',
				inputs',
				pkgs,
				lib,
				system,
				...
			}: {
				packages = let
					pkgName = "fish-lock-buffer";
				in {
					default = self'.packages.${pkgName};
					${pkgName} =
						pkgs.stdenvNoCC.mkDerivation {
							name = pkgName;
							inherit system;
							src = ./.;
							installPhase = ''${lib.meta.getExe pkgs.fish} --no-config --private -- ${./install.fish} ${./.}'';

							meta =
								lib.fixedPoints.fix (self: {
									description = "Fish: Lock command-line buffers";
									longDescription = ''
                                        Fish plugin that locks the command-line buffer and reinserts it after each command execution.

                                        The lock is broken when the initial command-line buffer is changed.
                                        By default it is bound to `ctrl-n`, but can be changed with `bind <keybind> _lock-buffer`.
                                    '';
									branch = "main";
									homepage = "https://github.com/Drazape/fish-lock-buffer";
									changelog = self.homepage + "/releases";
									license = lib.licenses.mit;
									sourceProvenance = [lib.sourceTypes.fromSource];
									platforms = lib.platforms.linux;
								});
						};
				};
			};
		};
}
