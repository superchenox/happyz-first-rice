{ config, pkgs, ... }:

{
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "modesetting" "nvidia" ];
  hardware.nvidia = {
    open = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    modesetting.enable = true;
    prime = {
      offload.enable = true;
      offload.enableOffloadCmd = true;
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
  # Necessary for vulkan to work
  environment.systemPackages = with pkgs; [
    mesa
    vulkan-tools
    vulkan-loader
  ];
  # In kde btop can only detect the GPU with this,uncomment if btop dosent work propeply
   #LD_LIBRARY_PATH = "/run/opengl-driver/lib";
}
