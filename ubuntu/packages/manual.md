# Manually installed tools

| Tool | Installation source |
|---|---|
| Kitty | Official installer |
| Zed | Official installer |
| uv | Standalone installation |
| Ruff | uv tool |
| Tree-sitter CLI | GitHub Releases |
| JetBrains Mono Nerd Font | Nerd Fonts |

## Neovim

    sudo snap install nvim --classic

## Tree-sitter CLI

    mkdir -p ~/.local/bin

    gh release download v0.27.2 \
        --repo tree-sitter/tree-sitter \
        --pattern 'tree-sitter-linux-x64.gz' \
        --output /tmp/tree-sitter.gz

    gzip -dc /tmp/tree-sitter.gz > ~/.local/bin/tree-sitter
    chmod +x ~/.local/bin/tree-sitter
    rm /tmp/tree-sitter.gz

## fd compatibility

Ubuntu provides fd as fdfind.

    ln -s /usr/bin/fdfind ~/.local/bin/fd
