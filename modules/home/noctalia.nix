{ inputs, ... }:
let
  noctalia =
    { config, lib, pkgs, ... }:
    {
      imports = [ inputs.noctalia.homeModules.default ];

      programs.noctalia = {
        enable = true;

        settings = {
          shell = {
            avatar_path = "~/.face";
            corner_radius_scale = 1.0;
          };

          theme = {
            mode = "dark";
            source = "wallpaper";

            templates = {
              enable_builtin_templates = true;
              builtin_ids = [
                "kitty"
                "gtk3"
                "gtk4"
                "qt"
                "hyprland"
              ];
            };
          };

          location = {
            address = "Istanbul, Turkey";
          };

          bar.main = {
            position = "top";
            capsule = true;
            start = [
              "launcher"
              "clock"
              "activewindow"
            ];
            center = [ "workspaces" ];
            end = [
              "tray"
              "notifications"
              "battery"
              "volume"
              "brightness"
              "control-center"
            ];
          };
        };
      };

      # The kitty template only needs an include line; kitty.conf is a read-only
      # Home Manager file, so the line must already be present.
      programs.kitty.extraConfig = lib.mkAfter ''
        include themes/noctalia.conf
      '';

      # gtk template selects adw-gtk3 and imports noctalia.css into gtk.css.
      home.packages = [ pkgs.adw-gtk3 ];

      # The qt template only writes colors/noctalia.conf; qt5ct/qt6ct must be
      # told to use it, and the file is declarative so the GUI can't.
      xdg.configFile = lib.genAttrs [ "qt5ct/qt5ct.conf" "qt6ct/qt6ct.conf" ] (path: {
        text = ''
          [Appearance]
          custom_palette=true
          color_scheme_path=${config.xdg.configHome}/${builtins.dirOf path}/colors/noctalia.conf
          style=Fusion
        '';
      });
    };
in
{
  flake.modules.homeManager.noctalia = noctalia;
  flake.homeModules.noctalia = noctalia;
}
