local term = require("term")

return function(path)
  if not path then
    print("Uso: edit <archivo>")
    return
  end

  term.clear()
  print("Editor simple (CTRL+D para guardar y salir)\n")

  local lines = {}

  -- cargar archivo si existe
  local file = io.open(path, "r")
  if file then
    for line in file:lines() do
      table.insert(lines, line)
      print(line)
    end
    file:close()
  end

  -- escribir nuevas líneas
  while true do
    local line = io.read()
    if not line then break end -- CTRL+D
    table.insert(lines, line)
  end

  -- guardar archivo
  local file = io.open(path, "w")
  for _, l in ipairs(lines) do
    file:write(l .. "\n")
  end
  file:close()

  print("\nGuardado en " .. path)
end
