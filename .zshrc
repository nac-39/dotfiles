# Kiro CLI pre block. Keep at the top of this file.
[[ -f "${HOME}/Library/Application Support/kiro-cli/shell/zshrc.pre.zsh" ]] && builtin source "${HOME}/Library/Application Support/kiro-cli/shell/zshrc.pre.zsh"
# set keybind as emacs
bindkey -d # delete
bindkey -e # emacs

##########
# 見た目関連
###########
# パスとgitのブランチを表示
setopt PROMPT_SUBST

##################
# git関連
##################
source ~/.zsh/git-prompt.sh
# git-completionの読み込み
fpath=(~/.zsh $fpath)
zstyle ':completion:*:*:git:*' script ~/.zsh/git-completion.bash
autoload -Uz compinit
# キャッシュを使う / セキュリティチェック省略（気になるなら -i ）
compinit -C
# z-zshの読み込み
source ~/.zsh/zsh-z.plugin.zsh
zstyle ':completion:*' menu select
if [ -n "$SSH_CONNECTION" ]; then
  PROMPT='%F{magenta}%n%f@%m%  %F{blue}%~%f  %F{red}$(__git_ps1 "%s")%f
%F{yellow}%#%f '
else
  PROMPT='%F{magenta}%n%f%  %F{blue}%~%f  %F{red}$(__git_ps1 "%s")%f
%F{yellow}%#%f '
fi

# 日本語が文字化けしないようにする
export LANG=ja_JP.UTF-8

# 日本語のファイル名を表示する
setopt print_eight_bit

#########################
# control-rをfzfにする
#########################

function select-history() {
  BUFFER=$(history -n -r 1 | fzf --no-sort +m --query "$LBUFFER" --prompt="History > ")
  CURSOR=$#BUFFER
}
zle -N select-history
bindkey '^r' select-history

#########################
# zsh-syntax-highlighting
#########################
# コマンドに色つける
source ${HOME}/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Declare the variable
typeset -A ZSH_HIGHLIGHT_STYLES
# エイリアスコマンドのハイライト
ZSH_HIGHLIGHT_STYLES[alias]='fg=magenta,bold'
# 存在するパスのハイライト
ZSH_HIGHLIGHT_STYLES[path]='fg=cyan'
# グロブ
ZSH_HIGHLIGHT_STYLES[globbing]='none'

# マッチしない括弧
ZSH_HIGHLIGHT_STYLES[bracket-error]='fg=red,bold'
# 括弧の階層
ZSH_HIGHLIGHT_STYLES[bracket-level-1]='fg=blue,bold'
ZSH_HIGHLIGHT_STYLES[bracket-level-2]='fg=green,bold'
ZSH_HIGHLIGHT_STYLES[bracket-level-3]='fg=magenta,bold'
ZSH_HIGHLIGHT_STYLES[bracket-level-4]='fg=yellow,bold'
ZSH_HIGHLIGHT_STYLES[bracket-level-5]='fg=cyan,bold'
# カーソルがある場所の括弧にマッチする括弧
ZSH_HIGHLIGHT_STYLES[cursor-matchingbracket]='standout'

# 1passwordの補完を有効にする
eval "$(op completion zsh)"; compdef _op op

######
# path
######
# direnv
export EDITOR=nvim
eval "$(direnv hook zsh)"
# nodebrew
[[ -d $HOME/.nodebrew ]] && \
    export PATH=$HOME/.nodebrew/current/bin:$PATH

# vscodeのcodeコマンド用のやつ
export PATH=/usr/local/bin/code:$PATH

# rbenv経由でダウンロードしたrubyのパスを通す
[[ -d ~/.rbenv  ]] && \
  export RBENV_ROOT="$HOME/.rbenv" && \
  export PATH=${HOME}/.rbenv/bin:${PATH} && \
  export GEM_HOME=$HOME/.gem && \
  export PATH=$GEM_HOME/bin:$PATH && \
  eval "$(rbenv init -)"

# cargo経由で入れたコマンドのパスを通す
[[ -d ~/.cargo  ]] && \
  . "$HOME/.cargo/env"

# flutter
[[ -d $HOME/fvm ]] && \
    export PATH=$HOME/fvm/default/bin:$PATH && \
    # dartのパッケージ
    export PATH="$PATH":"$HOME/.pub-cache/bin"


[[ -d $HOME/.anyenv ]] && \
    export PATH=$HOME/.anyenv/bin:$PATH
[[ -d $HOME/.nodenv ]] && \
    export PATH=$HOME/.nodenv/bin:$PATH

# node管理
[[ -d $HOME/.volta ]] && \
    export VOLTA_HOME="$HOME/.volta" && \
    export PATH="$VOLTA_HOME/bin:$PATH"

