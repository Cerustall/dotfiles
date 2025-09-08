{ config, pkgs, ...}: {
  programs.hyprlock = {
    enable = true;
    settings = {
      background = [
	{
	  monitor = "eDP-1";
	  path = "/home/edward/flake/assets/windows-locksceen.png";
	  blur_passes = 0; # 0 disables blurring
	}
      ];

      label = [
	{
	  monitor = "eDP-1";
	  text = "$TIME";
	  color = "rgba(255, 255, 255, 1)";
	  font_size = 95;
	  font_family = "JetBrains Mono";
	  position = "0, 300";
	  halign = "center";
	  valign = "center";
	}
      ];

      input-field = {
        monitor = "eDP-1";
        size = "200,50";
        outline_thickness = 2;
        dots_size = 0.2; # Scale of input-field height, 0.2 - 0.8
        dots_spacing = 0.35; # Scale of dots' absolute size, 0.0 - 1.0
        dots_center = true;
        outer_color = "rgba(255, 255, 255, 1)";
        inner_color = "rgba(0, 0, 0, 0.2)";
        font_color = "rgb(255, 255, 255)";
        fade_on_empty = true;
        rounding = -1;
        check_color = "rgb(30, 107, 204)";
        placeholder_text = ''<i><span foreground="##cdd6f4">Password...</span></i>'';
        hide_input = false;
        position = "0, 10";
        halign = "center";
        valign = "bottom";
      };
    };
  };
}
