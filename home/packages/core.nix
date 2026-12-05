# home/packages/core.nix

{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    # Utilites
    brightnessctl
    playerctl
    cliphist
    eza
    tty-clock
    cmatrix
    pipes-rs
    mpv
    mpvpaper
    imv

    # Calculator
    qalculate-gtk

    # File manager
    file
    yazi

    # Apps
    obsidian
    gimp
    libreoffice
    kdePackages.okular
    localsend
    tor-browser
    sonic-pi

    # Gnome archive
    file-roller

    # Kiwix
    kiwix
    kiwix-tools

    # Screenshots
    grim
    slurp

    super-productivity

    (inputs.fjord-launcher.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
      jdks = [ pkgs.jdk21 ];
      additionalLibs = with pkgs; [
        glfw3-minecraft
        libGL
        vulkan-loader
        wayland
      ];
      additionalPrograms = with pkgs; [
        zenity
      ];
    })

  ];
}
