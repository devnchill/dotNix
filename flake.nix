{
  description = "My NixOS system flake";

  inputs = {
    nixpkgs.url = "github:nixOS/nixpkgs?ref=nixos-unstable";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    pre-commit-hooks.url = "github:cachix/pre-commit-hooks.nix";

    metrolist.url = "github:MetrolistGroup/Metrolist";
  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      pre-commit-hooks,
      ...
    }:
    let
      inherit (nixpkgs) lib;
      system = "x86_64-linux";
      overlays = [ (import ./overlay) ];
      pkgs = import nixpkgs { inherit system overlays; };

      mkHost =
        {
          hostname,
          users,
        }:
        lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit inputs hostname users;
          };
          modules = [
            { nixpkgs.overlays = overlays; }

            ./hosts/${hostname}/configuration.nix
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "backup";
                extraSpecialArgs = {
                  inherit inputs hostname;
                  sharedConfig = ./config;
                };
                users = lib.genAttrs users (username: {
                  imports = [ ./hosts/${hostname}/users/${username}/home.nix ];
                  _module.args.username = username;
                });
              };
            }
          ];
        };

      preCommitCheck = pre-commit-hooks.lib.${system}.run {
        src = ./.;
        hooks = {
          nixfmt.enable = true;
          statix.enable = true;
          deadnix.enable = true;
        };
      };
    in
    {
      nixosConfigurations = {
        kalki = mkHost {
          hostname = "kalki";
          users = [ "viena" ];
        };

        ring0 = mkHost {
          hostname = "ring0";
          users = [ "kr0n" ];
        };
      };

      checks.${system}.pre-commit-check = preCommitCheck;
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;

      devShells.${system}.default = import ./devshell.nix {
        inherit pkgs;
        inherit (preCommitCheck) shellHook;
      };
    };
}
