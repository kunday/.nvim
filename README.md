# Neovim Config

Personal Neovim configuration based on [LazyVim](https://github.com/LazyVim/LazyVim).

## Bootstrap on a New Computer

Install Neovim and Git first, then clone this repo into the Neovim config path:

```sh
mv ~/.config/nvim ~/.config/nvim.backup-$(date +%Y%m%d%H%M%S) 2>/dev/null || true
git clone <repo-url> ~/.config/nvim
nvim --headless '+Lazy! sync' +qa
nvim --headless '+checkhealth lazyvim' +qa
```

## Attach a Remote

After creating an empty remote repository, connect this local repo with:

```sh
git remote add origin git@github.com:<user>/<repo>.git
git push -u origin main
```

## Reproducibility

`lazy-lock.json` is tracked so plugin versions can be reproduced across machines.
Run `nvim --headless '+Lazy! sync' +qa` after pulling changes.

The Avante plugin uses `yetone/avante.nvim` by default so it can be locked like
the rest of the plugin set. To test a local checkout, start Neovim with:

```sh
NVIM_USE_LOCAL_AVANTE=1 nvim
```
