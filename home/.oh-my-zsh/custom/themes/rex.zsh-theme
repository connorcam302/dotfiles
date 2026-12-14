# rex.zsh-theme — minimal one-line prompt in Rex's "Cobalt Foundry" colours.
# Colours are ANSI palette slots, so they follow whatever theme Rex uses.
#
#   ~/the-shelf main* ↑1 4s ❯
#
# Shows: user@host (SSH only), folder, git branch (* = uncommitted changes,
# ↑↓ = ahead/behind), active venv/conda, time taken if ≥3s, and a ❯ that
# turns red when the last command failed.

zmodload zsh/datetime 2>/dev/null
autoload -Uz add-zsh-hook
setopt prompt_subst

export VIRTUAL_ENV_DISABLE_PROMPT=1
export CONDA_CHANGEPS1=false

typeset -g _rex_cmd_start=0 _rex_info=''

_rex_git() {
  REPLY=''
  local -a lines
  lines=("${(@f)$(command git --no-optional-locks status --porcelain=v2 --branch 2>/dev/null)}") || return
  [[ -n ${lines[1]} ]] || return

  local head='' oid='' line dirty=''
  local -i ahead=0 behind=0
  for line in $lines; do
    case $line in
      '# branch.oid '*)  oid=${line#\# branch.oid } ;;
      '# branch.head '*) head=${line#\# branch.head } ;;
      '# branch.ab '*)   local ab=${line#\# branch.ab }
                         ahead=${${ab%% *}#+}; behind=${${ab##* }#-} ;;
      '#'*) ;;
      *) dirty='*' ;;
    esac
  done
  [[ $head == '(detached)' ]] && head=${oid[1,7]}

  REPLY="%F{8}${head//\%/%%}%f"
  [[ -n $dirty ]] && REPLY+="%F{3}*%f"
  (( ahead ))  && REPLY+=" %F{6}↑${ahead}%f"
  (( behind )) && REPLY+=" %F{6}↓${behind}%f"
}

_rex_preexec() { _rex_cmd_start=$EPOCHREALTIME; }

_rex_precmd() {
  local -a parts
  [[ -n $SSH_CONNECTION ]] && parts+=("%F{3}%n@%m%f")
  if [[ -n $VIRTUAL_ENV ]]; then
    parts+=("%F{8}(${${VIRTUAL_ENV:t}//\%/%%})%f")
  elif [[ -n $CONDA_DEFAULT_ENV && $CONDA_DEFAULT_ENV != base ]]; then
    parts+=("%F{8}(${CONDA_DEFAULT_ENV//\%/%%})%f")
  fi
  parts+=("%F{4}%B%3~%b%f")
  _rex_git; [[ -n $REPLY ]] && parts+=("$REPLY")

  if (( _rex_cmd_start > 0 )); then
    local -i took=$(( EPOCHREALTIME - _rex_cmd_start ))
    if   (( took >= 60 )); then parts+=("%F{8}$((took/60))m$((took%60))s%f")
    elif (( took >= 3 ));  then parts+=("%F{8}${took}s%f")
    fi
  fi
  _rex_cmd_start=0

  _rex_info=${(j: :)parts}
}

add-zsh-hook preexec _rex_preexec
add-zsh-hook precmd  _rex_precmd

PROMPT='${_rex_info} %(?.%F{4}.%F{1})❯%f '
PROMPT2='%F{8}…%f '
RPROMPT=''

# autosuggestions / syntax highlighting: keep it quiet
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[path]='none'
ZSH_HIGHLIGHT_STYLES[comment]='fg=8'
