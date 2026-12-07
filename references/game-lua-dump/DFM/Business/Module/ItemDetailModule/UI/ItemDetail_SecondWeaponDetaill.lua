-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill
-- Debug sources: @ItemDetail_SecondWeaponDetaill.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetail_SecondWeaponDetaill = {}

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 20-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:Ctor]
ItemDetail_SecondWeaponDetaill.Ctor = function(self)
  self._itemInfo = nil
  self._curIndex = nil
  self._bFirstOpenOne = false
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnClosePanelBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWinV2:BindCloseBeginCallBack(self._fCloseBeginCallBack)
  self._wtDFCommonMainTabList = self:Wnd("WBP_DFCommonMainTabList", DFCommonMainTabList)
  local mainTabGroupDataList = {
    {
      keyText = ItemDetailConfig.Loc.SecondWeapon.harm
    },
    {
      keyText = ItemDetailConfig.Loc.SecondWeapon.recoilControl
    },
    {
      keyText = ItemDetailConfig.Loc.SecondWeapon.handling
    },
    {
      keyText = ItemDetailConfig.Loc.SecondWeapon.stability
    },
    {
      keyText = ItemDetailConfig.Loc.SecondWeapon.waist
    }
  }
  self._wtDFCommonMainTabList:FreshMainTabByDataList(mainTabGroupDataList)
  self._wtDFCommonMainTabList:SetCallback(self.OnMainSingleTabIdxChanged, self)
  self._wt_Slot_Detail = self:Wnd("DFNamedSlot_48", UIWidgetBase)
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:_fCloseBeginCallBack]
ItemDetail_SecondWeaponDetaill.fCloseBeginCallBack = function(self)
  Module.ItemDetail.Field:SetWeapon2ProcessClose(true)
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 48-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:OnInitExtraData]
ItemDetail_SecondWeaponDetaill.OnInitExtraData = function(self, item, bPreview, bSinglePumpFireMode)
  self._itemInfo = item
  self._bPreview = bPreview or false
  self._bSinglePumpFireMode = bSinglePumpFireMode
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:_OnClosePanelBtnClicked]
ItemDetail_SecondWeaponDetaill.OnClosePanelBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:OnNavBack]
ItemDetail_SecondWeaponDetaill.OnNavBack = function(self)
  self:_OnClosePanelBtnClicked()
  return true
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 63-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:OnShow]
ItemDetail_SecondWeaponDetaill.OnShow = function(self)
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 66-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:OnOpen]
ItemDetail_SecondWeaponDetaill.OnOpen = function(self)
  Module.ItemDetail.Field:AddPopCount()
  self._wtDFCommonMainTabList:SetTabIndex(0)
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:OnClose]
ItemDetail_SecondWeaponDetaill.OnClose = function(self)
  Module.ItemDetail.Field:SubPopCount()
  Facade.UIManager:ClearSubUIByParent(self, self._wt_Slot_Detail)
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 77-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:OnShowBegin]
ItemDetail_SecondWeaponDetaill.OnShowBegin = function(self)
  if IsHD() then
    self:_EnableGamepadFeature(true)
    self:_RegisterNavGroup()
  end
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 84-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:OnHideBegin]
ItemDetail_SecondWeaponDetaill.OnHideBegin = function(self)
  if IsHD() then
    self:_EnableGamepadFeature(false)
    self:_RemoveNavGroup()
  end
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 92-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:OnMainSingleTabIdxChanged]
ItemDetail_SecondWeaponDetaill.OnMainSingleTabIdxChanged = function(self, idx)
  if self._curIndex == idx then
    return
  end
  self._curIndex = idx
  local subList = {
    UIName2ID.ItemDetail_SecondWeaponDetaill_BaseDamage,
    UIName2ID.ItemDetail_SecondWeaponDetaill_RecoilControl,
    UIName2ID.ItemDetail_SecondWeaponDetaill_ControlSpeed,
    UIName2ID.ItemDetail_SecondWeaponDetaill_GunStability,
    UIName2ID.ItemDetail_SecondWeaponDetaill_ShootingAccuracy
  }
  Facade.UIManager:RemoveSubUIByParent(self, self._wt_Slot_Detail)
  self._wtPrepareRegionWeakUI = Facade.UIManager:AddSubUI(self, subList[self._curIndex + 1], self._wt_Slot_Detail, nil)
  if self._wtPrepareRegionWeakUI and getfromweak(self._wtPrepareRegionWeakUI) then
    local uiIns = getfromweak(self._wtPrepareRegionWeakUI)
    if uiIns then
      uiIns:UpdateItem(self._itemInfo, self._bPreview, self._bSinglePumpFireMode)
      local commonAnchor = FAnchors()
      commonAnchor.Minimum = FVector2D(0, 0)
      commonAnchor.Maximum = FVector2D(1, 1)
      uiIns.Slot:SetAnchors(commonAnchor)
      uiIns.Slot:SetOffsets(FMargin(0, 0, 0, 0))
      if IsHD() then
        local DFScrollBox_2 = uiIns:Wnd("DFScrollBox_2", UIWidgetBase)
        if DFScrollBox_2 and not self._NavGroupScrollBox_2 then
          self._NavGroupScrollBox_2 = WidgetUtil.RegisterNavigationGroup(DFScrollBox_2, self, "Hittest")
          if self._NavGroupScrollBox_2 then
            self._NavGroupScrollBox_2:AddNavWidgetToArray(DFScrollBox_2)
            self._NavGroupScrollBox_2:SetScrollRecipient(DFScrollBox_2)
          end
        end
      end
    end
  end
  if self._curIndex == 0 then
    if not self._bFirstOpenOne then
      self._bFirstOpenOne = true
    elseif self._wtPrepareRegionWeakUI and getfromweak(self._wtPrepareRegionWeakUI) then
      local uiIns = getfromweak(self._wtPrepareRegionWeakUI)
      if uiIns then
        uiIns:SetShow(true)
      end
    end
  end
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 150-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:_EnableGamepadFeature]
ItemDetail_SecondWeaponDetaill.EnableGamepadFeature = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._BackHandler then
      self._BackHandler = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self._OnClosePanelBtnClicked, self, EDisplayInputActionPriority.UI_Pop)
    end
  elseif self._BackHandler then
    self:RemoveInputActionBinding(self._BackHandler)
    self._BackHandler = nil
  end
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 168-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:_RegisterNavGroup]
ItemDetail_SecondWeaponDetaill.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  local tabNavGroup = self._wtDFCommonMainTabList:GetNavGroup()
  local popNabGroup = self._wtCommonPopWinV2:GetNavGroup()
  tabNavGroup:SetParentGroup(popNabGroup)
  if not self._scrollActionHandler then
    self._scrollActionHandler = self:AddAxisInputActionBinding("Collection_Scroll_Gamepad", self._OnScrollItemDetail, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 193-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:_RemoveNavGroup]
ItemDetail_SecondWeaponDetaill.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroup then
    self._NavGroup = nil
  end
  if self._NavGroupScrollBox_2 then
    self._NavGroupScrollBox_2 = nil
  end
  if self._scrollActionHandler then
    self:RemoveInputActionBinding(self._scrollActionHandler)
    self._scrollActionHandler = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @ItemDetail_SecondWeaponDetaill.lua, lines 214-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_SecondWeaponDetaill][string:_OnScrollItemDetail]
ItemDetail_SecondWeaponDetaill.OnScrollItemDetail = function(self, axis)
  if not (IsHD() and WidgetUtil.IsGamepad()) or WidgetUtil.IsEquipZero(axis) then
    return
  end
  if self._wtPrepareRegionWeakUI and getfromweak(self._wtPrepareRegionWeakUI) then
    local uiIns = getfromweak(self._wtPrepareRegionWeakUI)
    if uiIns then
      local DFScrollBox_2 = uiIns:Wnd("DFScrollBox_2", UIWidgetBase)
      if DFScrollBox_2 then
        WidgetUtil.ScrollByAxis(DFScrollBox_2, axis)
      end
    end
  end
end

return ItemDetail_SecondWeaponDetaill
