-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent
-- Debug sources: @KeyPanelComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyPanelComponent = {}

-- Original source @KeyPanelComponent.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:_GetCurrentMapId].<upvalue:log>
KeyPanelComponent.GetCurrentMapId = function(...)
  loginfo("[KeyPanelComponent]", ...)
end

-- Original source @KeyPanelComponent.lua, lines 22-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:InitMapTabs].<upvalue:fSortMapId>
KeyPanelComponent.InitMapTabs = function(lhs, rhs)
  local keyChainContSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  local lhsSpace = keyChainContSlot:GetSpaceByIndex(lhs)
  local rhsSpace = keyChainContSlot:GetSpaceByIndex(rhs)
  if lhsSpace:IsFullyLocked() then
    return false
  elseif rhsSpace:IsFullyLocked() then
    return true
  else
    return lhs < rhs
  end
end

-- Original source @KeyPanelComponent.lua, lines 36-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:Ctor]
KeyPanelComponent.Ctor = function(self)
  self:_GetMapTableMapping()
  self._keyInfoTb = Module.ArmedForce.Config.keyInfoTable
  self._currentMapID = 0
  self._wtTabScrollBox = nil
  self._wtKeyChainContSlotView = nil
end

-- Original source @KeyPanelComponent.lua, lines 46-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:InitComponent]
KeyPanelComponent.InitComponent = function(self, param)
  self._wtTabScrollBox = param.tabRoot
  self._wtKeyChainContSlotView = param.keyContSlotView
  if param.mapChangedCallback and param.callbackIns then
    self:BindMapChangedCallback(param.mapChangedCallback, param.callbackIns)
  end
  self:InitMapTabs()
  self:OnMapTabClicked(self._currentMapID, true)
  for tabName, tabView in pairs(self._keyMapTabCache) do
    if tabName == self._currentMapID then
      tabView:SetIsClicked(true)
    else
      tabView:SetIsClicked(false)
    end
  end
end

-- Original source @KeyPanelComponent.lua, lines 64-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:InitMapTabs]
KeyPanelComponent.InitMapTabs__L64_102 = function(self)
  self._keyMapTabCache = {}
  local keyChainContainer = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  local allSpaces = keyChainContainer:GetAllSpaces()
  self._wtTabScrollBox:ClearChildren()
  local allIndexes = table.keys(allSpaces)
  table.sort(allIndexes, fSortMapId)
  local currentMapId = self:_GetCurrentMapId()
  local bCurMapIdValid = keyChainContainer:GetSpaceByIndex(currentMapId) ~= nil
  if bCurMapIdValid then
    self._currentMapID = currentMapId
  end
  for _, index in ipairs(allIndexes) do
    local space = allSpaces[index]
    local mapConfig = self._mapInfoTb[space.index]
    if mapConfig then
      local newTab = Facade.UIManager:CreatexxxxSubUI(UIName2ID.InvKeyPanelTab)
      newTab:InitKeyPanelTab(mapConfig)
      newTab:BindClickDelegate(self.OnMapTabClicked, self, index)
      self._wtTabScrollBox:AddChild(newTab)
      self._keyMapTabCache[index] = newTab
      if self._currentMapID == 0 then
        self._currentMapID = index
        newTab:SetIsClicked(true)
      else
        newTab:SetIsClicked(false)
      end
    end
  end
end

-- Original source @KeyPanelComponent.lua, lines 104-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:_GetCurrentMapId]
KeyPanelComponent.GetCurrentMapId__L104_120 = function(self)
  local bWarehouse = ItemOperaTool.CheckRunWarehouseLogic()
  if bWarehouse then
    return 0
  else
    local curWorld = GetWorld()
    local curWorldName = curWorld:GetMapName()
    log("GetDefaultCurrentMapId", curWorldName)
    for mapId, mapConfig in pairs(self._mapInfoTb) do
      if mapConfig.LevelName == curWorldName or mapConfig.LevelFullPath == curWorldName then
        return mapId
      end
    end
    return 0
  end
end

-- Original source @KeyPanelComponent.lua, lines 122-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:_GetMapTableMapping]
KeyPanelComponent.GetMapTableMapping = function(self)
  local rawMapTable = Facade.TableManager:GetTable("MapConfig")
  self._mapInfoTb = {}
  for rowName, mapConfig in pairs(rawMapTable) do
    local mapId = tonumber(mapConfig.MapID)
    self._mapInfoTb[mapId] = mapConfig
  end
end

-- Original source @KeyPanelComponent.lua, lines 131-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:GetKeyInfoData]
KeyPanelComponent.GetKeyInfoData = function(self, ItemID)
  local keyInfoData = self._keyInfoTb[tostring(ItemID)]
  if not keyInfoData then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.CanNotFindKeyInfo .. ItemID)
    return
  end
  return keyInfoData
end

-- Original source @KeyPanelComponent.lua, lines 142-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:OnMapTabClicked]
KeyPanelComponent.OnMapTabClicked = function(self, mapId, bForceSelect)
  bForceSelect = setdefault(bForceSelect, false)
  if not bForceSelect and mapId == self._currentMapID then
    return
  end
  if Server.InventoryServer:CheckMapLocked(mapId) then
    local mapConfig = self._mapInfoTb[mapId]
    local mapName = ""
    if mapConfig then
      mapName = mapConfig.DisplayName
    end
    Module.CommonTips:ShowSimpleTip(string.format(Module.Inventory.Config.Loc.KeyMapCannotUnlock, mapName))
    return
  end
  self._keyMapTabCache[self._currentMapID]:SetIsClicked(false)
  self._currentMapID = mapId
  local selectedTab = self._keyMapTabCache[mapId]
  selectedTab:SetIsClicked(true)
  self._wtKeyChainContSlotView:InitServerSlot(ESlotType.KeyChainContainer)
  self._wtKeyChainContSlotView:RefreshView()
  local itemSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  if itemSlot then
    self._wtKeyChainContSlotView:SetSubSlotId(mapId, true)
  end
  if self._mapChangedCallback then
    self._mapChangedCallback(mapId)
  end
end

-- Original source @KeyPanelComponent.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:SetMap]
KeyPanelComponent.SetMap = function(self, mapId)
  self:OnMapTabClicked(mapId, true)
end

-- Original source @KeyPanelComponent.lua, lines 185-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:SetMapByKeyId]
KeyPanelComponent.SetMapByKeyId = function(self, keyId)
  local targetMapId = ItemOperaTool.GetSpaceIdForKey(keyId)
  if targetMapId then
    self:SetMap(targetMapId)
  end
end

-- Original source @KeyPanelComponent.lua, lines 192-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:GetCurrentSelectedMapId]
KeyPanelComponent.GetCurrentSelectedMapId = function(self)
  return self._currentMapID
end

-- Original source @KeyPanelComponent.lua, lines 196-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:BindMapChangedCallback]
KeyPanelComponent.BindMapChangedCallback = function(self, callback, ins)
  if callback and ins then
    self._mapChangedCallback = CreateCallBack(callback, ins)
  end
end

-- Original source @KeyPanelComponent.lua, lines 202-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:SetSlotViewClickable]
KeyPanelComponent.SetSlotViewClickable = function(self, bClickable)
  if bClickable then
    self._wtKeyChainContSlotView:SelfHitTestInvisible()
  else
    self._wtKeyChainContSlotView:HitTestInvisible()
  end
end

-- Original source @KeyPanelComponent.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.KeyPanelComponent][string:GetKeyContSlotView]
KeyPanelComponent.GetKeyContSlotView = function(self)
  return self._wtKeyChainContSlotView
end

return KeyPanelComponent
