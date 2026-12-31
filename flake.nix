{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix.url = "github:ryantm/agenix";
    neuratable.url = "github:mayjs/Neuratable";
    nixos-hardware.url = "github:NixOS/nixos-hardware";
    # Driver for the 06cb:009a fingerprint reader (T480); built against its own pinned nixpkgs
    t480-fingerprint.url = "github:ahbnr/nixos-06cb-009a-fingerprint-sensor?ref=24.11";
  };

  outputs = {
    self,
    home-manager,
    nixpkgs,
    agenix,
    neuratable,
    nixos-hardware,
    t480-fingerprint,
    ...
  }: let
    mkSystem = import ./lib/mkSystem.nix;
    default-system = "x86_64-linux";
  in {
    nixosConfigurations.despair = mkSystem {
      inherit nixpkgs home-manager agenix;
      system-name = "despair";
      system = default-system;
      user = "may";
      extra_modules = [
        {
          environment.systemPackages = [neuratable.packages.${default-system}.default];
        }
      ];
    };
    nixosConfigurations.bane = mkSystem {
      inherit nixpkgs home-manager agenix;
      system-name = "bane";
      system = default-system;
      user = "may";
      extra_modules = [
        nixos-hardware.nixosModules.lenovo-thinkpad-t480
        t480-fingerprint.nixosModules.python-validity
        t480-fingerprint.nixosModules.open-fprintd
      ];
    };

    hydraJobs.despair."x86_64-linux" = self.nixosConfigurations.despair.config.system.build.toplevel;
  };
}
