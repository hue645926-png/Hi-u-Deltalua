-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemLabelMarkBtn
-- Debug sources: @ItemLabelMarkBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemLabelMarkBtn = {}

-- Original source @ItemLabelMarkBtn.lua, lines 18-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemLabelMarkBtn][string:Ctor]
ItemLabelMarkBtn.Ctor = function(self)
  self._wtLabelMarkCheckBox = self:Wnd("wLabelMarkCheckBox", UICheckBox)
  self._wtLabelMarkCheckBox:Event("OnCheckStateChanged", self._OnLabelMarkBtnClick, self)
  self._bMark = false
  UIThemeUtil.CheckIfAutoApplyTheme(self)
end

-- Original source @ItemLabelMarkBtn.lua, lines 26-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemLabelMarkBtn][string:OnOpen]
ItemLabelMarkBtn.OnOpen = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMarkStatusChanged, self._InitLabelMarkStatus, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMarkFailed, self._InitLabelMarkStatus, self)
end

-- Original source @ItemLabelMarkBtn.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemLabelMarkBtn][string:OnClose]
ItemLabelMarkBtn.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemLabelMarkBtn.lua, lines 35-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemLabelMarkBtn][string:SetItem]
ItemLabelMarkBtn.SetItem = function(self, itemId)
  self._itemId = itemId
  self:_InitLabelMarkStatus()
end

-- Original source @ItemLabelMarkBtn.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemLabelMarkBtn][string:Event]
ItemLabelMarkBtn.Event = function(self, event, func, caller)
  self._wtLabelMarkCheckBox:RemoveEvent("OnCheckStateChanged")
  self._wtLabelMarkCheckBox:Event(event, func, caller)
end

-- Original source @ItemLabelMarkBtn.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemLabelMarkBtn][string:SetIsChecked]
ItemLabelMarkBtn.SetIsChecked = function(self, bIsChecked, bTriggerCallbac)
  self._wtLabelMarkCheckBox:SetIsChecked(bIsChecked, bTriggerCallbac)
end

-- Original source @ItemLabelMarkBtn.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemLabelMarkBtn][string:SelfClick]
ItemLabelMarkBtn.SelfClick = function(self)
  self._wtLabelMarkCheckBox:SelfClick()
end

-- Original source @ItemLabelMarkBtn.lua, lines 55-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemLabelMarkBtn][string:_OnLabelMarkBtnClick]
ItemLabelMarkBtn.OnLabelMarkBtnClick = function(self)
  LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_DetailPanel)
  local tipsRecordServer = Server.TipsRecordServer
  if Facade.GameFlowManager:CheckIsInFrontEnd() and not tipsRecordServer:GetBoolean(tipsRecordServer.keys.NotFirstClickMarkBtn) then
    tipsRecordServer:SetBoolean(tipsRecordServer.keys.NotFirstClickMarkBtn, true)
  end
  self._bMark = not self._bMark
  local inventoryServer = Server.InventoryServer
  inventoryServer:ToggleItemMarkStatus(self._itemId)
end

-- Original source @ItemLabelMarkBtn.lua, lines 70-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemLabelMarkBtn][string:_InitLabelMarkStatus]
ItemLabelMarkBtn.InitLabelMarkStatus = function(self, targetItemId)
  if self._itemId and (not targetItemId or self._itemId == targetItemId) then
    local itemMainType = ItemHelperTool.GetMainTypeById(self._itemId)
    if itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver then
      self:Collapsed()
    else
      self:SelfHitTestInvisible()
      local inventoryServer = Server.InventoryServer
      local bMark = inventoryServer:CheckItemMarked(self._itemId)
      if bMark ~= self._bMark then
        self._bMark = bMark
      end
      self._wtLabelMarkCheckBox:SetIsChecked(self._bMark)
    end
  end
end

return ItemLabelMarkBtn
