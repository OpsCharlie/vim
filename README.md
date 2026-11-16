# nvim

## Dependencies

```bash
sudo apt install curl git gcc inotify-tools \
                 python3-pip python3-venv \
                 ripgrep fd-find luarocks jq rust
```

### python env

```bash
python3 -m venv ~/venv/3.12.3
echo '[ -f ~/venv/3.12.3/bin/activate ] && source ~/venv/3.12.3/bin/activate' >> ~/.bashrc
```

### neovim

```bash
# This is done via the __deploy.sh script
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.appimage
chmod +x nvim-linux-x86_64.appimage
ln -s nvim-linux-x86_64.appimage nvim
```

### nodejs/npm

```bash
# https://github.com/nvm-sh/nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.38.0/install.sh | bash
source ~/.bashrc
nvm install --lts --default
```

### golang

```bash
# install go
sudo apt install golang
# set go bin in path in .bashrc or .zshrc
if [ -d "$HOME/go/bin/" ]; then
    PATH="$HOME/go/bin/:$PATH"
fi

# or install go via snap
sudo snap install go --classic
```

## Mason

In nvim, run `:MasonToolsInstall` to install the tools listed in `lua/config/mason/init.lua`:

```ini
ansible-language-server
bash-debug-adapter
bash-language-server
black
codespell
debugpy
delve
djlint
docker-compose-language-service
golangci-lint
gopls
jq-lsp
json-lsp
lua-language-server
markdownlint
mbake
php-debug-adapter
powershell-editor-services (sudo snap install powershell)
prettier
pyright
ruff
shellcheck
shellharden
shfmt
systemd-lsp
systemdlint
terraformls
tflint
tree-sitter-cli
```

## Keymaps

