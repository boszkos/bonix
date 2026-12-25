{pkgs, ...}: let
  getTheme = name: "${pkgs.base16-schemes}/share/themes/${name}.yaml";
in {
  stylix = rec {
    #theme
    enable = true;
    # base16Scheme = getTheme "darcula";
    base16Scheme = {
      base00 = "322d29";
      base01 = "3f3a37";
      base02 = "5b534d";
      base03 = "796b63";
      base04 = "a3948a";
      base05 = "c7beb8";
      base06 = "e2dcd0";
      base07 = "fff3eb";
      base08 = "f1be46";
      base09 = "e6b84d";
      base0A = "fcc440";
      base0B = "d9b154";
      base0C = "a48774";
      base0D = "967e6e";
      base0E = "cda956";
      base0F = "9c8349";
    };
    polarity = "dark";

    # pape
    image = ../wallpaperinos/GrandKarcist.png;
    #fonts
    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.caskaydia-cove;
        name = "CaskaydiaCove Nerd Font";
      };
      sansSerif = fonts.monospace;
    };
    cursor = {
      package = pkgs.banana-cursor;
      name = "Banana";
      size = 24;
    };
    #icons
    icons = {
      enable = false;
    };

    #
    targets = {
      zen-browser.enable = false;
      fish.enable = false;
      kitty.colors.enable = false;
    };
  };
}
