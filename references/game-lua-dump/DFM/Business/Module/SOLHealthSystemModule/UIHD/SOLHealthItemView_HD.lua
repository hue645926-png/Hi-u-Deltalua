-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD
-- Debug sources: @SOLHealthItemView_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthItemView_HD = {}

-- Original source @SOLHealthItemView_HD.lua, lines 27-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:Ctor]
SOLHealthItemView_HD.Ctor = function(self)
  self.wtitemView = self:Wnd("wtMainItem_1", IVCommonItemTemplate)
  self.wtitemView:Event("OnMouseEnterEvent", self._OnMouseEnterEvent, self)
  self.wtitemView:Event("OnMouseLeaveEvent", self._OnMouseLeaveEvent, self)
  self._wtCheckBox = self:Wnd("wtCheckbox", UICheckBox)
  self._wtCheckBox:Event("OnCheckedHovered", self._OnBoxCheckedHovered, self, true)
  self._wtCheckBox:Event("OnUncheckedHovered", self._OnBoxCheckedHovered, self, true)
  self._wtCheckBox:Event("OnCheckedUnhovered", self._OnBoxCheckedHovered, self, false)
  self._wtCheckBox:Event("OnUncheckedUnhovered", self._OnBoxCheckedHovered, self, false)
  self._wtCheckBox:Event("OnCheckStateChanged", self._OnBoxCheckStateChanged, self)
  self.wtitemView:BindCustomOnClicked(CreateCallBack(self.OnClicked, self))
  self:AddLuaEvent(Module.SOLHealthSystem.Config.evtOnHDSOLHealthItemListViewOpen, self._OnListViewOpen, self)
  self:AddLuaEvent(Module.SOLHealthSystem.Config.evtOnHDSOLHealthItemListViewClose, self._OnListViewClose, self)
  self.bHover = false
  self._wtCheckBox:SetCppValue("IsFocusable", false)
end

-- Original source @SOLHealthItemView_HD.lua, lines 52-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:RefreshItem]
SOLHealthItemView_HD.RefreshItem = function(self)
  self.wtitemView:InitItem(self.item)
  self:RefreshIconText()
  self:_CheckItemUseAnim()
end

-- Original source @SOLHealthItemView_HD.lua, lines 60-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:InitItem]
SOLHealthItemView_HD.InitItem = function(self, item, subType, bShowCheck)
  self.wtitemView:InitItem(item)
  self.item = item
  self:RefreshIconText()
  self:_CheckItemUseAnim()
  self.itemSubType = subType
  self:BPSetStyle(false)
  if bShowCheck then
    self._wtCheckBox:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtCheckBox:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @SOLHealthItemView_HD.lua, lines 80-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:RefreshIconText]
SOLHealthItemView_HD.RefreshIconText = function(self)
  local itemFeature = self.item:GetFeature()
  local featureType = self.item:GetFeatureType()
  if featureType == EFeatureType.Health then
    local healthFeature = itemFeature
    if healthFeature and healthFeature:GetDurabilityMaxValue() > 0 then
      self.wtitemView._wtBottomRightIconText:SetStyle(CommonWidgetConfig.EIVIconTextStyle.UseNum)
    else
      self.wtitemView._wtBottomRightIconText:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Stack)
    end
    self.wtitemView._wtBottomRightIconText:RefreshComponent()
    self.wtitemView._wtBottomRightIconText:SetTextStyle(5)
  end
end

-- Original source @SOLHealthItemView_HD.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:InitEmpty]
SOLHealthItemView_HD.InitEmpty = function(self)
  self:BPSetStyle(true)
  self._wtCheckBox:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @SOLHealthItemView_HD.lua, lines 101-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:_OnBoxCheckedHovered]
SOLHealthItemView_HD.OnBoxCheckedHovered = function(self, bHover)
  if not Module.SOLHealthSystem.Field.wtSOLHealthMainView then
    return
  end
  if bHover then
    if self.itemSubType then
      Module.SOLHealthSystem.Field.wtSOLHealthMainView:OpenHealthItemListView(self.itemSubType, self)
    end
  else
    local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
    local bInside = UIUtil.CheckAbsolutePointInsideWidget(Module.SOLHealthSystem.Field.wtSOLHealthMainView._wtDrugItemListView, mousePos)
    if bInside then
    else
      Module.SOLHealthSystem.Field.wtSOLHealthMainView:CloseHealthItemListView(self)
    end
  end
end

