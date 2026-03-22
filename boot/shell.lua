local term = require("term")
local filesystem = require("filesystem")
local shell = require("shell")
local computer = require("computer")

-- PATH
local PATH = {
  "/bin/",
  "/usr/bin/"
}

-- Parsear input
local function parse(input)
  local args = {}
  for word in input:gmatch("%S+") do
    table.insert(args, word)
  end
  return args
end

-- comandos en  PATH
local function findCommand(cmd)
  for _, dir in ipairs(PATH) do
    local full = dir .. cmd .. ".lua"
    if filesystem.exists(full) then
      return full
    end
  end
  return nil
end

-- Ejecutar comando
local function runCommand(cmd, args)
  local path = findCommand(cmd)

  if not path then
    print("Comando no encontrado: " .. cmd)
    return
  end

  local program, err = loadfile(path)

  if not program then
    print("Error cargando: " .. err)
    return
  end

  local ok, result = pcall(program, table.unpack(args))

  if not ok then
    print("Error ejecutando: " .. tostring(result))
  end
end

-- Prompt dinámico
local function prompt()
  local dir = shell.getWorkingDirectory()
  return "kekos:" .. dir .. "$ "
end

-- SHELL LOOP
while true do
  io.write(prompt())
  local input = io.read()

  if input and input ~= "" then
    local args = parse(input)
    local cmd = args[1]

    table.remove(args, 1)

    -- ===== COMANDOS INTERNOS =====
    if cmd == "exit" then
      break

    elseif cmd == "clear" then
      term.clear()
      term.setCursor(1,1)

    elseif cmd == "pwd" then
      print(shell.getWorkingDirectory())

    elseif cmd == "cd" then
      local path = args[1]
      if not path then
        print("Uso: cd <directorio>")
      else
        local ok, err = pcall(function()
          shell.setWorkingDirectory(path)
        end)
        if not ok then
          print("Error: " .. tostring(err))
        end
      end

    elseif cmd == "reboot" then
      computer.shutdown(true)

    elseif cmd == "shutdown" then
      computer.shutdown(false)

    -- ===== COMANDOS EXTERNOS =====
    else
      runCommand(cmd, args)
    end
  end
end
