return {
  {
    "auto-dark-mode-nvim",
    event = "DeferredUIEnter",
    after = function(_)
      -- On Linux it asks the desktop over D-Bus; containers and bare servers have none.
      if vim.fn.has "linux" == 1 and vim.fn.executable "dbus-send" == 0 then
        return
      end

      local function set_theme(theme)
        if require("nvconfig").base46.theme == theme then
          return
        end
        require("nvchad.themes.utils").reload_theme(theme)
      end

      require("auto-dark-mode").setup {
        set_dark_mode = function()
          vim.o.background = "dark"
          set_theme "onedark"
        end,
        set_light_mode = function()
          vim.o.background = "light"
          set_theme "one_light"
        end,
      }
    end,
  },
}
