local fs = require("filesystem")

local function copyRecursive(from, to)
  if fs.isDirectory(from) then
    fs.makeDirectory(to)
    for file in fs.list(from) do
      copyRecursive(fs.concat(from, file), fs.concat(to, file))
    end
  else
    fs.copy(from, to)
  end
end

return function(src, dst)
  if not src or not dst then
    print("Uso: cp <origen> <destino>")
    return
  end

  if not fs.exists(src) then
    print("No existe: " .. src)
    return
  end

  copyRecursive(src, dst)
end
