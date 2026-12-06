local source = debug.getinfo(1, "S").source:sub(2)
local function normalize_path(path)
  if vim.fs and vim.fs.normalize then
    return vim.fs.normalize(path)
  end
  return vim.fn.fnamemodify(path, ":p")
end

local project_root = normalize_path(vim.fn.fnamemodify(source, ":p:h:h"))

local flutter_job
local terminal_buf
local reload_pending = false
local reload_poll_scheduled = false

local function is_running()
  return flutter_job ~= nil and vim.fn.jobwait({ flutter_job }, 0)[1] == -1
end

local function terminal_is_ready()
  if terminal_buf == nil or not vim.api.nvim_buf_is_valid(terminal_buf) then
    return false
  end

  for _, line in ipairs(vim.api.nvim_buf_get_lines(terminal_buf, 0, -1, false)) do
    if line:find("Flutter run key commands", 1, true)
      or line:find("r Hot reload", 1, true)
    then
      return true
    end
  end

  return false
end

local function poll_for_reload()
  reload_poll_scheduled = false

  if not reload_pending then
    return
  end

  if not is_running() then
    reload_pending = false
    return
  end

  if terminal_is_ready() then
    reload_pending = false
    vim.fn.chansend(flutter_job, "r")
    return
  end

  reload_poll_scheduled = true
  vim.defer_fn(poll_for_reload, 500)
end

local function request_reload()
  if not is_running() then
    return
  end

  reload_pending = true
  if not reload_poll_scheduled then
    reload_poll_scheduled = true
    vim.defer_fn(poll_for_reload, 0)
  end
end

local function run_flutter_web()
  if is_running() then
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      if vim.api.nvim_win_get_buf(win) == terminal_buf then
        vim.api.nvim_set_current_win(win)
        vim.cmd("startinsert")
        return
      end
    end

    vim.notify("Flutter Web is already running.", vim.log.levels.INFO)
    return
  end

  local source_window = vim.api.nvim_get_current_win()
  vim.cmd("botright 12new")
  terminal_buf = vim.api.nvim_get_current_buf()

  local ok, job = pcall(vim.fn.termopen, { "flutter", "run", "-d", "chrome", "-t", "lib/main_student_profile.dart" }, {
    cwd = project_root,
    on_exit = function(exited_job)
      vim.schedule(function()
        if flutter_job == exited_job then
          flutter_job = nil
          reload_pending = false
        end
      end)
    end,
  })

  if not ok or job <= 0 then
    flutter_job = nil
    vim.notify("Could not start Flutter. Check that Flutter and Chrome are installed.", vim.log.levels.ERROR)
    return
  end

  flutter_job = job
  if vim.api.nvim_win_is_valid(source_window) then
    vim.api.nvim_set_current_win(source_window)
  end
end

local function stop_flutter_web()
  if is_running() then
    vim.fn.chansend(flutter_job, "q")
  end
end

pcall(vim.api.nvim_del_user_command, "FlutterWeb")
pcall(vim.api.nvim_del_user_command, "FlutterWebStop")
vim.api.nvim_create_user_command("FlutterWeb", run_flutter_web, {})
vim.api.nvim_create_user_command("FlutterWebStop", stop_flutter_web, {})
vim.keymap.set("n", "<leader>fw", run_flutter_web, { desc = "Run Flutter Web in Chrome" })

local group = vim.api.nvim_create_augroup("FlutterWebHotReload", { clear = true })
vim.api.nvim_create_autocmd("BufWritePost", {
  group = group,
  pattern = "*.dart",
  callback = function(args)
    local file = normalize_path(vim.fn.fnamemodify(args.file, ":p"))
    local root = project_root:gsub("/$", "")
    if file:sub(1, #root + 1) == root .. "/" then
      request_reload()
    end
  end,
})
