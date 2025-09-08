{ config, pkgs, ... }:
{
  services.hyprpaper = {
    enable = true;
    settings = {
      preload = [
        "/home/edward/flake/assets/shaded_landscape.jpg"
      ];
      wallpaper = [
        "eDP-1,/home/edward/flake/assets/shaded_landscape.jpg"
      ];
    };
  };
}
