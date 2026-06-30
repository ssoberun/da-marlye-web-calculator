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

        # Define your Go module details here
        pname = "da-marlye-artillery-go-web-app";
        version = "0.1.0";
      in
      {
        # 1. The Build Package (for producing production binaries)
        packages.default = pkgs.buildGoModule {
          inherit pname version;
          src = ./src/;

          # Update this hash whenever you add or change dependencies in go.mod.
          # If you don't know the hash, leave it empty (lib.fakeHash) and Nix will tell you the correct one.
          vendorHash = pkgs.lib.fakeHash;

          # Optional: Pass environment flags or linker flags (e.g., stripping debug symbols)
          ldflags = [
            "-s"
            "-w"
          ];
        };

        # 2. The Development Shell (for local coding)
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            go # The Go compiler and tools
            gopls # Go language server for your IDE
            gotools # Includes goimports, godoc, etc.
            golangci-lint # Aggressive linter

            # Web App Utilities (Optional but highly recommended)
            air # Live reloading for Go apps
            templ # If you use templ for HTML components
          ];

          shellHook = ''
            echo "Go version: $(go version)"
          '';
        };
      }
    );
}
