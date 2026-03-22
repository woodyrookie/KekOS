local fs = require("filesystem")

local function removeRecursive(path)
  if fs.isDirectory(path) then
    for file in fs.list(path) do
      local full = fs.concat(path, file)
      removeRecursive(full)
    end
    fs.remove(path)
  else
    fs.remove(path)
  end
end

return function(...)
  local args = {...}

  if #args == 0 then
    print("Uso: rm [-r] <ruta>")
    return
  end

  local recursive = false
  local target

  -- detectar flag -r
  if args[1] == "-r" then
    recursive = true
    target = args[2]
  else
    target = args[1]
  end

  if not target then
    print("Ruta no especificada")
    return
  end

  if not fs.exists(target) then
    print("No existe: " .. target)
    return
  end

  if fs.isDirectory(target) then
    if recursive then
      removeRecursive(target)
    else
      print("Es un directorio (usa -r)")
    end
  else
    fs.remove(target)
  end
end
