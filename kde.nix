# DISCONTINUED: KDE gave me too many headaches. Kept for reference only, do not import.
{ lib, pkgs, ... }:

{
  services.desktopManager.plasma6.enable = true;
  environment.plasma6.excludePackages = with pkgs.kdePackages ; [
    # Applications
    ark
    dolphin
    dolphin-plugins
    gwenview
    okular
    elisa
    kate
    khelpcenter
    konsole
    # Integrations and extras
    plasma-browser-integration
    plasma-workspace-wallpapers
    baloo-widgets
    krdp
    # Virtual Keyboard
    plasma-keyboard
    qtvirtualkeyboard
    # Ferramentas extras
    aurorae
    ktexteditor
    kconfig
    qtbase
    discover
    kwalletmanager
    qrca
    print-manager
  ];
  # Kdewallet prohibiter
  security.pam.services.login.kwallet.enable = lib.mkForce false;
  security.pam.services.kde.kwallet.enable = lib.mkForce false;
  # Greeter KDE
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  environment.systemPackages = with pkgs; [
    kdePackages.sddm-kcm
  ];
}
