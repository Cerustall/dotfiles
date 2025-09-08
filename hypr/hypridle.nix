{ config, pkgs, ...}: {
  services.hypridle = {
    enable = true;
    settings = {
	general = {
	after_sleep_cmd = "hyprctl dispatch dpms on";
	ignore_dbus_inhibit = false;
	lock_cmd = "hyprlock";
      };
      listener = [
	{
	  timeout = 300;
	  on-timeout = "brightnessctl s 60%-";
	  on-resume = "brightnessctl s 60%+";
	}
	{
	  timeout = 900;
	  on-timeout = "hyprlock";
	}
	{
	  timeout = 1800;
	  on-timeout = "hyprctl dispatch dpms off";
	  on-resume = "hyprctl dispatch dpms on";
	}
      ];

    };
  };
}
