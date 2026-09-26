{ pkgs, ... }: {
  # Plugins that will be loaded at startup
  startupPlugins = {
    general = with pkgs.vimPlugins; [
      plenary-nvim
      lze
      lzextras

      nvchad-ui
      nvim-web-devicons
      base46

      conform-nvim
      nvim-lint
      nvim-lspconfig
      nvim-treesitter.withAllGrammars

      # shared library, required by both nvim-dap-ui and neotest
      nvim-nio
    ];
  };

  # Plugins that will not loaded at startup
  # Use `lze` or `lz.n` to lazy load these
  # Use `:NixCats pawsible` to see the `packadd` expects
  optionalPlugins = {
    general = with pkgs.vimPlugins; [
      blink-cmp
      # git
      diffview-nvim
      git-worktree-nvim
      neogit
      gitsigns-nvim

      mini-surround

      nvim-tree-lua
      nvim-treesitter-context
      render-markdown-nvim

      telescope-nvim
      telescope-fzf-native-nvim

      pkgs.neovimPlugins.auto-dark-mode-nvim
    ];
    testing = with pkgs.vimPlugins; [
      neotest
      neotest-golang
      neotest-jest
    ];
    ai = with pkgs.vimPlugins; [
      avante-nvim
      blink-cmp-avante
      # deps
      nui-nvim
    ];
    debug = with pkgs.vimPlugins; [
      nvim-dap
      nvim-dap-ui
      nvim-dap-go
    ];
  };

  # Runtime plugin dependencies
  lspsAndRuntimeDeps = {
    general = with pkgs; [
      fd
      ripgrep
    ];
    lang = {
      docker = with pkgs; [ hadolint ];
      javascript = with pkgs; [
        biome
        prettierd
        typescript-language-server
        tailwindcss-language-server
        # provides the eslint and json language servers
        vscode-langservers-extracted
        # DAP server for debugging tests, exposes the `js-debug` binary
        vscode-js-debug
      ];
      terraform = with pkgs; [
        # terraform-ls and conform both shell out to a terraform binary;
        # terraform itself is unfree from 1.6 on
        opentofu
        terraform-ls
      ];
      yaml = with pkgs; [
        yaml-language-server
        yamlfmt
      ];
      go = with pkgs; [
        go
        gopls
        gofumpt
        gotools
        golangci-lint
        gotestsum
      ];
      lua = with pkgs; [
        lua-language-server
        stylua
      ];
      nix = with pkgs; [
        nixd
        nixfmt
      ];
    };
  };

  # Runtime environment variables
  environmentVariables = { };

  # Runtime shared libraries
  sharedLibraries = { };

  # Extra wrapper arguments, if needed
  # See https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh
  extraWrapperArgs = { };

  # Extra categories to enable
  # See :help nixCats.flake.outputs.categoryDefinitions.default_values
  extraCats = { };
}
