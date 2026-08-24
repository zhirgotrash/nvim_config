local dap, dapui = require("dap"), require("dapui")
dapui.setup({
  layouts = {
    {
      elements = {
        { id = "scopes", size = 0.35 }, -- увеличить до 35% внутри панели
        "breakpoints",
        "stacks",
        "watches",
      },
      size = 150, -- увеличить общую ширину боковой панели (в колонках/символах)
      position = "right",
    },
    {
      elements = {
        "repl",
        "console",
      },
      size = 0.35, -- увеличить высоту нижней панели до 35% от экрана
      position = "bottom",
    },
  },
})

dap.listeners.before.attach.dapui_config = function() dapui.open() end
dap.listeners.before.launch.dapui_config = function() dapui.open() end
dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

