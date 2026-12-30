{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    configure = {
      # O Neovim embrulhado pelo NixOS ignora ~/.config/nvim/init.lua;
      # esta linha manda ele carregar o init.lua da home mesmo assim.
      customRC = ''
        lua dofile(vim.fn.expand("~/.config/nvim/init.lua"))
      '';
      packages.myPlugins = with pkgs.vimPlugins; {
        start = [
          # Tema + ícones (precisa de Nerd Font no terminal)
          gruvbox-nvim
          catppuccin-nvim
          nvim-web-devicons

          # Interface
          lualine-nvim          # barra de baixo
          alpha-nvim            # dashboard inicial simples
          which-key-nvim        # mostra os atalhos quando aperta a tecla líder
          indent-blankline-nvim # linhas guias de indentação

          # Arquivos
          telescope-nvim        # busca fuzzy de arquivo/texto
          plenary-nvim          # dependência do telescope
          nvim-tree-lua         # árvore lateral de pastas

          # Código
          (nvim-treesitter.withPlugins (p: [
            p.nix p.python p.rust p.c p.lua p.html p.css
            p.bash p.markdown p.json p.toml p.yaml
          ]))
          nvim-lspconfig        # liga nos servidores de linguagem
          blink-cmp             # autocompletar
          nvim-autopairs        # fecha parênteses/chaves sozinho
        ];
      };
    };
  };

  # Servidores de linguagem (o "cérebro" do autocompletar e dos erros)
  environment.systemPackages = with pkgs; [
    nil                             # Nix
    pyright                         # Python
    rust-analyzer                   # Rust
    clang-tools                     # C (clangd)
    lua-language-server             # Lua
    vscode-langservers-extracted    # HTML + CSS
    ripgrep                         # busca de texto do telescope
    fd                              # busca de arquivo do telescope
    tree-sitter                     # CLI exigido pelo nvim-treesitter novo
  ];
}
