{ ... }:

{
  # default --- File Explorer
  xdg.mime.defaultApplications."inode/directory" = [
    "dev.noctalia.luciole.desktop"
  ];

  # default --- Fonts
  fonts.fontconfig.defaultFonts = {
    monospace = [ "FantasqueSansM Nerd Font" ];
    sansSerif = [ "IBM Plex Sans" ];
    serif = [ "IBM Plex Serif" ];
    emoji = [ "Noto Color Emoji" ];
  };

  # default --- Web Browser
  environment.sessionVariables.BROWSER = "librewolf";

  # disable --- Nano
  programs.nano.enable = false;
}