| Key                | Mode           | Description                                |
|--------------------|----------------|--------------------------------------------|
| `<ESC><ESC>`       | n              | Clear search                               |
| `<CR>`             | n              | New line in normal mode                    |
| `<SPACE>`          | n              | Add space in normal mode                   |
| `<S-TAB>`          | n              | Previous buffer                            |
| `<TAB>`            | n              | Next buffer                                |
| `<F2>`             | n,ft=logstash  | Format logstash config                     |
| `<F7>`             | n              | Step Into (DAP)                            |
| `<`                | v              | Indent line                                |
| `>`                | v              | Indent line                                |
| `K`                | n              | Hover Document (LSP)                       |
| `K`                | n,v,ft=ansible | Ansible doc                                |
| `n`                | n              | Next search match (centered, hlslens)      |
| `N`                | n              | Previous search match (centered, hlslens)  |
| `s`                | n,v            | Flash                                      |
| `S`                | n,v            | Flash Treesitter                           |
| `R`                | v              | Treesitter Search (Flash)                  |
| `dm`               | n              | Delete mark on current line                |
| `gD`               | n              | Goto Declaration LSP                       |
| `gI`               | n              | Goto Implementation LSP                    |
| `gd`               | n              | Goto Definition LSP                        |
| `gR`               | n              | References LSP                             |
| `gy`               | n              | Goto Type Definition LSP                   |
| `gp`               | n              | Reselect last pasted/changed text          |
| `<C-e>`            | n,v            | Toggle comment                             |
| `<C-h>`            | n              | Move to left pane (smart-splits)           |
| `<C-j>`            | n              | Move to lower pane (smart-splits)          |
| `<C-k>`            | n              | Move to upper pane (smart-splits)          |
| `<C-l>`            | n              | Move to right pane (smart-splits)          |
| `<M-h>`            | n              | Resize left                                |
| `<M-j>`            | n              | Resize down                                |
| `<M-k>`            | n              | Resize up                                  |
| `<M-l>`            | n              | Resize right                               |
| `<C-w>z`           | n              | Toggle Zoom                                |
| `<C-+>`            | n              | Increase Neovide scale                     |
| `<C-->`            | n              | Decrease Neovide scale                     |
| `<C-=>`            | n              | Reset Neovide scale                        |
| `<C-J>`            | i              | Accept copilot suggestion                  |
| `<C-t>`            | n,i            | Tab next                                   |
| `<C-S-t>`          | n,i            | Tab previous                               |
| `<C-S-n>`          | n              | New tab                                    |
| `<C-n>`            | n              | Toggle Snacks Explorer                     |
| `<M-n>`            | n              | Jump to Snacks Explorer                    |
| `<leader>,`        | n              | Find Keymaps                               |
| `<leader>,h/j/k/l` | n              | Swap buffer left/down/up/right             |
| `<leader>/`        | n              | Grep Current Dir                           |
| `<leader>:`        | n              | Command History                            |
| `<leader>?`        | n              | Buffer Local Keymaps (which-key)           |
| `<leader>D`        | n              | Toggle Diagnostic Display                  |
| `<leader>N`        | n,ft=ansible   | Ansible name all tasks                     |
| `<leader>a`        | n,ft=ansible   | Insert ansible.builtin.                    |
| `<leader>ba`       | n              | Bookmark Add                               |
| `<leader>bd`       | n              | Buffer Delete (and file if scratch)        |
| `<leader>ca`       | n              | Code Action LSP                            |
| `<leader>ca`       | n,ft=ansible   | Ansible lint fix                           |
| `<leader>cf`       | n              | Code Format File LSP                       |
| `<leader>cp`       | n,v            | Prompt Actions (CopilotChat)               |
| `<leader>cq`       | n,v            | Quick Chat (CopilotChat)                   |
| `<leader>dC`       | n              | Run to Cursor (DAP)                        |
| `<leader>dT`       | n              | Terminate (DAP)                            |
| `<leader>db`       | n              | Toggle Breakpoint (DAP)                    |
| `<leader>dc`       | n              | Continue (DAP)                             |
| `<leader>du`       | n              | Toggle DAP UI                              |
| `<leader>fB`       | n              | Find Bookmarks                             |
| `<leader>fb`       | n              | Find Buffers                               |
| `<leader>fd`       | n              | Find Diagnostics Buffer                    |
| `<leader>ff`       | n              | Find Files                                 |
| `<leader>fg`       | n              | Find Git Files                             |
| `<leader>fm`       | n              | Find Marks                                 |
| `<leader>fs`       | n              | Find Symbols LSP                           |
| `<leader>gA`       | n              | Git Add Buffer                             |
| `<leader>gB`       | n,v            | Git Browse Github                          |
| `<leader>gD`       | n              | Git Diff                                   |
| `<leader>gL`       | n              | Git Blame Line                             |
| `<leader>gQ`       | n              | Git qflist all                             |
| `<leader>gS`       | n              | Git Stash                                  |
| `<leader>ga`       | n              | Git Add Hunk                               |
| `<leader>gb`       | n              | Git Blame                                  |
| `<leader>gc`       | n              | Commit message (CopilotChat)               |
| `<leader>gf`       | n              | Grep Current Dir                           |
| `<leader>gg`       | n              | Git Grep                                   |
| `<leader>gj`       | n              | Git Next Hunk                              |
| `<leader>gk`       | n              | Git Previous Hunk                          |
| `<leader>gl`       | n              | Git Log                                    |
| `<leader>gp`       | n              | Git Preview Hunk                           |
| `<leader>gq`       | n              | Git qflist                                 |
| `<leader>gs`       | n              | Git Status                                 |
| `<leader>lg`       | n              | Lazygit                                    |
| `<leader>mo`       | n              | Update ToC Markdown                        |
| `<leader>n`        | n,i,ft=ansible | Ansible name task                          |
| `<leader>o/`       | n,v            | Quick chat with current context (Opencode) |
| `<leader>ocm`      | n,v            | Commit message (Opencode)                  |
| `<leader>r`        | n              | LSP Rename All References                  |
| `<leader>sS`       | n              | Session Select                             |
| `<leader>sb`       | n              | Scratch Buffer                             |
| `<leader>sd`       | n              | Don't Save Current Session                 |
| `<leader>sf`       | n              | Find Scratch Buffer                        |
| `<leader>sl`       | n              | Session Restore Last Session               |
| `<leader>sr`       | n              | Session Restore                            |
| `<leader>tC`       | n              | Toggle ConcealLevel                        |
| `<leader>tD`       | n              | Toggle Dimming                             |
| `<leader>tH`       | n              | Toggle Hardtime                            |
| `<leader>tL`       | n              | Location List (Trouble)                    |
| `<leader>tO`       | n              | Toggle Outline                             |
| `<leader>tQ`       | n              | Quickfix List (Trouble)                    |
| `<leader>tT`       | n              | Toggle Treesitter Highlight                |
| `<leader>tW`       | n              | Toggle Words (LSP reference highlights)    |
| `<leader>tZ`       | n              | Toggle Zen Mode                            |
| `<leader>ta`       | n              | Toggle Auto-save                           |
| `<leader>tb`       | n              | Toggle Dark Background                     |
| `<leader>tc`       | n              | Toggle Copilot Chat                        |
| `<leader>td`       | n              | Diagnostics (Trouble)                      |
| `<leader>th`       | n              | Toggle Inlay Hints                         |
| `<leader>tl`       | n              | LSP Definitions / references (Trouble)     |
| `<leader>tm`       | n              | Toggle Table Mode                          |
| `<leader>tn`       | n              | Toggle numbers                             |
| `<leader>to`       | n,v            | Toggle Opencode                            |
| `<leader>ts`       | n              | Symbols LSP (Trouble)                      |
| `<leader>tt`       | n              | Toggle Terminal                            |
| `<leader>tw`       | n              | Toggle Wrap                                |
| `<leader>tz`       | n              | Toggle Zoom Mode                           |
