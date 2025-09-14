# dotfiles

Personal configuration files I keep synced across machines.

Pretty minimal - git config, editor settings, a few shell aliases, tmux config.

## Layout

- `git/` - gitconfig and global gitignore
- `editor/` - VSCode settings (subset)
- `shell/` - aliases and useful one-liners
- `tmux/` - tmux config

## Install

```bash
git clone https://github.com/EshanthsaiVanam/dotfiles ~/.dotfiles
cd ~/.dotfiles
bash install.sh
```

## Use at your own risk

These are tuned for my preferences. If you're going to copy anything, read it first.

The install script is idempotent: re-running just refreshes the symlinks.
