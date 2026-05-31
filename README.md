# dotfiles

个人配置文件备份。整体走 **Kali Linux 风格**（绿/蓝配色 + 近黑底）。

## 内容

| 目录 | 说明 |
|------|------|
| `vim/` | 终端 Vim 配置：`.vimrc` + 自定义 `kali` airline 主题 |
| `zsh/` | oh-my-zsh 的 `kali` 主题 |
| `ghostty-config/` | Ghostty 终端配置（submodule，源自 Gist） |

## vim

- 状态栏：自定义 `kali` airline 主题（普通绿 / 插入蓝 / 替换红 / 可视黄，复刻 Kali 提示符配色）
- 底色：`onedark`（冷灰近黑），当前行号用 Kali 绿
- 依赖：vim-plug、vim-airline、Nerd Font（终端字体）

### 安装

```sh
ln -sf "$PWD/vim/.vimrc" ~/.vimrc
mkdir -p ~/.vim/autoload/airline/themes
ln -sf "$PWD/vim/autoload/airline/themes/kali.vim" ~/.vim/autoload/airline/themes/kali.vim
```

进入 vim 执行 `:PlugInstall` 安装插件。

## zsh

```sh
ln -sf "$PWD/zsh/kali.zsh-theme" ~/.oh-my-zsh/custom/themes/kali.zsh-theme
# 在 ~/.zshrc 设置 ZSH_THEME="kali"
```
