{ pkgs, ... }:
{
  home.packages = with pkgs; [
    winbox
  ];
}
