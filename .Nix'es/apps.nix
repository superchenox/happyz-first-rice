{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Multimedia
    mpv
    vlc
    shotcut
    handbrake
    obs-studio
    freetube
    # Office and graphics
    libreoffice
    krita
    inkscape
    # Browsers / Communication
    vesktop
    tor-browser
    # Development
    zed-editor
    nemo-with-extensions
    localsend
    baobab
    # Utils
    bitwarden-desktop
    protonmail-desktop
    mullvad-vpn
    ente-auth
    ente-desktop
    mullvad
    # Flatpak (add the flathub repo dumbass)
    flatpak
  ];
  services.flatpak.enable = true;
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;
  services.mullvad-vpn.enable = true;
}
