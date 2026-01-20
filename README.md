# dotfiles

my personal dev environment configs.

## quick setup on a new machine

```bash
# 1. clone
git clone https://github.com/zjwu0522/.dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# 2. install oh-my-bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)"

# 3. install fzf (fuzzy finder)
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install

# 4. install ble.sh (better line editor)
git clone --recursive --depth 1 --shallow-submodules https://github.com/akinomyoga/ble.sh.git
make -C ble.sh install PREFIX=~/.local
rm -rf ble.sh

# 5. deploy dotfiles
./sync-from-repo.sh

# 6. reload
source ~/.bashrc
```

## save changes

```bash
cd ~/.dotfiles
./sync-to-repo.sh
git add -A && git commit -m "update configs" && git push
```

## what's included

| file | description |
|------|-------------|
| `.bashrc` | shell config with oh-my-bash |
| `.vimrc` | vim config (python-friendly, jj to exit) |
| `.tmux.conf` | tmux config (mouse, splits with \| and -) |
| `.gitconfig` | git aliases and settings |
| `.inputrc` | better tab completion |
| `.gitignore_global` | global ignore patterns |
| `.oh-my-bash/themes/my-awesome-theme/` | custom prompt theme |

## key shortcuts

**vim**: `jj` exit insert | `space+w` save | `space+q` quit | `ctrl+hjkl` navigate splits

**tmux**: `prefix+|` vsplit | `prefix+-` hsplit | `prefix+r` reload config
