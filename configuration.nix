{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Grub Bootloader,not systemd-boot
  boot.loader.systemd-boot.enable = false;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";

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
  time.timeZone = "America/Sao_Paulo";
  # Locales
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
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
    kitty
    alacritty
    util-linux
    micro
    foot
    helix
    yazi
    bluetui
  ];
  # Bluetooth
  hardware.bluetooth.enable = true;
  # ZRAM
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryMax = 8 * 1024 * 1024 * 1024; # 8 GiB
  };
  # Hardware and unfree packages
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  nixpkgs.config.allowUnfree = true;
  # DO NOT DELETE!!!!
  system.stateVersion = "26.11";
}
