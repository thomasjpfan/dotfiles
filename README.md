# My Dotfiles

```bash
git clone https://github.com/thomasjpfan/dotfiles --recurse-submodules
```

## ZSH

```bash
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

## Install brew files

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install.sh)"
brew bundle install
```

Install tailscale: https://tailscale.com/docs/install/mac

## Link

```bash
ln -sf ~/dotfiles/tmux.conf ~/.tmux.conf
ln -sf ~/dotfiles/zshrc ~/.zshrc
ln -sf ~/dotfiles/condarc ~/.condarc

mkdir -p ~/.config/git
ln -sf ~/dotfiles/gitconfig.ini ~/.config/git/config
ln -sf ~/dotfiles/gitignore_global ~/.config/git/ignore
ln -sf ~/dotfiles/gitattributes ~/.config/git/attributes
ln -sf ~/dotfiles/ripgreprc ~/.config/ripgreprc

ln -sf ~/dotfiles/bin ~/bin
ln -sf ~/dotfiles/direnvrc ~/.direnvrc
mkdir -p ~/.config/karabiner
ln -sf ~/dotfiles/karabiner.json  ~/.config/karabiner/karabiner.json
ln -sf ~/dotfiles/starship.toml ~/.config/starship.toml

mkdir -p ~/.config/nvim
ln -sf ~/dotfiles/nvim-config.vim ~/.config/nvim/init.vim
```

## Install vim plugins

```bash
nvim +PlugInstall +qall
```

## Optional mini.nvim profile

With Neovim 0.12 or newer, link the profile and open a new shell.

```bash
mkdir -p ~/.config/mini-nvim
ln -sf ~/dotfiles/mini-nvim.lua ~/.config/mini-nvim/init.lua
```

Run `mn [file]` to use this profile. The first launch installs mini.nvim automatically.

Press Space and pause to see shortcuts. Press Space then `f` for the search menu.

| Keys | Action |
| --- | --- |
| Space then `ff`, `fg`, `fb`, `fh` | Find files, grep live, switch buffers, search help |
| Space then `fr`, `fv` | Browse recent files or visits in the current project |
| Space then `fd`, `fc` | Browse diagnostics or preview colorschemes |
| Space then `gc`, `gh` | Browse Git commits or unstaged changes |
| Space then `bd` | Close the buffer and keep the window layout |
| Space then `tw` | Trim trailing whitespace in the current buffer |
| Space then `ss`, `sr` | Save a named session or restore one |
| Space then `e` | Toggle the file explorer |
| Space then `l` or `w` | Jump to a visible line or word |
| `ysiw)`, `ds)`, `cs)]` | Wrap a word in parentheses, remove them, or change them to brackets |
| `gS` | Split or join arguments |
| Alt + `h`, `j`, `k`, `l` | Move the current line or selection |
| `[h`, `]h` | Jump to the previous or next Git hunk |
| `[b`, `]b` / `[q`, `]q` / `[d`, `]d` | Navigate buffers, quickfix entries or diagnostics |
| `[i`, `]i` | Jump to the top or bottom of the indentation scope |
| `ga`, `gA` | Align selected text without or with a preview |
| `cx`, `cr`, `gm`, `gs` | Exchange, replace from a register, duplicate or sort text |

Sessions are saved manually in the profile's data directory. Reusing a name
overwrites that session. Save file edits separately before quitting.

## OSX setup

```bash
sh osx_setup.sh
```

# Linux

1. Install dependencies

```
sudo apt install zsh neovim tmux fzf
curl -sS https://starship.rs/install.sh | sh
curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
"${SHELL}" <(curl -L micro.mamba.pm/install.sh)

$ curl -LO https://github.com/BurntSushi/ripgrep/releases/download/14.1.0/ripgrep_14.1.0-1_amd64.deb
$ sudo dpkg -i ripgrep_14.1.0-1_amd64.deb
```

2. Install oh-my-zsh

```
sh -c "$(curl -fsSL https://raw.githubusercontent.com/robbyrussell/oh-my-zsh/master/tools/install.sh)"
```

3. Link .zshrc

```
ln -sf ~/dotfiles/zshrc ~/.zshrc

source ~/.zshrc
```

4. Install `lsd`

```
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
cargo install lsd
```

5. Link files

```
mkdir -p ~/.config/nvim

ln -s -f ~/dotfiles/tmux.conf ~/.tmux.conf
ln -sf  ~/dotfiles/nvim-config.vim ~/.config/nvim/init.vim
ln -sf ~/dotfiles/condarc ~/.condarc

mkdir -p ~/.config/git
ln -sf  ~/dotfiles/git-linux/config ~/.config/git/config
ln -sf  ~/dotfiles/gitignore_global ~/.config/git/ignore
ln -sf ~/dotfiles/direnvrc ~/.direnvrc
```

5. Install neovim plugins:

```
nvim +PlugInstall +qall
```
