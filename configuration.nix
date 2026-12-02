{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Grub Bootloader,not systemd-boot
  boot.loader.systemd-boot.enable = false;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
  };

  # Network
  networking.hostName = "nixos"; # Define your hostname.
  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # User
  users.users.chenz-btw = {
    isNormalUser = true;
    description = "ChenZ";
    extraGroups = [ "wheel" "networkmanager" ];
  };

  # Locales,keyboard,time zones and etc.
  # Time.
  time.timeZone = "America/Fortaleza";
  # Locales
  i18n.defaultLocale = "pt_BR.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pt_BR.UTF-8";
    LC_IDENTIFICATION = "pt_BR.UTF-8";
    LC_MEASUREMENT = "pt_BR.UTF-8";
    LC_MONETARY = "pt_BR.UTF-8";
    LC_NAME = "pt_BR.UTF-8";
    LC_NUMERIC = "pt_BR.UTF-8";
    LC_PAPER = "pt_BR.UTF-8";
    LC_TELEPHONE = "pt_BR.UTF-8";
    LC_TIME = "pt_BR.UTF-8";
  };
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "br";
    variant = "abnt2";
  };
  console.keyMap = "br-abnt2";

  # Essential Apps
  environment.systemPackages = with pkgs; [
    git
    btop
    fastfetch
    curl
    wget
    file
    unzip
    ptyxis
    alacritty
    ghostty
    util-linux
    micro
    foot
    helix
    yazi
  ];
  # Bluetooth
  hardware.bluetooth.enable = true;
  # Hardware and unfree packages
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  nixpkgs.config.allowUnfree = true;
  # DO NOT DELETE!!!!
  system.stateVersion = "26.05";
}
