-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD
-- Debug sources: @WarehouseExtArrangeSubPanel_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseExtArrangeSubPanel_HD = {}

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 20-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:Ctor]
WarehouseExtArrangeSubPanel_HD.Ctor = function(self)
  self._fConfirmCallBack = nil
  self._fCancelCallback = nil
  self._fSelectAllCallback = nil
  self._wtCancelExtBtn = self:Wnd("wtCancelExtArrangeBtn", DFCommonButtonOnly)
  self._wtConfirmExtBtn = self:Wnd("wtConfirmExtArrangeBtn", DFCommonButtonOnly)
  self._wtConfirmExtBtn:Event("OnClicked", self._OnConfirmBtnClicked, self)
  if IsHD() then
    self._wtConfirmExtBtn:SetDisplayInputAction("ConfirmArrangeInArrMode_Gamepad", true, nil, true)
  end
  self._wtCancelExtBtn:Event("OnClicked", self._OnCancelBtnClicked, self)
  self._wtExtSettingBtn = self:Wnd("wtArrangeWindowBtn", DFCommonButtonOnly)
  self._wtExtTips = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "TipsAnchor_ExtManager", self._ShowExtManagerTips, self._HideExtManagerTips)
  self._wtExtSettingBtn:Event("OnClicked", self._OnSettingBtnClick, self)
  self._wtTipsPanel = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
  self._bTipsAnchorShow = false
  self._wtExtArrangeTextSelect = self:Wnd("wtExtArrangeTextSelect", UITextBlock)
  self._wtExtArrangeTextNonSelect = self:Wnd("wtExtArrangeTextNonSelect", UITextBlock)
  self._wtSelectAllCheckbox = self:Wnd("wtSelectAllCheckBox", DFCheckBoxWithText)
  self._wtSelectAllCheckbox:Event("OnCheckStateChanged", self._SelectAllBtnClicked, self)
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 56-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:SetCheckBoxState]
WarehouseExtArrangeSubPanel_HD.SetCheckBoxState = function(self, bSelectAll)
  if bSelectAll then
    self._wtSelectAllCheckbox:SetIsChecked(true)
  else
    self._wtSelectAllCheckbox:SetIsChecked(false)
  end
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:BindConfirmBtnCallBack]
WarehouseExtArrangeSubPanel_HD.BindConfirmBtnCallBack = function(self, fConfirmCallBack, caller)
  self._fConfirmCallback = CreateCallBack(fConfirmCallBack, caller)
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:BindCancelBtnCallBack]
WarehouseExtArrangeSubPanel_HD.BindCancelBtnCallBack = function(self, fCancelCallBack, caller)
  self._fCancelCallback = CreateCallBack(fCancelCallBack, caller)
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:BindSelectAllCheckBoxCallBack]
WarehouseExtArrangeSubPanel_HD.BindSelectAllCheckBoxCallBack = function(self, fCancelCallBack, caller)
  self._fSelectAllCallback = CreateCallBack(fCancelCallBack, caller)
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 76-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:_OnConfirmBtnClicked]
WarehouseExtArrangeSubPanel_HD.OnConfirmBtnClicked = function(self)
  if self._fConfirmCallback then
    self._fConfirmCallback()
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._arrConfirmBtnHandle then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._arrConfirmBtnHandle)
    self._arrConfirmBtnHandle = nil
  end
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 88-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:_OnCancelBtnClicked]
WarehouseExtArrangeSubPanel_HD.OnCancelBtnClicked = function(self)
  if self._fCancelCallback then
    self._fCancelCallback()
  end
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 95-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:_SelectAllBtnClicked]
WarehouseExtArrangeSubPanel_HD.SelectAllBtnClicked = function(self, bCheck)
  if self._fSelectAllCallback then
    self._fSelectAllCallback(bCheck)
  end
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 102-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:IsSelectedExpansionBox]
WarehouseExtArrangeSubPanel_HD.IsSelectedExpansionBox = function(self, curSelectNum)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if 0 < curSelectNum then
    self._wtExtArrangeTextSelect:SelfHitTestInvisible()
    self._wtExtArrangeTextNonSelect:Collapsed()
    self._wtConfirmExtBtn:Visible()
    self._wtExtArrangeTextSelect:SetText(StringUtil.PluralTextFormat(InventoryConfig.Loc.WarehouseExtArrangeSelectNum, {Num = curSelectNum}))
    if self._arrConfirmBtnHandle == nil then
      self._arrConfirmBtnHandle = inputMonitor:AddDisplayActionBinding("ConfirmArrangeInArrMode_Gamepad", EInputEvent.IE_Pressed, self._OnConfirmBtnClicked, self, EDisplayInputActionPriority.UI_Pop)
      Module.Inventory.Config.Events.evtBottomBarSettingArrMode:Invoke()
    end
  else
    if self._arrConfirmBtnHandle then
      inputMonitor:RemoveDisplayActoinBingingForHandle(self._arrConfirmBtnHandle)
      self._arrConfirmBtnHandle = nil
    end
    self._wtExtArrangeTextSelect:Collapsed()
    self._wtExtArrangeTextNonSelect:SelfHitTestInvisible()
    self._wtExtArrangeTextNonSelect:SetText(InventoryConfig.Loc.WarehouseExtArrangeNoSelectExtpansion)
    self._wtConfirmExtBtn:Collapsed()
  end
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 128-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:SetSettingBtn]
WarehouseExtArrangeSubPanel_HD.SetSettingBtn = function(self, bShow)
  if IsConsole() then
    self._wtExtSettingBtn:Collapsed()
    return
  end
  if bShow then
    self._wtExtSettingBtn:Visible()
  else
    self._wtExtSettingBtn:Collapsed()
  end
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 143-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:SetTipsPanel]
WarehouseExtArrangeSubPanel_HD.SetTipsPanel = function(self, bShow)
  if bShow then
    self._wtTipsPanel:SelfHitTestInvisible()
  else
    self._wtTipsPanel:Collapsed()
  end
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 151-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:PlaySelfAnim]
WarehouseExtArrangeSubPanel_HD.PlaySelfAnim = function(self, bInAnim)
  if bInAnim then
    self:PlayWidgetAnim(self.WBP_Warehouse_ExtArrange_Pc_in)
  else
    self:PlayWidgetAnim(self.WBP_Warehouse_ExtArrange_Pc_out)
  end
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 159-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:_ShowExtManagerTips]
WarehouseExtArrangeSubPanel_HD.ShowExtManagerTips = function(self)
  self:_OnHovered(self._wtTipsAnchor)
  self._bTipsAnchorShow = true
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 166-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:_HideExtManagerTips]
WarehouseExtArrangeSubPanel_HD.HideExtManagerTips = function(self)
  self:_OnUnhovered()
  self._bTipsAnchorShow = false
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 174-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:_OnHovered]
WarehouseExtArrangeSubPanel_HD.OnHovered = function(self, tipsAnchor)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, tipsAnchor)
    self.hoverHandle = nil
  end
  local contents = {}
  table.insert(contents, {
    id = UIName2ID.Assembled_CommonMessageTips_V1,
    data = {
      textContent = InventoryConfig.Loc.AutoExtText
    }
  })
  table.insert(contents, {
    id = UIName2ID.Assembled_CommonMessageTips_V2,
    data = {
      textContent = InventoryConfig.Loc.AutoExtText1
    }
  })
  table.insert(contents, {
    id = UIName2ID.Assembled_CommonMessageTips_V2,
    data = {
      textContent = InventoryConfig.Loc.AutoExtText2
    }
  })
  self.hoverHandle = Module.CommonTips:ShowAssembledTips(contents, tipsAnchor)
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 190-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:_OnUnhovered]
WarehouseExtArrangeSubPanel_HD.OnUnhovered = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, tipsAnchor)
    self.hoverHandle = nil
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._arrConfirmBtnHandle then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._arrConfirmBtnHandle)
    self._arrConfirmBtnHandle = nil
  end
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:SimSettingBtnClickByGamepad]
WarehouseExtArrangeSubPanel_HD.SimSettingBtnClickByGamepad = function(self)
  self:_OnSettingBtnClick()
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 205-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:_OnSettingBtnClick]
WarehouseExtArrangeSubPanel_HD.OnSettingBtnClick = function(self)
  Module.SystemSetting:ShowSystemSettingMainView(Module.SystemSetting.Config.ESystemSettingHDPanel.GamePlaySetting)
  Module.Inventory.Field:SetInSettingPanel(true)
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 211-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:_ChangeCheckButtonState]
WarehouseExtArrangeSubPanel_HD.ChangeCheckButtonState = function(self)
  if self._wtSelectAllCheckbox then
    local wtCheckBox = self._wtSelectAllCheckbox:Wnd("DFCheckBox_Icon", UIWidgetBase)
    if wtCheckBox and wtCheckBox.NavigationClick then
      wtCheckBox:NavigationClick()
    end
  end
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 220-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:ToggleTipsByGamepad]
WarehouseExtArrangeSubPanel_HD.ToggleTipsByGamepad = function(self)
  local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
  if WidgetUtil.IsGamepad() then
    if self._bTipsAnchorShow == true then
      self:_HideExtManagerTips()
    else
      self:_ShowExtManagerTips()
    end
  end
end

-- Original source @WarehouseExtArrangeSubPanel_HD.lua, lines 232-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseExtArrangeSubPanel_HD][string:OnHide]
WarehouseExtArrangeSubPanel_HD.OnHide = function(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._arrConfirmBtnHandle then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._arrConfirmBtnHandle)
    self._arrConfirmBtnHandle = nil
  end
  self:_HideExtManagerTips()
end

return WarehouseExtArrangeSubPanel_HD
