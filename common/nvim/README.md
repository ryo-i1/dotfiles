# nvim


## Installation
```bash
$ bash common/nvim/install.sh

$ bash common/nvim/install.sh --home /tmp/test-home
```

## Uninstallation
```bash
$ bash common/nvim/uninstall.sh

$ bash common/nvim/uninstall.sh --home /tmp/test-home
```


## Directory structure

```plaintext
dotfiles/
├── common/
│   └── nvim/
│       ├── install.sh
│       └── dotnvim/
│           ├── init.lua
│           └── lua/
│               ├── options.lua
│               ├── keymaps.lua
│               └── plugins.lua
├── lib/
│   ├── common.sh
│   └── args.sh
```


## Requirements

### Homebrew

```bash
brew install neovim ripgrep fd node stylua shfmt clang-format jq prettier black shellcheck ruff
```

- telescope
    - `ripgrep fd`
- LSP
    - `node`
- formatter
    - `stylua shfmt clang-format jq prettier black`
- lint
    - `shellcheck ruff`

