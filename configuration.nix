{ config, pkgs, lib, unstable, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "America/New_York";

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

  services.xserver.enable = true;
  services.xserver.videoDrivers = [ "modesetting" ];
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
 
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.printing.enable = true;

  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.users.poopman = {
    isNormalUser = true;
    description = "JR SHAW";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = "poopman";

  programs.firefox.enable = true;
  
  # Use the original nvf configuration (remove the package override)
  programs.nvf = {
    enable = true;
    defaultEditor = true;
    settings = import ./nvf-configuration.nix { inherit pkgs lib; inherit unstable; };
  };
  
  nixpkgs.config.allowUnfree = true;

  # Override neovim at the system level using overlays
  nixpkgs.overlays = [
    (final: prev: {
      neovim = unstable.neovim;
      neovim-unwrapped = unstable.neovim-unwrapped;
    })
  ];

  environment.systemPackages = with pkgs; [
    wget
    config.programs.nvf.finalPackage    
  ];

  system.stateVersion = "24.05";
}
