{ ... }: {
  flake.nixosModules.hyperland = { pkgs, unstable-pkgs, ... }: {
    programs.hyprland = {
      enable = true;
      xwayland.enable = true;
      withUWSM = true;
    };

    programs.gnupg.agent = {
      enable = true;
      pinentryPackage = pkgs.pinentry-gnome3;
    };

    services.dbus.enable = true;
    services.dbus.packages = [ pkgs.gcr_4 ];
    services.xserver.updateDbusEnvironment = true;

    # Zen (flatpak) reads light/dark from the portal Settings interface.
    # The KDE backend answers from kdeglobals, which Noctalia doesn't update,
    # so the browser chrome and its icons disagree with the shell. Answer
    # Settings from the gtk backend (reads dconf color-scheme) instead.
    programs.dconf.enable = true;
    xdg.portal = {
      enable = true;
      wlr.enable = true;
      extraPortals = with unstable-pkgs; [
        xdg-desktop-portal-termfilechooser
        kdePackages.xdg-desktop-portal-kde
        xdg-desktop-portal-gtk
      ];
      config.common."org.freedesktop.impl.portal.Settings" = [ "gtk" ];
    };

    environment.sessionVariables = {
      WLR_NO_HARDWARE_CURSORS = "1";
      NIXOS_OZONE_WL = "1";
    };

    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    environment.systemPackages = with pkgs; [
      hyprland
      xwayland
      rofi
      bemoji
      rofi-rbw-wayland
      rbw
      pinentry-gnome3
      gcr_4
      kitty
    ];
  };
}
