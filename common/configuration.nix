{ config, pkgs, ... }:

{
  # Networking
  networking.networkmanager.enable = true;
  # hostname is in the dedicated machine config

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        # Shows battery charge of connected devices on supported
        # Bluetooth adapters. Defaults to 'false'.
        Experimental = true;
        # When enabled other devices can connect faster to us, however
        # the tradeoff is increased power consumption. Defaults to
        # 'false'.
        FastConnectable = true;
      };
      Policy = {
        # Enable all controllers when they are found. This includes
        # adapters present on start as well as adapters that are plugged
        # in later on. Defaults to 'true'.
        AutoEnable = true;
      };
    };
  };

  # Time zone
  # time zone is in the dedicated machine config

  # Localization
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  # Desktop Environment
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
  services.xserver.xkb.layout = "us,bg,de";
  services.xserver.xkb.variant = ",phonetic,";
  services.xserver.xkb.options = "grp:alt_shift_toggle";
  console.keyMap = "en";

  # Basic services
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # User account
  users.users.luboganev = {
    isNormalUser = true;
    description = "Lyubomir Ganev";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  # Couldn't install and configure steam with home manager, thus here
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true; # Fixes some potential upscaling issues
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
    localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
  };

  # Graphics
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # will be needed by some games i.e. Witcher 3
  };

  # Gaming
  # adding those to packages isn't enough for some permissions reasons
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    git
    bat
    lact # Linux GPU Configuration Tool for AMD and NVIDIA
  ];

  # ssh
  programs.ssh = {
    startAgent = true;
    enableAskPassword = true;
  };

  # Setup daemon for lact
  systemd.packages = with pkgs; [ lact ];
  systemd.services.lactd.wantedBy = ["multi-user.target"];

  nix.settings = {
    # Enable flakes (can be also done in home manager but we do it here)
    experimental-features = [ "nix-command" "flakes" ];
    # The store will be optimised during every build.
    auto-optimise-store = true;
  };
  nix.optimise.automatic = true;

  # Automatic store cleanup
  nix.gc = {
    automatic = true;
    dates="weekly";
    options="--delete-older-than 14d";
  };

  #Environment variables
  environment.variables = {
    # ssh setup
    SSH_ASKPASS_REQUIRE = "prefer";
  };
}
