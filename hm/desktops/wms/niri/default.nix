{pkgs, ...}: {
  # Without a cursor theme, niri has no XCURSOR_THEME and GTK apps (Firefox) lack cursor shapes
  home.pointerCursor = {
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  # DMS itself is started by its systemd user service (see modules/niri.nix) and writes
  # ~/.config/niri/dms/*.kdl (colors, layout, outputs, binds, ...), which are included below.
  xdg.configFile."niri/config.kdl".source = ./config.kdl;
}
