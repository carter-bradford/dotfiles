# Shared zsh config (macOS + Linux), managed with stow.
# Work- or personal-only settings go in the zsh-work or zsh-personal package.
# Secrets and machine-specific settings go in ~/.zshrc.local, which is not committed.

has() { (( $+commands[$1] )); }

# --- Homebrew ---------------------------------------------------------------
for _brew in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
  [[ -x $_brew ]] && { eval "$($_brew shellenv)"; break; }
done
unset _brew

# --- Environment ------------------------------------------------------------
export EDITOR="nvim"
export SUDO_EDITOR="$EDITOR"
[[ $OSTYPE == linux* ]] && export PGHOST="/var/run/postgresql"

# --- PATH: unique entries, and only directories that exist (N-/) -------------
typeset -U path fpath
path=(
  $HOME/.moon/bin(N-/)
  $path
  $HOME/.local/bin(N-/)
  $HOME/bin(N-/)
  $HOME/.cargo/bin(N-/)
  $HOME/go/bin(N-/)
  /usr/local/go/bin(N-/)
  $HOME/.pub-cache/bin(N-/)
  $HOME/.lmstudio/bin(N-/)
)
[[ -f $HOME/.ghcup/env ]] && source "$HOME/.ghcup/env"

# --- History ----------------------------------------------------------------
HISTFILE=~/.zsh_history
[[ $OSTYPE == linux* ]] && HISTFILE=~/.history
HISTSIZE=50000
SAVEHIST=50000
setopt extended_history inc_append_history hist_ignore_dups hist_ignore_space

# --- Shell behaviour --------------------------------------------------------
setopt auto_cd interactive_comments
bindkey -e # EDITOR contains "vi", which would otherwise switch zsh to vi keys

# --- Completion -------------------------------------------------------------
[[ -n $HOMEBREW_PREFIX ]] && fpath=($HOMEBREW_PREFIX/share/zsh/site-functions(N-/) $fpath)
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# --- Aliases and functions --------------------------------------------------
if has lsd; then
  alias ls='lsd'
elif has eza; then
  alias ls='eza -al --git --icons=always --color=always'
fi
alias vim='nvim'
alias python='python3'
has BQN && alias bqn='BQN'

# Homebrew shortcuts (from the oh-my-zsh brew plugin)
alias bubo='brew update && brew outdated'
alias bubu='brew update && brew upgrade'

gwsp() { GOOGLE_WORKSPACE_CLI_CONFIG_DIR="$HOME/.config/gwsp" gws "$@"; }

# --- Tools ------------------------------------------------------------------
has vivid && export LS_COLORS="$(vivid generate catppuccin-mocha)"
[[ -f $HOME/.config/broot/launcher/bash/br ]] && source "$HOME/.config/broot/launcher/bash/br"
has mise && eval "$(mise activate zsh)"
if has fzf; then
  source <(fzf --zsh)
elif [[ -f ~/.fzf.zsh ]]; then
  source ~/.fzf.zsh
fi
has atuin && eval "$(atuin init zsh)" # after fzf, so atuin owns Ctrl-R
has starship && eval "$(starship init zsh)"

# --- Work/personal profile (from the zsh-work or zsh-personal package) ------
[[ -f ~/.config/zsh/profile.zsh ]] && source ~/.config/zsh/profile.zsh

# --- Local overrides --------------------------------------------------------
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# Keep last, as zoxide recommends
has zoxide && eval "$(zoxide init zsh)"
true
