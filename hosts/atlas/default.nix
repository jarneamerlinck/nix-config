{ inputs, ... }:
{
  imports = [

    # inputs.hardware.nixosModules.common-cpu-amd
    # inputs.hardware.nixosModules.common-gpu-amd
    inputs.hardware.nixosModules.common-gpu-nvidia
    inputs.hardware.nixosModules.common-pc-ssd

    ./hardware-configuration.nix

    # For the raid 10 as it's not supported by disko we need to add the other disks to the system after the installer is done

    ../features/disks/boot_custom_nas.nix

    # ../common/disko/boot_custom_nas.nix

    ../base
    ../base/users/eragon
    ../features/disks/wd-decrypt.nix

    ## Display server
    ../features/desktop/xserver.nix
    ../features/desktop/wayland.nix

    ## Display Managers
    ../features/desktop/greetd.nix

    ## Desktop environments / Window Managers
    ../features/desktop/pipewire.nix

    ## Services items
    # ../features/services/unattended-upgrades.nix
    ../features/services/syncthing_server.nix
    # ../features/services/forgejo-runner.nix
    ../features/services/pangolin_tunnel.nix

    ../features/virtualization/incus
    ../features/virtualization/docker
    ../features/virtualization/docker/traefik.nix
    ../features/virtualization/qemu
    ../features/virtualization/docker/services/pangolin_tunnel.nix

    ../features/virtualization/docker/services/s3.nix
    ../features/virtualization/docker/services/dockhand.nix
    ../features/virtualization/docker/services/hawser.nix
    ../features/virtualization/docker/services/cloudflare_tunnel.nix
    ../features/virtualization/docker/services/rss_feed.nix
    ../features/virtualization/docker/services/wiki.nix
    ../features/virtualization/docker/services/firefly.nix

    ../features/virtualization/docker/services/music.nix
    ../features/virtualization/docker/services/memos.nix
    ../features/virtualization/docker/services/openwebui.nix
    ../features/virtualization/docker/services/immich.nix
    ../features/virtualization/docker/services/forgejo.nix
    ../features/virtualization/docker/services/project.nix

    # smart tools
    ../features/virtualization/docker/services/search.nix
    ../features/virtualization/docker/services/bookmarks.nix
    ../features/virtualization/docker/services/releases.nix
    ../features/virtualization/docker/services/portal.nix

  ];

  networking = {
    hostName = "atlas";
    useDHCP = true;
  };

  system.stateVersion = "26.05";
}
