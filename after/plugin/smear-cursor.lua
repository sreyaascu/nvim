require("smear_cursor").setup({
  cursor_color = "#ffffff",

  -- Keep target letters visible immediately in both Normal and Insert modes
  never_draw_over_target = true,
  hide_target_hack = false,

  -- Elastic stretch for Normal-mode jumps
  stiffness = 0.85,
  trailing_stiffness = 0.25,
  damping = 0.55,

  -- Instant leading edge with a slightly longer, smoother tail in Insert mode
  smear_insert_mode = true,
  stiffness_insert_mode = 0.95,
  trailing_stiffness_insert_mode = 0.55,
  damping_insert_mode = 0.75,
  max_length_insert_mode = 6,

  distance_stop_animating = 0.3,
  max_length = 25,
  time_interval = 7,

  legacy_computing_symbols_support = true,
  smear_between_buffers = true,
  smear_between_neighbor_lines = true,
})
