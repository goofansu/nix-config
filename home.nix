{ lib, ... }:
{
  home.username = lib.mkForce "james";
  home.homeDirectory = lib.mkForce "/Users/james";
  home.stateVersion = "26.05";
  programs.home-manager.enable = true;

  imports = [
    ./modules/home-manager

    ./packages.nix
    ./fonts.nix
    ./files.nix
    ./envs.nix
    ./emacs.nix
    ./term.nix
    ./mail.nix
    ./git.nix
    ./gpg.nix
    ./rest.nix
    ./neovim.nix
  ];
}
