{ ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Networking
  networking.hostName = "mini-pc";

  # Time zone
  time.timeZone = "Europe/Sofia";

  # Standard single-OS systemd-boot setup
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # AMD GPU
  services.xserver.videoDrivers = [ "amdgpu" ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}
