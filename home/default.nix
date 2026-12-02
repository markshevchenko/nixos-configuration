{ config, pkgs, lib, osConfig, ... }:
let
  openIDEEnv = pkgs.buildFHSEnv {
    name = "openide";
    targetPkgs = pkgs: with pkgs; [
      glibc
      zlib
      stdenv.cc.cc.lib
    ];
    runScript = pkgs.writeShellScript "run-openide" ''
      export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [
        pkgs.libX11
        pkgs.libXext
        pkgs.libXi
        pkgs.libXrender
        pkgs.libXtst
        pkgs.libXxf86vm
        pkgs.gtk3
        pkgs.glibc
        pkgs.freetype
        pkgs.fontconfig
      ]}:$LD_LIBRARY_PATH
      exec /home/mark/openide/bin/openide "$@"
    '';
  };
in
{
  imports = [ ./vscode.nix ./opencode.nix ];

  home = {
    username = "mark";
    homeDirectory = "/home/mark";
    packages = with pkgs; [
      firefox
      chromium
      telegram-desktop
      vlc
      inkscape
      libreoffice-qt6
      obs-studio
      meld
      gimp-with-plugins
      traceroute
      tcpdump
      bind.dnsutils
      claude-code
      openIDEEnv
      kdePackages.kdenlive
    ] ++ [
      (writeShellScriptBin "claude-aitunnel" ''
        export ANTHROPIC_BASE_URL="https://api.aitunnel.ru"
        export ANTHROPIC_AUTH_TOKEN="$(cat ${osConfig.sops.secrets.aitunnel-token.path})"
        export ANTHROPIC_API_KEY=""
        exec ${pkgs.claude-code}/bin/claude "$@"
      '')
    ] ++ lib.optionals osConfig.services.desktopManager.plasma6.enable [
      kdePackages.kcharselect
    ];

    # This value determines the Home Manager release that your configuration is
    # compatible with. This helps avoid breakage when a new Home Manager release
    # introduces backwards incompatible changes.
    #
    # You should not change this value, even if you update Home Manager. If you do
    # want to update the value, then make sure to first check the Home Manager
    # release notes.
    stateVersion = "25.11"; # Please read the comment before changing.
  };
}
