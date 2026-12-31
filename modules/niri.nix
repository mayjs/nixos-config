{pkgs, ...}: {
  programs.niri.enable = true;

  # DankMaterialShell: bar, launcher, notifications, lock screen and quick settings
  # (wifi, audio, power profile, battery, displays). Started as a user service by the session.
  programs.dank-material-shell = {
    enable = true;
    systemd.enable = true;
  };

  # Login screen, replaces GDM
  programs.dms-greeter = {
    enable = true;
    compositor.name = "niri";
    configHome = "/home/may";
  };

  # DMS backends
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
  networking.networkmanager.enable = true;
  programs.dconf.enable = true;

  # Secrets / keyring unlock on login
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;
  programs.seahorse.enable = true;

  # Screen sharing, file pickers
  xdg.portal = {
    enable = true;
    extraPortals = [pkgs.xdg-desktop-portal-gnome pkgs.xdg-desktop-portal-gtk];
  };

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    wl-clipboard
    brightnessctl
    playerctl
    nautilus
    pavucontrol
    wdisplays
    powertop
  ];
}
