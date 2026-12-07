-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.ReddotTrieModule
-- Debug sources: @ReddotTrieModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotTrieModule = {}

-- Original source @ReddotTrieModule.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:Ctor]
ReddotTrieModule.Ctor = function(self)
  loginfo("ReddotTrieModule:Ctor()")
end

-- Original source @ReddotTrieModule.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:OnInitModule]
ReddotTrieModule.OnInitModule = function(self)
  loginfo("ReddotTrieModule:OnInitModule()")
end

-- Original source @ReddotTrieModule.lua, lines 29-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:OnLoadModule]
ReddotTrieModule.OnLoadModule = function(self)
  if ReddotTrieLogic.IsTimeToHandle(true) then
    ReddotTrieEventLogic.Init()
  end
  loginfo("ReddotTrieModule:OnLoadModule()")
end

-- Original source @ReddotTrieModule.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:OnUnloadModule]
ReddotTrieModule.OnUnloadModule = function(self)
  loginfo("ReddotTrieModule:OnUnloadModule()")
end

-- Original source @ReddotTrieModule.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:OnDestroyModule]
ReddotTrieModule.OnDestroyModule = function(self)
  ReddotTrieEventLogic:_RemoveListeners()
end

-- Original source @ReddotTrieModule.lua, lines 50-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:OnGameFlowChangeLeave]
ReddotTrieModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @ReddotTrieModule.lua, lines 58-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:OnGameFlowChangeEnter]
ReddotTrieModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    ReddotTrieViewLogic.CreateReddotTrieMainPanel()
  else
    Module.ReddotTrie.Field:ClearObserverMap()
  end
end

-- Original source @ReddotTrieModule.lua, lines 73-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:OnLoadingLogin2Frontend]
ReddotTrieModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @ReddotTrieModule.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:RegisterReddotData]
ReddotTrieModule.RegisterReddotData = function(self, obType, key, fOptionalCheckFunc, param)
  return ReddotTrieLogic.RegisterReddotData(obType, key, fOptionalCheckFunc, param)
end

-- Original source @ReddotTrieModule.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:GetReddotData]
ReddotTrieModule.GetReddotData = function(self, obType, key)
  return ReddotTrieLogic.GetReddotData(obType, key)
end

-- Original source @ReddotTrieModule.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:RegisterStaticReddotDot]
ReddotTrieModule.RegisterStaticReddotDot = function(self, targetWidget, reddotDataWithStyleList)
  return ReddotTrieLogic.RegisterStaticReddotDot(targetWidget, reddotDataWithStyleList)
end

-- Original source @ReddotTrieModule.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:RegisterStaticReddotDotWithConfig]
ReddotTrieModule.RegisterStaticReddotDotWithConfig = function(self, targetWidget, reddotDataConfigWithStyleList)
  return ReddotTrieLogic.RegisterStaticReddotDotWithConfig(targetWidget, reddotDataConfigWithStyleList)
end

-- Original source @ReddotTrieModule.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:UnRegisterStaticReddotDot]
ReddotTrieModule.UnRegisterStaticReddotDot = function(self, reddot)
  return ReddotTrieLogic.UnRegisterStaticReddotDot(reddot)
end

-- Original source @ReddotTrieModule.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:RegisterDynamicReddot]
ReddotTrieModule.RegisterDynamicReddot = function(self, obType, dynamicType, fOptionalCheckFunc, param, targetWidget, styleParams)
  return ReddotTrieLogic.RegisterDynamicReddot(obType, dynamicType, fOptionalCheckFunc, param, targetWidget, styleParams)
end

-- Original source @ReddotTrieModule.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:UpdateDynamicReddot]
ReddotTrieModule.UpdateDynamicReddot = function(self, targetWidget, obType, dynamicType, reddot, fCheckFunc, param)
  return ReddotTrieLogic.UpdateDynamicReddotCheckFunc(targetWidget, obType, dynamicType, reddot, fCheckFunc, param)
end

-- Original source @ReddotTrieModule.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:UnRegisterDynamicReddot]
ReddotTrieModule.UnRegisterDynamicReddot = function(self, obType, dynamicType, reddot)
  return ReddotTrieLogic.UnRegisterDynamicReddot(obType, dynamicType, reddot)
end

-- Original source @ReddotTrieModule.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:CreateReddotIns]
ReddotTrieModule.CreateReddotIns = function(self, targetWidget, reddotType, bEmbedded, placeMode, placeOffset, fPlaceOperation, sizeMode, customSize, contentText)
  return ReddotTrieLogic.CreateReddotIns(targetWidget, reddotType, bEmbedded, placeMode, placeOffset, fPlaceOperation, sizeMode, customSize, contentText)
end

-- Original source @ReddotTrieModule.lua, lines 217-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:SetNeedPrintAllData]
ReddotTrieModule.SetNeedPrintAllData = function(self, bNeed)
  self.needPrint = bNeed
end

-- Original source @ReddotTrieModule.lua, lines 221-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:GetNeedPrintAllData]
ReddotTrieModule.GetNeedPrintAllData = function(self)
  return self.needPrint or false
end

-- Original source @ReddotTrieModule.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotTrieModule][string:GetGlobalReddotFlag]
ReddotTrieModule.GetGlobalReddotFlag = function(self, observerType)
  return self.Field:GetGlobalReddotFlag(observerType)
end

return ReddotTrieModule
