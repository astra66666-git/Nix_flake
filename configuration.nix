{ config, lib, pkgs, ... }:
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  
  # Hostname
  networking.hostName = "nixos-astra"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Firewall setup
    networking.nftables.enable = true;
    networking.firewall = {
	 enable = true;
	allowedTCPPorts = [ 53317 ];
	allowedUDPPorts = [ 53317 ];
	};

  # Enable flake
    nix.settings.experimental-features = [
	"nix-command"
	"flakes"
	];

  # Allow unfree packages
    nixpkgs.config.allowUnfree = true;

  # Gvfs file transfar
    services.gvfs.enable = true;
    services.udisks2.enable = true;

  # AMD graphics
    hardware.graphics = {
	enable = true;
	enable32Bit = true;
	};

  # Bluetooth
    hardware.bluetooth.enable = true;
    services.blueman.enable = true;

  # Laptop power manager
    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;

  # Audio
    services.pipewire = {
	enable = true;
	alsa.enable = true;
	alsa.support32Bit = true;
	pulse.enable = true;
	};

  # Display legacy sound server
    services.pulseaudio.enable = false;

  # Set your time zone.
  time.timeZone = "Asia/Kolkata";

  # Niri wayland compositor
    programs.niri.enable = true;

  # XDG Desktop Portal for Niri
    xdg.portal = {
	enable = true;
	extraPortals = with pkgs; [
		xdg-desktop-portal
		xdg-desktop-portal-gtk
		];
	};

  # Greetd manager
    services.greetd = {
	enable = true;
	settings.default_session = {
		command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --asterisks --cmd niri-session";
		user = "greeter";
		};
	};

  # Polkit
    security.polkit.enable = true;

  # User account
    users.users.astra = {
    isNormalUser = true;
    extraGroups = [
	"wheel"
	"networkmanager"
	"video"
	"audio"
	];
	};

  # Home Manager
    home-manager = {
	useGlobalPkgs = true;
	useUserPackages = true;
	};

  # Apparmor setup
    security.apparmor.enable = true;

  # System packages stable
    environment.systemPackages = with pkgs;
	[
	git
	wget
	curl
	nano
	foot
	brightnessctl
	xdg-user-dirs
	xwayland-satellite
	hplipWithPlugin
	apparmor-utils
	apparmor-bin-utils
	];

  # Appimage support
    programs.appimage = {
	enable = true;	binfmt = true;
	};

  # Font add
    fonts.packages = with pkgs; [
	noto-fonts
	noto-fonts-color-emoji
	fira-code
	jetbrains-mono
	nerd-fonts.jetbrains-mono
	nerd-fonts.symbols-only
	];

  # HP Printer Support (HPLIP)
    services.printing.enable = true;
    services.printing.drivers = [ pkgs.hplipWithPlugin ];
  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable the X11 windowing system.
  # services.xserver.enable = true;


  

  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
  # services.pipewire = {
  #   enable = true;
  #   pulse.enable = true;
  # };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  # users.users.alice = {
  #   isNormalUser = true;
  #   extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
  #   packages = with pkgs; [
  #     tree
  #   ];
  # };

  # programs.firefox.enable = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  # environment.systemPackages = with pkgs; [
  #   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #   wget
  # ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05";
}

