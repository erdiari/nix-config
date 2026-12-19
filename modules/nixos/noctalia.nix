{ ... }: {
  flake.nixosModules.noctalia = { ... }: {
    # Noctalia's qt template writes qt5ct/qt6ct colour files; Qt only reads
    # them when the platform theme is qtct.
    qt = {
      enable = true;
      platformTheme = "qt5ct";
    };

    hardware.bluetooth.enable = true;
    services.upower.enable = true;
    services.power-profiles-daemon.enable = true;
  };
}
