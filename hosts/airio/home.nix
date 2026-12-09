{ config, pkgs, ... }:

{
  imports = [
    ../../mods/home/helix.nix
    ../../mods/home/develop.nix
  ];

  programs.ghostty = {
    enable = true;
    enableFishIntegration = true;
    package = pkgs.ghostty-bin;
    settings = {
      font-family = "JetBrainsMono Nerd Font";
      theme = "Ayu Light";
    };
  };

  home.file.".hushLogin".text = "";
  home.stateVersion = "25.11";
}
