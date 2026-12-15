{ config, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Networking
  networking.hostName = "gaming-pc";

  # Time zone
  time.timeZone = "Europe/Berlin";

  # Dual-boot GRUB setup
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev"; # "nodev" is used for UEFI
      efiSupport = true;
      useOSProber = true;
    };
    efi.canTouchEfiVariables = true;
  };

  # NVIDIA configuration
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = false;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  #Environment variables
  environment.variables = {
    # nvidia setup
    __GL_SHADER_DISK_CACHE_SIZE = "21474836480"; # 20GB NVIDIA shader cache
  };

  # This value determines the NixOS release from which the default 
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05";  # Did you read the comment?
}
