{
  pkgs,
  inputs,
  ...
}: {
  home.username = "boszko";
  home.homeDirectory = "/home/boszko";
  home.stateVersion = "25.11";

  imports = [
    ./homerinos/nixcord.nix
    ./homerinos/githuberinos.nix
    ./homerinos/kitty.nix
    ./homerinos/fish.nix
    ./homerinos/helix.nix
    ./homerinos/stylix.nix
    ./homerinos/hyprland.nix
    ./homerinos/waybar.nix
    ./homerinos/wofi.nix
    ./homerinos/fastfetch.nix
  ];

  home.packages = with pkgs; [
    yazi #idk margic
    calibre
    vlc
    obsidian
    btop
    gimp
    tidal-hifi
    cbonsai
    libreoffice-qt
    shotcut
    pomodoro
    neo
    ace-of-penguins #solitaire

    # files e decompression
    rar
    unzip

    prismlauncher #minecraft
    element-desktop
    kdePackages.kolourpaint
    kdePackages.dolphin
    kdePackages.kio-extras
    kdePackages.kio-fuse
    wl-clicker
    r2modman #gerenciador de mods
    protontricks

    #screenshjot on hypr
    wl-clipboard
    grim
    slurp

    #volume e media keys
    pavucontrol
    playerctl

    # Antigravity (base app + CLI)
    inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system}.google-antigravity
    inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system}.google-antigravity-cli
  ];
  nixpkgs.config.allowUnfree = true;
  #enable zen
  programs.zen-browser.enable = true;

  # udiskie
  services.udiskie = {
    enable = true;
    automount = true;
    notify = true;
    tray = "auto";
  };
}
