# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:/usr/local/bin:$PATH:$HOME/.local/bin/

# Path to your oh-my-zsh installation.
export ZSH=/home/werner/.oh-my-zsh
# Set name of the theme to load. Optionally, if you set this to "random"
# it'll load a random theme each time that oh-my-zsh is loaded.
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
# ZSH_THEME="bira"

# ZSH_THEME="dieter"
# ZSH_THEME="mrtazz"
# ZSH_THEME="nanotech"
# ZSH_THEME="pygmalion"
# ZSH_THEME="tjkirch"
#ZSH_THEME="ys"

ZSH_THEME="random"
ZSH_THEME="xiong-chiamiov"
ZSH_THEME="ys"
ZSH_THEME="ys"

#ZSH_THEME="tjkirch-mod" # modded theme with exec time displayed.
#
# Set list of themes to load
# Setting this variable when ZSH_THEME=random
# cause zsh load theme from this variable instead of
# looking in ~/.oh-my-zsh/themes/
# An empty array have no effect
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )
ZSH_THEME_RANDOM_CANDIDATES=("dieter" "xiong-chiamiov" "fino" "" "mrtazz" "pygmalion" "tjkirch")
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
ZSH_CUSTOM=$HOME/.omz-custom/

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
  last-working-dir
  #jira
  #timer
  #virtualenv
)

#export VIRTUAL_ENV_DISABLE_PROMPT=0
source $ZSH/oh-my-zsh.sh

## Import colorscheme from 'wal' asynchronously
## &   # Run the process in the background.
## ( ) # Hide shell job control messages.
## Not supported in the "fish" shell.
# (cat ~/.cache/wal/sequences &)
#
(cat $HOME/.config/wpg/sequences &)
## Alternative (blocks terminal for 0-3ms)
#cat ~/.cache/wal/sequences
#
## To add support for TTYs this line can be optionally added.
source ~/.cache/wal/colors-tty.sh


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
export TERM="xterm-256color"

#alias jq-mongo="jq 'select(.msg == \"Slow query\") | {t, msg, attr: {q: .attr.command | @json, type: .attr.type, ns: .attr.ns, planSummary: .attr.planSummary, planningTimeMicros: .attr.planningTimeMicros, keysExamined: .attr.keysExamined, docsExamined: .attr.docsExamined, nreturned: .attr.nreturned, durationMillis: .attr.durationMillis, cpuNanos: .attr.cpuNanos}}'"
alias jq-mongo='jq -f ~/jq-mongo'
#chpwd_functions+=(autoloadvenv)
function autoloadvenv() {
  #builtin cd "$@"

  if [[ -z "$VIRTUAL_ENV" ]] ; then
    ## If env folder is found then activate the vitualenv
      if [[ -d ./env ]] ; then
        source ./env/bin/activate
      fi
  else
    ## check the current folder belong to earlier VIRTUAL_ENV folder
    # if yes then do nothing
    # else deactivate
      parentdir="$(dirname "$VIRTUAL_ENV")"
      if [[ "$PWD"/ != "$parentdir"/* ]] ; then
        deactivate
      fi
  fi
}

alias dopy="./do.py"
fpath+=(/home/werner/src/voss-deviceapi)

. "$HOME/.local/bin/env"

# Function to add paths to PATH if they don't already exist
append_path() {
  if [[ -d "$1" ]] && [[ ":$PATH:" != *":$1:"* ]]; then
    export PATH="${PATH:+$PATH:}$1"
  fi
}

export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git --exclude node_modules'
export PATH="$HOME/.npm-global/bin:$PATH"
export JAVA_HOME=/usr/lib/jvm/java-25-openjdk

claude-work() { CLAUDE_CONFIG_DIR=~/.claude-work claude "$@"; }



# Machine-specific settings and secrets (API keys, tokens).
# Lives outside the dotfiles repo so it never gets committed.
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
