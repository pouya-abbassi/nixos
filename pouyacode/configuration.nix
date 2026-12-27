{ config, pkgs, ... }:

{
  imports = [
    ../common/configuration.nix
    ../modules/snowflake.nix
    ./hardware-configuration.nix
    ./nginx.nix
  ];

  networking = {
    nameservers = [
      "2a07:a8c0::4a:d65b"
      "2a07:a8c1::4a:d65b"
      "45.90.28.40"
      "45.90.30.40"
    ];
    hostName = "pouyacode";
    domain = "pouyacode.net";
    defaultGateway6 = {
      address = "2001:41d0:801:2000::1";
      interface = "ens3";
    };
    interfaces."ens3".ipv6 = {
      addresses = [
        {
          address = "2001:41d0:801:2000::57d3";
          prefixLength = 64;
        }
      ];
    };
    nat = {
      enable = true;
      enableIPv6 = true;
      externalInterface = "ens3";
      internalInterfaces = [ "wg0" ];
    };
    firewall = {
      allowedTCPPorts = [
        80
        443
        7890 # GoAccess
      ];
    };
  };

  age = {
    identityPaths = [ "/root/.ssh/id_ed25519" ];
    secrets = {
      wg-server.file = ../secrets/wg-server.age;
    };
  };

  networking.wireguard.interfaces = {
    wg0 = {
      ips = [
        "10.100.0.1/24"
        "fd0d:86fa:c3bc::1/64"
      ];
      listenPort = 51820;

      postSetup = ''
        ${pkgs.iptables}/bin/iptables -t nat -A POSTROUTING -s 10.100.0.0/24 -o ens3 -j MASQUERADE
        ${pkgs.iptables}/bin/ip6tables -t nat -A POSTROUTING -s fd0d:86fa:c3bc::/64 -o ens3 -j MASQUERADE
      '';
      postShutdown = ''
        ${pkgs.iptables}/bin/iptables -t nat -D POSTROUTING -s 10.100.0.0/24 -o ens3 -j MASQUERADE
        ${pkgs.iptables}/bin/ip6tables -t nat -D POSTROUTING -s fd0d:86fa:c3bc::/64 -o ens3 -j MASQUERADE
      '';

      privateKeyFile = config.age.secrets.wg-server.path;

      peers = [
        {
          name = "laptop";
          publicKey = "iP0f5LZ37LzUsn2PKRknj15zcY/dMZXVZNXl+TNnRhk=";
          allowedIPs = [
            "10.100.0.2/32"
            "fd0d:86fa:c3bc::2/64"
          ];
        }
        {
          name = "phone";
          publicKey = "S02fBhnlSADsPQ9CF4WdcbTvf/ePtiFlb8T3bTZmgTA=";
          allowedIPs = [
            "10.100.0.3/32"
            "fd0d:86fa:c3bc::3/64"
          ];
        }
      ];
    };
  };

  services = {
    fail2ban = {
      jails = {
        ngnix-url-probe.settings = {
          enabled = true;
          filter = "nginx-url-probe";
          logpath = "/var/log/nginx/access.log";
          backend = "auto";
          maxretry = 5;
          findtime = 600;
        };
      };
    };
    doh-server = {
      enable = true;
      settings = {
        upstream = [
          "udp:[2a07:a8c0::4a:d65b]:53"
          "udp:[2a07:a8c1::4a:d65b]:53"
        ];
      };
    };
  };

  environment.etc = {
    "fail2ban/filter.d/nginx-url-probe.local".text = pkgs.lib.mkDefault (
      pkgs.lib.mkAfter ''
        [Definition]
        failregex = ^<HOST>.*(GET /(wp-|admin|boaform|phpmyadmin|\.env|\.git|\.php|\.cgi-bin|xmlrpc)|\.(dll|so|cfm|asp)|(\?|&)(=PHPB8B5F2A0-3C92-11d3-A3A9-4C7B08C10000|=PHPE9568F36-D428-11d2-A769-00AA001ACF42|=PHPE9568F35-D428-11d2-A769-00AA001ACF42|=PHPE9568F34-D428-11d2-A769-00AA001ACF42)|\\x[0-9a-zA-Z]{2})
      ''
    );
  };

  users.users.pouya = {
    isNormalUser = true;
    description = "Pouya";
  };

  environment.systemPackages = with pkgs; [
    bat
    git
    goaccess
    tmux
    vim
  ];

  system.stateVersion = "26.05";
}
