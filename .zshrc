# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
FPATH="$(brew --prefix)/share/zsh/site-functions:${FPATH}"

source ~/antigen.zsh


# Load the oh-my-zsh's library.
antigen use oh-my-zsh

# Bundles from the default repo (robbyrussell's oh-my-zsh).
antigen bundle git
# antigen bundle gh  # Disabled - use 'gh completion -s zsh' instead
antigen bundle aws
antigen bundle gcloud
antigen bundle kubectl
# antigen bundle heroku
antigen bundle pip
antigen bundle nvm
antigen bundle command-not-found
antigen bundle brew
antigen bundle colorize
# antigen bundle ssh
# antigen bundle ssh-agent  # Not needed - using macOS native ssh-agent

# Ensure we use macOS native ssh-agent, not Secretive.
# Prefer launchctl-provided SSH_AUTH_SOCK when available; otherwise unset Secretive socket.
if [[ -n "$SSH_AUTH_SOCK" && "$SSH_AUTH_SOCK" == *"Secretive"* ]]; then
  if command -v launchctl &>/dev/null; then
    launch_sock="$(launchctl getenv SSH_AUTH_SOCK 2>/dev/null)"
    if [[ -n "$launch_sock" ]]; then
      export SSH_AUTH_SOCK="$launch_sock"
    else
      unset SSH_AUTH_SOCK
    fi
  else
    unset SSH_AUTH_SOCK
  fi
fi


# Syntax highlighting bundle.
antigen bundle zsh-users/zsh-syntax-highlighting
antigen theme romkatv/powerlevel10k

antigen apply

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"
# export GOPATH="/Users/shubham/devel/go"
# export PATH="$(go env GOPATH)/bin:$PATH"
source "$(brew --prefix)/share/google-cloud-sdk/path.zsh.inc"
source "$(brew --prefix)/share/google-cloud-sdk/completion.zsh.inc"
alias k=kubectl

# Created by `pipx` on 2024-11-13 07:49:00
export PATH="$PATH:/Users/shubham/.local/bin"
export NVM_DIR="$HOME/.nvm"
  [ -s "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" ] && \. "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" # This loads nvm
  [ -s "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm" ] && \. "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm" # This loads nvm bash_completion

# Secretive SSH agent (commented out - using macOS native instead)
# export SSH_AUTH_SOCK=/Users/shubham/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/shubham/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions

# GitHub CLI completion (must be after compinit)
if command -v gh &> /dev/null; then
    eval "$(gh completion -s zsh)"
fi
