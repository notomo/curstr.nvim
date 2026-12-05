local M = {}

local trailing_pattern = "[%.,;:!%?%)%]'\"]+$"

function M.create(ctx)
  local line = vim.api.nvim_get_current_line()
  local col = vim.api.nvim_win_get_cursor(0)[2] + 1
  local init = 1
  while true do
    local s, e = line:find(ctx.opts.pattern, init)
    if s == nil then
      return nil
    end
    if s <= col and col <= e then
      local url = line:sub(s, e):gsub(trailing_pattern, "")
      return "url", { url = url }
    end
    init = e + 1
  end
end

M.opts = {
  pattern = "https?://[%w%-%._~:/%?#%[%]@!%$&'%(%)%*%+,;=%%]+",
}

M.description = [[uses a url]]

return M
