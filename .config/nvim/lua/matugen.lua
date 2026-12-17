-- Written by crux from bin/theme-templates/nvim-matugen.lua on every wallpaper
-- change. Needs RRethy/base16-nvim. Load it with require('matugen').setup().
local M = {}

function M.setup()
  require('base16-colorscheme').setup {
    -- Background tones
    base00 = '#0f150d', -- Default Background
    base01 = '#1c2119', -- Lighter Background (status bars)
    base02 = '#262c23', -- Selection Background
    base03 = '#899482', -- Comments, Invisibles
    -- Foreground tones
    base04 = '#bfcab7', -- Dark Foreground (status bars)
    base05 = '#dfe4d7', -- Default Foreground
    base06 = '#dfe4d7', -- Light Foreground
    base07 = '#dfe4d7', -- Lightest Foreground
    -- Accent colors
    base08 = '#ffb4ab', -- Variables, XML Tags, Errors
    base09 = '#93d4ba', -- Integers, Constants
    base0A = '#b0cfaa', -- Classes, Search Background
    base0B = '#ffb1bf', -- Strings, Diff Inserted
    base0C = '#93d4ba', -- Regex, Escape Chars
    base0D = '#ffb1bf', -- Functions, Methods
    base0E = '#b0cfaa', -- Keywords, Storage
    base0F = '#93000a', -- Deprecated, Embedded Tags
  }
end

-- crux sends SIGUSR1 after rewriting this file: re-read it and recolour.
if not vim.g.crux_matugen_signal then
  vim.g.crux_matugen_signal = true
  local signal = vim.uv.new_signal()
  signal:start('sigusr1', vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end))
end

return M
