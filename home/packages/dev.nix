# home/packages/dev.nix

{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Containers
    docker
    docker-compose
    lazydocker

    nixfmt

    onefetch

    repomix

    ansible

    # Translator
    dialect

    # Remote desk
    rustdesk-flutter

    # Web
    bruno
    bruno-cli
    python3Packages.locust
    httpie

    # .NET SDK 10
    dotnetCorePackages.sdk_10_0

    # Github
    # github-desktop
    (github-desktop.overrideAttrs (old: {
      postPatch = (old.postPatch or "") + ''
        ${pkgs.python3}/bin/python3 ${./patches/github-desktop-oauth.py}
      '';
    }))
  ];
}
