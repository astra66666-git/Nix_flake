{ config, pkgs, inputs, unstablePkgs, ... }:
{
imports = [
	inputs.noctalia.homeModules.default
	];
# User information
home.username = "astra";
home.homeDirectory = "/home/astra";

home.stateVersion = "26.05";
# Home Manager
programs.home-manager.enable = true;
# Noctalia shell
programs.noctalia = {
	enable = true;
	systemd.enable = true;
	};
# Most Popular Trio: Adw-gtk3-dark + Papirus-Dark + Bibata White Cursor
gtk = {
	enable = true;
		theme = {
		name = "adw-gtk3-dark";
		package = pkgs.adw-gtk3;
	};
iconTheme = {
	name = "Papirus-Dark";
	package = pkgs.papirus-icon-theme;
	};
cursorTheme = {
	name = "Bibata-Modern-Ice";
	package = pkgs.bibata-cursors;
	size = 24;
	};
gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
 	};

# Sets XCURSOR_THEME & XCURSOR_SIZE automatically for Niri, Wayland, and XWayland
home.pointerCursor = {
	gtk.enable = true;
	x11.enable = true;
	package = pkgs.bibata-cursors;
	name = "Bibata-Modern-Ice";
	size = 24;
	};

# Force dark mode preference for modern GTK4/libadwaita apps
dconf.settings = {
	"org/gnome/desktop/interface" = {
		color-scheme = "prefer-dark";
		};
	};
# User application stable
home.packages = with pkgs; [
	(thunar.override {
		thunarPlugins = [
			thunar-archive-plugin
			];
	})
	file-roller
	tumbler
	geany
	gearlever
	firefox
	vlc
	wl-clipboard
	fastfetch
	localsend
	fish
	libreoffice-fresh
	hunspell
	hunspellDicts.en_US
	];
}
