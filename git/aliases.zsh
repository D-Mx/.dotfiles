# Use `hub` as our git wrapper:
#   http://defunkt.github.com/hub/
hub_path=$(which hub)
if (( $+commands[hub] ))
then
  alias git=$hub_path
fi

# Git aliases
alias gs='git status -sb'
alias gl="git log --graph --pretty=format:'%Cred%h%Creset %an: %s - %Creset %C(yellow)%d%Creset %Cgreen(%cr)%Creset' --abbrev-commit --date=relative"
alias gpl='git pull --prune'
alias gp='git push origin HEAD'
alias gpf='git push origin HEAD --force-with-lease'

alias gd='git diff'
alias gds='git diff --staged'

alias ga='git add'
alias gaa='git add --all'
alias gac='git add -A && git commit -m'

alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit --amend'

alias gco='git checkout'
alias gsw='git switch'
alias gswc='git switch -c'

# Switch to a branch, first removing the worktree that holds it (if any)
gswf() {
  local branch="$1"
  if [ -z "$branch" ]; then
    echo "usage: gswf <branch>" >&2
    return 1
  fi
  local wt
  wt=$(git worktree list --porcelain | awk -v b="branch refs/heads/$branch" '
    /^worktree /{sub(/^worktree /,""); path=$0}
    $0==b{print path}')
  if [ -n "$wt" ]; then
    git worktree remove --force "$wt"
  fi
  git switch "$branch"
}

alias gb='git branch'
alias gba='git branch -a'

# Prune local branches whose upstream is gone (merged & deleted on origin)
alias gbpurge='git fetch --prune && git branch -vv | awk "/: gone]/ && \$1 != \"*\" {print \$1}" | xargs -I{} git branch -D {}'

alias gst='git stash'
alias gstp='git stash pop'

alias grb='git rebase'
alias grbi='git rebase -i'

alias gcb='git copy-branch-name'
alias ge='git-edit-new'

ghelp() {
  {
    grep "^alias g" ~/.dotfiles/git/aliases.zsh \
      | sed 's/^alias \([^=]*\)=\(.*\)/\1\t\2/'
    grep -E "^g[a-zA-Z]*\(\)" ~/.dotfiles/git/aliases.zsh \
      | sed 's/^\([a-zA-Z]*\)().*/\1\tfunction/'
  } | column -t -s $'\t'
}
