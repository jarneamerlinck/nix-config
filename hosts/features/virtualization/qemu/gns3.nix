{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    gns3-gui
    gns3-server
  ];
  services.gns3-server = {
    enable = true;
  };
}