[[ -d $HOME/.progate ]] && \
    export PATH=$HOME/.progate/bin:$PATH
# batの環境変数
export BAT_THEME=TwoDark


# goのbinary
[[ -d $HOME/go ]] && \
    export PATH="$PATH":"$HOME/go/bin"


# pyenv を使いたくなった時だけ `pyenv_on` を打つ
function pyenv_on() {
  export PYENV_ROOT="$HOME/.pyenv"
  export PATH="$PYENV_ROOT/bin:$PATH"
  eval "$(pyenv init -)"
  hash -r
}

############
# エイリアス #
############
# pythonコマンドでpython3が起動するにようにaliasを設定
alias python='python3'
alias pip='pip3'

# "-F":ディレクトリに"/"を表示 / "-G"でディレクトリを色表示
alias ls='ls -FG'
alias ll='ls -alFG'

# rmは丁寧に扱う
alias rm="rm -i"

# git
alias g="git"

# docker-composeのエイリアス
alias doc='docker compose'

# Intel版HomeBrewのエイリアス
alias intelBrew='arch -x86_64 /usr/local/bin/brew'

# LINE Notifyのエイリアス
alias line_notify="${HOME}/utils/line_notify/notify.sh"

# venvのエイリアス
alias venv="python -m venv"

# 一瞬でvscodeを開くエイリアス
alias cr="code -r ."
# 一瞬でcursorを開くエイリアス
alias cur="cursor -r ."

# vimでメモ取るエイリアス
alias vimemo="nvim /tmp/memo.txt && cat /tmp/memo.txt | pbcopy && \rm /tmp/memo.txt"

# karabiner-elementsのcli
alias karabiner_cli="/Library/Application\ Support/org.pqrs/Karabiner-Elements/bin/karabiner_cli"

alias kli="/Library/Application\ Support/org.pqrs/Karabiner-Elements/bin/karabiner_cli --select-profile lily58"
alias kmac="/Library/Application\ Support/org.pqrs/Karabiner-Elements/bin/karabiner_cli --select-profile 'Mac Internal Keyboard'"
alias kfi="/Library/Application\ Support/org.pqrs/Karabiner-Elements/bin/karabiner_cli --select-profile FILCO"

# ある地点の天気を表示するエイリアス
alias tenki="~/workspace/utility/tenki.sh"           ##########

# catをbatにする
alias cat="bat -pP"

# git
alias g="git"

# just
alias j="just"

alias nv="nvim"
# zshの設定
##########
# cd -の後にタブ補完でサジェストされるようにする
setopt auto_pushd


####################
# 何かのソフトウェア用？
####################
#starship用
# eval "$(starship init zsh)"

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

# anyenv
# eval "$(anyenv init -)"
# eval "$(nodenv init -)"

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# manにシンタックスハイライトをつける
man() {
        env \
            LESS_TERMCAP_mb=$(printf "\e[1;33m") \
            LESS_TERMCAP_md=$(printf "\e[1;33m") \
            LESS_TERMCAP_me=$(printf "\e[0m") \
            LESS_TERMCAP_se=$(printf "\e[0m") \
            LESS_TERMCAP_so=$(printf "\e[1;44;33m") \
            LESS_TERMCAP_ue=$(printf "\e[0m") \
            LESS_TERMCAP_us=$(printf "\e[1;32m") \
            man "$@"
} ## [Completion]
## Completion scripts setup. Remove the following line to uninstall
[[ -f /Users/nanaco.s/.dart-cli-completion/zsh-config.zsh ]] && . /Users/nanaco.s/.dart-cli-completion/zsh-config.zsh || true
## [/Completion]

# 環境ごとの設定
if uname -a | grep -sq "Ubuntu"; then
    alias pbcopy='xsel --clipboard --input'
    alias pbpaste='xsel --clipboard --output'
    alias cat="batcat -pP"
fi

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/nanaco.s/.lmstudio/bin"
# End of LM Studio CLI section


# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/nanaco.s/Downloads/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/nanaco.s/Downloads/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/nanaco.s/Downloads/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/nanaco.s/Downloads/google-cloud-sdk/completion.zsh.inc'; fi
export PATH="$HOME/.local/bin:$PATH"

# Added by Antigravity
export PATH="/Users/nanaco.s/.antigravity/antigravity/bin:$PATH"

# Kiro CLI post block. Keep at the bottom of this file.
[[ -f "${HOME}/Library/Application Support/kiro-cli/shell/zshrc.post.zsh" ]] && builtin source "${HOME}/Library/Application Support/kiro-cli/shell/zshrc.post.zsh"
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/nanaco.s/.docker/completions $fpath)
autoload -Uz compinit
(( ${+_comps[docker]} )) || compinit
# End of Docker CLI completions
