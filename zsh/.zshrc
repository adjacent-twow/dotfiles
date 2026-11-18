if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
	
# autocompletions
autoload -Uz compinit
if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# enviroment
setopt interactive_comments
setopt AUTO_CD
export EDITOR=micro

# fzf
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'
export FZF_CTRL_T_OPTS="
  --preview '
    if file --mime-type -b {} | grep -q "^text/"; then
      bat --color=always --style=numbers --line-range=:100 {}
    else
      file {}
    fi
  '
  --preview-window=right:50%
"
export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 {}' --preview-window=right:50%"
export PATH="$HOME/.local/bin:$PATH"
source <(fzf --zsh)

# history
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_VERIFY

# keybindings
bindkey -e
autoload -Uz up-line-or-beginning-search
autoload -Uz down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^[q' quote-region

# aliases
alias zshrc="micro ~/.zshrc"
alias i3conf="micro ~/.config/i3/config"
alias piconf="micro ~/.config/picom/picom.conf"
alias polyconf="micro ~/.config/polybar/config.ini"
alias aconf="micro ~/.config/alacritty/alacritty.toml"
alias ocfg="micro ~/.config/openmw/openmw.cfg"
alias oset="micro ~/.config/openmw/settings.cfg"

alias metro="klick -s 1 -i -P"
alias uz="unzip"
alias ..="cd .."
alias grep="grep --color=auto"

alias ls="eza --icons --group-directories-first"
alias ll="eza -lh --icons --group-directories-first"
alias la="eza -lah --icons --group-directories-first"

alias reload="source ~/.zshrc"

# plugins 
ZSH_AUTOSUGGEST_STRATEGY=(completion)
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# themes
source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
