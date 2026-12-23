{
  programs.nixcord = {
    enable = true; # enable Nixcord. Also installs discord package
    vesktop.enable = true;
    discord.electron = {
      enable = true;
      clientMod = "vencord";
    };
    config = {
      # frameless = true; # set some Vencord options
      plugins = {
        fakeNitro.enable = true;
        volumeBooster.enable = true;
        betterYouTubeEmbeds.enable = true; # antigo youtubeAdblock
        clearUrls.enable = true;
      };
    };
  };
}
