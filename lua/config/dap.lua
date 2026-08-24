local dap = require("dap")

-- Получаем путь к установленному через Mason бинарнику codelldb
local mason_registry = require("mason-registry")
local codelldb = mason_registry.get_package("codelldb")
local extension_path = codelldb:get_install_path() .. "/extension"
local codelldb_path = extension_path .. "/adapter/codelldb"
local liblldb_path = extension_path .. "/lldb/lib/liblldb"

-- Определение платформы для расширения библиотеки (для macOS .dylib, для Linux .so)
local this_os = vim.loop.os_uname().sysname
if this_os == "Linux" then
  liblldb_path = liblldb_path .. ".so"
elseif this_os == "Darwin" then
  liblldb_path = liblldb_path .. ".dylib"
else
  liblldb_path = nil
end

dap.adapters.codelldb = {
  type = "server",
  port = "${port}",
  executable = {
    command = codelldb_path,
    args = { "--port", "${port}" },
  },
}

-- Пример конфигурации для языка C / C++ / Rust
dap.configurations.cpp = {
  {
    name = "Launch file",
    type = "codelldb",
    request = "launch",
    program = function()
      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
    end,
    cwd = '${workspaceFolder}',
    stopOnEntry = false,
    initCommands = {
      'settings set target.x86-disassembly-flavor intel' --
    }
  },
}

-- Пример адаптера для codelldb
dap.adapters.codelldb = {
  type = 'server',
  port = '${port}',
  executable = {
    command = 'codelldb', -- или полный путь к исполняемому файлу
    args = { '--port', '${port}' },
  },
}

dap.configurations.asm = {
  {
    name = 'Launch assembly file',
    type = 'codelldb',
    request = 'launch',
    program = function()
      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
    end,
    cwd = '${workspaceFolder}',
    stopOnEntry = true,
  },
}
-- Присваиваем конфигурацию также для filetype asm
dap.configurations.c = dap.configurations.asm

dap.configurations.c = dap.configurations.cpp
dap.configurations.rust = dap.configurations.cpp

