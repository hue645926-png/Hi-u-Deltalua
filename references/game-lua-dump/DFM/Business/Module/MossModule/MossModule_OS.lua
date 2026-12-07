-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MossModule.MossModule_OS
-- Debug sources: @MossModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MossModule_OS = {}

-- Original source @MossModule_OS.lua, lines 57-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule_OS][string:Install]
MossModule_OS.Install = function(moduleCls)
  local trunkOnInit = moduleCls.OnInitModule

  function moduleCls:OnInitModule()
    trunkOnInit(self)
    _ReloadMossMainPanelAfterConfigReady()
  end

  local trunkOnLoad = moduleCls.OnLoadModule

  function moduleCls:OnLoadModule(...)
    trunkOnLoad(self, ...)
    _ReloadMossMainPanelAfterConfigReady()
  end

  local trunkSetMossMainPanel = moduleCls.SetMossMainPanel

  function moduleCls:SetMossMainPanel(...)
    _ReloadMossMainPanelAfterConfigReady()
    return trunkSetMossMainPanel(self, ...)
  end

  local trunkShowMoss = moduleCls.ShowMoss

  function moduleCls:ShowMoss(...)
    _ReloadMossMainPanelAfterConfigReady()
    return trunkShowMoss(self, ...)
  end
end

return MossModule_OS
