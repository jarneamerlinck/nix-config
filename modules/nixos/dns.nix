{ config, lib, ... }:

{
  options.networkDNS = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    description = "DNS servers for static setups.";
  };
}
