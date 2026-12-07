-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Key.KeyContainerSubView
-- Debug sources: @KeyContainerSubView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyContainerSubView = {}

-- Original source @KeyContainerSubView.lua, lines 20-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerSubView][string:Ctor]
KeyContainerSubView.Ctor = function(self)
  self._bindIndex = nil
  self._wtTitleCapacity = self:Wnd("Text", UITextBlock)
  if not IsHD() and not ItemOperaTool.CheckRunWarehouseLogic() then
    self._wtTitleCapacity:Collapsed()
  end
  self._wtMainSlotView = self:Wnd("wtMainSlotView", InvSlotView)
  self._wtMainSlotView:InitServerSlot(ESlotType.KeyChainContainer)
end

-- Original source @KeyContainerSubView.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerSubView][string:OnClose]
KeyContainerSubView.OnClose = function(self)
end

-- Original source @KeyContainerSubView.lua, lines 43-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerSubView][string:OnShow]
KeyContainerSubView.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMoved, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMoved, self)
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if not bRunWarehouseLogic then
    self._wtMainSlotView:ShowGreyMask(true)
  end
end

-- Original source @KeyContainerSubView.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerSubView][string:OnHide]
KeyContainerSubView.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @KeyContainerSubView.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerSubView][string:InitByIndex]
KeyContainerSubView.InitByIndex = function(self, spaceIndex)
  self._bindIndex = spaceIndex
end

-- Original source @KeyContainerSubView.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerSubView][string:RefreshView]
KeyContainerSubView.RefreshView = function(self, bRefreshThisFrame)
  self:_InternalRefresh(bRefreshThisFrame)
end

-- Original source @KeyContainerSubView.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerSubView][string:GetMainSlotView]
KeyContainerSubView.GetMainSlotView = function(self)
  return self._wtMainSlotView
end

-- Original source @KeyContainerSubView.lua, lines 77-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerSubView][string:SetIsCurrentMap]
KeyContainerSubView.SetIsCurrentMap = function(self, bCurrentMap)
  self:SetCppValue("Type", bCurrentMap and 0 or 1)
  self:BP_SetType()
end

-- Original source @KeyContainerSubView.lua, lines 89-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerSubView][string:_InternalRefresh]
KeyContainerSubView.InternalRefresh = function(self, bRefreshThisFrame)
  if not self._bindIndex then
    return
  end
  self._wtMainSlotView:SetSubSlotId(self._bindIndex, true)
  if bRefreshThisFrame then
    self._wtMainSlotView:ForceRefreshThisFrame()
  end
  local rawMapTable = Facade.TableManager:GetTable("MapConfig")
  local mapConfig = rawMapTable[tostring(self._bindIndex)]
  if mapConfig then
    local targetContSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
    local allRefKeys = targetContSlot:GetContaineItemsByIndex(self._bindIndex)
    local refSlotSpace = targetContSlot:GetSpaceByIndex(self._bindIndex)
    if refSlotSpace then
      self._wtTitleCapacity:SetText(string.format("%s: %d/%d", mapConfig.DisplayName, #allRefKeys, refSlotSpace.validNum))
      local keysNumberData = {
        #allRefKeys,
        refSlotSpace.validNum
      }
      InventoryConfig.Events.evtRefreshKeysContainerCapacity:Invoke(self._bindIndex, keysNumberData)
    else
      logerror("refSlotSpace Data Error, please check it!")
    end
  else
    error(string.format("No map config found for map id: %d", self._bindIndex))
  end
end

-- Original source @KeyContainerSubView.lua, lines 117-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerSubView][string:_OnItemMoved]
KeyContainerSubView.OnItemMoved = function(self, itemMoveInfo)
  if not self._bindIndex then
    return
  end
  local oldLoc = itemMoveInfo.OldLoc
  local newLoc = itemMoveInfo.NewLoc
  if oldLoc and oldLoc.ItemSlot.SlotType == ESlotType.KeyChainContainer and oldLoc.SubIndex == self._bindIndex or newLoc and newLoc.ItemSlot.SlotType == ESlotType.KeyChainContainer and newLoc.SubIndex == self._bindIndex or newLoc and newLoc.ItemSlot.SlotType == ESlotType.KeyChain then
    self:_InternalRefresh(false)
  end
end

return KeyContainerSubView
