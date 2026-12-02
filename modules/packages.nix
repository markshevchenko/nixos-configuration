{ pkgs, ... }:
{
  virtualisation.docker = {
    enable = true;
    autoPrune.enable = true;
  };

  # programs.nix-ld.enable = true;
  # programs.nix-ld.package = pkgs.nix-ld;
  # programs.nix-ld.libraries = with pkgs; [
  #   stdenv.cc.cc
  #   zlib
  #   icu
  #   openssl
  #   curl
  # ];

  programs.amnezia-vpn.enable = true;

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    docker-compose
    git
    age
    sops
    npins
  ];
}
