{config, pkgs, ...}: {
  programs.neovim = {
    enable = true;
    vimAlias = true;
    vimdiffAlias = true;
    withPython3 = false;
    withRuby = false;

    plugins = with pkgs.vimPlugins; [
      vim-code-dark
      lualine-nvim
      which-key-nvim
      plenary-nvim
      telescope-nvim
      nvim-lspconfig
      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      conform-nvim
      (nvim-treesitter.withPlugins (p: with p; [
        bash c cpp go javascript json lua markdown nix python rust
        toml tsx typescript vim yaml
      ]))
    ];

    initLua = builtins.readFile ./init.lua;
  };

  programs.neovide = {
    enable = true;
    settings = {
      neovim-bin = "${config.programs.neovim.finalPackage}/bin/nvim";
      font = {
        normal = ["Iosevka Nerd Font"];
        size = 14.0;
      };
    };
  };

  home.packages = with pkgs; [
    ripgrep
    wl-clipboard
    xclip
    nil
    alejandra
    lua-language-server
    stylua
    pyright
    ruff
    rust-analyzer
    rustfmt
    clang-tools
    typescript-language-server
    vscode-langservers-extracted
    yaml-language-server
    bash-language-server
    gopls
    go
    marksman
    taplo
    prettier
    shfmt
  ];
}
