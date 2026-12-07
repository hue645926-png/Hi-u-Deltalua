-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel
-- Debug sources: @SimpleBtnListPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SimpleBtnListPanel = {}

-- Original source @SimpleBtnListPanel.lua, lines 21-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:Ctor]
SimpleBtnListPanel.Ctor = function(self)
  self._wWrapPanel = self:Wnd("DFVerticalBox_59", UIWidgetBase)
  self._wRootPanel = self:Wnd("DFBorder_0", UIWidgetBase)
  self._btnList = {}
  self._asyncCreateUIHandle = {}
  self._onBgClickCallback = nil
  self._onCloseCallback = nil
  self._alignPosition = nil
  self._itemStruct = nil
end

-- Original source @SimpleBtnListPanel.lua, lines 35-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:OnOpen]
SimpleBtnListPanel.OnOpen = function(self)
  local gameInst = GetGameInstance()
  self._buttonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonDownEvent, self)
end

-- Original source @SimpleBtnListPanel.lua, lines 40-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:OnClose]
SimpleBtnListPanel.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wWrapPanel)
  local gameInst = GetGameInstance()
  if self._buttonDownHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
  end
  self:_ClearLoadingSubUI()
  if self._onCloseCallback then
    self._onCloseCallback()
  end
end

-- Original source @SimpleBtnListPanel.lua, lines 52-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:OnShowBegin]
SimpleBtnListPanel.OnShowBegin = function(self)
  if IsHD() then
    self:_RegisterNavGroup()
    self:_EnableGamepadDisplayInput(true)
  end
end

-- Original source @SimpleBtnListPanel.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:OnShow]
SimpleBtnListPanel.OnShow = function(self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnLootingItemMove, self)
end

-- Original source @SimpleBtnListPanel.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:OnHide]
SimpleBtnListPanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SimpleBtnListPanel.lua, lines 70-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:OnHideBegin]
SimpleBtnListPanel.OnHideBegin = function(self)
  if IsHD() then
    self:_RemoveNavGroup()
    self:_EnableGamepadDisplayInput(false)
  end
end

-- Original source @SimpleBtnListPanel.lua, lines 85-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:OnInitExtraData]
SimpleBtnListPanel.OnInitExtraData = function(self, itemStruct, btnInfoList, fOnBgClickCallback, alignPosition, fOnCloseCallback)
  self._itemStruct = itemStruct
  self:UpdateBtnInfoList(btnInfoList)
  self._onBgClickCallback = fOnBgClickCallback
  self._onCloseCallback = fOnCloseCallback
  self:SetAlignPosition(alignPosition)
end

-- Original source @SimpleBtnListPanel.lua, lines 95-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:UpdateBtnInfoList]
SimpleBtnListPanel.UpdateBtnInfoList = function(self, btnInfoList)
  if not btnInfoList then
    return
  end
  self._btnList = btnInfoList
  self:_UpdateView()
end

-- Original source @SimpleBtnListPanel.lua, lines 101-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:SetAlignPosition]
SimpleBtnListPanel.SetAlignPosition = function(self, alignPosition)
  self._alignPosition = alignPosition
  self:_UpdatePosition()
end

-- Original source @SimpleBtnListPanel.lua, lines 106-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:_UpdateView]
SimpleBtnListPanel.UpdateView = function(self)
  self:_ClearLoadingSubUI()
  Facade.UIManager:RemoveSubUIByParent(self, self._wWrapPanel)
  for _, btnInfo in ipairs(self._btnList) do
    btnInfo.btnType = setdefault(btnInfo.btnType, EItemType.Text)
    if btnInfo.btnType == EItemType.Text then
      Facade.UIManager:AddSubUI(self, UIName2ID.CommonRightclickItemText, self._wWrapPanel, nil, btnInfo)
    elseif btnInfo.btnType == EItemType.TextAndImage then
      Facade.UIManager:AddSubUI(self, UIName2ID.CommonRightclickItemCheckBox, self._wWrapPanel, nil, btnInfo)
    end
  end
  self:_UpdatePosition()
end

