# flake.nix
{
  description = "Nix flake for developing rails projects in vscode";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = with pkgs; [
          ruby_4_0 # pin the interpreter
          # bundler
          nodejs_latest # for asset pipeline / esbuild
          sqlite
          libyaml # for psych
          pkg-config
          chromedriver # for selenium tests
          chromium # for version match
        ];

        shellHook = ''
          export BUNDLE_PATH="$PWD/.bundle"
          ruby --version
          bundle install
          rails --version
        '';
      };
    };
}
