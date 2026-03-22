local fs = require("filesystem")

return function(src, dst)
  if not src or not dst then
    print("Uso: mv <origen> <destino>")
    return
  end

  if not fs.exists(src) then
    print("No existe: " .. src)
    return
  end

  local ok, err = fs.rename(src, dst)

  if not ok then
    print("Error: " .. tostring(err))
  end
end