-- Original source @SimpleBtnListPanel.lua, lines 120-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:_UpdatePosition]
SimpleBtnListPanel.UpdatePosition = function(self)
  if not self._btnList then
    return
  end
  if not self._alignPosition then
    return
  end
  local parent = self._wRootPanel:GetParent()
  if not parent then
    return
  end
  local itemSizeX, itemSizeY = 282, 76
  local offsetHeight = #self._btnList * itemSizeY
  local UWidgetLayoutLibrary = import("WidgetLayoutLibrary")
  local parentGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(parent)
  local finalLocalPosition = parentGeometry:AbsoluteToLocal(self._alignPosition)
  local parentSize = parentGeometry:GetLocalSize()
  finalLocalPosition.X = math.min(finalLocalPosition.X, parentSize.X - itemSizeX)
  finalLocalPosition.Y = math.min(finalLocalPosition.Y, parentSize.Y - offsetHeight)
  self._wRootPanel.Slot:SetPosition(finalLocalPosition)
end

-- Original source @SimpleBtnListPanel.lua, lines 138-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:_ClearLoadingSubUI]
SimpleBtnListPanel.ClearLoadingSubUI = function(self)
  for _, uiHandle in ipairs(self._asyncCreateUIHandle) do
    uiHandle:Release()
  end
  self._asyncCreateUIHandle = {}
end

-- Original source @SimpleBtnListPanel.lua, lines 145-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:_OnHandleMouseButtonDownEvent]
SimpleBtnListPanel.OnHandleMouseButtonDownEvent = function(self, mouseEvent)
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wWrapPanel, absolutePoint)
  if not bInside and self._onBgClickCallback then
    self._onBgClickCallback()
  end
end

-- Original source @SimpleBtnListPanel.lua, lines 156-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:_OnLootingItemMove]
SimpleBtnListPanel.OnLootingItemMove = function(self, itemMoveInfo)
  local item = itemMoveInfo.item
  if self._itemStruct == item and itemMoveInfo.Reason ~= PropChangeType.Modify then
    local itemView = Module.CommonWidget:GetAssignedItemView(item)
    if itemView then
      Module.Looting:DoSelectItem(itemView, false, false)
    end
  end
end

-- Original source @SimpleBtnListPanel.lua, lines 167-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:_RegisterNavGroup]
SimpleBtnListPanel.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wWrapPanel, self, "Hittest")
    if self._NavGroup then
      self._NavGroup:AddNavWidgetToArray(self._wWrapPanel)
      self._NavGroup:MarkIsStackControlGroup()
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
    end
  end
end

-- Original source @SimpleBtnListPanel.lua, lines 184-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:_RemoveNavGroup]
SimpleBtnListPanel.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @SimpleBtnListPanel.lua, lines 196-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:_EnableGamepadDisplayInput]
SimpleBtnListPanel.EnableGamepadDisplayInput = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable == true and Module.CommonWidget:IsEnableGamepadCarryItemFromPop() == true then
    if not self._carryItemHandle then
      self._carryItemHandle = self:AddInputActionBinding("CarryItem", EInputEvent.IE_Pressed, self._CarryItemByGamepad, self, EDisplayInputActionPriority.UI_Pop)
      CommonWidgetConfig.Events.evtGlobalItemPopViewOpened:Invoke(true)
    end
  elseif self._carryItemHandle then
    self:RemoveInputActionBinding(self._carryItemHandle)
    self._carryItemHandle = nil
    Module.CommonWidget:SetOpenedPopItemView(nil)
    CommonWidgetConfig.Events.evtGlobalItemPopViewOpened:Invoke(false)
  end
end

-- Original source @SimpleBtnListPanel.lua, lines 216-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:_CarryItemByGamepad]
SimpleBtnListPanel.CarryItemByGamepad = function(self)
  if not IsHD() then
    return
  end
  local curOpenedPopItemView = Module.CommonWidget:GetOpenedPopItemView()
  if curOpenedPopItemView ~= nil and curOpenedPopItemView.CarryItemFromPopByGamepad then
    curOpenedPopItemView:CarryItemFromPopByGamepad()
    if self._onBgClickCallback then
      self._onBgClickCallback()
    end
  end
end

-- Original source @SimpleBtnListPanel.lua, lines 232-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.SimpleBtnList.SimpleBtnListPanel][string:OnNavBack]
SimpleBtnListPanel.OnNavBack = function(self)
  ItemDetailLogic.CloseLastPopUI()
  CommonWidgetModule:CloseBattleFieldBtnListPanelWithDelegate()
  return true
end

return SimpleBtnListPanel
