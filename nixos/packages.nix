{ pkgs, ... }:

let
  nr-rebuild = import ./scripts/rebuild-script.nix { inherit pkgs; };
  copy = import ./scripts/copy-file-with-filename.nix { inherit pkgs; };
in
{
  environment.systemPackages = with pkgs; [
    # Core utilities
    git
    vim
    wget
    curl
    zip
    unzip
    imv
    mpv
    bluez
    htop
    btop
    tree
    fastfetch
    acpi
    upower
    ripgrep
    direnv
    nix-direnv
    powertop
    translate-shell
    ffmpeg
    postgresql_18
    xhost
    iw
    nix-output-monitor
    nvd
    tcpdump

    # Wayland essentials
    wl-clipboard
    xwayland-satellite

    nr-rebuild
    copy
  ];
}
