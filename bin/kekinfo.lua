local computer = require("computer")

return function()
  print("KekOS v0.1")
  print("Uptime: " .. computer.uptime())
  print("Memoria: " .. computer.freeMemory())
end
