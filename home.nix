{ config, pkgs, hyprland, ... }:

let
  cascade-src = pkgs.fetchFromGitHub {
    owner = "Masacaai";
    repo = "cascade";
    rev = "main";
    sha256 = "sha256-iN/XkLabm87TiwgFQrQG4QgVlxtyKPdYk7ICkQ8Q66c=";
  };

in
{
  # Basic home-manager config
  home.username = "masacaai";
  home.homeDirectory = "/home/masacaai";

  # Packages
  home.packages = with pkgs; [
    # Terminal & Shell
    alacritty
    neofetch
    
    # Fonts
    font-awesome

    # Icons
    candy-icons

    # Browsers
    firefox
    
    # Games
    prismlauncher

    # CLI Tools
    ripgrep
    fd
    eza
    bat
    fzf

    # Wayland Utilities
    hyprlock
    waybar
    swaybg
    wofi
    cliphist
    pulseaudio
    brightnessctl
    killall
    libnotify
    gnome-keyring
    libsecret
    dunst
    grim    # Screenshots
    slurp   # Screen area selection
    wl-clipboard

    # System Monitoring
    btop
    
    # Development
    direnv
    nix-direnv
  ];
  
  # Enable fonts
  fonts.fontconfig.enable = true;
  
  # Home variables
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  home.pointerCursor = {
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
  };

  gtk = {
    enable = true;
    theme = {
      name = "Catppuccin-Mocha-Standard-Blue-Dark";
      package = pkgs.catppuccin-gtk.override {
        accents = [ "blue" ];
        variant = "mocha";
      };
    };
    
    iconTheme = {
      name = "candy-icons";
      package = pkgs.candy-icons;
    };

    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };

  programs.firefox = {
    enable = true;
    
    profiles = {
      "masacaai" = {
        id = 0;
        isDefault = true;
        
        settings = {
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          "svg.context-properties.content.enabled" = true;
          "layout.css.color-mix.enabled" = true;
          "layout.css.backdrop-filter.enabled" = true;
        };
        
        userChrome = builtins.readFile "${cascade-src}/chrome/userChrome.css"; 
      };
    };
  };

  home.file.".mozilla/firefox/masacaai/chrome/includes" = {
    source = "${cascade-src}/chrome/includes";
    recursive = true;
  };
  
  # Wofi
  programs.wofi = {
    enable = true;
    settings = {
      width = 600;
      height = 400;
      location = "center";
      show = "drun";
      prompt = "Search...";
      filter_rate = 100;
      allow_markup = true;
      no_actions = true;
      halign = "fill";
      orientation = "vertical";
      content_halign = "fill";
      insensitive = true;
      allow_images = true;
      image_size = 40;
      gtk_dark = true;
    };
    
    style = ''
      window {
        background-color: rgba(10, 10, 20, 0.85);
        border: 2px solid rgba(0, 217, 255, 0.3);
        border-radius: 12px;
      }
  
      #input {
        background-color: rgba(20, 20, 40, 0.6);
        border: 1px solid rgba(0, 217, 255, 0.2);
        border-radius: 8px;
        padding: 8px 12px;
        margin: 10px;
        color: #ffffff;
      }
  
      #input:focus {
        border-color: rgba(0, 217, 255, 0.6);
      }
  
      #inner-box {
        background-color: transparent;
      }
  
      #outer-box {
        background-color: transparent;
        padding: 10px;
      }
  
      #scroll {
        background-color: transparent;
      }
  
      #entry {
        background-color: transparent;
        padding: 8px 12px;
        border-radius: 6px;
        color: #ffffff;
      }
  
      #entry:selected {
        background: linear-gradient(90deg, rgba(0, 217, 255, 0.3), rgba(255, 27, 141, 0.3));
        border-left: 3px solid #00d9ff;
      }
  
      #text {
        color: #ffffff;
        margin-left: 12px;
      }
  
      #entry:selected #text {
        color: #00d9ff;
        font-weight: bold;
      }
    '';
  }; 

  # Keyring
  services.gnome-keyring = {
    enable = true;
    components = ["secrets"];
  };
  
  # Dunst
  services.dunst = {
    enable = true;
    
    settings = {
      global = {
        monitor = 0;
        follow = "mouse";
        width = 300;
        height = "(0, 300)";
        origin = "top-right";
        offset = "(10, 50)";
        
        scale = 0;
        notification_limit = 5;
        
        progress_bar = true;
        progress_bar_height = 10;
        progress_bar_frame_width = 1;
        progress_bar_min_width = 150;
        progress_bar_max_width = 300;
        
        indicate_hidden = true;
        transparency = 15;
        separator_height = 2;
        padding = 12;
        horizontal_padding = 12;
        text_icon_padding = 0;
        frame_width = 2;
        frame_color = "#7dd3fc";
        separator_color = "frame";
        
        sort = true;
        idle_threshold = 120;
        
        font = "JetBrains Mono 11";
        line_height = 0;
        markup = "full";
        format = "<b>%s</b>\n%b";
        alignment = "left";
        vertical_alignment = "center";
        show_age_threshold = 60;
        
        ellipsize = "middle";
        ignore_newline = false;
        stack_duplicates = true;
        hide_duplicate_count = false;
        show_indicators = true;
        
        icon_position = "left";
        min_icon_size = 32;
        max_icon_size = 64;
        
        sticky_history = true;
        history_length = 20;
        
        browser = "firefox";
        always_run_script = true;
        mouse_left_click = "close_current";
        mouse_middle_click = "do_action, close_current";
        mouse_right_click = "close_all";
      };
      
      urgency_low = {
        background = "#0a0a14";
        foreground = "#d5e5ea";
        frame_color = "#7dd3fc";
        timeout = 5;
      };
      
      urgency_normal = {
        background = "#1a1a2e";
        foreground = "#d5e5ea";
        frame_color = "#7dd3fc";
        timeout = 10;
      };
      
      urgency_critical = {
        background = "#1a1a2e";
        foreground = "#f472b6";
        frame_color = "#f472b6";
        timeout = 0;
      };
    };
  };

  # Alacritty
  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        opacity = 0.85;
        padding = {
          x = 10;
          y = 10;
        };
      };
      colors = {
        primary = {
          background = "#0a0a14";
          foreground = "#d5e5ea";  # Softer white
        };
        
        cursor = {
          text = "#0a0a14";
          cursor = "#7dd3fc";  # Pastel cyan
        };
        
        normal = {
          black = "#1a1a2e";
          red = "#f472b6";      # Soft pink
          green = "#86efac";    # Mint green
          yellow = "#fde68a";   # Cream yellow
          blue = "#7dd3fc";     # Sky blue
          magenta = "#c084fc";  # Lavender
          cyan = "#a5f3fc";     # Aqua pastel
          white = "#d5e5ea";
        };
        
        bright = {
          black = "#4a4a6a";
          red = "#fda4d4";      # Light rose
          green = "#bbf7d0";    # Pale green
          yellow = "#fef3c7";   # Light cream
          blue = "#bae6fd";     # Baby blue
          magenta = "#e9d5ff";  # Pale purple
          cyan = "#cffafe";     # Ice blue
          white = "#f8fafc";
        };
      };
    };
  };

  # Git 
  programs.git = {
    enable = true;
    settings = {
      user.name = "Masacaai";
      user.email = "mohammed-shaik@outlook.com";
      init.defaultBranch = "main";
      core.editor = "nvim"; 
    };
  };

  # VSCode
  programs.vscode = {
    enable = true;
    profiles.default.extensions = with pkgs.vscode-extensions; [
      dracula-theme.theme-dracula
      vscodevim.vim
      yzhang.markdown-all-in-one
    ];
  };

  # ZSH
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";
      plugins = [ "git" "sudo" ];
    };

    shellAliases = {
      ll = "eza -la";
      cat = "bat";
      svim = "sudoedit";
      rebuild = "sudo nixos-rebuild switch --flake /etc/nixos#g14";
      update = "cd /etc/nixos && sudo nix flake update && sudo nixos-rebuild switch --flake /etc/nixos#g14";
      trash = "sudo nix-collect-garbage --delete-old";
      bye = "sudo shutdown now";
    };
    
    profileExtra = ''
      if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
        exec Hyprland
      fi
    '';
  };

  # Neovim
  programs.neovim = {
    enable = true;
    vimAlias = true;
    viAlias = true;
    extraConfig = ''
      set number
      set expandtab
      set smartindent
      set mouse=a
      set clipboard=unnamedplus
      set ignorecase
      set smartcase
      set cursorline
      set termguicolors
      set scrolloff=8

      " Custom colorscheme
      hi clear
      if exists("syntax_on")
        syntax reset
      endif
      
      " UI Elements
      hi Normal guifg=#d5e5ea guibg=#0a0a14
      hi CursorLine guibg=#1a1a2e
      hi CursorLineNr guifg=#7dd3fc guibg=#1a1a2e gui=bold
      hi LineNr guifg=#4a4a6a
      hi Visual guibg=#2a2a4e
      
      " Syntax
      hi Comment guifg=#4a4a6a gui=italic
      hi String guifg=#86efac
      hi Number guifg=#fde68a
      hi Function guifg=#7dd3fc
      hi Keyword guifg=#c084fc
      hi Type guifg=#f472b6
      hi Constant guifg=#fda4d4
      hi Operator guifg=#a5f3fc
      hi Identifier guifg=#d5e5ea
      
      " Search
      hi Search guifg=#0a0a14 guibg=#7dd3fc
      hi IncSearch guifg=#0a0a14 guibg=#f472b6
    '';
  };
  
  # Enable ollama
  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;
  };

  # Hyprlock
  programs.hyprlock = {
    enable = true;
    
    settings = {
      general = {
        disable_loading_bar = true;
        hide_cursor = true;
        grace = 0;
        no_fade_in = false;
      };
      
      background = [
        {
          path = "/etc/nixos/wallpapers/skyline.jpg";
          blur_passes = 3;
          blur_size = 8;
        }
      ];
      
      input-field = [
        {
          size = "600, 80";
          position = "0, -80";
          monitor = "";
          dots_center = true;
          fade_on_empty = false;
          font_color = "rgb(d5e5ea)";
          inner_color = "rgb(1a1a2e)";
          outer_color = "rgb(7dd3fc)";
          outline_thickness = 2;
          placeholder_text = "<span foreground='##4a4a6a'>Enter Password...</span>";
          shadow_passes = 2;
        }
      ];
      
      label = [
        # Time
        {
          text = "cmd[update:1000] echo \"<span foreground='##7dd3fc'>$(date +'%H:%M')</span>\"";
          font_size = 120;
          font_family = "JetBrains Mono";
          position = "0, 300";
          halign = "center";
          valign = "center";
        }
        # Date
        {
          text = "cmd[update:1000] echo \"<span foreground='##d5e5ea'>$(date +'%A, %B %d')</span>\"";
          font_size = 24;
          font_family = "JetBrains Mono";
          position = "0, 200";
          halign = "center";
          valign = "center";
        }
      ];
    };
  };

  # Screen lock on idle
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "loginctl lock-session";
      };

      listener = [
        {
          timeout = 300;    # 5 minutes
          on-timeout = "hyprlock";
	}
	{
          timeout = 600;    # 10 minutes
          on-timeout = "hyprctl dispatch dpms off";
          on-resume = "hyprctl dispatch dpms on";

	}
      ];
    };
  };

  # Hyprland
  wayland.windowManager.hyprland = {
    enable = true;

    settings = {
      "$mod" = "SUPER";

      # Monitor - adjust for G14's 3K OLED
      monitor = "eDP-1,2880x1800@120,0x0,2";

      # Startup
      exec-once = [
        "waybar"
        "dunst"
	"swaybg -i /etc/nixos/wallpapers/skyline.jpg"
        "wl-paste --watch cliphist store"
        "gnome-keyring-daemon --start --components=secrets"
      ];   

      # Input
      input = {
        kb_layout = "us";
        follow_mouse = 1;
        touchpad = {
          natural_scroll = true;
        };     
      };
      
      # Keybinds
      bind = [
        # Basics
        "$mod, Return, exec, alacritty"
        "$mod, Q, killactive"
        "$mod, V, togglefloating"
        "$mod, R, exec, wofi --show drun"
        "$mod, P, pseudo"
        "$mod, J, togglesplit"
        "$mod, F, fullscreen"
	"$mod, L, exec, hyprlock"

        # Move focus
        "$mod, left, movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up, movefocus, u"
        "$mod, down, movefocus, d"

        # Workspaces
        "$mod, 1, workspace, 1"
        "$mod, 2, workspace, 2"
        "$mod, 3, workspace, 3"
        "$mod, 4, workspace, 4"
        "$mod, 5, workspace, 5"
        "$mod, 6, workspace, 6"
        "$mod, 7, workspace, 7"
        "$mod, 8, workspace, 8"
        "$mod, 9, workspace, 9"
        "$mod, 0, workspace, 10"

        # Move window to workspace
        "$mod SHIFT, 1, movetoworkspace, 1"
        "$mod SHIFT, 2, movetoworkspace, 2"
        "$mod SHIFT, 3, movetoworkspace, 3"
        "$mod SHIFT, 4, movetoworkspace, 4"
        "$mod SHIFT, 5, movetoworkspace, 5"
        "$mod SHIFT, 6, movetoworkspace, 6"
        "$mod SHIFT, 7, movetoworkspace, 7"
        "$mod SHIFT, 8, movetoworkspace, 8"
        "$mod SHIFT, 9, movetoworkspace, 9"
        "$mod SHIFT, 0, movetoworkspace, 10"

        # Volume/Mic Control
	", XF86AudioMute, exec, pactl set-sink-mute @DEFAULT_SINK@ toggle"
	", XF86AudioRaiseVolume, exec, wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"
        ", XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
	", XF86AudioMicMute, exec, pactl set-source-mute @DEFAULT_SOURCE@ toggle"

	# Brightness Control
	", XF86MonBrightnessUp, exec, brightnessctl --device amdgpu_bl1 set +5%"
        ", XF86MonBrightnessDown, exec, brightnessctl --device amdgpu_bl1 set 5%-"
        ", XF86KbdBrightnessDown, exec, brightnessctl --device asus::kbd_backlight set 1-"
        ", XF86KbdBrightnessUp, exec, brightnessctl --device asus::kbd_backlight set +1"

	# Screenshots
        "$mod SHIFT, S, exec, grim -g \"$(slurp)\" -l wl-copy"

	# Programs
	"$mod, W, exec, firefox"
      ];
      
      # Mouse binds
      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizeWindow"
      ];

      # Appearance
      general = {
        gaps_in = 6;
        gaps_out = 10;
        border_size = 2;
        "col.active_border" = "rgba(00d9ffee) rgba(ff1b8dee) 45deg";
        "col.inactive_border" = "rgba(ffffff15)";
        layout = "dwindle";
      };

      decoration = {
        rounding = 10;
        blur = {
          enabled = true;
          size = 8;
          passes = 2;
          new_optimizations = true;
        };
      };

      animation = {
        bezier = [
          "smoothOut, 0.36, 0, 0.66, -0.56"
          "smoothIn, 0.25, 1, 0.5, 1"
          "overshot, 0.05, 0.9, 0.1, 1.1"
        ];
        animation = [
          "windows, 1, 5, overshot, slide"
          "windowsOut, 1, 4, smoothOut, slide"
          "border, 1, 10, default"
          "fade, 1, 8, smoothIn"
          "workspaces, 1, 6, overshot, slide"
        ];
      }; 

      dwindle = {
        pseudotile = true;
        preserve_split = true;
      };
    };
  };

  # Waybar
  programs.waybar = {
    enable = true;
  
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 30;
      
        modules-left = [ "custom/nixos" "hyprland/workspaces" ];
        modules-center = [ "hyprland/window" ];
        modules-right = [ "custom/clipboard" "pulseaudio" "network" "cpu" "memory" "temperature" "backlight" "battery" "clock" ];

        "hyprland/workspaces" = {
          format = "{icon}";
          on-click = "activate";
          format-icons = {
            active = "●";
            persistent = "●";
            empty = "○";
            default = "●";
          };
          persistent-workspaces = {
            "*" = 10;
          };
        };

        "custom/nixos" = {
          format = " ";
          tooltip = false;
          on-click = "wofi --show drun";
          on-click-right = "/etc/nixos/scripts/power-menu.sh";
        };

        "custom/clipboard" = {
          format = "";
          on-click = "cliphist list | wofi --dmenu | cliphist decode | wl-copy";
          tooltip = false;
        };

        clock = {
          format = "{:%H:%M}";
          format-alt = "{:%a %b %d  %I:%M %p}";
          tooltip = false;
        };
      
        battery = {
          format = "{icon}";
          format-charging = "";
          format-plugged = "";
          format-full = "";
          format-icons = ["" "" "" "" ""];
          tooltip-format = "{capacity}%";
          states = {
            warning = 30;
            critical = 15;
          };
        };

        network = {
          format-wifi = "";
          format-disconnected = "";
          tooltip-format-wifi = "{essid} ({signalStrength}%)";
        };

        cpu = {
          format = "";
          tooltip-format = "{usage}%";
          interval = 2;
          states = {
            critical = 90;
          };
        };

        memory = {
          format = "";
          tooltip-format = "{percentage}% ({used:0.1f}G / {total:0.1f}G)";
          interval = 2;
          states = {
            critical = 90;
          };
        };

        temperature = {
          format = "{icon}";
          format-icons = ["" "" "" "" ""];
          tooltip-format = "{temperatureC}°C";
          critical-threshold = 80;
          interval = 2;
        };

        backlight = {
          device = "amdgpu_bl1";
          format = "";
          tooltip-format = "{percent}%";
          on-scroll-up = "brightnessctl --device amdgpu_bl1 set +5%";
          on-scroll-down = "brightnessctl --device amdgpu_bl1 set 5%-";
        };
        
        pulseaudio = {
          format = "{icon}";
          format-muted = "";
          format-icons = {
            default = ["" "" ""];
          };
          tooltip-format = "{volume}%";
          on-click = "pactl set-sink-mute @DEFAULT_SINK@ toggle";
          scroll-step = 5;
        };
      };
    };
  
    # Add CSS styling
    style = ''
      * {
        font-family: 
          "JetBrains Mono", 
          monospace, 
          "Font Awesome 7 Free",
          "Font Awesome 7 Brands"
        ;
        font-size: 13px;
      }

      window#waybar {
        background: rgba(0, 0, 0, 0);
        color: #ffffff;
      }

      #workspaces button {
        background: transparent;
        color: #ffffff;
        padding: 0 0;
        transition: all 200ms ease;
      }

      #workspaces button.active {
        color: #00d9ff;
      }

      #custom-nixos {
        background-image: url("/etc/nixos/icons/NixOS.svg");
        background-size: 20px 20px;
        background-repeat: no-repeat;
        background-position: center;
        min-width: 30px;
        padding: 0 0;
        transition: all 200ms ease;
      }

      #custom-nixos:hover {
        background-size: 24px 24px;
      }

      #window,
      #clock,
      #battery,
      #cpu,
      #memory,
      #temperature,
      #network,
      #custom-clipboard,
      #backlight,
      #pulseaudio {
        background: rgba(0, 0, 0, 0);
        color: #ffffff;
        padding: 0 5px;
        margin: 0 2px;
        border-radius: 5px;
      }

      #battery.critical,
      #cpu.critical,
      #memory.critical,
      #temperature.critical,
      #network.disconnected {
        color: #ff1b8d;
      }

      #battery.charging {
        color: #39ff14;
        animation: pulse 2s ease-in-out infinite;
      }

      @keyframes pulse {
        to { opacity: 0.6; }
      }

      #battery.critical {
        animation: blink 1s ease-in-out infinite;
      }

      @keyframes blink {
        to { opacity: 0.3; }
      }
    '';
  }; 

  # Home Manager version
  home.stateVersion = "25.11";
}
