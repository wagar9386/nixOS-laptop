{ ... }:

{
  virtualisation.oci-containers.containers = {
    minecraft = {
      autoStart = false;
      image = "docker.io/itzg/minecraft-server:java21";
      ports = [ "25565:25565" ];
      volumes = [ "/var/lib/minecraft:/data" ];
      extraOptions = [ "--stop-timeout=90" ];
      environment = {
        EULA = "TRUE";
        TYPE = "MODRINTH";
        MODRINTH_MODPACK = "better-adventures-plus-plus";
        MODRINTH_VERSION = "1.3.0";
        VERSION = "1.21.11";
        MEMORY = "8G";
        ONLINE_MODE = "FALSE";
        ENABLE_WHITELIST = "TRUE";
        ENFORCE_WHITELIST = "TRUE";
        VIEW_DISTANCE = "12";
        SIMULATION_DISTANCE = "8";
        DIFFICULTY = "hard";
        MODE = "survival";
        MOTD = "guiu indi"
          };
      };

      playit = {
        autoStart = false;
        image = "ghcr.io/playit-cloud/playit-agent:2.1";
        environmentFiles = [ "/var/lib/playit.env" ];
        extraOptions = [ "--network=host" ];
      };
    };

    environment.shellAliases = {
      mc-on = "sudo systemctl start docker-minecraft docker-playit";
      mc-off = "sudo systemctl stop docker-playit docker-minecraft";
      mc-log = "journalctl -fu docker-minecraft";
    };

    networking.firewall.allowedTCPPorts = [ 25565 ];
  }
