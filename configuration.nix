# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, lib, ... }:

let
  sources = import ./npins;
  home-manager = sources.home-manager;
  sops-nix = sources.sops-nix;

  unstablePkgs = import sources.nixpkgs-unstable {
    system = pkgs.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };
in
{
  imports =
    [
      ./hardware-configuration.nix
      ./home.nix
      ./modules/networking.nix
      ./modules/desktop.nix
      ./modules/packages.nix
      ./modules/certs.nix
      "${home-manager}/nixos"
      "${sops-nix}/modules/sops"
    ];

  _module.args.unstablePkgs = unstablePkgs;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  users.users.mark = {
    isNormalUser = true;
    description = "Mark Shevchenko";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
  };

  sops = {
    defaultSopsFile = ./secrets/secrets.yaml;
    # Will not be copied to /nix/store:
    age.keyFile = "/etc/age/identity.key";

    secrets = {
      aitunnel-token = {
        owner = "mark";
      };

      aitunnel-opencode-token = {
        owner = "mark";
      };
    };
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "23.11"; # Did you read the comment?
}
