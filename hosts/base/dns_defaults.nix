{
  pkgs,
  config,
  ...
}:
{
  networkDNS = [
    "9.9.9.9" # Quad9
    "86.54.11.1" # https://joindns4.eu/for-public
  ];
}
