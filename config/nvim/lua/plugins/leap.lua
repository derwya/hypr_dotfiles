-- leap.nvim moved to Codeberg and its GitHub repo was emptied, which breaks the
-- LazyVim leap extra (s/S/gs, and f/F/t/T via flit). Same plugin, new home.
return {
  { "ggandor/leap.nvim", url = "https://codeberg.org/andyg/leap.nvim" },
  {
    -- flit (unmaintained) still sets `case_sensitive`, which leap replaced with
    -- `ignorecase`; without this every f/t shows a deprecation warning.
    "ggandor/flit.nvim",
    opts = { opts = { case_sensitive = false, vim_opts = { ["go.ignorecase"] = false } } },
  },
}
