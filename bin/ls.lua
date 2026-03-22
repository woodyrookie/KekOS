local fs = require("filesystem")

return function(path)
  path = path or "."

  for file in fs.list(path) do
    print(file)
  end
end
