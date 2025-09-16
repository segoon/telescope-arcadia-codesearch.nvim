local vim = vim

local pickers = require("telescope.pickers")
local finders = require("telescope.finders")
local sorters = require("telescope.sorters")
local make_entry = require("telescope.make_entry")
local conf = require("telescope.config").values
local flatten = vim.tbl_flatten

local function run(opts)
  local cwd = nil
  if opts.root then
    cwd = vim.fs.root(0, '.arcadia.root')
    opts.cwd = cwd
  end

  local live_grepper = finders.new_job(function(prompt)
    if not prompt or prompt == "" then
      return nil
    end

    local yagrep = { 'ya', 'grep', '--remote', '-m', '10000', '-l' }
    return flatten { yagrep, "--", prompt }
  end, opts.entry_maker or make_entry.gen_from_file(opts), nil, cwd)
  -- TODO: cache in fs

  pickers
    .new(opts, {
      prompt_title = "Arcadia code search",
      finder = live_grepper,
      previewer = conf.file_previewer(opts),
      sorter = sorters.highlighter_only(opts),
    })
    :find()
end

return require("telescope").register_extension({
  exports = {
    arcadia_cs = run,
  },
})
