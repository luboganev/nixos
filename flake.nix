{
  description = "My NixOS setup";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    unstable-nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs, home-manager, unstable-nixpkgs, ... } @ inputs:
  let
    system = "x86_64-linux";

    mkHost = hostName: nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = { inherit inputs; };
      modules = [
        ./common/configuration.nix
        ./hosts/${hostName}/default.nix
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "backup";
            extraSpecialArgs = { inherit inputs; };
            users.luboganev = import ./common/home.nix;
          };
        }
      ];
    };
  in {
    nixosConfigurations = {
      gaming-pc = mkHost "gaming-pc";
      mini-pc = mkHost "mini-pc";
    };

    devShells.${system}.default = let
      config = { allowUnfree = true; };
      pkgs = import nixpkgs { inherit system config; };
      pkgs-unstable = import unstable-nixpkgs { inherit system config; };
      # Define python with packages included, because python doesn't like the nix way
      pythonWithPackages = pkgs.python3.withPackages (ps: [
        ps.pygame
      ]);
    in pkgs.mkShell {
      packages = [
        pkgs.gh
        pkgs.gcc
        pythonWithPackages
        pkgs.uv
        pkgs.jq
        pkgs.go
        pkgs.nodejs
        pkgs.typescript
        pkgs.lmstudio
        pkgs-unstable.hugo
      ];
      shellHook = ''
        export PATH=$PATH:$HOME/go/bin
        echo "Welcome to your dev shell"
        cd ~/
      '';
    };
  };
}
