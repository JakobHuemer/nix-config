{
  pkgs,
  config,
  lib,
  inputs,
  ...
}: {
  imports = [
    inputs.youtube-music.homeManagerModules.default
  ];

  options.youtube-music.enable = lib.mkEnableOption "enable youtube music";

  config = lib.mkIf config.youtube-music.enable {
    programs.pear-desktop = {
      enable = true;

      options = {
        likeButtons = "";

        tray = true;

        language = "en";

        removeUpgradeButton = true;

        resumeOnStart = false;

        # TODO: Add a nice theme
        themes = [];
      };

      plugins = {
        do-not-track = {
          enable = true;
          blocker = "In player";
        };

        blur-nav-bar.enable = true;

        bypass-age-restrictions.enable = true;

        captions-selector.enable = true;

        crossfade = {
          enable = true;
        };

        # i think youtube fixed it finally
        # exponential-volume.enable = true;

        in-app-menu.enable = false;

        performance-improvement.enable = true;

        precise-volume = {
          enable = true;
          steps = 2;
        };

        synced-lyrics = {
          enable = true;
        };

        unobtrusive-player.enable = true;

        video-toggle = {
          enable = true;
          align = "middle";
        };
      };
    };
  };
}
