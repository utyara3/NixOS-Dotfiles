# nixos/configutaion.nix

{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix

    # Core system
    ./boot.nix
    ./networking.nix
    ./locale.nix
    ./swap.nix
    ./users.nix
    ./packages.nix

    # Desktop
    ./desktop/display.nix
    ./desktop/niri.nix
    ./desktop/audio.nix
    ./desktop/fonts.nix
    ./desktop/umbriel.nix
    ./desktop/luciole.nix

    # Services
    ./services/virtualisation.nix
    ./services/happ.nix
    ./services/power.nix
    ./services/tlp.nix
    ./services/v2rayA.nix
    ./services/minecraft-lan.nix
    ./services/flatpak.nix
    ./services/postgresql.nix
    ./services/gvfs.nix
  ];

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    auto-optimise-store = true;

    trusted-users = [
      "root"
      "@wheel"
    ];

    keep-outputs = true;
    keep-derivations = true;

    substituters = [
      "https://cache.nixos.org/"
      "https://ayugram-desktop.cachix.org"
      "https://noctalia.cachix.org"
      "https://umbriel.cachix.org"
    ];

    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "ayugram-desktop.cachix.org-1:AZ5EqHrJsAKL5YkZYLPEsb1FdD9QlypUwQ0REcJftgA="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "umbriel.cachix.org-1:JfNq/2yg2S6D6z4Z2dVSZrZlDPQTKtexB6GAVLD98nw="
    ];
  };

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
  };

  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = false;
      settings = {
        Policy = {
          AutoEnable = false;
        };
      };
    };

    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver
        intel-vaapi-driver
        vulkan-loader
        intel-compute-runtime
      ];
    };

    uinput.enable = true;
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  system.autoUpgrade = {
    enable = true;
    dates = "weekly";
    flake = "/home/utyara3/nixos-config";
    flags = [
      "--update-input"
      "nixpkgs"
      "-L"
    ];
  };

  programs = {
    steam.enable = true;
    gamescope.enable = true;
    gamemode.enable = true;
    # noctalia.enable = true;

    localsend = {
      enable = true;
      openFirewall = true;
    };

    nh = {
      enable = true;
      flake = "/home/utyara3/nixos-config";
    };

    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc
        zlib
        openssl
        curl
        libssh2
        glibc
      ];
    };

    # Включение поддержки GSettings и стандартных схем
    dconf.enable = true;
  };

  services.gnome.gnome-keyring.enable = true;

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05";
}
