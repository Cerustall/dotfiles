{ config, pkgs, ... }:
{
  xdg.portal = {
    enable = true;
    extraPortals = [
      config.wayland.windowManager.hyprland.package
      pkgs.xdg-desktop-portal
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-hyprland
    ];
    configPackages = [config.wayland.windowManager.hyprland.package];
  };

  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = true;
    xwayland.enable = true;

    plugins = [];

    settings = {
      # Bindings
      "$mod" = "SUPER";
      "$internalScreen" = "eDP-1";
      "$externalScreen" = "HDMI-A-1";
      "$term" = "kitty";
      "$files" = "yazi";
      "$locker" = "hyprlock";
      "$launcher" = "rofi -show drun";
      "$browser" = "firefox";
      "$music" = "spotify";
      "$messenger" = "discord";
      "$screenshot" = ''IMG=/home/edward/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%m-%s).png && grim -g "$(slurp)" $IMG && wl-copy < $IMG'';
      "$menu" = "hyprpanel toggleWindow dashboardmenu";
      
      # On startup
      exec-once = [
	#"hypridle"
	"hyprpanel"
      ];

      exec = [];
      
      # Screen(s)
      monitor = [
        "$internalScreen, 1920x1080@60, 0x0, 1"
	"$externalScreen, 1920x1080@144, -1920x0, 1"
      ];

      # Default apps for workspaces
      workspace = [
        "0, on-created-empty: $term"
        "2, on-created-empty: $browser"
	      "8, on-created-empty: steam"
	      "9, on-created-empty: $music"
	      "10, on-created-empty: $messenger"
      ];

      misc = {
        disable_hyprland_logo = true;
        disable_splash_rendering = true;
	      mouse_move_enables_dpms = true;
        animate_manual_resizes = true;
	      vfr = true;
      };

      # Keyboard layouts, mouse/touchpad settings
      input = {
        kb_layout = "gb";
	touchpad = {
          natural_scroll = true;
	};
      };

      device = {
	name = "corsair-corsair-gaming-sabre-rgb-mouse";
	sensitivity = -1.0;
      };

      # Keybindings
      bind = [
        # Applications
        "$mod, T, exec, $term"
	"$mod, F, exec, $browser"
	"$mod, A, exec, $launcher"
        ", PRINT, exec, $screenshot"
	"$mod, Q, killactive"
        "$mod, L, exec, $locker"
#	"$mod exec, $menu"

	"$mod, SPACE, togglefloating"
	"$mod, M, fullscreen"
	"$mod, left, movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up, movefocus, u"
        "$mod, down, movefocus, d"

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

	",XF86AudioRaiseVolume,exec,pamixer -i 2"
        ",XF86AudioLowerVolume,exec,pamixer -d 2"
        ",XF86AudioMute,exec,pamixer -t"
        
        ",XF86MonBrightnessUp,exec,brightnessctl s 1%+"
        ",XF86MonBrightnessDown,exec,brightnessctl s 1%-"
      ];
      
      bindm = [
	"$mod, mouse:272, movewindow"
	"$mod SHIFT, mouse:272, resizewindow"
      ];
      
      windowrule = [
	"idleinhibit fullscreen, class:^(firefox)$,title:^(Firefox)$"
      ];

      bindr = [
	"SUPER, SUPER_L, exec, $menu"
      ];
    };
  };
}
