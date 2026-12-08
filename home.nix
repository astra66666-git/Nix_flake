{ config, pkgs, ... }:

{
  # User information
  home.username = "astra";
  home.homeDirectory = "/home/astra";
  home.stateVersion = "26.11";

  # Packeges
  home.packages = with pkgs; [
        xdg-user-dirs
        geany
        gearlever
        firefox
        brave-origin
        pdfarranger
        vlc
        fastfetch
        localsend
        libreoffice
        hunspell
        hunspellDicts.en_US
        git
        wget
        curl
        nano
        fish
        hplipWithPlugin
        apparmor-utils
  ];

  # Bash
  programs.bash = {
    enable = true;

    shellAliases = {
      hi = "hello! boss";
    };
  };

  # GTK themes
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

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  # Cursor for GTK, Niri, Wayland and XWayland
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;

    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
  };

  # Home Manager
  programs.home-manager.enable = true;
}
