-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    mappings = {
      n = {
        -- open TODOs in the picker (stock default for this is <Leader>fT)
        ["<Leader>T"] = {
          function()
            if not package.loaded["todo-comments"] then -- make sure to load todo-comments
              require("lazy").load { plugins = { "todo-comments.nvim" } }
            end
            require("snacks").picker.todo_comments()
          end,
          desc = "Open TODOs in picker",
        },
      },
    },
  },
}
