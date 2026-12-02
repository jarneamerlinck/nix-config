{ pkgs, ... }:
{
  home.packages = with pkgs; [
    yt-dlp
    audacity
    picard
  ];
}
