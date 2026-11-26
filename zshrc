# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#   source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
# export PATH=/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:$PATH
export PATH=/Applications/ArmGNUToolchain/12.3.rel1/arm-none-eabi/bin:$PATH
export PATH=/usr/local/bin:$PATH
export PATH=/opt/homebrew/bin:$PATH
export PATH=${PATH}:${HOME}/Library/Android/sdk/cmake/3.18.1/bin
export PATH=$PATH:~/Library/Android/sdk/platform-tools

# Alias for virtualenv
alias activate="source ~/dev/pyenv/env/bin/activate"
alias subl="sublime"
alias gs="git status --ignore-submodules"

# Set name of the theme to load. Optionally, if you set this to "random"
# it'll load a random theme each time that oh-my-zsh is loaded.
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
ZSH_THEME="robbyrussell"
# ZSH_THEME="agnoster"
# ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to load
# Setting this variable when ZSH_THEME=random
# cause zsh load theme from this variable instead of
# looking in ~/.oh-my-zsh/themes/
# An empty array have no effect
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# The optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# ssh
# export SSH_KEY_PATH="~/.ssh/rsa_id"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


export PATH="$HOME/.poetry/bin:$PATH"
export PYENV_ROOT="${HOME}/.pyenv"
export PATH=${PYENV_ROOT}/bin:${PATH}
eval "$(pyenv init -)"
export PATH=$(pyenv root)/shims:${PATH}
export PATH=${HOME}/.local/bin:${PATH}
# export PATH="/Users/Michael/.poetry/bin:/Users/Michael/.local/bin:/Users/Michael/.pyenv/shims:/Users/Michael/.pyenv/shims:/Users/Michael/.pyenv/bin:/Users/Michael/.poetry/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/Users/Michael/.local/bin:/Users/Michael/.pyenv/bin:/Users/Michael/.poetry/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/Users/Michael/.poetry/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/Users/Michael/.local/bin:/Users/Michael/.pyenv/bin:/Users/Michael/.poetry/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/Users/Michael/.local/bin:/Users/Michael/.pyenv/bin:/Users/Michael/.poetry/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/Users/Michael/.poetry/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/Users/Michael/.poetry/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/opt/homebrew/bin:/usr/local/bin:/Users/Michael/Downloads/gcc-arm-none-eabi-10.3-2021.10/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/Library/TeX/texbin:/usr/local/munki:/Library/Apple/usr/bin:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools:/Users/Michael/Library/Android/sdk/cmake/3.18.1/bin:/Users/Michael/Library/Android/sdk/platform-tools"

# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/Michael/dev/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/Michael/dev/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/Michael/dev/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/Michael/dev/google-cloud-sdk/completion.zsh.inc'; fi
