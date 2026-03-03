local function get_random_png_from_header()
  local fs = vim.loop
  local random_file
  local count = 0

  -- Dynamic base path to header_img
  local header_img_dir = vim.fn.stdpath("config") .. "/lua/custom/header_img"

  local function scan(path)
    local handle = fs.fs_scandir(path)
    if not handle then
      return
    end

    while true do
      local name, type = fs.fs_scandir_next(handle)
      if not name then
        break
      end
      local full_path = path .. "/" .. name

      if type == "file" and name:match("%.png$") then
        count = count + 1
        if math.random() < 1 / count then
          random_file = full_path
        end
      elseif type == "directory" then
        scan(full_path)
      end
    end
  end

  scan(header_img_dir)

  if random_file then
    -- Convert absolute path to start with ~
    local home = vim.loop.os_homedir()
    return random_file:gsub("^" .. home, "~")
  end
end

return {
  {
    "snacks.nvim",
    config = function(_, opts)
      -- Seed RNG
      math.randomseed(os.time())

      local cmd
      if math.random(2) == 1 then
        cmd = "pokemon-colorscripts -r --no-title -s --big"
      else
        cmd = "chafa " .. get_random_png_from_header() .. " --format symbols --align center,center --symbols vhalf"
      end

      opts.dashboard = {
        sections = {
          {
            {
              pane = 1,
              section = "terminal",
              cmd = cmd,
              height = 20,
              padding = 1,
            },

            { section = "startup", pane = 1 },
          },
          {
            pane = 2,
            { icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
            { icon = " ", title = "Keymaps", section = "keys", indent = 2, padding = 1 },
            { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
            {
              icon = " ",
              title = "Git Status",
              section = "terminal",
              enabled = function()
                return Snacks.git.get_root() ~= nil
              end,
              cmd = "git status --short --branch --renames",
              height = 5,
              padding = 1,
              ttl = 5 * 60,
              indent = 3,
            },
          },
        },
      }

      require("snacks").setup(opts)
    end,
  },
}
