{ pkgs, ... }:
{
  home.packages = with pkgs; [
    librecad
  ];
}
