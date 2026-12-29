inputs:
{
  config,
  wlib,
  lib,
  pkgs,
  options,
  ...
}:
let
  minimal = config.nvim.profile == "minimal";

  defaultPlugins = with pkgs.vimPlugins; [
    kanagawa-nvim
    tokyonight-nvim
    cyberdream-nvim
    vague-nvim
    themery-nvim
    noice-nvim
    toggleterm-nvim
    render-markdown-nvim
    gitsigns-nvim
    mason-nvim
    mason-lspconfig-nvim
    nvim-lint
    nvim-lspconfig
    blink-cmp
    blink-lib
    conform-nvim
    lazygit-nvim
    nvim-ts-autotag
    live-preview-nvim
    nvim-treesitter-textobjects
    (nvim-treesitter.withPlugins (
      plugins: with plugins; [
        nix
        lua
        bash
        vim
        python
        json
        markdown
        yaml
        toml
        html
        css
      ]
    ))
  ];

  minimalPlugins = with pkgs.vimPlugins; [
    fzf-lua
    oil-nvim
    nvim-autopairs
    nvim-web-devicons
    lualine-nvim
    (nvim-treesitter.withPlugins (
      plugins: with plugins; [
        nix
        lua
      ]
    ))
  ];

  minimalRuntime = with pkgs; [
    tree-sitter
    git
    lua
    lua-language-server
    nixd
    nixfmt
    ripgrep
    zip
    unzip
  ];

  defaultRuntime = with pkgs; [
    lazygit
    markdown-oxide
    fzf
    fd
    gcc
    python315
    marksman
    bash-language-server
    superhtml
    vscode-langservers-extracted
  ];

  customPlugins = minimalPlugins ++ (if minimal then [ ] else defaultPlugins);

  customPkgs = minimalRuntime ++ (if minimal then [ ] else defaultRuntime);
in
{
  imports = [ wlib.wrapperModules.neovim ];

  options.nvim.profile = lib.mkOption {
    type = lib.types.enum [
      "default"
      "minimal"
    ];
    default = "default";
    description = "Neovim configuration profile";
  };

  config = {
    specs.general = customPlugins;
    runtimePkgs = customPkgs;

    settings.config_directory = ./.;

    env.NVIM_MINIMAL = (if minimal then "1" else "0");
  };
}
