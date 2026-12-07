-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule
-- Debug sources: @CommonUILibraryModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonUILibraryModule = {}

-- Original source @CommonUILibraryModule.lua, lines 26-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:Ctor]
CommonUILibraryModule.Ctor = function(self)
end

-- Original source @CommonUILibraryModule.lua, lines 40-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:OnLoadModule]
CommonUILibraryModule.OnLoadModule = function(self)
  Facade.UIManager:PreloadPermanentUIAsset(UIName2ID.DFCommonMainSubTabList)
  Facade.UIManager:PreloadPermanentUIAsset(UIName2ID.DFCommonButtonV1S1)
  Facade.UIManager:PreloadPermanentUIAsset(UIName2ID.DFCommonButtonV1S2)
  Facade.UIManager:PreloadPermanentUIAsset(UIName2ID.DFCommonButtonV3S1)
end

-- Original source @CommonUILibraryModule.lua, lines 55-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:OnDestroyModule]
CommonUILibraryModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @CommonUILibraryModule.lua, lines 61-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:OnGameFlowChangeLeave]
CommonUILibraryModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @CommonUILibraryModule.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:OnLoadingLogin2Frontend]
CommonUILibraryModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  CommonUILibraryLoadLogic.OnLoadingLogin2FrontendProcess()
end

-- Original source @CommonUILibraryModule.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:OnLoadingGame2Frontend]
CommonUILibraryModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  CommonUILibraryLoadLogic.OnLoadingGame2FrontendProcess()
end

-- Original source @CommonUILibraryModule.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:OnLoadingFrontend2Game]
CommonUILibraryModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  CommonUILibraryLoadLogic.OnLoadingFrontend2GameProcess()
end

-- Original source @CommonUILibraryModule.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:ShowMainPanel]
CommonUILibraryModule.ShowMainPanel = function(self, ...)
  return CommonUILibraryLogic.ShowMainPanelProcess(...)
end

-- Original source @CommonUILibraryModule.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:CloseMainPanel]
CommonUILibraryModule.CloseMainPanel = function(self)
  return CommonUILibraryLogic.CloseMainPanelProcess()
end

-- Original source @CommonUILibraryModule.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:CreateDFCommonButtonV1S1]
CommonUILibraryModule.CreateDFCommonButtonV1S1 = function(self, owner, parent, ...)
  return CommonUILibraryViewLogic.CreateDFCommonButtonV1S1Process(owner, parent, ...)
end

-- Original source @CommonUILibraryModule.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:CreateDFCommonButtonV1S2]
CommonUILibraryModule.CreateDFCommonButtonV1S2 = function(self, owner, parent, ...)
  return CommonUILibraryViewLogic.CreateDFCommonButtonV1S2Process(owner, parent, ...)
end

-- Original source @CommonUILibraryModule.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.CommonUILibraryModule][string:CreateDFCommonButtonV3S1]
CommonUILibraryModule.CreateDFCommonButtonV3S1 = function(self, owner, parent, ...)
  return CommonUILibraryViewLogic.CreateDFCommonButtonV3S1Process(owner, parent, ...)
end

return CommonUILibraryModule
