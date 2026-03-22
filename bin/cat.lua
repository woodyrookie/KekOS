return function(path)
  if not path then
    print("Uso: cat <archivo>")
    return
  end

  local file = io.open(path, "r")

  if not file then
    print("No se pudo abrir")
    return
  end

  for line in file:lines() do
    print(line)
  end

  file:close()
end
