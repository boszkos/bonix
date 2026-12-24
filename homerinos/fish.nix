{pkgs, ...}: {
  programs.fish = {
    enable = true;
    plugins = [
      {
        name = "tide";
        src = pkgs.fishPlugins.tide.src;
      }
    ];
    interactiveShellInit = ''
      fastfetch
      set -g tide_character_icon '$'
      set -g tide_character_vi_icon_default '$'

      # Base2Tone Earth Dark
      set -g fish_color_normal normal
      set -g fish_color_command green
      set -g fish_color_keyword magenta
      set -g fish_color_quote yellow
      set -g fish_color_redirection cyan
      set -g fish_color_end brblack
      set -g fish_color_error red
      set -g fish_color_param a3948a
      set -g fish_color_comment 88806d
      set -g fish_color_autosuggestion 796b63
      set -g fish_color_operator blue
      set -g fish_color_escape bryellow
      set -g fish_color_cwd green
      set -g fish_color_cwd_root red
      set -g fish_color_valid_path --underline
      set -g fish_color_selection --background=6f5849 fff3eb
      set -g fish_color_search_match --background=5b534d fcc440
      set -g fish_color_cancel -r
      set -g fish_pager_color_prefix white --bold
      set -g fish_pager_color_completion normal
      set -g fish_pager_color_description yellow
      set -g fish_pager_color_progress fff3eb --background=6f5849
    '';

    shellAliases = {
      neofetch = "fastfetch";
      hyprland = "start-hyprland";
      "NOW!!!" = "now";
    };
  };
}
