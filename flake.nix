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
          { pkgs, ... }:
          {
            devShells.default = pkgs.mkShell {
              packages = with pkgs; [
                bashInteractive
                nodejs
                pnpm
                python3
                prettier
                ffmpeg
                just
                tailwindcss_3
              ];

              shellHook = ''
                echo "Homepage development environment"
                echo ""
                echo "Available commands:"
                just -l
                echo ""
              '';
            };

            packages.default = pkgs.stdenv.mkDerivation {
              pname = "homepage";
              version = "1.0.0";

              src = ./.;

              # tailwind.config.js uses the v3 format.
              nativeBuildInputs = [ pkgs.tailwindcss_3 ];

              buildPhase = ''
                tailwindcss -i ./input.css -o output.css --minify
              '';

              installPhase = ''
                mkdir -p $out
                cp -r index.html category.html 404.html output.css .well-known posts js data images $out/
              '';
            };
          };
      }
    );
}
