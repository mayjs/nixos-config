{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    wget
    neovim
    htop
    git
    bash
    borgbackup
    orca-slicer
  ];
}
