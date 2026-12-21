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
function M.init(is_laptop)
  M.is_laptop = is_laptop
  local default = is_laptop and "laptop" or "main"
  M.current = read_first_line(M.state_file) or os.getenv("HYPRLAND_PROFILE") or default
end

function M.is_minimal()
  return M.current == "minimal" or M.current == "laptop"
end

return M
