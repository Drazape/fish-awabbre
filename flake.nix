{
	description = "Fish context-aware abbr generator";

	inputs = {
		flake-parts = {
			type = "github";
			owner = "hercules-ci";
			repo = "flake-parts";
			inputs.nixpkgs-lib.follows = "nixpkgs";
		};
		treefmt-nix = {
			type = "github";
			owner = "numtide";
			repo = "treefmt-nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		nixpkgs = {
			type = "github";
			owner = "NixOS";
			repo = "nixpkgs";
			ref = "nixos-unstable";
		};
		fish-decorate = {
			type = "github";
			owner = "Drazape";
			repo = "fish-decorate";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};
	};

	outputs = inputs @ {flake-parts, ...}:
		flake-parts.lib.mkFlake {inherit inputs;} {
			systems = ["x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin"];
			imports = [
				inputs.treefmt-nix.flakeModule
				flake-parts.flakeModules.easyOverlay
			];
			perSystem = {
				config,
				self',
				inputs',
				pkgs,
				lib,
				system,
				...
			}: {
				treefmt.config = {
					projectRootFile = "flake.nix";
					programs =
						lib.attrsets.genAttrs
						[
							# Nix
							"alejandra" # formatting
							"statix" # lint
							"deadnix" # deadcode
							"flake-edit" # autofollow
							# Fish
							"fish_indent"
						]
						(_formatter: {enable = true;});
				};
				overlayAttrs.fish-awabbre = config.packages.default;
				packages = let
					pkgName = "fish-awabbre";
				in {
					${pkgName} = self'.packages.default;
					default =
						pkgs.stdenvNoCC.mkDerivation {
							name = pkgName;
							inherit system;
							src = ./.;
							installPhase = ''${lib.meta.getExe pkgs.fish} --no-config --private -- ${./install.fish} ${./.}'';
							fixupPhase = ''
                loader=$out/share/fish/vendor_functions.d/_awabbre_internal_dependencies_load-plugins.fish
                substituteInPlace $loader --replace-fail \
                	PATHS-TO-DEPENDENCY-FUNCTIONS '${inputs'.fish-decorate.packages.default}/share/fish/vendor_functions.d'
                substituteInPlace $loader --replace-fail \
                	'/dev/null # shell-startup directories' ${inputs'.fish-decorate.packages.default}/share/fish/vendor_conf.d
              '';

							meta =
								lib.fixedPoints.fix (self: {
										description = "Fish: context-aware abbreviation plugin";
										longDescription = ''
                      Fish plugin for context-aware argument abbreviations.

                      The following user facing functions are included:
                      - `awabbre`: generate such abbreviations.
                      - `awabbre-pkgs`: use a loader to activate installed awabbre packages.
                    '';
										branch = "main";
										homepage = "https://github.com/Drazape/fish-awabbre";
										changelog = self.homepage + "/releases";
										license = lib.licenses.mit;
										sourceProvenance = [lib.sourceTypes.fromSource];
										platforms = lib.platforms.linux;
									});
						};
				};
				devShells.default = pkgs.mkShellNoCC {FISH_NIXPKG = self'.packages.default;}; # use with fish-nixenv
			};
		};
}
