{
  description = "A development environment and build system for a Go web app";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      utils,
    }:
    utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };

        pname = "da-marlye-svelte-static-site";
        version = "0.1.0";
      in
      {

        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            nodejs
            bun
            svelte-check
          ];

          shellHook =
            # sh
            ''
              echo "Svelte Web App"
              echo "Go version: $(go version)"
              echo "Node version: $(node --version)"
            '';
        };
      }
    );
}