-- Original source @SOLHealthItemView_HD.lua, lines 131-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:_OnMouseEnterEvent]
SOLHealthItemView_HD.OnMouseEnterEvent = function(self)
  if not self.item then
    return
  end
  local useItemMgr = Module.SOLHealthSystem.Field.useItemMgr
  local result = 0
  if not isvalid(useItemMgr) then
    return
  end
  local cppItemInfo = self.item:GetRawCppInfo()
  local ItemHealthInfo = ItemConfigTool.GetHealthInfoById(self.item.id)
  local character = Module.SOLHealthSystem.Field.character
  local UseItemArgs = FUseItemArgs()
  result = useItemMgr:CheckItemCanUse(cppItemInfo, character, UseItemArgs, false)
  self.bItemCanUse = false
  if result == EItemUseCondition.ItemUseCondition_OK then
    self.bItemCanUse = true
  end
  if not self._testTipsHandle then
    if self.bItemCanUse then
      self._testTipsHandle = Module.CommonTips:ShowAssembledTips({
        {
          id = UIName2ID.Assembled_CommonMessageTips_V1,
          data = {
            textContent = self.item.name
          }
        },
        {
          id = UIName2ID.Assembled_CommonMessageTips_V2,
          data = {
            textContent = self.item.description
          }
        },
        {
          id = UIName2ID.Assembled_CommonKeyTips_V2,
          data = {
            summaryList = {
              {actionName = "UseItem"}
            }
          }
        }
      }, self.wtitemView._wtDFTipsAnchor)
    else
      self._testTipsHandle = Module.CommonTips:ShowAssembledTips({
        {
          id = UIName2ID.Assembled_CommonMessageTips_V1,
          data = {
            textContent = self.item.name
          }
        },
        {
          id = UIName2ID.Assembled_CommonMessageTips_V2,
          data = {
            textContent = self.item.description
          }
        },
        {
          id = UIName2ID.Assembled_CommonMessageTips_V2,
          data = {
            textContent = Module.SOLHealthSystem.Config.Loc.NoPartCanUseItem
          }
        }
      }, self.wtitemView._wtDFTipsAnchor)
    end
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  self._OpenItemListHandler = inputMonitor:AddDisplayActionBinding("LootingPanel_OpenItemList", EInputEvent.IE_Pressed, self.OpenItemViewList, self, EDisplayInputActionPriority.UI_Pop)
end

-- Original source @SOLHealthItemView_HD.lua, lines 204-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:_OnMouseLeaveEvent]
SOLHealthItemView_HD.OnMouseLeaveEvent = function(self)
  if self._testTipsHandle then
    Module.CommonTips:RemoveAssembledTips(self._testTipsHandle, self.wtitemView._wtDFTipsAnchor)
    self._testTipsHandle = nil
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._OpenItemListHandler then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._OpenItemListHandler)
  end
end

-- Original source @SOLHealthItemView_HD.lua, lines 218-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:OnClicked]
SOLHealthItemView_HD.OnClicked = function(self)
  SOLHealthSystemLogic.UseItem(self.item)
end

-- Original source @SOLHealthItemView_HD.lua, lines 225-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:OnClickedR]
SOLHealthItemView_HD.OnClickedR = function(self, InGeometry, InMouseEvent)
end

-- Original source @SOLHealthItemView_HD.lua, lines 229-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:OnImmediateClicked]
SOLHealthItemView_HD.OnImmediateClicked = function(self)
end

-- Original source @SOLHealthItemView_HD.lua, lines 235-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:_OnListViewOpen]
SOLHealthItemView_HD.OnListViewOpen = function(self, subType)
  if self.itemSubType ~= subType then
    self._wtCheckBox:SetCheckedState(ECheckBoxState.Unchecked)
  else
    self._wtCheckBox:SetCheckedState(ECheckBoxState.Checked)
  end
end

-- Original source @SOLHealthItemView_HD.lua, lines 243-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:_OnListViewClose]
SOLHealthItemView_HD.OnListViewClose = function(self)
  self._wtCheckBox:SetCheckedState(ECheckBoxState.Unchecked)
end

-- Original source @SOLHealthItemView_HD.lua, lines 249-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:_CheckItemUseAnim]
SOLHealthItemView_HD.CheckItemUseAnim = function(self)
  if not self.item then
    return
  end
  local usingState = self.item:GetItemUsingState()
  if usingState ~= EItemState.ItemState_None and usingState ~= EItemState.ItemState_Active then
    local component = self.wtitemView:FindOrAdd(EComp.UseAnim, UIName2ID.ItemViewUseAnim, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    self.wtitemView:EnableComponent(EComp.UseAnim, true)
  else
    self.wtitemView:EnableComponent(EComp.UseAnim, false)
  end
end

-- Original source @SOLHealthItemView_HD.lua, lines 264-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemView_HD][string:OpenItemViewList]
SOLHealthItemView_HD.OpenItemViewList = function(self)
  if self.itemSubType then
    Module.SOLHealthSystem.Field.wtSOLHealthMainView:OpenHealthItemListView(self.itemSubType, self)
  end
end

return SOLHealthItemView_HD
