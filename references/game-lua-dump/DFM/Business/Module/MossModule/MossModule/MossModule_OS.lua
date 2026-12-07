-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MossModule.MossModule
-- Debug sources: @MossModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MossModule = {}

-- Original source @MossModule_OS.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:ShowMoss].<upvalue:_ReloadMossMainPanelAfterConfigReady>.<upvalue:_IsMossConfigReady>
MossModule.ShowMoss = function()
  return MossConfig ~= nil and MossConfig.MossState ~= nil
end

-- Original source @MossModule_OS.lua, lines 21-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:ShowMoss].<upvalue:_ReloadMossMainPanelAfterConfigReady>.<upvalue:_CopyClassMethods>
MossModule.ShowMoss__L21_30 = function(dstCls, srcCls)
  if not (dstCls and srcCls) or dstCls == srcCls then
    return
  end
  for k, v in pairs(srcCls) do
    if type(v) == "function" then
      dstCls[k] = v
    end
  end
end

-- Original source @MossModule_OS.lua, lines 32-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:ShowMoss].<upvalue:_ReloadMossMainPanelAfterConfigReady>
MossModule.ShowMoss__L32_55 = function()
  if _bMossMainPanelPatched then
    return true
  end
  if not _IsMossConfigReady() then
    logerror("[MossModule_OS] ReloadMossMainPanel skip Config not ready")
    return false
  end
  local cachedCls = package.loaded[MOSS_MAIN_PANEL_PATH]
  package.loaded[MOSS_MAIN_PANEL_PATH] = nil
  local fixedCls = require(MOSS_MAIN_PANEL_PATH)
  if cachedCls and cachedCls ~= fixedCls then
    _CopyClassMethods(cachedCls, fixedCls)
    package.loaded[MOSS_MAIN_PANEL_PATH] = cachedCls
    loginfo("[MossModule_OS] MossMainPanel methods patched onto cached class")
  else
    loginfo("[MossModule_OS] MossMainPanel reloaded after Moss Config ready")
  end
  _bMossMainPanelPatched = true
  return true
end

-- Original source @MossModule_OS.lua, lines 59-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:OnInitModule]
MossModule.OnInitModule = function(self)
  trunkOnInit(self)
  _ReloadMossMainPanelAfterConfigReady()
end

-- Original source @MossModule_OS.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:OnLoadModule]
MossModule.OnLoadModule = function(self, ...)
  trunkOnLoad(self, ...)
  _ReloadMossMainPanelAfterConfigReady()
end

-- Original source @MossModule_OS.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:SetMossMainPanel]
MossModule.SetMossMainPanel = function(self, ...)
  _ReloadMossMainPanelAfterConfigReady()
  return trunkSetMossMainPanel(self, ...)
end

-- Original source @MossModule_OS.lua, lines 77-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:ShowMoss]
MossModule.ShowMoss__L77_80 = function(self, ...)
  _ReloadMossMainPanelAfterConfigReady()
  return trunkShowMoss(self, ...)
end

return MossModule
