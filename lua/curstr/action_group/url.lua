local M = {}

function M.action_open(ctx)
  return ctx.opts.open(ctx.args.url)
end

M.opts = {
  open = function(url)
    local _, err = vim.ui.open(url)
    return err
  end,
}

M.default_action = "open"

return M
