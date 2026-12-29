return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        basedpyright = {
          settings = {
            basedpyright = {
              -- Отключить организацию импортов, если за это отвечает Ruff
              disableOrganizeImports = true,
              analysis = {
                -- Уровень строгости: "off", "basic", "standard", "strict", "all" (по умолчанию "all")
                typeCheckingMode = "basic",
                -- Режим диагностики: "openFilesOnly" (быстрее) или "workspace" (весь проект)
                diagnosticMode = "openFilesOnly",
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                autoImportCompletions = true,
                -- Встроенные подсказки (inlay hints)
                inlayHints = {
                  variableTypes = true,
                  callArgumentNames = true,
                  functionReturnTypes = true,
                  genericTypes = false,
                },
                -- Точечное отключение или смягчение слишком шумных правил
                diagnosticSeverityOverrides = {
                  reportUnusedImport = "none", -- лучше отдать Ruff
                  reportUnknownMemberType = "none",
                  reportUnknownVariableType = "none",
                },
              },
            },
          },
        },
      },
    },
  },
}
