local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

-- ─── Font ────────────────────────────────────────────────────────────────────
config.font = wezterm.font('JetBrainsMono Nerd Font Mono', { weight = 'DemiBold' })
config.font_size = 13.0
config.use_cap_height_to_scale_fallback_fonts = true

-- Ligatures off (matching iTerm2 "ASCII Ligatures: false")
config.harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' }

-- ─── Colors (migrated from iTerm2 Default profile – Dark mode) ───────────────
config.color_scheme = 'iterm2-default-dark'
config.color_schemes = {
  ['iterm2-default-dark'] = {
    foreground = '#cdd6f4',
    background = '#1e1e2e',
    cursor_bg   = '#f5e0dc',
    cursor_fg   = '#1e1e2e',
    cursor_border = '#f5e0dc',
    selection_fg = '#cdd6f4',
    selection_bg = '#585b70',
    ansi = {
      '#45475a', -- black   (Ansi 0)
      '#f38ba8', -- red     (Ansi 1)
      '#a6e3a1', -- green   (Ansi 2)
      '#f9e2af', -- yellow  (Ansi 3)
      '#5d7db4', -- blue    (Ansi 4)
      '#f5c2e7', -- magenta (Ansi 5)
      '#94e2d5', -- cyan    (Ansi 6)
      '#a6adc8', -- white   (Ansi 7)
    },
    brights = {
      '#585b70', -- bright black   (Ansi 8)
      '#f37799', -- bright red     (Ansi 9)
      '#89d88b', -- bright green   (Ansi 10)
      '#ebd391', -- bright yellow  (Ansi 11)
      '#74a8fc', -- bright blue    (Ansi 12)
      '#f2aede', -- bright magenta (Ansi 13)
      '#6bd7ca', -- bright cyan    (Ansi 14)
      '#bac2de', -- bright white   (Ansi 15)
    },
    tab_bar = {
      background = '#181825',
      active_tab = {
        bg_color  = '#cba6f7',
        fg_color  = '#1e1e2e',
        intensity = 'Bold',
      },
      inactive_tab = {
        bg_color = '#313244',
        fg_color = '#a6adc8',
      },
      inactive_tab_hover = {
        bg_color = '#45475a',
        fg_color = '#cdd6f4',
      },
      new_tab = {
        bg_color = '#181825',
        fg_color = '#a6adc8',
      },
      new_tab_hover = {
        bg_color = '#313244',
        fg_color = '#cdd6f4',
      },
    },
  },
}

-- ─── Cursor ──────────────────────────────────────────────────────────────────
config.default_cursor_style = 'SteadyBlock'   -- Blinking Cursor: false
config.cursor_thickness = '2px'

-- ─── Window ──────────────────────────────────────────────────────────────────
config.window_padding = { left = 4, right = 4, top = 4, bottom = 4 }
config.window_decorations = 'RESIZE'           -- hide title bar, keep resize
config.window_background_opacity = 0.9
config.macos_window_background_blur = 30

-- macOS: match iTerm2 "hide scrollbar"
config.enable_scroll_bar = false

-- ─── Scrollback ──────────────────────────────────────────────────────────────
config.scrollback_lines = 1000

-- ─── Terminal ────────────────────────────────────────────────────────────────
config.term = 'wezterm'

-- ─── Option / Alt key → Esc+ (iTerm2: Option Key Sends = Esc+) ───────────────
config.send_composed_key_when_left_alt_is_pressed  = false
config.send_composed_key_when_right_alt_is_pressed = false

-- ─── Tab bar ─────────────────────────────────────────────────────────────────
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.hide_tab_bar_if_only_one_tab = true
config.show_tab_index_in_tab_bar = false

-- ─── Bell ────────────────────────────────────────────────────────────────────
-- iTerm2: Silence Bell=false, Visual Bell=true, Flashing Bell=false
config.audible_bell = 'Disabled'
config.visual_bell = {
  fade_in_duration_ms  = 75,
  fade_out_duration_ms = 75,
  target = 'CursorColor',
}

-- ─── Mouse ───────────────────────────────────────────────────────────────────
config.mouse_bindings = {
  -- Right-click → paste (iTerm2: Button,2,1,, → kPasteFromClipboardPointerAction)
  {
    event   = { Down = { streak = 1, button = 'Right' } },
    mods    = 'NONE',
    action  = act.PasteFrom 'Clipboard',
  },
}

-- ─── Key bindings ────────────────────────────────────────────────────────────
-- Migrated from iTerm2 Keyboard Map (action 10 = SendText/Escape sequence)
--   Ctrl+Shift+H → \033[1;6H
--   Ctrl+Shift+J → \033[1;6J
--   Ctrl+Shift+K → \033[1;6K
--   Ctrl+Shift+L → \033[1;6L
config.keys = {
  {
    key   = 'H',
    mods  = 'CTRL|SHIFT',
    action = act.SendString '\x1b[1;6H',
  },
  {
    key   = 'J',
    mods  = 'CTRL|SHIFT',
    action = act.SendString '\x1b[1;6J',
  },
  {
    key   = 'K',
    mods  = 'CTRL|SHIFT',
    action = act.SendString '\x1b[1;6K',
  },
  {
    key   = 'L',
    mods  = 'CTRL|SHIFT',
    action = act.SendString '\x1b[1;6L',
  },
  -- Keep standard macOS clipboard shortcuts
  { key = 'c', mods = 'SUPER', action = act.CopyTo 'Clipboard' },
  { key = 'v', mods = 'SUPER', action = act.PasteFrom 'Clipboard' },
  -- New tab / close tab
  { key = 't', mods = 'SUPER', action = act.SpawnTab 'CurrentPaneDomain' },
  { key = 'w', mods = 'SUPER', action = act.CloseCurrentTab { confirm = false } },
  -- Split panes (replaces iTerm2 Cmd+D / Cmd+Shift+D)
  { key = 'd', mods = 'SUPER',       action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = 'd', mods = 'SUPER|SHIFT', action = act.SplitVertical   { domain = 'CurrentPaneDomain' } },
  -- Navigate panes
  { key = '[', mods = 'SUPER', action = act.ActivatePaneDirection 'Prev' },
  { key = ']', mods = 'SUPER', action = act.ActivatePaneDirection 'Next' },
  -- Font size
  { key = '=', mods = 'SUPER', action = act.IncreaseFontSize },
  { key = '-', mods = 'SUPER', action = act.DecreaseFontSize },
  { key = '0', mods = 'SUPER', action = act.ResetFontSize },
}

return config
