local internet = require("internet")
local fs = require("filesystem")

return function(url, path)
  if not url then
    print("Uso: wget <url> [archivo]")
    return
  end

  path = path or url:match("[^/]+$") or "download"

  print("Descargando...")

  local handle, err = internet.request(url)

  if not handle then
    print("Error: " .. tostring(err))
    return
  end

  local file = io.open(path, "wb")

  for chunk in handle do
    file:write(chunk)
  end

  file:close()

  print("Guardado como " .. path)
end
