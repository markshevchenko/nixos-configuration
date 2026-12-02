{ pkgs, ... }:
{
  programs.vscode = {
    enable = true;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        anthropic.claude-code
        bbenoist.nix
        docker.docker
        golang.go
        ionide.ionide-fsharp
        mhutchie.git-graph
        ms-vscode.remote-explorer
        ms-vscode-remote.remote-ssh
        ms-vscode-remote.remote-ssh-edit
        ms-vsliveshare.vsliveshare
        ocamllabs.ocaml-platform
        rust-lang.rust-analyzer
        streetsidesoftware.code-spell-checker
        tomoki1207.pdf
        vadimcn.vscode-lldb
        ms-vscode.cpptools
        ms-vscode.cpptools-extension-pack
        ms-vscode.makefile-tools
      ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
        {
          name = "insert-unicode";
          publisher = "brunnerh";
          version = "0.15.1";
          sha256 = "sha256-RHsq7JmlC+4zGSbDdovCZpjpSW+DvcmYnuz9f6F/N4g=";
        }
        {
          name = "code-spell-checker-russian";
          publisher = "streetsidesoftware";
          version = "2.2.4";
          sha256 = "sha256-Vn/Vu502A9qPVHfnJ3CZUXcM2knIIG6bJHce0r72Rv0=";
        }
        {
          name = "bison-flex-lang";
          publisher = "theodevelop";
          version = "1.5.3";
          sha256 = "sha256-5OkiUb16vhkJDox4fB0TU8ABwy2XNsKHM3vH5Q5KKEI=";
        }
        {
          name = "opencode";
          publisher = "sst-dev";
          version = "1.0.0";
          sha256 = "sha256-3eyBWrmkpIGzUeHqKXmWaIpEPZrALLIbfZtCPOMV4MQ=";
        }
      ];
      userSettings = {
        "cSpell.language" = "en,ru";
        "chat.disableAIFeatures" = true;
        "claudeCode.claudeProcessWrapper" = "/home/mark/.nix-profile/bin/claude-aitunnel";
        "claudeCode.preferredLocation" = "panel";
        "editor.bracketPairColorization.enabled" = false;
        "editor.fontSize" = 14;
        "git.blame.editorDecoration.enabled" = true;
        "git.confirmSync" = false;
        "git.enableSmartCommit" = true;
        "git.mergeEditor" = true;
        "gopls" = {
          "ui.semanticTokens" = true;
        };
        "makefile.configureOnOpen" = false;
        "window.zoomLevel" = 1.4;
        "workbench.editor.enablePreview" = false;
        "workbench.colorTheme" = "Visual Studio Dark";
        "C_Cpp.default.compilerPath" = "/run/current-system/sw/bin/gcc";
        "C_Cpp.default.intelliSenseMode" = "linux-gcc-x64";
        "C_Cpp.default.cStandard" = "c17";
        "C_Cpp.default.includePath" = [
          "/run/current-system/sw/include"
          "${pkgs.glibc.dev}/include"
        ];
        "clangd.path" = "/run/current-system/sw/bin/clangd";
      };
    };
  };
}
