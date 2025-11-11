HISTSIZE=100000
SAVEHIST=1000000
setopt inc_append_history
setopt share_history
setopt extended_history
export HISTFILE=$HOME/.zsh_history

setopt no_beep
export LESS="-RQ"

# =========================
# asdf
# =========================
export ASDF_DATA_DIR="$HOME/.asdf"
export PATH="$HOME/.asdf/bin:$ASDF_DATA_DIR/shims:$HOME/.local/bin:$PATH"

# cargo
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# =========================
# sheldon プラグイン読み込み
# =========================
eval "$(sheldon source)"

# =========================
# fzf キーバインド / 補完
# =========================
[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ] && \
  source /usr/share/doc/fzf/examples/key-bindings.zsh
[ -f /usr/share/doc/fzf/examples/completion.zsh ] && \
  source /usr/share/doc/fzf/examples/completion.zsh

# =========================
# 補完 (asdf + zsh-completions)
# =========================
# asdf の補完
fpath=("${ASDF_DATA_DIR}/completions" $fpath)

autoload -Uz compinit
compinit

# =========================
# Powerlevel10k（使っている場合）
# =========================
# instant prompt はできるだけ上に置くのが公式推奨だけど、
# ひとまずここにまとめておく。（推論）
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

# =========================
# エイリアス
# =========================
alias vim="nvim"
alias ls="ls --color=auto"
alias ll="ls -l"
alias la="ls -al"

# =========================
# 環境変数
# =========================
export EDITOR="nvim"
export LANG=ja_JP.UTF-8

# =========================
# Viモード
# =========================
bindkey -v
export KEYTIMEOUT=1

[[ -f ~/.secrets.zsh ]] && source ~/.secrets.zsh

