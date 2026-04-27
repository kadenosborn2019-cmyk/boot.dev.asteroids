
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    uv
    python313
    python313Packages.pygame
    pkg-config
    wayland
  ];

  # System libraries Pygame needs to link against at runtime
  buildInputs = with pkgs; [
    libGL
    xorg.libX11
    SDL2
    SDL2_image
    SDL2_mixer
    SDL2_ttf
    wayland
  ];

  # Allow uv to find system libraries for compiled Python packages
  shellHook = ''
    export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath [
      pkgs.libGL
      pkgs.xorg.libX11
      pkgs.stdenv.cc.cc.lib
    ]}:$LD_LIBRARY_PATH"
    
    echo "Nix-shell for uv and Pygame is ready!"
    echo "Run 'uv init' to start or 'uv run python script.py' to test."
  '';
}
