-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel
-- Debug sources: @SafeBoxSkinVideoPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeBoxSkinVideoPanel = {}

-- Original source @SafeBoxSkinVideoPanel.lua, lines 20-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:Ctor]
SafeBoxSkinVideoPanel.Ctor = function(self)
  self._wtSkinEffectGridBox = UIUtil.WndScrollGridBox(self, "wtSkinEffectGridBox", self._OnGetItemsCount, self._OnProcessItemWidget)
  self._wtVideoPlayer = self:Wnd("wtVideoPlayer", CommonVideoComponent)
  self._wtEffectNameTxt = self:Wnd("wtEffectNameTxt", UITextBlock)
  self._wtEffectDesTxt = self:Wnd("wtEffectDesTxt", UITextBlock)
  self._wtVideoPlayer:InitComponent(true)
  Module.CommonBar:RegStackUITopBarTitle(self, InventoryConfig.Loc.EffectPreviewTxt)
  self._selectedPos = -1
  self._selectedCell = nil
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:OnInitExtraData]
SafeBoxSkinVideoPanel.OnInitExtraData = function(self, weaponSkinItem)
  self._item = weaponSkinItem
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:OnOpen]
SafeBoxSkinVideoPanel.OnOpen = function(self)
  self:_AddListeners()
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:OnClose]
SafeBoxSkinVideoPanel.OnClose = function(self)
  self:RemoveAllLuaEvent()
  self._wtVideoPlayer:Stop()
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 48-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:OnShowBegin]
SafeBoxSkinVideoPanel.OnShowBegin = function(self)
  if not self._inputTypeChangedHandle then
    self._inputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
  self:_OnRefreshItemDetail()
  self:_EnableGamepadFeature()
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 58-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:OnHideBegin]
SafeBoxSkinVideoPanel.OnHideBegin = function(self)
  self._wtVideoPlayer:Stop()
  if self._inputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._inputTypeChangedHandle)
    self._inputTypeChangedHandle = nil
  end
  self:_DisableGamepadFeature()
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 69-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:OnAnimFinished]
SafeBoxSkinVideoPanel.OnAnimFinished = function(self, anim)
  if anim == self.WBP_CollectionsVideos_in and not hasdestroy(self._selectedCell) then
    WidgetUtil.SetUserFocusToWidget(self._selectedCell, true)
  end
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 81-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:_EnableGamepadFeature]
SafeBoxSkinVideoPanel.EnableGamepadFeature = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if not self._wtNavGroup then
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtSkinEffectGridBox, self, "Hittest")
    if self._wtNavGroup then
      self._wtNavGroup:AddNavWidgetToArray(self._wtSkinEffectGridBox)
      self._wtNavGroup:SetScrollRecipient(self._wtSkinEffectGridBox)
      self._wtNavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
    end
  end
  CollectionLogic.RegStackUIInputSummary({
    {
      actionName = "Collection_PlayOrPause_Gamepad",
      func = self._OnPlayOrPause,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    }
  }, false)
  if not hasdestroy(self._selectedCell) then
    WidgetUtil.SetUserFocusToWidget(self._selectedCell, true)
  end
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 102-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:_DisableGamepadFeature]
SafeBoxSkinVideoPanel.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  self._wtNavGroup = nil
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 111-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:_OnInputTypeChanged]
SafeBoxSkinVideoPanel.OnInputTypeChanged = function(self, inputType)
  if IsHD() and inputType == EGPInputType.Gamepad then
    self:_EnableGamepadFeature()
    if not hasdestroy(self._selectedCell) then
      WidgetUtil.SetUserFocusToWidget(self._selectedCell, true)
    end
  else
    self:_DisableGamepadFeature()
  end
  self._wtSkinEffectGridBox:RefreshVisibleItems()
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 123-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:_SetDefaultGamepadFocus]
SafeBoxSkinVideoPanel.SetDefaultGamepadFocus = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if self._wtNavGroup then
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
  end
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:_OnPlayOrPause]
SafeBoxSkinVideoPanel.OnPlayOrPause = function(self)
  self._wtVideoPlayer:PlayOrPauseVideo()
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 136-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:_OnAdjustProgress]
SafeBoxSkinVideoPanel.OnAdjustProgress = function(self)
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 139-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:_OnRefreshItemDetail]
SafeBoxSkinVideoPanel.OnRefreshItemDetail = function(self)
  self._wtVideoPlayer:Stop()
  if isvalid(self._item) then
    self._skinInfo = ItemHelperTool.FindSafeBoxSkinByID(self._item.id)
  end
  if self._skinInfo then
    self._wtEffectNameTxt:SetText(self._skinInfo.VideosName or InventoryConfig.Loc.ViewActionTxt)
    self._wtEffectDesTxt:SetText(self._skinInfo.VideosDes or InventoryConfig.Loc.ViewActionTxt)
    self._wtVideoPlayer:Play(self._skinInfo.VideosPath)
  else
    self._wtEffectNameTxt:SetText(InventoryConfig.Loc.ViewActionTxt)
    self._wtEffectDesTxt:SetText(InventoryConfig.Loc.ViewActionTxt)
  end
  self._wtSkinEffectGridBox:RefreshAllItems()
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 155-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:_OnGetItemsCount]
SafeBoxSkinVideoPanel.OnGetItemsCount = function(self)
  if self._skinInfo then
    return 1
  else
    return 0
  end
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 163-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:_OnProcessItemWidget]
SafeBoxSkinVideoPanel.OnProcessItemWidget = function(self, position, itemWidget)
  local index = position + 1
  local videoName = self._skinInfo.VideosName
  itemWidget:RemoveEvent("OnUncheckedClicked", self._OnSkinEffectItemClick, self)
  itemWidget:Event("OnUncheckedClicked", self._OnSkinEffectItemClick, self, position, itemWidget)
  itemWidget:SetMainTitle(videoName or InventoryConfig.Loc.ViewActionTxt)
  itemWidget:SetIsChecked(self._selectedPos == position)
  if self._selectedPos == position then
    self._selectedCell = itemWidget
  end
end

-- Original source @SafeBoxSkinVideoPanel.lua, lines 175-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinVideoPanel][string:_OnSkinEffectItemClick]
SafeBoxSkinVideoPanel.OnSkinEffectItemClick = function(self, position, itemWidget)
  if self._selectedPos ~= position then
    if isvalid(self._selectedCell) and self._selectedPos ~= position then
      self._selectedCell:SetIsChecked(false)
    end
    self._selectedPos = position
    self._selectedCell = itemWidget
    self._selectedCell:SetIsChecked(true)
    self._wtVideoPlayer:Stop()
    if self._skinInfo then
      self._wtEffectNameTxt:SetText(self._skinInfo.VideosName or CollectionConfig.Loc.SkinEffect)
      self._wtEffectDesTxt:SetText(self._skinInfo.VideosDes or CollectionConfig.Loc.SkinEffect)
      self._wtVideoPlayer:Play(self._skinInfo.VideosPath)
    end
  end
end

return SafeBoxSkinVideoPanel
