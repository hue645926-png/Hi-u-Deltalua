-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmoryModule.ArmoryModule
-- Debug sources: @ArmoryModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmoryModule = {}

-- Original source @ArmoryModule.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmoryModule.ArmoryModule][string:Ctor]
ArmoryModule.Ctor = function(self)
  self.itemBaseCache = LruCache.New(100, function(id)
    return ItemBase:NewIns(id)
  end)
end

-- Original source @ArmoryModule.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmoryModule.ArmoryModule][string:OnInitModule]
ArmoryModule.OnInitModule = function(self)
  self:_AddEvents()
end

-- Original source @ArmoryModule.lua, lines 23-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmoryModule.ArmoryModule][string:OpenArmoryWindow]
ArmoryModule.OpenArmoryWindow = function(self, optSelectArmoryItemID)
  local pFetchData = Promise.New()
  Facade.UIManager:AsyncShowUI(UIName2ID.ArmoryMainWindow, nil, nil, optSelectArmoryItemID, pFetchData)
  Server.ArmoryServer:FetchServerData(pFetchData.resolve)
end

-- Original source @ArmoryModule.lua, lines 29-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmoryModule.ArmoryModule][string:_OnArmoryUpdateRedDotState]
ArmoryModule.OnArmoryUpdateRedDotState = function(self, bRedDot)
  Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Armory, "ArmoryLobbyTabReddot").reddotFlag = bRedDot
  Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Armory, "ArmoryLobbyTabReddot").evtUpdateDots:Invoke()
end

-- Original source @ArmoryModule.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmoryModule.ArmoryModule][string:_AddEvents]
ArmoryModule.AddEvents = function(self)
  self:AddLuaEvent(Server.ArmoryServer.Events.evtArmoryUpdateRedDotState, self._OnArmoryUpdateRedDotState, self)
end

-- Original source @ArmoryModule.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmoryModule.ArmoryModule][string:_RemoveEvents]
ArmoryModule.RemoveEvents = function(self)
  self:RemoveAllLuaEvent(true)
end

-- Original source @ArmoryModule.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmoryModule.ArmoryModule][string:OnLoadingLogin2Frontend]
ArmoryModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:_AddEvents()
end

-- Original source @ArmoryModule.lua, lines 50-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmoryModule.ArmoryModule][string:OnLoadingFrontend2Game]
ArmoryModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  self.itemBaseCache:Clear()
  self:_RemoveEvents()
end

return ArmoryModule
