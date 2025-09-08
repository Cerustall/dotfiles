{ config, pkgs, ...}: {
  programs.zsh = {
    enable = true;
    shellAliases = {

    };
    loginExtra = ''eval "$(starship init zsh)"'';
  };
  home.file.".zshrc".text = ''
  zstyle ':completion:*' completer _expand _complete _ignored _correct _approximate
  zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} r:|[._-]=* r:|=* l:|=*' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} r:|[._-]=* r:|=*' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} r:|[._-]=* r:|=*' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} r:|[._-]=* r:|=*'
zstyle :compinstall filename '/home/edward/.zshrc'

  autoload -Uz compinit
  compinit
  # End of lines added by compinstall
  # Lines configured by zsh-newuser-install
  HISTFILE=~/.histfile
  HISTSIZE=1000
  SAVEHIST=1000
  setopt extendedglob nomatch
  unsetopt beep
  bindkey -v
  # End of lines configured by zsh-newuser-install
  fastfetch
  '';
}
