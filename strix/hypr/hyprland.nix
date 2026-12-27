{ lib, ... }:
let
  inline = lib.generators.mkLuaInline;

  modKey = key: inline ''"SUPER + ${key}"'';

  mkBind = key: dispatcher: {
    _args = [
      key
      (inline dispatcher)
    ];
  };

  mkMouseBind = key: dispatcher: {
    _args = [
      key
      (inline dispatcher)
      { mouse = true; }
    ];
  };

in
{
  # See https://wiki.hyprland.org/Configuring/Monitors/
  #monitor=,preferred,auto,auto
  #monitor=DP-1, 1920x1200, 320x0, 1
  monitor = [
    {
      output = "HDMI-A-1";
      mode = "3440x1440";
      position = "0x0";
      scale = 1;
    }
    {
      output = "DP-1";
      mode = "3440x1440";
      position = "0x0";
      scale = 1;
    }
    {
      output = "eDP-1";
      mode = "2560x1440";
      position = "3440x0";
      scale = 1;
    }
  ];

  # See https://wiki.hyprland.org/Configuring/Keywords/ for more
  on = {
    _args = [
      "hyprland.start"
      (lib.generators.mkLuaInline ''
        function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("nm-applet")
        hl.exec_cmd("hyprpaper")
        hl.exec_cmd("swaync")
        hl.exec_cmd("udiskie")
        hl.exec_cmd("librewolf")
        hl.exec_cmd("wl-paste --watch cliphist store")
        hl.exec_cmd("wlsunset -l 35 -L 51")
        end
      '')
    ];
  };

  config = {
    cursor = {
      hide_on_key_press = true;
    };

    # see https://wiki.hyprland.org/configuring/variables/ for more
    decoration = {
      rounding = 10;
      blur = {
        enabled = false;
        size = 3;
        passes = 1;
      };

      shadow = {
        range = 4;
        render_power = 3;
        color = "rgba(1a1a1aee)";
      };
    };

    # See https://wiki.hyprland.org/Configuring/Dwindle-Layout/ for more
    dwindle = {
      preserve_split = true; # you probably want this
    };

    # See https://wiki.hyprland.org/Configuring/Variables/ for more
    general = {
      gaps_in = 5;
      gaps_out = 10;
      border_size = 2;
      col = {
        active_border = {
          colors = [
            "rgba(33ccffff)"
            "rgba(00ff99ff)"
          ];
        };
        inactive_border = "rgba(595959aa)";
      };

      resize_on_border = false;

      layout = "dwindle";

      # Please see https://wiki.hyprland.org/Configuring/Tearing/ before you turn this on
      allow_tearing = false;
    };

    # For all categories, see https://wiki.hyprland.org/Configuring/Variables/
    input = {
      kb_layout = "us,ir";
      kb_variant = "dvorak,";
      kb_model = "";
      kb_options = "grp:shifts_toggle";
      kb_rules = "";
      numlock_by_default = true;

      follow_mouse = 1;

      touchpad = {
        natural_scroll = false;
      };

      sensitivity = 0; # -1.0 to 1.0, 0 means no modification.
    };

    # See https://wiki.hyprland.org/Configuring/Master-Layout/ for more
    master = {
      new_status = "master";
    };
  };

  # See https://wiki.hypr.land/Configuring/Gestures/ for more
  gesture = {
    fingers = 3;
    direction = "horizontal";
    action = "workspace";
  };

  # some default animations, see https://wiki.hyprland.org/configuring/animations/ for more
  # Bezier curves and springs
  curve = [
    {
      _args = [
        "easeOutQuint"
        {
          type = "bezier";
          points = [
            [
              0.23
              1
            ]
            [
              0.32
              1
            ]
          ];
        }
      ];
    }
    {
      _args = [
        "easeInOutCubic"
        {
          type = "bezier";
          points = [
            [
              0.65
              0.05
            ]
            [
              0.36
              1
            ]
          ];
        }
      ];
    }
    {
      _args = [
        "linear"
        {
          type = "bezier";
          points = [
            [
              0
              0
            ]
            [
              1
              1
            ]
          ];
        }
      ];
    }
    {
      _args = [
        "almostLinear"
        {
          type = "bezier";
          points = [
            [
              0.5
              0.5
            ]
            [
              0.75
              1
            ]
          ];
        }
      ];
    }
    {
      _args = [
        "quick"
        {
          type = "bezier";
          points = [
            [
              0.15
              0
            ]
            [
              0.1
              1
            ]
          ];
        }
      ];
    }
    {
      _args = [
        "easy"
        {
          type = "spring";
          mass = 1;
          stiffness = 238.1191;
          damping = 24.21279333;
        }
      ];
    }
  ];

  # Animations
  animation = [
    {
      leaf = "global";
      enabled = true;
      speed = 10;
      bezier = "default";
    }
    {
      leaf = "border";
      enabled = true;
      speed = 5.39;
      bezier = "easeOutQuint";
    }
    {
      leaf = "windows";
      enabled = true;
      speed = 4.79;
      spring = "easy";
    }
    {
      leaf = "windowsIn";
      enabled = true;
      speed = 4.1;
      spring = "easy";
      style = "popin 87%";
    }
    {
      leaf = "windowsOut";
      enabled = true;
      speed = 1.49;
      bezier = "linear";
      style = "popin 87%";
    }
    {
      leaf = "fadeIn";
      enabled = true;
      speed = 1.73;
      bezier = "almostLinear";
    }
    {
      leaf = "fadeOut";
      enabled = true;
      speed = 1.46;
      bezier = "almostLinear";
    }
    {
      leaf = "fade";
      enabled = true;
      speed = 3.03;
      bezier = "quick";
    }
    {
      leaf = "layers";
      enabled = true;
      speed = 3.81;
      bezier = "easeOutQuint";
    }
    {
      leaf = "layersIn";
      enabled = true;
      speed = 4;
      bezier = "easeOutQuint";
      style = "fade";
    }
    {
      leaf = "layersOut";
      enabled = true;
      speed = 1.5;
      bezier = "linear";
      style = "fade";
    }
    {
      leaf = "fadeLayersIn";
      enabled = true;
      speed = 1.79;
      bezier = "almostLinear";
    }
    {
      leaf = "fadeLayersOut";
      enabled = true;
      speed = 1.39;
      bezier = "almostLinear";
    }
    {
      leaf = "workspaces";
      enabled = true;
      speed = 1.94;
      bezier = "almostLinear";
      style = "slide";
    }
    {
      leaf = "workspacesIn";
      enabled = true;
      speed = 1.21;
      bezier = "almostLinear";
      style = "slide";
    }
    {
      leaf = "workspacesOut";
      enabled = true;
      speed = 1.94;
      bezier = "almostLinear";
      style = "slide";
    }
    {
      leaf = "zoomFactor";
      enabled = true;
      speed = 7;
      bezier = "quick";
    }
  ];

  # Example windowrule v1
  # windowrule = float, ^(kitty)$
  # Example windowrule v2
  # windowrule = float,class:^(kitty)$,title:^(kitty)$
  # See https://wiki.hyprland.org/Configuring/Window-Rules/ for more
  # windowrule = "match:class *, suppress_event maximize"; # You'll probably like this.

  env = [
    {
      _args = [
        "XCURSOR_SIZE"
        "24"
      ];
    }
    {
      _args = [
        "QT_QPA_PLATFORMTHEME"
        "qt5ct"
      ];
    }
  ];

  # Example binds, see https://wiki.hyprland.org/Configuring/Binds/ for more
  # Keybindings
  bind = [
    # Applications
    (mkBind (modKey "RETURN") ''hl.dsp.exec_cmd("st tmux")'')
    (mkBind (modKey "Q") "hl.dsp.window.close()")
    (mkBind (modKey "E") ''hl.dsp.exec_cmd("thunar")'')
    (mkBind (modKey "SPACE") "hl.dsp.window.float({ action = 'toggle' })")
    (mkBind (modKey "D") ''hl.dsp.exec_cmd("rofi -show drun -show-icons -theme arthur")'')
    (mkBind (modKey "C") ''hl.dsp.exec_cmd("cliphist list | rofi -dmenu -theme arthur | cliphist decode | wl-copy")'')
    (mkBind (modKey "N") ''hl.dsp.exec_cmd("swaync-client -t")'')
    (mkBind (modKey "V") ''hl.dsp.layout("togglesplit")'')
    (mkBind (modKey "W") "hl.dsp.window.fullscreen({ action = 'toggle' })")
    (mkBind "PRINT" ''hl.dsp.exec_cmd("hyprshot -m output --clipboard-only")'')
    (mkBind (modKey "DELETE") ''hl.dsp.exec_cmd("hyprlock")'')

    # Move focus
    (mkBind (modKey "LEFT") ''hl.dsp.focus({ direction = "l" })'')
    (mkBind (modKey "H") ''hl.dsp.focus({ direction = "l" })'')
    (mkBind (modKey "RIGHT") ''hl.dsp.focus({ direction = "r" })'')
    (mkBind (modKey "L") ''hl.dsp.focus({ direction = "r" })'')
    (mkBind (modKey "UP") ''hl.dsp.focus({ direction = "u" })'')
    (mkBind (modKey "K") ''hl.dsp.focus({ direction = "u" })'')
    (mkBind (modKey "DOWN") ''hl.dsp.focus({ direction = "d" })'')
    (mkBind (modKey "J") ''hl.dsp.focus({ direction = "d" })'')

    # Move focused window
    (mkBind (modKey "SHIFT + LEFT") ''hl.dsp.window.move({ direction = "l" })'')
    (mkBind (modKey "SHIFT + H") ''hl.dsp.window.move({ direction = "l" })'')
    (mkBind (modKey "SHIFT + RIGHT") ''hl.dsp.window.move({ direction = "r" })'')
    (mkBind (modKey "SHIFT + L") ''hl.dsp.window.move({ direction = "r" })'')
    (mkBind (modKey "SHIFT + UP") ''hl.dsp.window.move({ direction = "u" })'')
    (mkBind (modKey "SHIFT + K") ''hl.dsp.window.move({ direction = "u" })'')
    (mkBind (modKey "SHIFT + DOWN") ''hl.dsp.window.move({ direction = "d" })'')
    (mkBind (modKey "SHIFT + J") ''hl.dsp.window.move({ direction = "d" })'')

    # Switch workspaces
    (mkBind (modKey "1") "hl.dsp.focus({ workspace = 1 })")
    (mkBind (modKey "2") "hl.dsp.focus({ workspace = 2 })")
    (mkBind (modKey "3") "hl.dsp.focus({ workspace = 3 })")
    (mkBind (modKey "4") "hl.dsp.focus({ workspace = 4 })")
    (mkBind (modKey "5") "hl.dsp.focus({ workspace = 5 })")
    (mkBind (modKey "6") "hl.dsp.focus({ workspace = 6 })")
    (mkBind (modKey "7") "hl.dsp.focus({ workspace = 7 })")
    (mkBind (modKey "8") "hl.dsp.focus({ workspace = 8 })")
    (mkBind (modKey "9") "hl.dsp.focus({ workspace = 9 })")
    (mkBind (modKey "0") "hl.dsp.focus({ workspace = 10 })")

    # Move active window to workspace
    (mkBind (modKey "SHIFT + 1") "hl.dsp.window.move({ workspace = 1 })")
    (mkBind (modKey "SHIFT + 2") "hl.dsp.window.move({ workspace = 2 })")
    (mkBind (modKey "SHIFT + 3") "hl.dsp.window.move({ workspace = 3 })")
    (mkBind (modKey "SHIFT + 4") "hl.dsp.window.move({ workspace = 4 })")
    (mkBind (modKey "SHIFT + 5") "hl.dsp.window.move({ workspace = 5 })")
    (mkBind (modKey "SHIFT + 6") "hl.dsp.window.move({ workspace = 6 })")
    (mkBind (modKey "SHIFT + 7") "hl.dsp.window.move({ workspace = 7 })")
    (mkBind (modKey "SHIFT + 8") "hl.dsp.window.move({ workspace = 8 })")
    (mkBind (modKey "SHIFT + 9") "hl.dsp.window.move({ workspace = 9 })")
    (mkBind (modKey "SHIFT + 0") "hl.dsp.window.move({ workspace = 10 })")

    # Special workspace (scratchpad)
    (mkBind (modKey "S") ''hl.dsp.workspace.toggle_special("magic")'')
    (mkBind (modKey "SHIFT + S") ''hl.dsp.window.move({ workspace = "special:magic" })'')

    # Scroll through workspaces
    (mkMouseBind (modKey "mouse_down") ''hl.dsp.focus({ workspace = "e+1" })'')
    (mkMouseBind (modKey "mouse_up") ''hl.dsp.focus({ workspace = "e-1" })'')

    (mkMouseBind (modKey "mouse:272") "hl.dsp.window.drag()")
    (mkMouseBind (modKey "mouse:273") "hl.dsp.window.resize()")
  ];
}
