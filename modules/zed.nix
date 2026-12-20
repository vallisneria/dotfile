{ pkgs, lib, ... }:

{
  programs.zed-editor = {
    enable = true;

    extensions = [ "nix" ];

    extraPackages = with pkgs; [
      nixd
      nixfmt
    ];

    userSettings = {
      buffer_font_family = "Menlo";
      buffer_font_fallbacks = [
        "D2Coding ligature"
      ];
      ui_font_size = 16;
      buffer_font_size = 16;
      theme = {
        mode = "dark";
        light = "One Light";
        dark = "One Dark";
      };
      minimap = {
        show = "auto";
      };
      format_on_save = "on";
      formatter = "language_server";
      terminal.detect_venv.on.directories = [
        "venv"
        ".venv"
      ];

      telemetry = {
        metrics = false;
        diagnostics = false;
      };

      lsp.nixd = {
        binary.path = lib.getExe pkgs.nixd;
      };

      languages.Nix = {
        language_servers = [ "nixd" "!nil" ];
        tab_size = 2;

        formatter.external = {
          command = "nixfmt";
        };
      };
    };
  };
}
