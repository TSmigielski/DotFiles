local noOpacityClasses = {
   "com.gabm.satty",
   "com.github.PintaProject.Pinta",
   "gimp",
   "krita",
   "org.godotengine.Editor",
   "pinta",
   "Unity"
}

hl.window_rule({
   name = "ContextMenu",
   match = {
      float = true,
      class = "^$",
      title = "^$"
   },
   no_blur = true,
   rounding = 0,
   opacity = "1 override"
})

hl.window_rule({
   name = "NoOpacity",
   match = {
      class = table.concat(noOpacityClasses, "|")
   },
   no_blur = true,
   opacity = "1 override"
})

-- Floating window tweaks
hl.window_rule({
   name = "FloatingWindows",
   match = {
      float = true,
      xwayland = false
   },
   -- Within a session; floatingSizes.lua persists sizes across restarts
   persistent_size = true,
   move = {
      "min(cursor_x+50, monitor_w-window_w-50)",
      "min(cursor_y+50, monitor_h-window_h-50)"
   },
   max_size = {
      "monitor_w-300",
      "monitor_h-300"
   }
})

hl.window_rule({
   name = "Unity",
   match = {
      class = "Unity"
   },
   no_initial_focus = true
})

hl.window_rule({
   name = "Satty",
   match = {
      class = "com.gabm.satty"
   },
   float = true
})

-- Workspace assignements
hl.window_rule({
   name = "Brave",
   workspace = 6,
   match = {
      class = "brave-browser"
   }
})

hl.window_rule({
   name = "Feishin",
   workspace = 10,
   match = {
      class = "feishin"
   }
})

hl.window_rule({
   name = "PcManFmFloat",
   match = {
      class = "pcmanfm-qt",
      initial_title = "Copy Files|Move Files|Search Files|Removable medium is inserted"
   },
   float = true
})

hl.window_rule({
   name = "EngrampaExtract",
   match = {
      class = "engrampa",
      initial_title = "Extract"
   },
   float = true
})

hl.window_rule({
   name = "Bitwarden",
   match = {
      initial_class = "brave-nngceckbapebfimnlniiiahkandclblb-Default"
   },
   float = true,
   size = { 480, 620 },
   move = "monitor_w-520 (monitor_h/2)-275"
})
