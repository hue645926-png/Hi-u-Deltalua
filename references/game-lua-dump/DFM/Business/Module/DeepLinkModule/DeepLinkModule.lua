-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.DeepLinkModule.DeepLinkModule
-- Debug sources: @DeepLinkModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DeepLinkModule = {}

-- Original source @DeepLinkModule.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkModule][string:Ctor]
DeepLinkModule.Ctor = function(self)
end

-- Original source @DeepLinkModule.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkModule][string:OnInitModule]
DeepLinkModule.OnInitModule = function(self)
  DeepLinkLogic.OnInitModule()
end

-- Original source @DeepLinkModule.lua, lines 38-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkModule][string:OnDestroyModule]
DeepLinkModule.OnDestroyModule = function(self)
  DeepLinkLogic.OnDestroyModule()
  self:RemoveAllLuaEvent()
end

-- Original source @DeepLinkModule.lua, lines 44-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkModule][string:OnGameFlowChangeLeave]
DeepLinkModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @DeepLinkModule.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkModule][string:OnGameFlowChangeEnter]
DeepLinkModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    DeepLinkLogic.ClearDeepLinkMap()
  end
end

-- Original source @DeepLinkModule.lua, lines 63-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkModule][string:OnLoadingLogin2Frontend]
DeepLinkModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @DeepLinkModule.lua, lines 81-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkModule][string:AddDeepLinkCallback]
DeepLinkModule.AddDeepLinkCallback = function(self, callBack)
  if type(callBack) == "function" then
    return DeepLinkLogic.AddCallBackFunction(callBack)
  end
  return nil
end

-- Original source @DeepLinkModule.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkModule][string:RemoveDeepLinkCallback]
DeepLinkModule.RemoveDeepLinkCallback = function(self, handle)
  DeepLinkLogic.RemoveCallBackFunction(handle)
end

-- Original source @DeepLinkModule.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkModule][string:GetLastDeepLinkUrl]
DeepLinkModule.GetLastDeepLinkUrl = function(self)
  return DeepLinkLogic.GetLastDeepLinkUrl()
end

return DeepLinkModule
