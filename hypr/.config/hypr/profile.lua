local M = {}

local function read_first_line(path)
  local file = io.open(path, "r")
  if not file then
    return nil
  end

  local line = file:read("*l")
  file:close()
  return line
end

M.state_file = (os.getenv("XDG_CACHE_HOME") or (os.getenv("HOME") .. "/.cache")) .. "/hyprland-profile"
local config_dir = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr"
local default = read_first_line(config_dir .. "/default-profile") or "main"
M.current = read_first_line(M.state_file) or os.getenv("HYPRLAND_PROFILE") or default

function M.is_minimal()
  return M.current == "minimal"
end

return M
