{
  description = "Nix packaging for SolaWing/xcode-build-server";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

  outputs = { self, nixpkgs }:
    let
      mkPkg = system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        pkgs.callPackage ./default.nix { };

      x86Pkg = mkPkg "x86_64-darwin";
      armPkg = mkPkg "aarch64-darwin";
    in
    {
      packages.x86_64-darwin.default = x86Pkg;
      packages.aarch64-darwin.default = armPkg;

      apps.x86_64-darwin.default = {
        type = "app";
        program = "${x86Pkg}/bin/xcode-build-server";
      };
      apps.aarch64-darwin.default = {
        type = "app";
        program = "${armPkg}/bin/xcode-build-server";
      };

      devShells.x86_64-darwin.default =
        let pkgs = import nixpkgs { system = "x86_64-darwin"; };
        in pkgs.mkShell { packages = [ x86Pkg ]; };

      devShells.aarch64-darwin.default =
        let pkgs = import nixpkgs { system = "aarch64-darwin"; };
        in pkgs.mkShell { packages = [ armPkg ]; };
    };
}
