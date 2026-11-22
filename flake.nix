{
  description = "Development environment for this project";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    treefmt-nix.url = "github:numtide/treefmt-nix";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } (
      { lib, ... }:
      {
        systems = lib.systems.flakeExposed;
        imports = [
          inputs.treefmt-nix.flakeModule
          ./nix/treefmt.nix
        ];
        perSystem =
          { pkgs, self', ... }:
          {
            packages.default = pkgs.callPackage ./nix/package.nix { };

            devShells.default = pkgs.mkShell {
              inputsFrom = [ self'.packages.default ];
              packages = with pkgs; [
                bashInteractive
                nodejs
                pnpm
                python3
                prettier
                ffmpeg
                just
              ];

              shellHook = ''
                echo "Homepage development environment"
                echo ""
                echo "Available commands:"
                just -l
                echo ""
              '';
            };
          };
      }
    );
}
