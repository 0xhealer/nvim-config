-- smear-cursor: animates the cursor as it moves (jumps, motions, window switches), like Neovide's animated cursor.

require('packinstall').add {
  'https://github.com/sphamba/smear-cursor.nvim',
}

-- Neovide animates the cursor itself. kitty (cursor_trail) and ghostty (cursor-trail shader) also animate it, so the
-- two can stack there: :SmearCursorToggle turns this one off for the session. See `:help smear-cursor`.
if vim.g.neovide then
  return
end

require('smear_cursor').setup {
  smear_between_buffers = true,
  smear_between_neighbor_lines = true,
  smear_insert_mode = true,
  -- snappier than the defaults (0.6 / 0.45) so motions do not feel laggy
  stiffness = 0.8,
  trailing_stiffness = 0.6,
  stiffness_insert_mode = 0.7,
  trailing_stiffness_insert_mode = 0.7,
  -- the theme is transparent: without legacy computing glyphs the smear casts a shadow, keep it close to the
  -- terminal background (Kanagawa Wave, darkened)
  transparent_bg_fallback_color = '#16161d',
}
