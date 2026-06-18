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
          nodejs_latest # for asset pipeline / esbuild
          sqlite
          libyaml # for psych
          pkg-config
          chromedriver # for selenium tests
          chromium # for version match
        ];

        shellHook = ''
          export GEM_HOME="$PWD/.gem"
          export GEM_PATH="$GEM_HOME"
          export PATH="$GEM_HOME/bin:$PATH"

          # Install specific bundler version
          # gem install bundler rails

          ruby -v
          bundler -v
          rails -v
        '';
      };
    };
}
