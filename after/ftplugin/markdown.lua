-- Modo normal: insertar comentario y comenzar a escribir
vim.keymap.set("n", "<leader>c", "a<!--  --><Left><Left><Left><Left>", {
  buffer = true,
  desc = "Insertar comentario HTML",
})

-- Modo visual: rodear la selección con un comentario
vim.keymap.set("x", "<leader>c", "S!", {
  buffer = true,
  remap = true,
  desc = "Comentar selección",
})
