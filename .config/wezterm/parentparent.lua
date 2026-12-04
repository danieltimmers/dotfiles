-- Put this file with the other tabline component files (same dir as parent.lua)
local parentparent = ''

return {
  default_opts = { max_length = 10 },
  update = function(tab, opts)
    local cwd_uri = tab.active_pane.current_working_dir
    if cwd_uri then
      local file_path = cwd_uri.file_path
      -- Replace backslashes with forward slashes for consistency
      file_path = file_path:gsub('\\', '/')
      -- Remove any leading and trailing slashes
      file_path = file_path:match('^/*(.-)/*$')
      parentparent = file_path:match('([^/]*)/[^/]*/[^/]*$')
    --  if parentparent then
    --      parentparent = "..."
    --  end
      if parentparent and #parentparent > opts.max_length then
        parentparent = parentparent:sub(1, opts.max_length - 1) .. '…'
      end
    end
    return parentparent or ''
  end,
}
