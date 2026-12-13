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
			ref = "nixpkgs-unstable";
		};
		fish-helpText = {
			type = "github";
			owner = "Drazape";
			repo = "fish-helpText";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};
		fish-format = {
			type = "github";
			owner = "Drazape";
			repo = "fish-format";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};
	};

	outputs = inputs @ {flake-parts, ...}:
		flake-parts.lib.mkFlake {inherit inputs;} {
			systems = ["x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin"];
			imports = [inputs.treefmt-nix.flakeModule];
			perSystem = {
				self',
				inputs',
				pkgs,
				lib,
				system,
				...
			}: {
				treefmt.config = {
					projectRootFile = "flake.nix";
					programs = {
						# nix
						alejandra.enable = true; # formatting
						statix.enable = true; # lint
						deadnix.enable = true; # deadcode
						flake-edit.enable = true; # autofollow
						# fish
						fish_indent.enable = true;
					};
				};
				packages = let
					pkgName = "fish-awabbre";
				in {
					default = self'.packages.${pkgName};
					${pkgName} =
						pkgs.stdenvNoCC.mkDerivation {
							name = pkgName;
							inherit system;
							src = ./.;
							installPhase = ''${lib.meta.getExe pkgs.fish} --no-config --private -- ${./install.fish} ${./.}'';
							fixupPhase = ''
                							loader=$out/share/fish/vendor_functions.d/_awabbre_internal_dependencies_load-plugins.fish
                							substituteInPlace $loader --replace-fail \
                								PATHS-TO-DEPENDENCY-FUNCTIONS '{${inputs'.fish-helpText.packages.default},${inputs'.fish-format.packages.default}}/share/fish/vendor_functions.d'
                							substituteInPlace $loader --replace-fail \
                								'/dev/null # shell-startup directories' ${inputs'.fish-format.packages.default}/share/fish/vendor_conf.d
              '';

							meta = {
								description = "Fish: context-aware abbreviation plugin";
								homepage = "https://github.com/Drazape/fish-awabbre";
								license = lib.licenses.mit;
								platforms = lib.platforms.linux;
							};
						};
				};
				devShells.default = pkgs.mkShellNoCC {FISH_NIXPKG = self'.packages.default;}; # use with fish-nixenv
			};
		};
}
