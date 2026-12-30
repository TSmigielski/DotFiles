-- Disk-backed persistent_size: remembers floating window sizes across reboots.
-- Sizes are keyed by initial class + initial title (like the builtin), saved
-- when a window closes and restored when a matching window opens.

local stateDir = (os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")) .. "/hypr"
local stateFile = stateDir .. "/floating-sizes.lua"

-- Oldest entries get dropped past this, so one-off titles don't pile up forever
local maxEntries = 300

-- Windows that set their own size via a rule
local excludeClasses = {
   ["brave-nngceckbapebfimnlniiiahkandclblb-Default"] = true -- Bitwarden
}

local sizes = {}

local function load()
   local chunk = loadfile(stateFile, "t", {})
   if not chunk then return end
   local ok, data = pcall(chunk)
   if ok and type(data) == "table" then sizes = data end
end

local function save()
   local keys = {}
   for k in pairs(sizes) do keys[#keys + 1] = k end
   table.sort(keys, function(a, b) return sizes[a].t > sizes[b].t end)
   for i = maxEntries + 1, #keys do sizes[keys[i]] = nil end

   local f = io.open(stateFile, "w")
   if not f then
      os.execute("mkdir -p '" .. stateDir .. "'")
      f = io.open(stateFile, "w")
      if not f then return end
   end
   f:write("return {\n")
   for _, k in ipairs(keys) do
      local s = sizes[k]
      if s then f:write(string.format("   [%q] = { w = %d, h = %d, t = %d },\n", k, s.w, s.h, s.t)) end
   end
   f:write("}\n")
   f:close()
end

-- Same scope as the FloatingWindows rule; nil means "don't track this one"
local function keyOf(w)
   if not w.floating or w.xwayland or excludeClasses[w.initial_class] then return nil end
   if w.initial_class == "" and w.initial_title == "" then return nil end
   return w.initial_class .. "\t" .. w.initial_title
end

local function remember(w)
   local key = keyOf(w)
   if not key or w.size.x <= 0 or w.size.y <= 0 then return false end
   sizes[key] = { w = w.size.x, h = w.size.y, t = os.time() }
   return true
end

load()

hl.on("window.open", function(w)
   local key = keyOf(w)
   local s = key and sizes[key]
   local mon = w.monitor
   if not s or not mon then return end

   -- Rules already ran with the app's default size, so redo the
   -- FloatingWindows max_size/move math with the restored size
   local monW, monH = mon.width / mon.scale, mon.height / mon.scale
   local width = math.min(s.w, monW - 300)
   local height = math.min(s.h, monH - 300)
   local cursor = hl.get_cursor_pos()
   local x = math.min(cursor.x - mon.x + 50, monW - width - 50)
   local y = math.min(cursor.y - mon.y + 50, monH - height - 50)

   hl.dispatch(hl.dsp.window.resize({ x = width, y = height, window = w }))
   hl.dispatch(hl.dsp.window.move({ x = mon.x + x, y = mon.y + y, window = w }))
end)

hl.on("window.close", function(w)
   if remember(w) then save() end
end)

-- Catch windows still open when the session ends
hl.on("hyprland.shutdown", function()
   for _, w in ipairs(hl.get_windows({ floating = true })) do remember(w) end
   save()
end)
