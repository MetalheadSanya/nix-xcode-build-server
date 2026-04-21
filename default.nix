{ pkgs ? import <nixpkgs> { } }:

pkgs.stdenvNoCC.mkDerivation {
  pname = "xcode-build-server";
  version = "1.3.0";

  src = builtins.fetchGit {
    url = "https://github.com/SolaWing/xcode-build-server.git";
    ref = "refs/tags/v1.3.0";
  };

  nativeBuildInputs = [ pkgs.python3 ];

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 xcode-build-server $out/bin/xcode-build-server

    # Convert env python shebang to an absolute store path for runtime reproducibility.
    patchShebangs $out/bin/xcode-build-server

    runHook postInstall
  '';

  meta = with pkgs.lib; {
    description = "Build Server Protocol implementation for Xcode projects";
    homepage = "https://github.com/SolaWing/xcode-build-server";
    license = licenses.mit;
    platforms = platforms.darwin;
    mainProgram = "xcode-build-server";
  };
}
