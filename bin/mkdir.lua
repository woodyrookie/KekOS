local fs = require("filesystem")

return function(name)
  if not name then
    print("Uso: mkdir <nombre>")
    return
  end

  fs.makeDirectory(name)
end
