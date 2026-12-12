### Zsh load path
export PATH="$HOME/.local/share/mise/shims:$PATH"

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk

### Zinit plugins
zinit ice blockf
zinit light zsh-users/zsh-completions

zinit light zthxxx/jovial
zinit snippet 'https://github.com/ohmyzsh/ohmyzsh/raw/master/lib/completion.zsh'
zinit snippet 'https://github.com/ohmyzsh/ohmyzsh/raw/master/lib/key-bindings.zsh'
zinit snippet 'https://github.com/ohmyzsh/ohmyzsh/raw/master/plugins/archlinux/archlinux.plugin.zsh'
zinit snippet 'https://github.com/ohmyzsh/ohmyzsh/raw/master/plugins/command-not-found/command-not-found.plugin.zsh'
zinit snippet 'https://github.com/ohmyzsh/ohmyzsh/raw/master/plugins/docker-compose/docker-compose.plugin.zsh'
zinit snippet 'https://github.com/ohmyzsh/ohmyzsh/raw/master/plugins/docker/docker.plugin.zsh'
zinit snippet 'https://github.com/ohmyzsh/ohmyzsh/raw/master/plugins/eza/eza.plugin.zsh'
zinit snippet 'https://github.com/ohmyzsh/ohmyzsh/raw/master/plugins/foot/foot.plugin.zsh'
zinit snippet 'https://github.com/ohmyzsh/ohmyzsh/raw/master/plugins/git/git.plugin.zsh'
zinit snippet 'https://github.com/ohmyzsh/ohmyzsh/raw/master/plugins/mise/mise.plugin.zsh'
zinit ice as"completion"
zinit snippet 'https://github.com/docker/cli/blob/master/contrib/completion/zsh/_docker'
zinit light bilelmoussaoui/flatpak-zsh-completion
zinit light marlonrichert/zsh-hist
zinit light splixx05/zsh-yazi-mount
zinit light lukechilds/zsh-better-npm-completion

# Run compinit once, after all plugins and completion snippets are loaded
autoload -Uz compinit && compinit

# fzf-tab must load after compinit and before plugins that wrap widgets
zinit light Aloxaf/fzf-tab
zinit light zdharma-continuum/fast-syntax-highlighting
zinit ice wait lucid atload"_zsh_autosuggest_start"
zinit light zsh-users/zsh-autosuggestions

### zsh configuration
HISTFILE="$HOME/.zsh_history"
SAVEHIST=10000
HISTSIZE=12000

ZSH_AUTOSUGGEST_STRATEGY=(history)
ZSH_AUTOSUGGEST_MANUAL_REBIND=1    # don't rebind widgets on every prompt
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=40 # skip suggestions for long buffers

# Setopt
setopt extended_history       # record timestamp of command in HISTFILE
setopt hist_ignore_all_dups   # ignore duplicated commands history list
setopt hist_ignore_space      # ignore commands that start with space
setopt hist_verify            # show command with history expansion to user before running it
setopt share_history          # share command history data (implies inc_append_history)
setopt always_to_end          # cursor moved to the end in full completion
setopt hash_list_all          # hash everything before completion
setopt auto_cd                # cd by typing a directory name
setopt interactive_comments   # allow # comments in interactive shell

# zsh remove unknown commands
autoload -Uz add-zsh-hook
command-not-found () {
  # -f: force
  # -s: silent
  # -1: most recent history item
  (( $? == 127 )) &&
      hist -fs delete -1
}
add-zsh-hook precmd command-not-found

### Environment
# Dedupe PATH entries
typeset -U path PATH

export EDITOR="nvim"
export VISUAL="nvim"
export LESS=-R

# uv
export PATH="/home/wesley/.local/bin:$PATH"

# pnpm
export PNPM_HOME="/home/wesley/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# COREPACK
# alias yarn="corepack yarn"  # corepack removed in Node 25+
# alias yarnpkg="corepack yarnpkg"  # corepack removed in Node 25+
# alias pnpm="corepack pnpm"  # corepack removed in Node 25+; pnpm installed at ~/.local/share/pnpm

# Beefree
export BEEFREE_KEYSTORE_PATH=./release.keystore
export BEEFREE_KEYSTORE_PASSWORD=123456
export BEEFREE_KEY_ALIAS=beefree
export BEEFREE_KEY_PASSWORD=123456

### Alias
alias ls="eza -1lxh  -F --classify=always --color=always --icons=always --no-quotes --hyperlink --group-directories-first --no-user --git -@"
alias la="eza -1oxlhA -F --classify=always --color=always --icons=always --no-quotes --hyperlink --group-directories-first --no-user"
alias vim="nvim"
alias vi="nvim"
alias nv="nvim"
alias lg="lazygit"
alias cat="bat"
alias less="bat --paging=always"

### Tools
# Dev Manager
eval "$(/usr/bin/mise activate zsh)"

# UV python (completion cached, regenerated when uv binary changes)
_uv_comp="${XDG_CACHE_HOME:-$HOME/.cache}/uv-completion.zsh"
if [[ ! -s $_uv_comp || $commands[uv] -nt $_uv_comp ]]; then
  mkdir -p "${_uv_comp:h}" && uv generate-shell-completion zsh >| "$_uv_comp"
fi
source "$_uv_comp"
unset _uv_comp

# pnpm completion (cached, regenerated when pnpm binary changes)
_pnpm_comp="${XDG_CACHE_HOME:-$HOME/.cache}/pnpm-completion.zsh"
if [[ ! -s $_pnpm_comp || $commands[pnpm] -nt $_pnpm_comp ]]; then
  mkdir -p "${_pnpm_comp:h}" && pnpm completion zsh >| "$_pnpm_comp"
fi
source "$_pnpm_comp"
unset _pnpm_comp

### Functions
# yazi
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# Claude
unalias claude-mem 2>/dev/null  # drop stale alias when re-sourcing
claude-mem() {
  local worker=(/home/wesley/.claude/plugins/cache/thedotmack/claude-mem/*/scripts/worker-service.cjs(Nom[1]))
  /home/wesley/.bun/bin/bun "${worker[1]}" "$@"
}
