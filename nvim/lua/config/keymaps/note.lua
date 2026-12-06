local num = 0
function add_note(desc)
  -- lua format string:
  -- string.format("Player: %s, Score: %.2f", name, score)
  vim.keymap.set("n", "<Leader>?" .. tostring(num), "", { desc = desc })
  num = num + 1
end
-- Use whickkey and empty keymap as notes
--

add_note("C-x C-O for omni completion, like in dap repl pane")
add_note("]s to jump to next misspelled word")
add_note("[lazyvim] <leader>ss to list LSP symbols for easy code navigation")
add_note("za to toggle fold under cursor, fold keys start with z")
add_note("<leader>ft for floating terminal(lazygit)")
add_note(
  "<a-w> to cycle windows in a Snacks picker, then ? for help. <c-q> to send items to quickfix"
)
add_note("<c-s> Toggle flash.nvim search mode while seraching")
add_note("s/S to search with flash.nvim")
