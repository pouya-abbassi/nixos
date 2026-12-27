{
  pkgs,
  lib,
  st,
  hiddify,
  ...
}:

{
  home.username = "pouya";
  home.homeDirectory = "/home/pouya";
  home.enableNixpkgsReleaseCheck = false;

  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    # utils
    ack
    aria2
    asusctl
    bat
    bc
    btop
    cliphist
    dig
    ffmpeg
    file
    git
    gnupg
    hdparm
    htop
    iotop
    jcal
    jq
    killall
    lsof
    mlocate
    mtr
    musikcube
    netcat
    nethogs
    nix-tree
    noti
    papeer
    parted
    pass
    pciutils
    pinentry-curses
    ripgrep
    shellcheck
    smartmontools
    sshfs
    # terraform
    tldr
    traceroute
    tree
    udiskie
    udisks
    unzip
    usbutils
    v2raya
    v2rayn
    wget
    whois
    xhost
    zip
    zsh
    zsh-autosuggestions
    zsh-syntax-highlighting

    # desktop
    hyprland
    hyprlock
    hyprpaper
    hyprshot
    libnotify
    networkmanagerapplet
    nvtopPackages.amd
    rofi
    swaynotificationcenter
    wl-clipboard
    wlsunset

    # gui
    amnezia-vpn
    pkgsRocm.blender
    calibre
    evince
    ffmpegthumbnailer
    gimp
    gnome-disk-utility
    gparted
    hiddify
    inkscape
    kdePackages.ark
    ledger-live-desktop
    libreoffice
    kdePackages.dolphin
    kdePackages.filelight
    kdePackages.qt6ct
    kdePackages.skanlite
    loupe
    lxappearance
    pavucontrol
    proton-vpn
    slack
    spotify
    st
    sublime4
    telegram-desktop
    terminator
    thunderbird
    vlc
    zafiro-icons

    # browsers
    chromium
    firefox
    librewolf
    zeal
  ];

  programs = {
    zsh = {
      enable = true;
      autocd = true;
      defaultKeymap = "emacs";
      oh-my-zsh.enable = true;
      sessionVariables = {
        EDITOR = "vim";
      };
    };

    tmux = {
      enable = true;
      terminal = "tmux-256color";
      historyLimit = 100000;
      keyMode = "emacs";
      baseIndex = 1;
      plugins = (
        with pkgs.tmuxPlugins;
        [
          {
            plugin = jump;
          }
          {
            plugin = tmux-thumbs;
            extraConfig = ''
              set -g @thumbs-key t
              set -g @thumbs-unique enabled
              set -g @thumbs-command 'echo -n {} | wl-copy'
            '';
          }
          {
            plugin = nord;
            extraConfig = ''
              set -g @plugin "arcticicestudio/nord-tmux"
            '';
          }
        ]
      );
      extraConfig = ''
        bind  c  new-window      -c "#{pane_current_path}"
        bind  %  split-window -h -c "#{pane_current_path}"
        bind '"' split-window -v -c "#{pane_current_path}"
        set -g renumber-windows on
        set -s set-clipboard off
        set -s copy-command 'wl-copy'
      '';
    };

    fg42 = {
      enable = true;
      extraModules = [
        {
          fg42.fonts = [
            pkgs.udev-gothic-nf
          ];

          fg42.font = {
            name = "JetBrainsMono Nerd Font";
            size = 11;
          };
        }
      ];
    };

    vim = {
      enable = true;
      extraConfig = builtins.readFile ../common/vimrc;
    };

    waybar = {
      enable = true;
      settings = import ./waybar/config.nix;
      style = builtins.readFile ./waybar/style.css;
    };

    hyprlock = {
      enable = true;
      settings = import ./hypr/hyprlock.nix;
    };

    direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
    };

    obs-studio = {
      enable = true;
      plugins = with pkgs.obs-studio-plugins; [
        obs-backgroundremoval
      ];
    };

    home-manager.enable = true;
  };

  wayland.windowManager.hyprland = {
    enable = true;
    settings = lib.mkForce (import ./hypr/hyprland.nix { inherit lib; });
    xwayland.enable = true;
  };

  services = {
    hyprpaper = {
      enable = true;
      settings = import ./hypr/hyprpaper.nix;
    };

    hypridle = {
      enable = true;
      settings = import ./hypr/hypridle.nix;
    };

    gnome-keyring.enable = true;

    mpris-proxy.enable = true;

    kdeconnect = {
      enable = true;
      indicator = true;
    };
  };

  homeage = {
    identityPaths = [ "~/.ssh/id_ed25519" ];
    installationType = "activation";

    file."noti" = {
      source = ../secrets/noti.age;
      symlinks = [ "/home/pouya/.config/noti.yaml" ];
    };
  };

}
