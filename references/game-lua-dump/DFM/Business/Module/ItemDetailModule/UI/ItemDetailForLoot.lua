-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot
-- Debug sources: @ItemDetailForLoot.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailForLoot = {}

-- Original source @ItemDetailForLoot.lua, lines 12-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot][string:Ctor]
ItemDetailForLoot.Ctor = function(self)
  self._wtNamedSlot = self:Wnd("NamedSlot_21", UINamedSlot)
  self._wtBgMaskBtn = self:Wnd("wtBgMaskBtn", UIButton)
  self._wtBgMaskBtn:Event("OnClicked", self._OnCloseBtnClicked, self)
  if DFHD_LUA == 1 then
    self._itemDetailHandle = nil
  end
  self._bHide = false
end

-- Original source @ItemDetailForLoot.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot][string:OnClose]
ItemDetailForLoot.OnClose = function(self)
end

-- Original source @ItemDetailForLoot.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot][string:OnShow]
ItemDetailForLoot.OnShow = function(self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self._bHide = false
end

-- Original source @ItemDetailForLoot.lua, lines 36-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot][string:OnHide]
ItemDetailForLoot.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self._bHide = true
end

-- Original source @ItemDetailForLoot.lua, lines 42-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot][string:_OnItemMove]
ItemDetailForLoot.OnItemMove = function(self, itemMoveInfo)
  if self._itemStruct and self._itemStruct.bLegitGid and itemMoveInfo.item.gid == self._itemStruct.gid then
    self:Update(self._itemStruct, 1)
  end
end

-- Original source @ItemDetailForLoot.lua, lines 48-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot][string:OnInitExtraData]
ItemDetailForLoot.OnInitExtraData = function(self, itemStruct, BtnType)
  self._itemStruct = itemStruct

  local function fPanelLoadCallback(viewInst)
    viewInst:UpdateDetailViewPosition(self._wtNamedSlot)
    viewInst:SetKeyDurabilityVisible(BtnType ~= 2)
    viewInst:SetWeaponBulletUnEquipVisible(false)
    viewInst:SetAdapterTipsShowButtonState(false)
    viewInst:SetAdapterFastUnequipState(false)
  end

  local function _delayOpen()
    if self._bHide then
      return
    end
    if DFHD_LUA == 1 then
      if BtnType == 0 or BtnType == 2 then
        self._itemDetailHandle = Module.ItemDetail:OpenItemDetailPanel(self._itemStruct, self._wtNamedSlot, false, false, nil, nil, fPanelLoadCallback, nil, nil, self._CallbackOnCloseItemDetailPanel)
      elseif BtnType == 1 then
        local btnTypeList = {}
        table.insert(btnTypeList, Module.ItemDetail.Config.ButtonType.PickUp)
        self._itemDetailHandle = Module.ItemDetail:OpenItemDetailPanel(self._itemStruct, self._wtNamedSlot, false, true, btnTypeList, nil, fPanelLoadCallback, nil, nil, self._CallbackOnCloseItemDetailPanel)
      end
    elseif BtnType == 0 or BtnType == 2 then
      self._itemDetailHandle = Module.ItemDetail:OpenItemDetailPanel(self._itemStruct, self._wtNamedSlot, false, false, nil, nil, fPanelLoadCallback, nil, nil, self._CallbackOnCloseItemDetailPanel)
    elseif BtnType == 1 then
      local btnTypeList = {}
      table.insert(btnTypeList, Module.ItemDetail.Config.ButtonType.PickUp)
      self._itemDetailHandle = Module.ItemDetail:OpenItemDetailPanel(self._itemStruct, self._wtNamedSlot, false, true, btnTypeList, nil, fPanelLoadCallback, nil, nil, self._CallbackOnCloseItemDetailPanel)
    end
    local itemDetailUIIns = self._itemDetailHandle:GetUIIns()
    if itemDetailUIIns then
      local uiController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
      uiController:SetUIToLastPos(itemDetailUIIns)
    end
  end

  Timer.DelayCall(0.1, _delayOpen)
end

-- Original source @ItemDetailForLoot.lua, lines 92-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot][string:Update]
ItemDetailForLoot.Update = function(self, itemStruct, BtnType)
  self._itemStruct = itemStruct

  local function fPanelLoadCallback(viewInst)
    viewInst:SetKeyDurabilityVisible(BtnType ~= 2)
    viewInst:SetWeaponBulletUnEquipVisible(false)
    viewInst:SetAdapterTipsShowButtonState(false)
  end

  if DFHD_LUA == 1 then
    if BtnType == 0 or BtnType == 2 then
      self._itemDetailHandle = Module.ItemDetail:OpenItemDetailPanel(self._itemStruct, self._wtNamedSlot, false, false, nil, nil, fPanelLoadCallback, nil, nil, self._CallbackOnCloseItemDetailPanel)
    elseif BtnType == 1 then
      local btnTypeList = {}
      table.insert(btnTypeList, Module.ItemDetail.Config.ButtonType.PickUp)
      self._itemDetailHandle = Module.ItemDetail:OpenItemDetailPanel(self._itemStruct, self._wtNamedSlot, false, true, btnTypeList, nil, fPanelLoadCallback, nil, nil, self._CallbackOnCloseItemDetailPanel)
    end
  elseif BtnType == 0 or BtnType == 2 then
    Module.ItemDetail:OpenItemDetailPanel(self._itemStruct, self._wtNamedSlot, false, false, nil, nil, fPanelLoadCallback, nil, nil, self._CallbackOnCloseItemDetailPanel)
  elseif BtnType == 1 then
    local btnTypeList = {}
    table.insert(btnTypeList, Module.ItemDetail.Config.ButtonType.PickUp)
    Module.ItemDetail:OpenItemDetailPanel(self._itemStruct, self._wtNamedSlot, false, true, btnTypeList, nil, fPanelLoadCallback, nil, nil, self._CallbackOnCloseItemDetailPanel)
  end
end

-- Original source @ItemDetailForLoot.lua, lines 122-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot][string:_CallbackOnCloseItemDetailPanel]
ItemDetailForLoot.CallbackOnCloseItemDetailPanel = function(self)
  UDFMInteractorUtil.CloseDetailPanel()
end

-- Original source @ItemDetailForLoot.lua, lines 128-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot][string:HideView]
ItemDetailForLoot.HideView = function(self)
  self:Hide()
end

-- Original source @ItemDetailForLoot.lua, lines 133-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot][string:_OnCloseBtnClicked]
ItemDetailForLoot.OnCloseBtnClicked = function(self)
  Module.ItemDetail:CloseItemDetailPanel()
  self:HideView()
end

-- Original source @ItemDetailForLoot.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailForLoot][string:GetCurrentItem]
ItemDetailForLoot.GetCurrentItem = function(self)
  return self._itemStruct
end

return ItemDetailForLoot
