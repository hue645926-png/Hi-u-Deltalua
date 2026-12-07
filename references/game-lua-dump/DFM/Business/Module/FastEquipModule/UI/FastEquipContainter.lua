-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FastEquipModule.UI.FastEquipContainter
-- Debug sources: @FastEquipContainter.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FastEquipContainter = {}

-- Original source @FastEquipContainter.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainter][string:Ctor]
FastEquipContainter.Ctor = function(self)
  self._wtWrapBox = self:Wnd("ItemScrollBox", UIWidgetBase)
end

-- Original source @FastEquipContainter.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainter][string:OnShow]
FastEquipContainter.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self.OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self.OnItemMove, self)
end

-- Original source @FastEquipContainter.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainter][string:OnHide]
FastEquipContainter.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @FastEquipContainter.lua, lines 25-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainter][string:RefreshView]
FastEquipContainter.RefreshView = function(self, item, bCanFastEquip)
  self._gunItem = item
  self.bCanFastEquip = setdefault(bCanFastEquip, false)
  self:BuildSocketItem()
  self:RefreshSocketView()
end

-- Original source @FastEquipContainter.lua, lines 33-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainter][string:OnItemMove]
FastEquipContainter.OnItemMove = function(self, MoveItemInfo)
  if not self._gunItem then
    return
  end
  local Reason = MoveItemInfo.Reason
  local Item = MoveItemInfo.item
  if Item.gid ~= self._gunItem.gid then
    return
  end
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    self:RefreshView(Server.LootingServer:GetItemDataByGid(self._gunItem.gid), self.bCanFastEquip)
  else
    self:RefreshView(Server.InventoryServer:GetItemByGid(self._gunItem.gid), self.bCanFastEquip)
  end
end

-- Original source @FastEquipContainter.lua, lines 46-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainter][string:OnFastEquipItemSelected]
FastEquipContainter.OnFastEquipItemSelected = function(self, wtUISocketItem, bShowSubItem)
  if not wtUISocketItem or not wtUISocketItem:GetSocketInfo() then
    return
  end
  self._wtCurSelectSocketItem = wtUISocketItem
  if not bShowSubItem and self.bCanFastEquip then
    if Facade.GameFlowManager:CheckIsInFrontEnd() then
      local attachPartItem
      if wtUISocketItem:GetSocketInfo().AttachGid > 0 and wtUISocketItem:GetSocketInfo():IsShowPart() then
        local attachProp = WeaponAssemblyTool.FindChildPropByGid(self._gunItem.rawPropInfo, wtUISocketItem:GetSocketInfo().AttachGid)
        if attachProp ~= nil then
          attachPartItem = ItemBase:New(attachProp.id, attachProp.num, attachProp.gid)
          attachPartItem:SetRawPropInfo(attachProp)
          attachPartItem:SetAdapterData(self._gunItem, wtUISocketItem:GetSocketInfo().SocketId)
        end
      end
      Module.Inventory:ShowAdapterSelectWindow(function(UI)
        UI:InitData(wtUISocketItem:GetSocketInfo(), attachPartItem)
        self:AddLuaEvent(UI.evtOnClickEquipBtnEvent, self.OnFastEquipItem, self)
        self:AddLuaEvent(UI.evtOnClickUnEquipBtnEvent, self.OnFastUnEquipItem, self)
      end)
    end
    return
  end
  self:RefreshAllSocketSelectState()
end

-- Original source @FastEquipContainter.lua, lines 79-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainter][string:OnFastEquipItem]
FastEquipContainter.OnFastEquipItem = function(self, partItem)
  loginfo("FastEquipContainter:OnFastEquipItem")
  if partItem == nil or self._gunItem == nil then
    loginfo("FastEquipContainter:OnFastEquipItem self._gunItem = nil")
    return
  end
  if not Module.FastEquip:CheckFastEquip(partItem, self._gunItem, true) then
    loginfo("FastEquipContainter:OnFastEquipItem CheckFastEquip false")
    return
  end
  Module.FastEquip:FastEquip(partItem, self._gunItem)
end

-- Original source @FastEquipContainter.lua, lines 87-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainter][string:OnFastUnEquipItem]
FastEquipContainter.OnFastUnEquipItem = function(self, partItem)
  if partItem == nil or self._gunItem == nil or self._wtCurSelectSocketItem == nil then
    return
  end
  local socketInfo = self._wtCurSelectSocketItem:GetSocketInfo()
  if not Module.FastEquip:CheckFastUnEquip(partItem, self._gunItem, true) then
    return
  end
  Module.FastEquip:FastUnEquip(self._gunItem, nil, partItem, socketInfo)
end

-- Original source @FastEquipContainter.lua, lines 98-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipContainter][string:RefreshAllSocketSelectState]
FastEquipContainter.RefreshAllSocketSelectState = function(self)
  for index, value in ipairs(self._wtSocketItems) do
    if value == self._wtCurSelectSocketItem then
      value:SetSelect(true)
    else
      value:SetSelect(false)
    end
  end
end

return FastEquipContainter
