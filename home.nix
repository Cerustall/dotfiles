{ config, pkgs, inputs, lib, ... }:

{
  home.username = "edward";
  home.homeDirectory = "/home/edward";

  home.stateVersion = "25.05"; # Please read the comment before changing.

  nixpkgs.config.allowUnfree = true;
  home.packages = with pkgs; [
    hello
    dunst
    rofi
    btop
    fastfetch
    grim
    slurp
    wl-clipboard
    yazi
    git
    pavucontrol
    unzip
    ripgrep
    stylua
    python314
    fd
    lazygit
    fzf
    luarocks-nix
    lua5_1
    ast-grep
    rustc
    nerd-fonts.jetbrains-mono
    nerd-fonts.dejavu-sans-mono
    hyprpaper
    hypridle
    brightnessctl
    starship
    inputs.hyprpanel.packages.${pkgs.system}.default
    pamixer
    kitty-themes
    cava
    cargo
    kicad
    neomutt
    pipes
    qimgv
    gh
    prismlauncher
    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ];
  
  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/edward/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    EDITOR = "neovim";
    NIXOS_OZONE_WL = "1";
  };

  imports  = [
    # Hyprland setup
    (import ./hypr/hyprland.nix { inherit config pkgs; })

    # Hyprpaper setup
    (import ./hypr/hyprpaper.nix { inherit config pkgs; })

    # Hyprlock setup
    (import ./hypr/hyprlock.nix { inherit config pkgs; })

    # Hypridle setup
    #(import ./hypr/hypridle.nix { inherit config pkgs; })

    # Neovim setup
    (import ./nvim/neovim.nix { inherit pkgs inputs; })

    # Kitty setup
    (import ./kitty.nix { inherit pkgs inputs; })

    # ZSH Setup
    (import ./zsh.nix { inherit config pkgs; })

    # Startship setup
    (import ./starship.nix {inherit config pkgs; })

    (import ./fastfetch.nix { inherit config pkgs lib; })
  ];
 
  fonts.fontconfig.enable = true;

  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
