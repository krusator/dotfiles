return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- the main branch does not support lazy-loading
  build = ":TSUpdate",
  dependencies = {
    "windwp/nvim-ts-autotag",
  },
  config = function()
    -- nvim-treesitter (main) only installs parsers and queries;
    -- highlighting is enabled per buffer below via vim.treesitter.start().
    require("nvim-treesitter").setup({})
    require("nvim-treesitter").install({
      "json",
      "javascript",
      "typescript",
      "tsx",
      "yaml",
      "html",
      "css",
      "prisma",
      "markdown",
      "markdown_inline",
      "graphql",
      "bash",
      "lua",
      "vim",
      "dockerfile",
      "gitignore",
      "query",
      "vimdoc",
      "c",
      "java",
      "php",
      "phpdoc",
      "regex",
      "twig",
      "gotmpl",
      "helm",
      "go",
      "gomod",
      "gosum",
      "terraform",
      "hcl",
      "gitcommit",
      "git_rebase",
      "make",
      "xml",
      "nginx",
    })

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("skrug-treesitter", { clear = true }),
      pattern = "*",
      callback = function(args)
        if not pcall(vim.treesitter.start, args.buf) then
          return
        end
        -- only use treesitter indent where nvim-treesitter ships indent queries;
        -- otherwise keep the filetype's own indentexpr (e.g. vim, dockerfile)
        local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
        if lang and vim.treesitter.query.get(lang, "indents") then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })

    require("nvim-ts-autotag").setup()
  end,
}
