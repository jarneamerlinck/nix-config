{ config, ... }:
{
  sops.secrets."newt_host/env" = {
    sopsFile = ../../${config.networking.hostName}/secrets.yml;
  };
  services.newt = {
    enable = true;
    environmentFile = config.sops.secrets."newt_host/env".path;
  };
}
