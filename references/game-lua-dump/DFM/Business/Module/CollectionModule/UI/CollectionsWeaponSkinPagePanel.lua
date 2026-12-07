-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel
-- Debug sources: @CollectionsWeaponSkinPagePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionsWeaponSkinPagePanel = {}

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 34-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:Ctor]
CollectionsWeaponSkinPagePanel.Ctor = function(self)
  self._wtMainPanel = self:Wnd("wtMainPanel", UIWidgetBase)
  self._wtFilterPanel = self:Wnd("wtFilterPanel", UIWidgetBase)
  local wtFilterBtn_PC = self:Wnd("wtFilterBtn", DFCommonButtonOnly)
  local wtFilterBtn_Mobile = self:Wnd("wtFilterBtn_Mobile", DFCommonButtonOnly)
  self._wtWeaponDropDown = UIUtil.WndDropDownBox(self, "wtWeaponDropDown", self._OnWeaponDropdownChanged)
  if IsHD() then
    wtFilterBtn_Mobile:Collapsed()
    wtFilterBtn_PC:Visible()
    self._wtFilterBtn = wtFilterBtn_PC
    self._wtWeaponDropDown:Visible()
  else
    wtFilterBtn_Mobile:Visible()
    wtFilterBtn_PC:Collapsed()
    self._wtFilterBtn = wtFilterBtn_Mobile
    self._wtWeaponDropDown:Collapsed()
  end
  self._wtFilterBtn:Event("OnClicked", self._OnFilterBtnClick, self)
  self._wtMysticalSkinDropDown = self:Wnd("wtMysticalSkinDropDown", CommonItemViewDropDownBox)
  local data = {
    tabName = "",
    subUINavID = UIName2ID.CommonItemViewDropDownItem,
    caller = self,
    fOnGetPresetCount = self._OnGetMysticalWeaponSkinCount,
    fOnPresetProcessTabItemWidget = self._OnProcessMysticalWeaponSkinWidget
  }
  self._wtMysticalSkinDropDown:InitDownBox(data)
  self._wtWeaponSkinScrollView = UIUtil.WndWaterfallScrollBox(self, "wtWeaponSkinScrollView", self._OnGetItemsCount, self._OnProcessItemWidget, nil, self._OnGetItemWigetSize)
  self._wtBoxArea = self:Wnd("wtBoxArea", UIWidgetBase)
  self._wtInfoPanel = self:Wnd("wtInfoPanel", UIWidgetBase)
  self._wtItemDetailView = self:Wnd("wtItemDetailView", ItemDetailViewEquip)
  self._wtItemDetailView:SetWeaponDetailIsHideBtn(true)
  self._wtItemDetailView:SetShowWeaponDetailCheckBox(false)
  self._wtRandomInfoPanel = self:Wnd("wtRandomInfoPanel", UIWidgetBase)
  self._wtRandomItemNameTxt = self:Wnd("wtRandomItemNameTxt", UITextBlock)
  self._wtRandomItemDescTxt = self:Wnd("wtRandomItemDescTxt", UITextBlock)
  self._wtFromMandelBrickBtn = self:Wnd("wtFromMandelBrickBtn", CollectionMysticalSkinBtn)
  self._wtFromMandelBrickBtn:Event("OnClicked", self._JumpToMandelBrickPage, self)
  self._wtFromAuctionBtn = self:Wnd("wtFromAuctionBtn", CollectionMysticalSkinBtn)
  self._wtFromAuctionBtn:Event("OnClicked", self._JumpToAuctionPage, self)
  self._wtFromMatrixWorkshopBtn = self:Wnd("wtFromMatrixWorkshopBtn", CollectionMysticalSkinBtn)
  self._wtFromMatrixWorkshopBtn:Event("OnClicked", self._JumpToMysticalWorkshopPage, self)
  self._wtMysticalSkinBtnPanel = self:Wnd("wtMysticalSkinBtnPanel", UIWidgetBase)
  self._wtApplyBtn = self:Wnd("wtApplyBtn", DFCommonButtonOnly)
  self._wtApplyBtn:Event("OnClicked", self._OnActionBtnClicked, self)
  self._wtApplyBtn:Event("OnDeClicked", self._OnActionBtnClicked, self)
  self._wtEmptyBg = self:Wnd("wtEmptyBg", UIWidgetBase)
  self._wtEmptySlot = self:Wnd("wtEmptySlot", UIWidgetBase)
  if self._wtEmptySlot then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtEmptySlot)
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CommonEmptyContent, self._wtEmptySlot, nil, nil)
    self._wtEmptyHint = getfromweak(weakUIIns)
  end
  self._wtEmptyHint:BP_SetText(CollectionConfig.Loc.NoItems)
  self._wtEmptyHint:SetCppValue("Set_Type", 1)
  self._wtEmptyHint:BP_Set_Type()
  self._wtAlertHintBox = self:Wnd("wtAlertHintBox", UIWidgetBase)
  self._wtAlertHintTxt = self:Wnd("wtAlertHintTxt", UIWidgetBase)
  self._wtQuestionHintBox = self:Wnd("wtQuestionHintBox", UIWidgetBase)
  self._wtQuestionHintText = self:Wnd("wtQuestionHintText", UITextBlock)
  self._wtTipCheckBtn = self:Wnd("wtTipCheckBtn", DFCheckBoxOnly)
  self._wtTipCheckBtn:Event("OnCheckStateChanged", self._OnShowTipCheckBoxStateChanged, self)
  self._wtTipAnchor = UIUtil.WndTipsAnchor(self, "wtTipAnchor", self._OnShowInstruction, self._OnHideInstruction)
  self._wtWeaponSkinMissionProgressPanel = self:Wnd("wtWeaponSkinMissionProgressPanel", CommonWeaponSkinMissionProgress)
  self._wtDetailBtn = self:Wnd("wtDetailBtn", DFCommonButtonOnly)
  self._wtDetailBtn:Event("OnClicked", self._ShowSkinDetailPage, self)
  self._wtDetailBtn_PC = self:Wnd("wtDetailBtn_PC", DFCommonButtonOnly)
  self._wtDetailBtn_PC:Event("OnClicked", self._ShowSkinDetailPage, self)
  self._wtTradeBtn = self:Wnd("wtTradeBtn", DFCommonButtonOnly)
  self._wtTradeBtn:Event("OnClicked", self._JumpToTradePage, self)
  self._wtDownloadBtn = self:Wnd("wtDownloadBtn", DFCommonButtonOnly)
  if self._wtDownloadBtn then
    self._wtDownloadBtn:Event("OnClicked", self._DownLoadResources, self)
    self._wtDownloadBtn:Collapsed()
  end
  self._wtToggleRandomBtn = self:Wnd("wtToggleRandomBtn", DFCommonButtonOnly)
  self._wtToggleRandomBtn:Event("OnClicked", self._ToggleRandomSkin, self)
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    self._wtCommonDownload = self:Wnd("wtCommonDownload", LiteCommonDownload)
  end
  if not hasdestroy(self._wtCommonDownload) then
    self._wtCommonDownload:Collapsed()
  end
  self._wtHideUIBtn = self:Wnd("wtHideUIBtn", UIButton)
  if not IsHD() then
  end
  self._wtHideUIBtn:Collapsed()
  self._wtShareBtn = self:Wnd("wtShareBtn", DFCommonButtonOnly)
  self._wtShareBtn:Event("OnClicked", self.OnShareClick, self)
  self._selectedPos = -1
  self._selectedMysticalPos = -1
  self._selectedCell = nil
  self._realWeaponSkinItems = {}
  self._weaponSkinGroups = {}
  self._mysticalWeaponSkinItems = {}
  self._redDotInsMap = setmetatable({}, weakmeta_key)
  self._timerInsMap = setmetatable({}, weakmeta_key)
  self._scrollStopHandle = nil
  self._subTabIdToGunType = {
    [1] = 0,
    [2] = 1,
    [3] = 2,
    [4] = 3,
    [5] = 4,
    [6] = 5,
    [7] = 6,
    [8] = 7,
    [9] = 15
  }
  self._sortFuncList = {}
  table.insert(self._sortFuncList, CollectionLogic.WeaponSkinFirearmSortDecend)
  table.insert(self._sortFuncList, CollectionLogic.WeaponSkinFirearmSortAscend)
  table.insert(self._sortFuncList, CollectionLogic.WeaponSkinQualitySortDecend)
  table.insert(self._sortFuncList, CollectionLogic.WeaponSkinQualitySortAscend)
  self._bUpdatingRandomPool = false
  self._weaponInfo = {}
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 164-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnOpen]
CollectionsWeaponSkinPagePanel.OnOpen = function(self)
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 169-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnClose]
CollectionsWeaponSkinPagePanel.OnClose = function(self)
  self._selectedCell = nil
  self._realWeaponSkinItems = nil
  self._weaponSkinGroups = nil
  self:RemoveAllLuaEvent()
  Facade.UIManager:ClearSubUIByParent(self, self._wtEmptySlot)
  Facade.UIManager:ClearSubUIByParent(self, self._wtItemDetailView)
  table.empty(self._redDotInsMap)
  for key, timerHandle in pairs(self._timerInsMap) do
    Timer.CancelDelay(timerHandle)
  end
  table.empty(self._timerInsMap)
  Module.ReddotTrie:UnRegisterDynamicReddot(EReddotTrieObserverType.Collection, ECollectionDynamicDataType.WeaponSkin)
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 184-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnShowBegin]
CollectionsWeaponSkinPagePanel.OnShowBegin = function(self)
  if IsMobile() then
    LiteDownloadManager:CheckToCalcChildModuleState()
  end
  self:EnableGamepadFeature()
  self:_RefreshDownloadBtn()
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnHideBegin]
CollectionsWeaponSkinPagePanel.OnHideBegin = function(self)
  self:ClosePopup()
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 200-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnShow]
CollectionsWeaponSkinPagePanel.OnShow = function(self)
  self._scrollStopHandle = UIUtil.AddScrollBoxClickStopScroll(self._wtWeaponSkinScrollView, self)
  self._bUpdatingRandomPool = false
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 208-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnHide]
CollectionsWeaponSkinPagePanel.OnHide = function(self)
  self._bDropDownBoxVisible = self._wtMysticalSkinDropDown:IsChecked()
  if self._scrollStopHandle then
    UIUtil.RemoveScrollBoxClickStopScroll(self._scrollStopHandle)
    self._scrollStopHandle = nil
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 216-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnAnimFinished]
CollectionsWeaponSkinPagePanel.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Collections_GunTypeMain_in then
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 221-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnToggleTipsByPad]
CollectionsWeaponSkinPagePanel.OnToggleTipsByPad = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if self._wtItemDetailView:IsVisible() then
    self._ItemDetailEquipWeaponMysticalSkin = self._wtItemDetailView._CollectionWeaponSkinPanel
    if self._ItemDetailEquipWeaponMysticalSkin then
      self._ItemDetailEquipWeaponMysticalSkin:ToggleTips()
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnInputTypeChanged]
CollectionsWeaponSkinPagePanel.OnInputTypeChanged = function(self, inputType)
  self:_RefreshVisibleItemViews()
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 238-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:EnableGamepadFeature]
CollectionsWeaponSkinPagePanel.EnableGamepadFeature = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if not self._wtNavGroupFilterPanel then
    self._wtNavGroupFilterPanel = WidgetUtil.RegisterNavigationGroup(self._wtFilterPanel, self, "Hittest")
    if self._wtNavGroupFilterPanel then
      self._wtNavGroupFilterPanel:AddNavWidgetToArray(self._wtFilterPanel)
    end
  end
  if not self._wtNavGroupMysticalSkinBtnPanel then
    self._wtNavGroupMysticalSkinBtnPanel = WidgetUtil.RegisterNavigationGroup(self._wtMysticalSkinBtnPanel, self, "Hittest")
    if self._wtNavGroupMysticalSkinBtnPanel then
      self._wtNavGroupMysticalSkinBtnPanel:AddNavWidgetToArray(self._wtMysticalSkinBtnPanel)
      local navStrategy = self._wtNavGroupMysticalSkinBtnPanel:GetOwnerNavStrategy()
      if navStrategy then
        navStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.LastFocusedOrHittestOrDistance)
      end
    end
  end
  if not self._wtNavGroupSkinList then
    self._wtNavGroupSkinList = WidgetUtil.RegisterNavigationGroup(self._wtWeaponSkinScrollView, self, "Hittest")
    if self._wtNavGroupSkinList then
      self._wtNavGroupSkinList:AddNavWidgetToArray(self._wtWeaponSkinScrollView)
      self._wtNavGroupSkinList:SetScrollRecipient(self._wtWeaponSkinScrollView)
      self._wtNavGroupSkinList:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
      self._wtNavGroupSkinList:SetSimulatedClickIsIgnored(true)
    end
  end
  self._wtApplyBtn:SetDisplayInputAction("Collection_Apply_Gamepad", true, nil, true)
  self._wtDetailBtn_PC:SetDisplayInputAction("GunSkin_ShowDetail", true, nil, true)
  self._wtFilterBtn:SetDisplayInputAction("Collection_FilterLeft_Gamepad", true, nil, true)
  self._wtMysticalSkinDropDown:EnableDropDownShortcutWithAction(true, "Collection_Style_Gamepad")
  if self._wtWeaponDropDown then
    if not self._wtWeaponCheckButton then
      self._wtWeaponCheckButton = self._wtWeaponDropDown:Wnd("DFCommonCheckButton", UIWidgetBase)
    end
    self._wtWeaponCheckButton:Event("OnCheckButtonStateChanged", self._OnWeaponDropDownBoxOpenStateChanged, self)
  end
  if not self._wtDetailBtn_PC_handle then
    self._wtDetailBtn_PC_handle = self:AddInputActionBinding("GunSkin_ShowDetail", EInputEvent.IE_Pressed, self._ShowSkinDetailPage, self, EDisplayInputActionPriority.UI_Stack)
  end
  if not self._wtFilterBtnHandle then
    self._wtFilterBtnHandle = self:AddInputActionBinding("Collection_FilterLeft_Gamepad", EInputEvent.IE_Pressed, self._OnFilterBtnClick, self, EDisplayInputActionPriority.UI_Stack)
  end
  if self._bEnableApplyBtn then
    self:_AddInputActionForApplyBtn()
  else
    self:_RemoveInputActionForApplyBtn()
  end
  if self._wtMysticalSkinDropDown then
    if not self._wtMysticalSkinCheckButton then
      self._wtMysticalSkinCheckButton = self._wtMysticalSkinDropDown:Wnd("DFCommonCheckButton", UIWidgetBase)
    end
    self._wtMysticalSkinCheckButton:Event("OnCheckButtonStateChanged", self._OnMysticalSkinDropDownBoxOpenStateChanged, self)
  end
  if not self._hNavigationChangedFocus then
    self._hNavigationChangedFocus = self._wtNavGroupSkinList.OnNavGroupFocusReceivedEvent:Add(self._OnFocusSkinList, self)
  end
  if not self._hNavigationChangedFocus2 then
    self._hNavigationChangedFocus2 = self._wtNavGroupMysticalSkinBtnPanel.OnNavGroupFocusReceivedEvent:Add(self._OnFocusAccessMethods, self)
  end
  if not self._hNavigationChangedFocus3 then
    self._hNavigationChangedFocus3 = self._wtNavGroupFilterPanel.OnNavGroupFocusReceivedEvent:Add(self._OnFocusFilterPanel, self)
  end
  if not hasdestroy(self._selectedCell) and self._wtNavGroupSkinList then
    local popLayerCtrl = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
    if popLayerCtrl and not popLayerCtrl:TryGetLastPopUI() then
      WidgetUtil.SetUserFocusToWidget(self._selectedCell, true)
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 313-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_AddInputActionForApplyBtn]
CollectionsWeaponSkinPagePanel.AddInputActionForApplyBtn = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if self._bEnableApplyBtn and not self._wtApplyBtnHandle then
    self._wtApplyBtnHandle = self:AddInputActionBinding("Collection_Apply_Gamepad", EInputEvent.IE_Pressed, self._OnActionBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 322-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_RemoveInputActionForApplyBtn]
CollectionsWeaponSkinPagePanel.RemoveInputActionForApplyBtn = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if self._wtApplyBtnHandle then
    self:RemoveInputActionBinding(self._wtApplyBtnHandle)
    self._wtApplyBtnHandle = nil
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 332-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_DisableGamepadA]
CollectionsWeaponSkinPagePanel.DisableGamepadA = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if self._NavConfigHandler then
    WidgetUtil.DisableDynamicNavConfig(self._NavConfigHandler)
  end
  self._NavConfigHandler = WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  self._bIsFocusOnAccessMethods = nil
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 343-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_EnableGamepadA]
CollectionsWeaponSkinPagePanel.EnableGamepadA = function(self)
  if not IsHD() then
    return
  end
  if self._NavConfigHandler then
    WidgetUtil.DisableDynamicNavConfig(self._NavConfigHandler)
    self._NavConfigHandler = nil
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 353-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnFocusSkinList]
CollectionsWeaponSkinPagePanel.OnFocusSkinList = function(self)
  self._bIsFocusOnAccessMethods = nil
  self._shortcutList = {}
  table.insert(self._shortcutList, {
    actionName = "CollectionHideUI",
    func = self._HideUI,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  if isvalid(item) then
    if Server.CollectionServer:IsOwnedWeaponSkin(item.id) == true then
      if CollectionLogic.CheckIsSkinInRandomPool(item.id, item.gid) then
        table.insert(self._shortcutList, {
          actionName = "GunSkin_RemoveFromRandomPool",
          func = self._RemoveFromRandomSkinPool,
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        })
      else
        table.insert(self._shortcutList, {
          actionName = "GunSkin_AddToRandomPool",
          func = self._AddToRandomSkinPool,
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        })
      end
      if ItemHelperTool.IsMysticalSkin(item.id) == true then
        table.insert(self._shortcutList, {
          actionName = "GunSkin_Trade",
          func = self._JumpToTradePage,
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        })
      end
    elseif ItemHelperTool.IsMysticalSkin(item.id) then
      table.insert(self._shortcutList, {
        actionName = "Collection_AccessMethods_Gamepad",
        func = self._FocusAccessMethods,
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      })
    end
    CollectionLogic.RegStackUIInputSummary(self._shortcutList, false)
  end
  self:_DisableGamepadA()
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 376-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnFocusFilterPanel]
CollectionsWeaponSkinPagePanel.OnFocusFilterPanel = function(self)
  self._bIsFocusOnAccessMethods = nil
  self._shortcutList = {}
  table.insert(self._shortcutList, {
    actionName = "CollectionHideUI",
    func = self._HideUI,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  CollectionLogic.RegStackUIInputSummary(self._shortcutList, false)
  self:_EnableGamepadA()
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 384-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnFocusAccessMethods]
CollectionsWeaponSkinPagePanel.OnFocusAccessMethods = function(self)
  self:_EnableGamepadA()
  self._shortcutList = {}
  table.insert(self._shortcutList, {
    actionName = "Back_Gamepad",
    func = self._SetDefaultGamepadFocus,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  table.insert(self._shortcutList, {
    actionName = "CollectionHideUI",
    func = self._HideUI,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  CollectionLogic.RegStackUIInputSummary(self._shortcutList, true)
  self._bIsFocusOnAccessMethods = true
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 393-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:DisableGamepadFeature]
CollectionsWeaponSkinPagePanel.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtWeaponCheckButton then
    self._wtWeaponCheckButton:RemoveEvent("OnCheckButtonStateChanged")
  end
  if self._wtDetailBtn_PC_handle then
    self:RemoveInputActionBinding(self._wtDetailBtn_PC_handle)
  end
  if self._wtFilterBtnHandle then
    self:RemoveInputActionBinding(self._wtFilterBtnHandle)
  end
  self:_RemoveInputActionForApplyBtn()
  self._wtMysticalSkinDropDown:EnableDropDownShortcut(false)
  if self._NavConfigHandler then
    WidgetUtil.DisableDynamicNavConfig(self._NavConfigHandler)
  end
  if self._wtMysticalSkinCheckButton then
    self._wtMysticalSkinCheckButton:RemoveEvent("OnCheckButtonStateChanged")
  end
  if self._hNavigationChangedFocus then
    self._wtNavGroupSkinList.OnNavGroupFocusReceivedEvent:Remove(self._hNavigationChangedFocus)
  end
  if self._hNavigationChangedFocus2 then
    self._wtNavGroupMysticalSkinBtnPanel.OnNavGroupFocusReceivedEvent:Remove(self._hNavigationChangedFocus2)
  end
  if self._hNavigationChangedFocus3 then
    self._wtNavGroupFilterPanel.OnNavGroupFocusReceivedEvent:Remove(self._hNavigationChangedFocus3)
  end
  self._NavConfigHandler = nil
  self._wtNavGroupSkinList = nil
  self._wtNavGroupMysticalSkinBtnPanel = nil
  self._wtNavGroupFilterPanel = nil
  self._wtDetailBtn_PC_handle = nil
  self._wtApplyBtnHandle = nil
  self._wtFilterBtnHandle = nil
  self._hNavigationChangedFocus = nil
  self._hNavigationChangedFocus2 = nil
  self._hNavigationChangedFocus3 = nil
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 436-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnWeaponDropDownBoxOpenStateChanged]
CollectionsWeaponSkinPagePanel.OnWeaponDropDownBoxOpenStateChanged = function(self, eCheckButtonState)
  if not IsHD() then
    return
  end
  if eCheckButtonState == ECheckButtonState.UncheckedPressed then
    self:_RegisterWeaponDropDownNavGroup()
    self:_InitDropDownShortcuts()
  elseif eCheckButtonState == ECheckButtonState.Unchecked then
    self:_RemoveWeaponDropDownNavGroup()
    self:_RemoveDropDownShortcuts()
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 449-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_RegisterWeaponDropDownNavGroup]
CollectionsWeaponSkinPagePanel.RegisterWeaponDropDownNavGroup = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if not self._WeaponDropDownListNavGroup then
    if self._wtWeaponDropDown and self._wtWeaponDropDown.ScrollGridBox then
      self._WeaponDropDownListNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtWeaponDropDown.ScrollGridBox, self._wtWeaponDropDown, "Hittest")
    end
    if self._WeaponDropDownListNavGroup then
      self._WeaponDropDownListNavGroup:AddNavWidgetToArray(self._wtWeaponDropDown.ScrollGridBox)
      self._WeaponDropDownListNavGroup:SetScrollRecipient(self._wtWeaponDropDown.ScrollGridBox)
      self._WeaponDropDownListNavGroup:MarkIsStackControlGroup()
      local lastGunSkinFilterData = CollectionLogic.GetLastGunSkinFilterData()
      for index, weaponInfo in ipairs(self._weaponInfo) do
        if lastGunSkinFilterData.weaponChoice == weaponInfo.id then
          self._wtWeaponDropDown.ScrollGridBox:ScrollToItem(index - 1, false, false, 10, 0, false)
          break
        end
      end
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._WeaponDropDownListNavGroup)
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 473-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_RemoveWeaponDropDownNavGroup]
CollectionsWeaponSkinPagePanel.RemoveWeaponDropDownNavGroup = function(self)
  if not IsHD() then
    return
  end
  WidgetUtil.RemoveNavigationGroup(self._wtWeaponDropDown)
  self._WeaponDropDownListNavGroup = nil
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 481-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_InitDropDownShortcuts]
CollectionsWeaponSkinPagePanel.InitDropDownShortcuts = function(self)
  if not self._closeDropDownHandler then
    self._closeDropDownHandler = self:AddInputActionBinding("Back_Gamepad", EInputEvent.IE_Pressed, self._CloseDropDown, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 487-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_RemoveDropDownShortcuts]
CollectionsWeaponSkinPagePanel.RemoveDropDownShortcuts = function(self)
  if self._closeDropDownHandler then
    self:RemoveInputActionBinding(self._closeDropDownHandler)
    self._closeDropDownHandler = nil
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 494-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_CloseDropDown]
CollectionsWeaponSkinPagePanel.CloseDropDown = function(self)
  self._wtWeaponDropDown:BP_SwitchCheckButtonState(ECheckButtonState.Unchecked)
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 498-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_SetDefaultGamepadFocus]
CollectionsWeaponSkinPagePanel.SetDefaultGamepadFocus = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if self._wtNavGroupSkinList then
    if self._selectedCell then
      WidgetUtil.SetUserFocusToWidget(self._selectedCell, true)
    else
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroupSkinList)
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 511-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnMysticalSkinDropDownBoxOpenStateChanged]
CollectionsWeaponSkinPagePanel.OnMysticalSkinDropDownBoxOpenStateChanged = function(self, eCheckButtonState)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if eCheckButtonState == ECheckButtonState.UncheckedPressed then
    self:_DisableGamepadA()
  elseif eCheckButtonState == ECheckButtonState.Unchecked then
    self:_EnableGamepadA()
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 525-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:ToggleControlAndListeners]
CollectionsWeaponSkinPagePanel.ToggleControlAndListeners = function(self, bEnable, bFullReset)
  if bEnable == true then
    if bFullReset == true then
      if CollectionLogic.IsInMp() then
        self:AddLuaEvent(Server.InventoryServer.Events.evtMPEquipedItemsChanged, self._OnSkinApplied, self)
      else
        self:AddLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnSkinApplied, self)
      end
      self:AddLuaEvent(CollectionConfig.Events.evtOnSkinApplied, self._OnSkinAppliedForceRefresh, self)
      self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self._OnDownloadResult, self)
      self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleStateMaybeChanged, self._OnDownloadStateChange, self)
      self:AddLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged, self._OnPackStateChanged, self)
    end
    self:AddLuaEvent(Server.CollectionServer.Events.evtCollectionRandomSkinPoolToggled, self._OnRandomSkinPoolToggled, self)
    self:AddLuaEvent(Server.CollectionServer.Events.evtCollectionRandomSkinPoolUpdate, self._OnRandomSkinPoolUpdate, self)
    self:AddLuaEvent(CollectionConfig.Events.evtOnGunSkinFilterUpdated, self._OnGunSkinFilterUpdated, self)
    self:AddLuaEvent(LuaGlobalEvents.evtSceneLoaded, self.OnRefreshModel, self)
    self:AddLuaEvent(Module.Share.Config.Events.evtShareFlowFinish, self.OnShareFlowFinish, self)
    self._wtMysticalSkinDropDown:SwitchCheckButtonState(self._bDropDownBoxVisible == true and ECheckButtonState.Checked or ECheckButtonState.Unchecked)
    CollectionLogic.RegStackUIInputSummary(self._shortcutList, self._bHideUI or self._bIsFocusOnAccessMethods)
    self._bHideUI = false
  else
    self:_EnableGamepadA()
    if bFullReset == true then
      self:DisableGamepadFeature()
      if CollectionLogic.IsInMp() then
        self:RemoveLuaEvent(Server.InventoryServer.Events.evtMPEquipedItemsChanged, self._OnSkinApplied, self)
      else
        self:RemoveLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnSkinApplied, self)
      end
      self:RemoveLuaEvent(CollectionConfig.Events.evtOnSkinApplied, self._OnSkinAppliedForceRefresh, self)
      self:RemoveLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self._OnDownloadResult, self)
      self:RemoveLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleStateMaybeChanged, self._OnDownloadStateChange, self)
      self:RemoveLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged, self._OnPackStateChanged, self)
      CollectionLogic.ClearAllGunSkinFilterData()
      self._selectedCell = nil
      self._selectedGroupIndex = -1
      self._selectedSkinIndex = -1
      self._selectedMysticalPos = -1
      self._selectedMysticalCell = nil
      self._weaponInfo = nil
      self._bIsFocusOnAccessMethods = nil
    end
    self:RemoveLuaEvent(Server.CollectionServer.Events.evtCollectionRandomSkinPoolToggled, self._OnRandomSkinPoolToggled, self)
    self:RemoveLuaEvent(Server.CollectionServer.Events.evtCollectionRandomSkinPoolUpdate, self._OnRandomSkinPoolUpdate, self)
    self:RemoveLuaEvent(CollectionConfig.Events.evtOnGunSkinFilterUpdated, self._OnGunSkinFilterUpdated, self)
    self:RemoveLuaEvent(LuaGlobalEvents.evtSceneLoaded, self.OnRefreshModel, self)
    self:RemoveLuaEvent(Module.Share.Config.Events.evtShareFlowFinish, self.OnShareFlowFinish, self)
    self._bHideUI = nil
    local items = {}
    local ownedWeaponSkins = Server.CollectionServer:GetOwnedWeaponSkins()
    for index, skinItem in ipairs(self._realWeaponSkinItems) do
      if Server.CollectionServer:IsPropWithRedDot(skinItem.id) then
        if ownedWeaponSkins[skinItem.id] then
          table.append(items, table.values(ownedWeaponSkins[skinItem.id]))
        end
      else
        break
      end
    end
    if items and 0 < #items then
      CollectionLogic.RemoveRedDots(items)
    end
    for key, timerHandle in pairs(self._timerInsMap) do
      Timer.CancelDelay(timerHandle)
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 595-608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:RefreshView]
CollectionsWeaponSkinPagePanel.RefreshView = function(self, mainTabIndex, bResetList, bResetTab, bUseTertiaryTab)
  self._mainTabIndex = mainTabIndex or self._mainTabIndex
  if bResetList then
    self:_InitWeaponDropDown()
    self._bDropDownBoxVisible = false
    Module.ReddotTrie:UnRegisterDynamicReddot(EReddotTrieObserverType.Collection, ECollectionDynamicDataType.WeaponSkin)
  end
  if bResetTab then
    self:_ShowUI()
  end
  if not bUseTertiaryTab then
    self:_OnRefreshWeaponSkinItems(bResetList)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 610-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnRefreshWeaponSkinItems]
CollectionsWeaponSkinPagePanel.OnRefreshWeaponSkinItems = function(self, bResetList)
  local filterData = CollectionLogic.GetLastGunSkinFilterData()
  local selectedSkinGroups = filterData.selectedSkinGroups
  local skinGroup = CollectionConfig.EItemGroup.Any
  if table.nums(selectedSkinGroups) == 1 then
    skinGroup = table.keys(selectedSkinGroups)[1]
  end
  local selectedSkinTypes = filterData.selectedSkinTypes
  local skinType = CollectionConfig.EItemType.Any
  if table.nums(selectedSkinTypes) == 1 then
    skinType = table.keys(selectedSkinTypes)[1]
  end
  local selectedQualityIDs = filterData.selectedQualityIDs
  local selectedGunTypeIDs = filterData.selectedGunTypeIDs
  local weaponChoice = filterData.weaponChoice
  self._sortMode = filterData.sortMode
  self._bCanShowRandomSkinItem = (table.isempty(selectedQualityIDs) or table.nums(selectedQualityIDs) == 4) and skinGroup ~= CollectionConfig.EItemGroup.NotOwned and skinType == CollectionConfig.EItemType.Any
  if skinGroup ~= CollectionConfig.EItemGroup.Any or skinType ~= CollectionConfig.EItemType.Any or weaponChoice ~= 0 or table.nums(selectedQualityIDs) > 0 or table.nums(selectedGunTypeIDs) > 0 then
    self._realWeaponSkinItems = CollectionLogic.GetWeaponSkins(skinGroup, skinType, weaponChoice, table.keys(selectedGunTypeIDs), table.keys(selectedQualityIDs), nil, true, false)
  else
    self._realWeaponSkinItems = Module.Collection.Field:GetSkinList()
    if not self._realWeaponSkinItems or #self._realWeaponSkinItems == 0 then
      self._realWeaponSkinItems = CollectionLogic.GetWeaponSkins(CollectionConfig.EItemGroup.Any, CollectionConfig.EItemType.Any, nil, nil, nil, nil, true, false)
      Module.Collection.Field:SetSkinList(self._realWeaponSkinItems)
    end
  end
  table.sort(self._realWeaponSkinItems, self._sortFuncList[self._sortMode + 1])
  self:_CreateWeaponSkinGroups()
  self._bApplied = false
  if bResetList then
    self._selectedCell = nil
    self._selectedGroupIndex = -1
    self._selectedSkinIndex = -1
    self._wtFromMandelBrickBtn:SetInfo(string.format(CollectionConfig.Loc.MandelDraw, tostring(0)), "PaperSprite'/Game/UI/UIAtlas/CommonHud/BakedSprite/CommonHud_MapMarker_Icon_0202.CommonHud_MapMarker_Icon_0202'")
    self._wtFromAuctionBtn:SetInfo(CollectionConfig.Loc.FromMarket, "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_De_Buy.CommonHall_De_Buy'")
    self._wtFromMatrixWorkshopBtn:SetInfo(CollectionConfig.Loc.FromMatrixWorkshop, "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Warehouse_Icon_0106.CommonHall_Warehouse_Icon_0106'")
    if 0 < #self._weaponSkinGroups and 0 < #self._weaponSkinGroups[1].skinItems then
      self._selectedGroupIndex = 1
      self._selectedSkinIndex = 1
      local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
      if isvalid(item) and not item.randomSkinTag then
        self._wtWeaponSkinScrollView:RemoveEvent("OnProcessItemsUpdateFinished")
        self._wtWeaponSkinScrollView:Event("OnProcessItemsUpdateFinished", self._OnProcessWidgetUpdateFinished, self)
        LogAnalysisTool.AddSkinIDs(item.id)
      end
    end
    self._wtWeaponSkinScrollView:RefreshAllItems()
  elseif 0 < #self._weaponSkinGroups then
    self:_RefreshVisibleItemViews()
  else
    self._wtWeaponSkinScrollView:RefreshAllItems()
  end
  if #self._realWeaponSkinItems == 0 then
    self._wtEmptyBg:SelfHitTestInvisible()
    self._wtEmptySlot:SelfHitTestInvisible()
  else
    self._wtEmptyBg:Collapsed()
    self._wtEmptySlot:Collapsed()
  end
  self:_RefreshItemUI(bResetList or self._bhasNewArrived)
  if self._realWeaponSkinItems[1] and Server.CollectionServer:IsPropWithRedDot(self._realWeaponSkinItems[1].id) then
    self._bhasNewArrived = true
  else
    self._bhasNewArrived = false
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 686-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnGetTabItemCount]
CollectionsWeaponSkinPagePanel.OnGetTabItemCount = function(self)
  return #self._dropDownDataList
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 690-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnGetItemsCount]
CollectionsWeaponSkinPagePanel.OnGetItemsCount = function(self)
  return #self._weaponSkinGroups
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 694-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnProcessItemWidget]
CollectionsWeaponSkinPagePanel.OnProcessItemWidget = function(self, position, groupItemWidget)
  local groupIndex = position
  local skinGroup = self._weaponSkinGroups[groupIndex]
  if skinGroup then
    groupItemWidget:SetTitle(skinGroup.title)
    groupItemWidget:EnableSplitLine(skinGroup.title ~= nil)
    local indexOffset = 0
    if skinGroup.randomSkinItem then
      indexOffset = 1
      local skinItemWidget = groupItemWidget:CreateItemWidgetByIndex(1)
      if not hasdestroy(skinItemWidget) then
        if not skinItemWidget.item then
          skinItemWidget:Hidden()
        else
          skinItemWidget:Visible()
        end
        if self._timerInsMap[skinItemWidget] then
          Timer.CancelDelay(self._timerInsMap[skinItemWidget])
        end
        self._timerInsMap[skinItemWidget] = Timer.DelayCall(0.01, function()
          if not skinItemWidget.item then
            skinItemWidget:Visible()
          end
          self:_InitSkinCommonItemView(skinItemWidget, skinGroup.randomSkinItem)
          local fClickCb = CreateCallBack(self._OnWeaponSkinItemClick, self, skinItemWidget, groupIndex, 1)
          skinItemWidget:BindCustomOnClicked(fClickCb)
          if self._selectedGroupIndex == groupIndex and self._selectedSkinIndex == 1 then
            self._selectedCell = skinItemWidget
            if self._wtNavGroupSkinList then
              WidgetUtil.SetUserFocusToWidget(self._selectedCell, true)
            end
          end
          skinItemWidget:_SetSelected(self._selectedGroupIndex == groupIndex and self._selectedSkinIndex == 1)
        end, self)
      end
    end
    for skinIndex, skinItem in ipairs(skinGroup.skinItems) do
      local skinItemWidget = groupItemWidget:CreateItemWidgetByIndex(skinIndex + indexOffset)
      if not hasdestroy(skinItemWidget) then
        if not skinItemWidget.item then
          skinItemWidget:Hidden()
        else
          skinItemWidget:Visible()
        end
        if self._timerInsMap[skinItemWidget] then
          Timer.CancelDelay(self._timerInsMap[skinItemWidget])
        end
        self._timerInsMap[skinItemWidget] = Timer.DelayCall(0.01, function()
          if not skinItemWidget.item then
            skinItemWidget:Visible()
          end
          self:_InitSkinCommonItemView(skinItemWidget, skinItem)
          local fClickCb = CreateCallBack(self._OnWeaponSkinItemClick, self, skinItemWidget, groupIndex, skinIndex + indexOffset)
          skinItemWidget:BindCustomOnClicked(fClickCb)
          if self._selectedGroupIndex == groupIndex and self._selectedSkinIndex == skinIndex + indexOffset then
            self._selectedCell = skinItemWidget
            if self._wtNavGroupSkinList then
              WidgetUtil.SetUserFocusToWidget(self._selectedCell, true)
            end
          end
          skinItemWidget:SetSelected(skinItem, self._selectedGroupIndex == groupIndex and self._selectedSkinIndex == skinIndex + indexOffset)
        end, self)
      end
    end
    for i = #skinGroup.skinItems + indexOffset + 1, 3 do
      local skinItemWidget = groupItemWidget:GetItemWidgetByIndex(i)
      if not hasdestroy(skinItemWidget) then
        if self._timerInsMap[skinItemWidget] then
          Timer.CancelDelay(self._timerInsMap[skinItemWidget])
        end
        skinItemWidget:Hidden()
      end
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 770-777.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnGetItemWigetSize]
CollectionsWeaponSkinPagePanel.OnGetItemWigetSize = function(self, position)
  local skinGroup = self._weaponSkinGroups[position]
  local titleHeight = 0
  if skinGroup.title ~= nil then
    titleHeight = 100
  end
  return FVector2D((IsHD() and 207 or 140) * 3, (IsHD() and 207 or 140) + titleHeight)
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 779-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnProcessWidgetUpdateFinished]
CollectionsWeaponSkinPagePanel.OnProcessWidgetUpdateFinished = function(self)
  self._wtWeaponSkinScrollView:RemoveEvent("OnProcessItemsUpdateFinished")
  local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  if isvalid(item) then
    local items = {}
    local ownedWeaponSkins = Server.CollectionServer:GetOwnedWeaponSkins()
    for index, skinItem in ipairs(self._realWeaponSkinItems) do
      if Server.CollectionServer:IsPropWithRedDot(skinItem.id) then
        if ownedWeaponSkins[skinItem.id] then
          table.append(items, table.values(ownedWeaponSkins[skinItem.id]))
        end
      else
        break
      end
    end
    if items and 0 < #items then
      Timer.DelayCall(1, function()
        CollectionLogic.RemoveRedDots(items)
      end, self)
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 803-896.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_InitSkinCommonItemView]
CollectionsWeaponSkinPagePanel.InitSkinCommonItemView = function(self, skinItemWidget, skinItem, bCheckCurrentInstance)
  if not hasdestroy(skinItemWidget) and isvalid(skinItem) then
    skinItemWidget:SetRootSize(IsHD() and 207 or 140, IsHD() and 207 or 140)
    if skinItem.randomSkinTag then
      skinItemWidget._wtItemQuality:Collapsed()
      local selectedComp = skinItemWidget:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
      skinItemWidget:EnableComponent(EComp.TopRightIconText, CollectionLogic.CheckIsRandomPoolEnabled(skinItem.baseWeaponId))
      skinItemWidget._wtItemIcon:RefreshComponent()
      skinItemWidget._wtItemIcon:SetIconFromPath("PaperSprite'/Game/UI/UIAtlas/CommonHall/Sp/CommonHall_SP_01.CommonHall_SP_01'")
      skinItemWidget:EnableComponent(EComp.ItemIcon, true)
      skinItemWidget:EnableComponent(EComp.BottomRightIconText, false)
      skinItemWidget:EnableComponent(EComp.BottomLeftIconText, false)
      skinItemWidget:EnableComponent(EComp.GreyMask, false)
      skinItemWidget:EnableComponent(EComp.RandomSkin, false)
    else
      local bOwned = Server.CollectionServer:IsOwnedWeaponSkin(skinItem.id)
      local baseWeaponId = CollectionLogic.GetBaseWeaponIdFromSkinId(skinItem.id)
      local bSkinPoolEnabled = CollectionLogic.CheckIsRandomPoolEnabled(baseWeaponId)
      local bApplied = CollectionLogic.CheckIfSkinAppliedOnWeapon(skinItem.id, skinItem.gid) and not bSkinPoolEnabled
      local rightsType = Server.CollectionServer:GetRightsType(skinItem.id, skinItem.gid)
      local bIsInRandomPool = false
      if ItemHelperTool.IsMysticalSkin(skinItem.id) and not bCheckCurrentInstance then
        local ownedSkins = Server.CollectionServer:GetOwnedWeaponSkins()
        if ownedSkins[skinItem.id] then
          for gid, value in pairs(ownedSkins[skinItem.id]) do
            bIsInRandomPool = CollectionLogic.CheckIsSkinInRandomPool(skinItem.id, gid)
            if bIsInRandomPool then
              break
            end
          end
        end
      else
        bIsInRandomPool = CollectionLogic.CheckIsSkinInRandomPool(skinItem.id, skinItem.gid)
      end
      local bShouldShowRandomSkinTag = false
      if bSkinPoolEnabled then
        bShouldShowRandomSkinTag = bIsInRandomPool
      else
        local currentSelectedItem = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
        if currentSelectedItem and currentSelectedItem.randomSkinTag and currentSelectedItem.baseWeaponId == baseWeaponId then
          bShouldShowRandomSkinTag = bIsInRandomPool
        end
      end
      local appliedComp = skinItemWidget:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
      skinItemWidget:EnableComponent(EComp.TopRightIconText, bApplied and (bOwned or rightsType and 0 < rightsType))
      local inRandomPoolComp = skinItemWidget:FindOrAdd(EComp.RandomSkin, UIName2ID.IVRandomSkinComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
      skinItemWidget:EnableComponent(EComp.RandomSkin, not bApplied and bShouldShowRandomSkinTag and (bOwned or rightsType and 0 < rightsType))
      local maskLockComp = skinItemWidget:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.SuperHigh)
      if maskLockComp then
        maskLockComp._wtDesc:Collapsed()
        local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(maskLockComp)
        if canvasSlot then
          canvasSlot:SetZOrder(EIVCompOrder.SuperHigh)
        end
      end
      skinItemWidget:EnableComponent(EComp.GreyMask, not bOwned and (not rightsType or rightsType == 0))
      skinItemWidget._wtItemIcon.RTIParamData.bIsUseStaticIcon = true
      skinItemWidget:InitItem(skinItem)
      local rightsComp = skinItemWidget:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
      rightsComp:RefreshComponent()
      if rightsType == ERightsType.Cybercafe then
        rightsComp:ShowIconOnly("PaperSprite'/Game/UI/UIAtlas/System/Hall/BakedSprite/Hall_Icon_33.Hall_Icon_33'")
      elseif rightsType == ERightsType.University then
        rightsComp:ShowIconOnly("PaperSprite'/Game/UI/UIAtlas/System/Hall/BakedSprite/Hall_Icon_32.Hall_Icon_32'")
      end
      rightsComp:SetCornerStyle()
      skinItemWidget:EnableComponent(EComp.BottomRightIconText, rightsType and rightsType ~= ERightsType.None)
      local mysticalComp = skinItemWidget:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
      if ItemHelperTool.IsMysticalSkin(skinItem.id) then
        local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Market_Icon_0002.CommonHall_Market_Icon_0002'"
        mysticalComp:ShowIconOnly(iconPath)
        mysticalComp:SetCornerStyle()
        mysticalComp:RefreshComponent()
        skinItemWidget:EnableComponent(EComp.BottomLeftIconText, true)
      else
        skinItemWidget:EnableComponent(EComp.BottomLeftIconText, false)
      end
    end
    local fCheckFunc = CreateCallBack(function(self, curUpdateReddotObType)
      if skinItem.randomSkinTag then
        return false
      else
        return Server.CollectionServer:IsPropWithRedDot(skinItem.id)
      end
    end, self)
    if isvalid(self._redDotInsMap[skinItemWidget]) and self._redDotInsMap[skinItemWidget]:GetIsValid() then
      Module.ReddotTrie:UpdateDynamicReddot(skinItemWidget, EReddotTrieObserverType.Collection, ECollectionDynamicDataType.WeaponSkin, self._redDotInsMap[skinItemWidget], fCheckFunc, nil)
    else
      self._redDotInsMap[skinItemWidget] = Module.ReddotTrie:RegisterDynamicReddot(EReddotTrieObserverType.Collection, ECollectionDynamicDataType.WeaponSkin, fCheckFunc, nil, skinItemWidget, {
        reddotType = EReddotType.Normal,
        zOrder = 20
      })
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 898-900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnGetMysticalWeaponSkinCount]
CollectionsWeaponSkinPagePanel.OnGetMysticalWeaponSkinCount = function(self)
  return #self._mysticalWeaponSkinItems or 0
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 901-919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnProcessMysticalWeaponSkinWidget]
CollectionsWeaponSkinPagePanel.OnProcessMysticalWeaponSkinWidget = function(self, position, itemWidget)
  local item = self._mysticalWeaponSkinItems[position + 1]
  if item then
    local fItemOnClicked = CreateCallBack(self._OnMysticalWeaponSkinItemClick, self)
    local baseWeaponId = CollectionLogic.GetBaseWeaponIdFromSkinId(item.id)
    itemWidget:InitCollectionWeaponSkinData(position, item, baseWeaponId, CollectionLogic.CheckIfSkinAppliedOnWeapon(item.id, item.gid) and not CollectionLogic.CheckIsRandomPoolEnabled(baseWeaponId), CollectionLogic.CheckIsSkinInRandomPool(item.id, item.gid), fItemOnClicked)
    itemWidget:SetSelected(self._selectedMysticalPos == position)
  end
  if self._selectedMysticalPos == position then
    self._selectedMysticalCell = itemWidget
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 921-983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnWeaponSkinItemClick]
CollectionsWeaponSkinPagePanel.OnWeaponSkinItemClick = function(self, itemCell, groupIndex, skinIndex)
  local lastItem = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  if self._wtMysticalSkinDropDown:IsChecked() == true and self._selectedCell then
    local weaponDesc = self._selectedCell.item:GetRawDescObj()
    local weaponSkinInfoParam = weaponDesc:GetPbWeaponSkinInfoParam()
    if self._selectedCell.item.id == lastItem.id or weaponSkinInfoParam.SkinId == lastItem.id then
      self:_InitSkinCommonItemView(self._selectedCell, lastItem)
    end
  end
  local bShouldRefreshVisibleItems = false
  if self._selectedGroupIndex ~= groupIndex or self._selectedSkinIndex ~= skinIndex then
    if lastItem and lastItem.randomSkinTag then
      bShouldRefreshVisibleItems = true
    end
    self._bApplied = false
    self._applyingWeaponSkinItem = nil
    if self._selectedCell then
      self._selectedCell:SetSelected(nil, false)
      if IsHD() and WidgetUtil.IsGamepad() then
        self._selectedCell:SetCppValue("bHandleClick", true)
      end
    end
    self._selectedCell = itemCell
    local item = self:_GetSkinItem(groupIndex, skinIndex)
    if item then
      if item.randomSkinTag then
        self._selectedCell:_SetSelected(true)
        bShouldRefreshVisibleItems = true
      else
        self._selectedCell:SetSelected(item, true)
        local items
        if item then
          LogAnalysisTool.AddSkinIDs(item.id)
          if ItemHelperTool.IsMysticalSkin(item.id) == true then
            items = CollectionLogic.GetMysticalSkinInstanceListById(item.id)
          end
        end
        if items and 0 < #items then
          self:_SetSkinItem(groupIndex, skinIndex, items[1])
          if not bShouldRefreshVisibleItems then
            self:_InitSkinCommonItemView(itemCell, items[1], true)
          end
        elseif item then
          items = {item}
        end
        if items and 0 < #items and Server.CollectionServer:IsPropWithRedDot(items[1].id) then
          CollectionLogic.RemoveRedDots(items)
        end
      end
    end
    if IsHD() and WidgetUtil.IsGamepad() then
      self._selectedCell:SetCppValue("bHandleClick", false)
    end
  end
  if self._selectedGroupIndex ~= groupIndex or self._selectedSkinIndex ~= skinIndex or self._wtMysticalSkinDropDown:IsChecked() == true then
    self._selectedGroupIndex = groupIndex
    self._selectedSkinIndex = skinIndex
    self:_RefreshItemUI(true)
    if bShouldRefreshVisibleItems then
      self:_RefreshVisibleItemViews()
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 985-1047.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnMysticalWeaponSkinItemClick]
CollectionsWeaponSkinPagePanel.OnMysticalWeaponSkinItemClick = function(self, itemCell, position)
  if self._selectedMysticalPos ~= position then
    self._bApplied = false
    self._applyingWeaponSkinItem = nil
    if isvalid(self._selectedMysticalCell) and self._selectedMysticalPos ~= position then
      self._selectedMysticalCell:SetSelected(false)
    end
    local item = self._mysticalWeaponSkinItems[position + 1]
    self._selectedMysticalCell = itemCell
    if self._selectedMysticalPos ~= position then
      self._selectedMysticalCell:SetSelected(true)
    end
    self._selectedMysticalPos = position
    if isvalid(item) then
      self._wtApplyBtn:SelfHitTestInvisible()
      if CollectionLogic.CheckIfSkinAppliedOnWeapon(item.id, item.gid) and not CollectionLogic.CheckIsRandomPoolEnabled(CollectionLogic.GetBaseWeaponIdFromSkinId(item.id)) then
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.AppearanceApplied)
        self._wtApplyBtn:SetIsEnabled(false)
        self._bEnableApplyBtn = false
      else
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ApplyAppearance)
        self._wtApplyBtn:SetIsEnabled(true)
        self._bEnableApplyBtn = true
      end
      if IsHD() then
        self._shortcutList = {}
        if self._bHideUI then
          table.insert(self._shortcutList, {
            actionName = "CollectionShowUI",
            func = self._ShowUI,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        else
          table.insert(self._shortcutList, {
            actionName = "CollectionHideUI",
            func = self._HideUI,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        end
        if CollectionLogic.CheckIsSkinInRandomPool(item.id, item.gid) then
          table.insert(self._shortcutList, {
            actionName = "GunSkin_RemoveFromRandomPool",
            func = self._RemoveFromRandomSkinPool,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        else
          table.insert(self._shortcutList, {
            actionName = "GunSkin_AddToRandomPool",
            func = self._AddToRandomSkinPool,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        end
        table.insert(self._shortcutList, {
          actionName = "GunSkin_Trade",
          func = self._JumpToTradePage,
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        })
        CollectionLogic.RegStackUIInputSummary(self._shortcutList, self._bHideUI)
        if self._bEnableApplyBtn then
          self:_AddInputActionForApplyBtn()
        else
          self:_RemoveInputActionForApplyBtn()
        end
      else
        self._wtToggleRandomBtn:AsyncSetImageIconPathAllState(CollectionLogic.CheckIsSkinInRandomPool(item.id, item.gid) and "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Random_02.CommonHall_Random_02'" or "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Random_01.CommonHall_Random_01'")
        self._wtToggleRandomBtn:SelfHitTestInvisible()
      end
      self._wtItemDetailView:UpdateItem(item)
      self._wtItemDetailView:SetShowkillCnt(false)
      self._wtItemDetailView:SelfHitTestInvisible()
      if self._selectedCell then
        self:_InitSkinCommonItemView(self._selectedCell, item, true)
      end
      self:OnRefreshModel(ESubStage.HallCollectionNew)
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1049-1246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_RefreshItemUI]
CollectionsWeaponSkinPagePanel.RefreshItemUI = function(self, bReset)
  local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  if bReset or #self._realWeaponSkinItems == 0 then
    self._mysticalWeaponSkinItems = {}
    self._wtApplyBtn:Collapsed()
    self._bEnableApplyBtn = false
    self._wtMysticalSkinBtnPanel:Collapsed()
    self._wtMysticalSkinDropDown:Collapsed()
    if self._wtMysticalSkinDropDown:IsChecked() == true and not self._bIgnoredDropDownState then
      self._wtMysticalSkinDropDown:SwitchCheckButtonState(ECheckButtonState.Unchecked)
    end
    self._bIgnoredDropDownState = false
    self._wtWeaponSkinMissionProgressPanel:HideTip()
    self._wtWeaponSkinMissionProgressPanel:Collapsed()
    self._wtDetailBtn:Collapsed()
    self._wtDetailBtn_PC:Collapsed()
    self._wtTradeBtn:Collapsed()
    self._wtShareBtn:Collapsed()
    self._wtToggleRandomBtn:Collapsed()
    self._wtHideUIBtn:Collapsed()
    self._wtAlertHintBox:Collapsed()
    self._wtQuestionHintBox:Collapsed()
    self._wtItemDetailView:Collapsed()
    self._wtRandomInfoPanel:Collapsed()
    self._shortcutList = {}
    self._selectedMysticalPos = -1
    self._selectedMysticalCell = nil
    if isvalid(item) then
      self._wtApplyBtn:SetIsEnabled(true)
      self._wtApplyBtn:SetIsEnabledStyle(true)
      if IsHD() then
        if self._bHideUI then
          table.insert(self._shortcutList, {
            actionName = "CollectionShowUI",
            func = self._ShowUI,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        else
          table.insert(self._shortcutList, {
            actionName = "CollectionHideUI",
            func = self._HideUI,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        end
        self._wtDetailBtn_PC:Visible()
      else
        self._wtDetailBtn:Visible()
      end
      if item.randomSkinTag then
        self._wtRandomItemNameTxt:SetText(StringUtil.Key2StrFormat(Module.Collection.Config.Loc.RandomSkinItemTitle, {
          FirearmName = item.name
        }))
        self._wtItemDetailView:Hidden()
        self._wtRandomInfoPanel:SelfHitTestInvisible()
        self._wtQuestionHintBox:SelfHitTestInvisible()
        self._wtQuestionHintText:SetText(CollectionConfig.Loc.RandomSkinApplyHint)
        self._wtApplyBtn:SetIsEnabledStyle(not CollectionLogic.CheckIsRandomPoolEnabled(item.baseWeaponId) and CollectionLogic.CheckAreAnySkinsInRandomPool(item.baseWeaponId))
        if CollectionLogic.CheckIsRandomPoolEnabled(item.baseWeaponId) then
          self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.AppearanceApplied)
        else
          self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ApplyAppearance)
        end
        self._wtApplyBtn:SelfHitTestInvisible()
        self._bEnableApplyBtn = true
        if IsHD() then
          self._wtDetailBtn_PC:SetMainTitle(CollectionConfig.Loc.ManageRandomSkinPool)
        else
          self._wtDetailBtn:SetMainTitle(CollectionConfig.Loc.ManageRandomSkinPool)
        end
      else
        self._wtItemDetailView:UpdateItem(item)
        self._wtItemDetailView:SetShowkillCnt(false)
        self._wtItemDetailView:SelfHitTestInvisible()
        if IsHD() then
          self._wtDetailBtn_PC:SetMainTitle(CollectionConfig.Loc.ViewDetail)
        else
          self._wtDetailBtn:SetMainTitle(CollectionConfig.Loc.ViewDetail)
        end
        if Server.CollectionServer:IsOwnedWeaponSkin(item.id) == true then
          if CollectionLogic.CheckIfSkinAppliedOnWeapon(item.id, item.gid) and not CollectionLogic.CheckIsRandomPoolEnabled(CollectionLogic.GetBaseWeaponIdFromSkinId(item.id)) then
            self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.AppearanceApplied)
            self._wtApplyBtn:SetIsEnabled(false)
          else
            self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ApplyAppearance)
            self._bEnableApplyBtn = true
          end
          if IsHD() then
            if CollectionLogic.CheckIsSkinInRandomPool(item.id, item.gid) then
              table.insert(self._shortcutList, {
                actionName = "GunSkin_RemoveFromRandomPool",
                func = self._RemoveFromRandomSkinPool,
                caller = self,
                bUIOnly = false,
                bHideIcon = false
              })
            else
              table.insert(self._shortcutList, {
                actionName = "GunSkin_AddToRandomPool",
                func = self._AddToRandomSkinPool,
                caller = self,
                bUIOnly = false,
                bHideIcon = false
              })
            end
          else
            self._wtToggleRandomBtn:AsyncSetImageIconPathAllState(CollectionLogic.CheckIsSkinInRandomPool(item.id, item.gid) and "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Random_02.CommonHall_Random_02'" or "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Random_01.CommonHall_Random_01'")
            self._wtToggleRandomBtn:SelfHitTestInvisible()
          end
          if ItemHelperTool.IsMysticalSkin(item.id) == true then
            self._mysticalWeaponSkinItems = CollectionLogic.GetMysticalSkinInstanceListById(item.id)
            if 0 < #self._mysticalWeaponSkinItems then
              self._selectedMysticalPos = 0
            end
            item = self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1]
            self._wtMysticalSkinDropDown:SelfHitTestInvisible()
            self._wtMysticalSkinDropDown:SetMainTabText(string.format(CollectionConfig.Loc.MysticalSkinType, tostring(#self._mysticalWeaponSkinItems)))
            self._wtMysticalSkinDropDown:RefreshTab()
            if IsHD() then
              table.insert(self._shortcutList, {
                actionName = "GunSkin_Trade",
                func = self._JumpToTradePage,
                caller = self,
                bUIOnly = false,
                bHideIcon = false
              })
            else
              self._wtTradeBtn:Visible()
              Module.Share:FuncPointUnLock(SwitchSystemID.SubShareMetaphysicalGunSkin, self._wtShareBtn)
            end
          elseif not IsHD() then
            Module.Share:FuncPointUnLock(item.quality >= ItemConfig.EWeaponSkinQualityType.Orange and SwitchSystemID.SubShareAdvancedGunSkin or SwitchSystemID.SubShareSObtainLowGunSkin, self._wtShareBtn)
          end
          if Server.CollectionServer:IsRightsProp(item.id, item.gid) == true then
            local weaponSkinMissionStatusCallback = CreateCallBack(self._OnWeaponSkinMissionStatusLoaded, self)
            self._wtWeaponSkinMissionProgressPanel:LoadWeaponSkinProgress(item.id, weaponSkinMissionStatusCallback)
          end
          self._wtApplyBtn:SelfHitTestInvisible()
        else
          if ItemHelperTool.IsMysticalSkin(item.id) == true then
            local mandelBrickId = CollectionLogic.GetMandelBrickIdBySkinId(item.id)
            local mandelBrickItem = Server.CollectionServer:GetCollectionItemById(mandelBrickId)
            self._wtFromMandelBrickBtn:SetInfo(string.format(CollectionConfig.Loc.MandelDraw, tostring(mandelBrickItem ~= nil and mandelBrickItem.num or 0)), "PaperSprite'/Game/UI/UIAtlas/CommonHud/BakedSprite/CommonHud_MapMarker_Icon_0202.CommonHud_MapMarker_Icon_0202'")
            self._wtMysticalSkinBtnPanel:SelfHitTestInvisible()
            self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ProceedToUnlock)
            self._wtApplyBtn:SetIsEnabled(false)
            if IsHD() then
              table.insert(self._shortcutList, {
                actionName = "Collection_AccessMethods_Gamepad",
                func = self._FocusAccessMethods,
                caller = self,
                bUIOnly = false,
                bHideIcon = false
              })
            end
          else
            local itemConfigRow = ItemConfigTool.GetItemConfigById(item.id)
            local bHasConfig = false
            self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ProceedToUnlock)
            if itemConfigRow then
              if itemConfigRow.JumpID ~= nil and itemConfigRow.JumpID ~= 0 then
                if itemConfigRow.ButtonDes ~= nil and itemConfigRow.ButtonDes ~= "" then
                  self._wtAlertHintTxt:SetText(itemConfigRow.ButtonDes)
                  self._wtAlertHintBox:SelfHitTestInvisible()
                end
                local bCanJump = Module.Jump:CheckCanJumpByID(itemConfigRow.JumpID, {bNoShowLoadWindow = true})
                self._wtApplyBtn:SetIsEnabledStyle(bCanJump)
                self._bEnableApplyBtn = true
                bHasConfig = true
              elseif itemConfigRow.EndButtonDes ~= nil and itemConfigRow.EndButtonDes ~= "" then
                self._wtAlertHintTxt:SetText(itemConfigRow.EndButtonDes)
                self._wtAlertHintBox:SelfHitTestInvisible()
                self._wtApplyBtn:SetIsEnabled(false)
                bHasConfig = true
              end
            end
            if not bHasConfig then
              if CollectionLogic.IsItemInStore(item.id) == true then
                local priceStr = CollectionLogic.GePriceStrByItemId(item.id)
                self._wtApplyBtn:SetMainTitle(priceStr)
                self._bEnableApplyBtn = true
              else
                self._wtApplyBtn:SetIsEnabled(false)
              end
            end
            self._wtApplyBtn:SelfHitTestInvisible()
          end
          local weaponSkinMissionStatusCallback = CreateCallBack(self._OnWeaponSkinMissionStatusLoaded, self)
          self._wtWeaponSkinMissionProgressPanel:LoadWeaponSkinProgress(item.id, weaponSkinMissionStatusCallback)
        end
      end
    end
  elseif isvalid(item) and Server.CollectionServer:IsOwnedWeaponSkin(item.id) and ItemHelperTool.IsMysticalSkin(item.id) then
    self._mysticalWeaponSkinItems = CollectionLogic.GetMysticalSkinInstanceListById(item.id)
    item = self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1]
    self._wtItemDetailView:UpdateItem(item)
    self._wtItemDetailView:SetShowkillCnt(false)
    if CollectionLogic.CheckIfSkinAppliedOnWeapon(item.id, item.gid) and not CollectionLogic.CheckIsRandomPoolEnabled(CollectionLogic.GetBaseWeaponIdFromSkinId(item.id)) then
      self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.AppearanceApplied)
      self._wtApplyBtn:SetIsEnabled(false)
      self._bEnableApplyBtn = false
    else
      self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ApplyAppearance)
      self._wtApplyBtn:SetIsEnabled(true)
      self._bEnableApplyBtn = true
    end
    self._wtMysticalSkinDropDown:SetMainTabText(string.format(CollectionConfig.Loc.MysticalSkinType, tostring(#self._mysticalWeaponSkinItems)))
    self._wtMysticalSkinDropDown:RefreshTab()
  end
  self:_RefreshDownloadBtn()
  if self._bEnableApplyBtn then
    self:_AddInputActionForApplyBtn()
  else
    self:_RemoveInputActionForApplyBtn()
  end
  if self._bHideUI ~= nil then
    CollectionLogic.RegStackUIInputSummary(self._shortcutList, self._bHideUI)
  end
  self:OnRefreshModel(ESubStage.HallCollectionNew)
  self:UpdateBackground()
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1248-1302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnRefreshModel]
CollectionsWeaponSkinPagePanel.OnRefreshModel = function(self, curSubStageType)
  InGameController:Get():GameCameraCutForFSR(nil, "CollectionsWeaponSkinPagePanel:OnRefreshModel")
  if not curSubStageType or curSubStageType == ESubStage.HallCollectionNew then
    local item
    if self._selectedMysticalPos ~= -1 then
      item = self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1]
    else
      item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
      if isvalid(item) and item.randomSkinTag then
        local ownedSkins = Server.CollectionServer:GetOwnedWeaponSkins()
        if CollectionLogic.IsInMp() then
          local weaponProp = CollectionLogic.getWeaponPropFromInventory(item.baseWeaponId)
          if weaponProp and ownedSkins[weaponProp.weapon.skin_id] then
            item = ownedSkins[weaponProp.weapon.skin_id][weaponProp.weapon.skin_gid] or item
          end
        else
          item = ownedSkins[Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(item.baseWeaponId)] and ownedSkins[Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(item.baseWeaponId)][Server.InventoryServer:GetSOLWeaponSkinGUIDFromBaseWeaponID(item.baseWeaponId)] or item
        end
      end
    end
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallCollectionNew, "ResetDisplayItem")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallCollectionNew, "ResetWeapon")
    if isvalid(item) then
      local baseWeaponId = item.baseWeaponId or Server.CollectionServer:GetBaseWeaponIdBySkinId(item.id)
      if not CollectionLogic.CheckDownloadedByItemId(item.id) and not CollectionLogic.CheckDownloadedByItemId(baseWeaponId) then
        return
      end
      local weaponDesc, partIndexs
      if item.randomSkinTag then
        local weaponItem = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(item.baseWeaponId)
        if weaponItem then
          local presetConfig = UGunPresetTableManager.Get():GetGunByItemId(weaponItem.id)
          if presetConfig ~= nil then
            weaponDesc, partIndexs = UAssembleWeaponDataLibrary.GetWeaponDescAndPartIndexsFromPreset(presetConfig, partIndexs)
          end
          if isvalid(weaponDesc) then
            Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallCollectionNew, "SetDisplayWeaponAutoBoundAdapter", weaponDesc, true, false)
          end
        else
          logerror("[v_dzhanshen] weaponItem invalid baseWeaponId=" .. tostring(item.baseWeaponId))
        end
      else
        weaponDesc, partIndexs = WeaponHelperTool.GetWeaponDescriptionFromSkinID(item.id)
        if isvalid(weaponDesc) then
          if ItemHelperTool.IsMysticalSkin(item.id) then
            WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(weaponDesc, item:GetRawPropInfo())
          end
          Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallCollectionNew, "SetDisplayWeaponAutoBoundAdapter", weaponDesc, true, item.itemSubType == ItemConfig.EWeaponItemType.Melee)
        end
      end
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1304-1316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnTertiaryTabIndexChanged]
CollectionsWeaponSkinPagePanel.OnTertiaryTabIndexChanged = function(self, TabIndex, LastTabIndex)
  local tabInfo = Module.Collection.Field:GetTabInfo()
  if tabInfo[self._mainTabIndex] and tabInfo[self._mainTabIndex].subTabList[TabIndex] then
    local subTabId = tabInfo[self._mainTabIndex].subTabList[TabIndex].subTabId
    local gunType = self._subTabIdToGunType[subTabId] or 0
    local lastGunSkinFilterData = CollectionLogic.GetLastGunSkinFilterData()
    lastGunSkinFilterData.selectedGunTypeIDs = {}
    if 0 < gunType then
      lastGunSkinFilterData.selectedGunTypeIDs[gunType] = true
    end
    Module.Collection.Config.Events.evtOnGunSkinFilterUpdated:Invoke()
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1318-1361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnWeaponSkinMissionStatusLoaded]
CollectionsWeaponSkinPagePanel.OnWeaponSkinMissionStatusLoaded = function(self, skinId, bCanRetrieve, bIsChallengeSkin, bIsMasterChallengeSkin)
  local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  if item and item.id == skinId then
    self._challengeSkinId = nil
    if bIsChallengeSkin then
      self._challengeSkinId = skinId
    end
    self._bIsMasterChallengeSkin = bIsMasterChallengeSkin
    self._canRetrieveSkinId = nil
    if bCanRetrieve == true then
      self._canRetrieveSkinId = skinId
    end
    if Server.CollectionServer:IsOwnedWeaponSkin(item.id) == true then
      if CollectionLogic.CheckIfSkinAppliedOnWeapon(item.id, item.gid) and not CollectionLogic.CheckIsRandomPoolEnabled(CollectionLogic.GetBaseWeaponIdFromSkinId(item.id)) then
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.AppearanceApplied)
        self._wtApplyBtn:SetIsEnabled(false)
        self._bEnableApplyBtn = false
      else
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ApplyAppearance)
        self._bEnableApplyBtn = true
      end
      self._wtApplyBtn:SelfHitTestInvisible()
    else
      self._wtAlertHintTxt:SetText(bIsMasterChallengeand and CollectionConfig.Loc.CompleteMasterChallengeToRetrieve or CollectionConfig.Loc.CompleteChallengeToRetrieve)
      self._wtAlertHintBox:SelfHitTestInvisible()
      if bIsChallengeSkin then
        self._wtApplyBtn:SetMainTitle(bCanRetrieve and CollectionConfig.Loc.RetrieveWeaponSkin or CollectionConfig.Loc.ViewChallenge)
      else
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.RetrieveWeaponSkin)
      end
      self._wtApplyBtn:SetIsEnabled(bCanRetrieve or bIsChallengeSkin)
      self._wtApplyBtn:SetIsEnabledStyle(true)
      self._bEnableApplyBtn = true
      if not ItemHelperTool.IsMysticalSkin(item.id) then
        self._wtApplyBtn:SelfHitTestInvisible()
      end
    end
    if self._bEnableApplyBtn then
      self:_AddInputActionForApplyBtn()
    else
      self:_RemoveInputActionForApplyBtn()
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1363-1367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_FocusAccessMethods]
CollectionsWeaponSkinPagePanel.FocusAccessMethods = function(self)
  if self._wtNavGroupMysticalSkinBtnPanel then
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroupMysticalSkinBtnPanel)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1369-1374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_JumpToMandelBrickPage]
CollectionsWeaponSkinPagePanel.JumpToMandelBrickPage = function(self)
  local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  if item ~= nil then
    CollectionLogic.ShowMandelBrickPage(CollectionLogic.GetMandelBrickIdBySkinId(item.id), 0, EMandelOpenSource.Collection)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1376-1381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_JumpToAuctionPage]
CollectionsWeaponSkinPagePanel.JumpToAuctionPage = function(self)
  local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  if item ~= nil then
    CollectionLogic.ShowMarketPage()
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1383-1391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_JumpToMysticalWorkshopPage]
CollectionsWeaponSkinPagePanel.JumpToMysticalWorkshopPage = function(self)
  local tabInfo = Module.Collection.Field:GetTabInfo()
  for index, mainTabInfo in ipairs(tabInfo) do
    if mainTabInfo.mainTabId == 6 then
      Module.CommonBar:CheckTopTabGroup(index, true, 2)
      break
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1393-1418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_JumpToAppearanceChallengePage]
CollectionsWeaponSkinPagePanel.JumpToAppearanceChallengePage = function(self)
  local tabInfo = Module.Collection.Field:GetTabInfo()
  for mainTabIndex, mainTabInfo in ipairs(tabInfo) do
    if mainTabInfo.mainTabId == 8 then
      for subTabIndex, subTabInfo in ipairs(mainTabInfo.subTabList) do
        if not self._bIsMasterChallengeSkin and subTabInfo.subTabId == 1 or self._bIsMasterChallengeSkin and subTabInfo.subTabId == 2 then
          local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
          if subTabInfo.subTabId == 1 and item ~= nil then
            Module.Collection.Field:SetSelectedPropId(item.id)
          end
          Module.CommonBar:CheckTopTabGroup(mainTabIndex, true, 2)
          if subTabInfo.subTabId == 2 and item ~= nil then
            Module.Collection.Field:SetSelectedPropId(item.id)
          end
          Module.CommonBar:CheckTopTabGroup(subTabIndex, true, 3)
          break
        end
      end
      break
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1420-1426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_JumpToTradePage]
CollectionsWeaponSkinPagePanel.JumpToTradePage = function(self)
  if self._selectedMysticalPos ~= -1 then
    Module.Market:JumpToMysticalSkinSellPopWindow(self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1])
  else
    Module.Market:JumpToMysticalSkinSellPopWindow(self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex))
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1428-1468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_InitWeaponDropDown]
CollectionsWeaponSkinPagePanel.InitWeaponDropDown = function(self)
  if not IsHD() then
    return
  end
  local weaponSeriesList = CollectionLogic.GetWeaponSeriesList()
  self._weaponInfo = {}
  table.insert(self._weaponInfo, {
    id = 0,
    name = CollectionConfig.Loc.AnyFirearm
  })
  local lastGunSkinFilterData = CollectionLogic.GetLastGunSkinFilterData()
  local selectedGunTypes = lastGunSkinFilterData.selectedGunTypeIDs
  for seriesIndex, weaponSeriesData in ipairs(weaponSeriesList) do
    if table.nums(selectedGunTypes) == 0 or selectedGunTypes[weaponSeriesData.gunTypeId] then
      for weaponIndex, baseWeaponId in ipairs(weaponSeriesData.weapons) do
        table.insert(self._weaponInfo, {
          id = baseWeaponId,
          name = ItemConfigTool.GetItemName(baseWeaponId)
        })
      end
    end
  end
  local selectedIndex = 1
  local optionText = {}
  local weaponId = lastGunSkinFilterData.weaponChoice
  lastGunSkinFilterData.weaponChoice = 0
  if 0 < table.nums(selectedGunTypes) or IsHD() then
    for index, weaponInfo in ipairs(self._weaponInfo) do
      table.insert(optionText, weaponInfo.name)
      if weaponId == weaponInfo.id then
        selectedIndex = index
        lastGunSkinFilterData.weaponChoice = weaponInfo.id
      end
    end
    self._wtWeaponDropDown:BP_SwitchCheckButtonState(ECheckButtonState.Unchecked)
  else
    table.insert(optionText, CollectionConfig.Loc.AnyFirearm)
    self._wtWeaponDropDown:BP_SwitchCheckButtonState(ECheckButtonState.Disabled)
  end
  UIUtil.InitDropDownBox(self._wtWeaponDropDown, optionText, {}, selectedIndex - 1)
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1470-1480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnWeaponDropdownChanged]
CollectionsWeaponSkinPagePanel.OnWeaponDropdownChanged = function(self, position, lastPosition)
  local lastGunSkinFilterData = CollectionLogic.GetLastGunSkinFilterData()
  if lastGunSkinFilterData.weaponChoice ~= self._weaponInfo[position + 1].id then
    lastGunSkinFilterData.weaponChoice = setdefault(self._weaponInfo[position + 1].id, 0)
    Module.Collection.Config.Events.evtOnGunSkinFilterUpdated:Invoke()
  elseif IsHD() and WidgetUtil.IsGamepad() then
    self._wtWeaponDropDown:BP_SwitchCheckButtonState(ECheckButtonState.Unchecked)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1482-1496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_ToggleRandomSkin]
CollectionsWeaponSkinPagePanel.ToggleRandomSkin = function(self)
  local item
  if self._selectedMysticalPos ~= -1 then
    item = self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1]
  else
    item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  end
  if isvalid(item) and not item.randomSkinTag then
    if CollectionLogic.CheckIsSkinInRandomPool(item.id, item.gid) then
      self:_RemoveFromRandomSkinPool()
    else
      self:_AddToRandomSkinPool()
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1498-1518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_AddToRandomSkinPool]
CollectionsWeaponSkinPagePanel.AddToRandomSkinPool = function(self)
  if self._bUpdatingRandomPool then
    return
  end
  local item
  if self._selectedMysticalPos ~= -1 then
    item = self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1]
  else
    item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  end
  if isvalid(item) and not item.randomSkinTag then
    local fCallbackIns = CreateCallBack(function(self, res)
      if res.result == 0 then
        Module.CommonTips:ShowSimpleTip(CollectionConfig.Loc.AddedToRandomSkinPoolTip)
      end
      self._bUpdatingRandomPool = false
    end, self)
    self._bUpdatingRandomPool = true
    CollectionLogic.UpdateRandomSkin(item.id, item.gid, true, fCallbackIns)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1520-1540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_RemoveFromRandomSkinPool]
CollectionsWeaponSkinPagePanel.RemoveFromRandomSkinPool = function(self)
  if self._bUpdatingRandomPool then
    return
  end
  local item
  if self._selectedMysticalPos ~= -1 then
    item = self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1]
  else
    item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  end
  if isvalid(item) and not item.randomSkinTag then
    local fCallbackIns = CreateCallBack(function(self, res)
      if res.result == 0 then
        Module.CommonTips:ShowSimpleTip(CollectionConfig.Loc.RemovedFromRandomSkinPoolTip)
      end
      self._bUpdatingRandomPool = false
    end, self)
    self._bUpdatingRandomPool = true
    CollectionLogic.UpdateRandomSkin(item.id, item.gid, false, fCallbackIns)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1542-1559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_CheckIsFirstIndexOfWeaponGroup]
CollectionsWeaponSkinPagePanel.CheckIsFirstIndexOfWeaponGroup = function(self, index)
  if self._sortMode and self._sortMode < 2 and self._realWeaponSkinItems and self._realWeaponSkinItems[index] then
    if self._realWeaponSkinItems[index - 1] then
      if Server.CollectionServer:IsPropWithRedDot(self._realWeaponSkinItems[index].id) then
        return false
      else
        local preBaseWeaponId = CollectionLogic.GetBaseWeaponIdFromSkinId(self._realWeaponSkinItems[index].id)
        local baseWeaponId = CollectionLogic.GetBaseWeaponIdFromSkinId(self._realWeaponSkinItems[index - 1].id)
        return preBaseWeaponId ~= baseWeaponId or Server.CollectionServer:IsPropWithRedDot(self._realWeaponSkinItems[index - 1].id)
      end
    else
      return true
    end
  end
  return false
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1561-1605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_CreateWeaponSkinGroups]
CollectionsWeaponSkinPagePanel.CreateWeaponSkinGroups = function(self)
  self._weaponSkinGroups = {}
  local baseWeaponId, weaponSkinGroup, name, itemConfigRow
  local skinIndexInGroup = 0
  local bIsFirstIndexOfGroup
  for index, skinItem in ipairs(self._realWeaponSkinItems) do
    skinIndexInGroup = skinIndexInGroup + 1
    bIsFirstIndexOfGroup = self:_CheckIsFirstIndexOfWeaponGroup(index)
    if bIsFirstIndexOfGroup then
      skinIndexInGroup = 1
    end
    if skinIndexInGroup % 3 == 1 then
      weaponSkinGroup = {
        baseWeaponId = 0,
        title = nil,
        randomSkinItem = nil,
        skinItems = {}
      }
      if bIsFirstIndexOfGroup and self._sortMode and self._sortMode < 2 then
        if Server.CollectionServer:IsPropWithRedDot(skinItem.id) then
          weaponSkinGroup.title = CollectionConfig.Loc.CurrentReceived
        else
          baseWeaponId = CollectionLogic.GetBaseWeaponIdFromSkinId(skinItem.id)
          name = CollectionConfig.Loc.UnknownWeapon
          itemConfigRow = ItemConfigTool.GetItemConfigById(baseWeaponId)
          if itemConfigRow and not string.isempty(itemConfigRow.Name) then
            name = itemConfigRow.Name
          end
          weaponSkinGroup.baseWeaponId = baseWeaponId
          weaponSkinGroup.title = name
          if self._bCanShowRandomSkinItem and Server.CollectionServer:IsOwnedWeaponSkin(skinItem.id) then
            weaponSkinGroup.randomSkinItem = {
              randomSkinTag = true,
              baseWeaponId = baseWeaponId,
              name = name
            }
            skinIndexInGroup = skinIndexInGroup + 1
          end
        end
      end
      table.insert(self._weaponSkinGroups, weaponSkinGroup)
    end
    table.insert(self._weaponSkinGroups[#self._weaponSkinGroups].skinItems, skinItem)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1607-1681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnRandomSkinPoolUpdate]
CollectionsWeaponSkinPagePanel.OnRandomSkinPoolUpdate = function(self)
  self:_RefreshVisibleItemViews()
  local item
  if self._selectedMysticalPos ~= -1 then
    item = self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1]
  else
    item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  end
  if isvalid(item) then
    self._wtApplyBtn:SetIsEnabled(true)
    if item.randomSkinTag then
      self._wtApplyBtn:SetIsEnabledStyle(not CollectionLogic.CheckIsRandomPoolEnabled(item.baseWeaponId) and CollectionLogic.CheckAreAnySkinsInRandomPool(item.baseWeaponId))
      if CollectionLogic.CheckIsRandomPoolEnabled(item.baseWeaponId) then
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.AppearanceApplied)
      else
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ApplyAppearance)
      end
    elseif Server.CollectionServer:IsOwnedWeaponSkin(item.id) then
      local baseWeaponId = CollectionLogic.GetBaseWeaponIdFromSkinId(item.id)
      self._wtApplyBtn:SetIsEnabledStyle(true)
      if CollectionLogic.CheckIfSkinAppliedOnWeapon(item.id, item.gid) and not CollectionLogic.CheckIsRandomPoolEnabled(baseWeaponId) then
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.AppearanceApplied)
        self._wtApplyBtn:SetIsEnabled(false)
        self._bEnableApplyBtn = false
      else
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ApplyAppearance)
        self._bEnableApplyBtn = true
      end
      if self._bEnableApplyBtn then
        self:_AddInputActionForApplyBtn()
      else
        self:_RemoveInputActionForApplyBtn()
      end
      if self._selectedCell and self._selectedCell.item and self._selectedCell.item.id == item.id then
        self:_InitSkinCommonItemView(self._selectedCell, item, true)
      end
      if self._selectedMysticalCell then
        local fItemOnClicked = CreateCallBack(self._OnMysticalWeaponSkinItemClick, self)
        self._selectedMysticalCell:InitCollectionWeaponSkinData(self._selectedMysticalPos, item, baseWeaponId, CollectionLogic.CheckIfSkinAppliedOnWeapon(item.id, item.gid) and not CollectionLogic.CheckIsRandomPoolEnabled(baseWeaponId), CollectionLogic.CheckIsSkinInRandomPool(item.id, item.gid), fItemOnClicked)
      end
      if IsHD() then
        self._shortcutList = {}
        if self._bHideUI then
          table.insert(self._shortcutList, {
            actionName = "CollectionShowUI",
            func = self._ShowUI,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        else
          table.insert(self._shortcutList, {
            actionName = "CollectionHideUI",
            func = self._HideUI,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        end
        if CollectionLogic.CheckIsSkinInRandomPool(item.id, item.gid) then
          table.insert(self._shortcutList, {
            actionName = "GunSkin_RemoveFromRandomPool",
            func = self._RemoveFromRandomSkinPool,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        else
          table.insert(self._shortcutList, {
            actionName = "GunSkin_AddToRandomPool",
            func = self._AddToRandomSkinPool,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        end
        if ItemHelperTool.IsMysticalSkin(item.id) == true then
          table.insert(self._shortcutList, {
            actionName = "GunSkin_Trade",
            func = self._JumpToTradePage,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        end
        CollectionLogic.RegStackUIInputSummary(self._shortcutList, self._bHideUI)
      else
        self._wtToggleRandomBtn:AsyncSetImageIconPathAllState(CollectionLogic.CheckIsSkinInRandomPool(item.id, item.gid) and "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Random_02.CommonHall_Random_02'" or "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Random_01.CommonHall_Random_01'")
        self._wtToggleRandomBtn:SelfHitTestInvisible()
      end
    end
    self._wtApplyBtn:SelfHitTestInvisible()
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1683-1700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnRandomSkinPoolToggled]
CollectionsWeaponSkinPagePanel.OnRandomSkinPoolToggled = function(self)
  self:_RefreshVisibleItemViews()
  local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  if isvalid(item) then
    if item.randomSkinTag then
      self._wtApplyBtn:SetIsEnabled(true)
      self._wtApplyBtn:SetIsEnabledStyle(not CollectionLogic.CheckIsRandomPoolEnabled(item.baseWeaponId) and CollectionLogic.CheckAreAnySkinsInRandomPool(item.baseWeaponId))
      if CollectionLogic.CheckIsRandomPoolEnabled(item.baseWeaponId) then
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.AppearanceApplied)
      else
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ApplyAppearance)
      end
      self._wtApplyBtn:SelfHitTestInvisible()
    else
      self:_RefreshItemUI(true)
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1702-1723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_DownLoadResources]
CollectionsWeaponSkinPagePanel.DownLoadResources = function(self)
  if not hasdestroy(self._wtCommonDownload) then
    local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
    if isvalid(item) and item.randomSkinTag then
      local ownedSkins = Server.CollectionServer:GetOwnedWeaponSkins()
      if CollectionLogic.IsInMp() then
        local weaponProp = CollectionLogic.getWeaponPropFromInventory(item.baseWeaponId)
        if weaponProp and ownedSkins[weaponProp.weapon.skin_id] then
          item = ownedSkins[weaponProp.weapon.skin_id][weaponProp.weapon.skin_gid] or item
        end
      else
        item = ownedSkins[Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(item.baseWeaponId)] and ownedSkins[Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(item.baseWeaponId)][Server.InventoryServer:GetSOLWeaponSkinGUIDFromBaseWeaponID(item.baseWeaponId)] or item
      end
    end
    local moduleKey = CollectionLogic.GetDownloadModuleKeyByItemId(item and item.id or nil)
    self._wtCommonDownload:InitModuleKey(moduleKey)
    self._wtCommonDownload:SelfHitTestInvisible()
    logerror("[v_dzhanshen] CollectionsWeaponSkinPagePanel:_DownLoadResources moduleKey=" .. moduleKey)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1725-1755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnDownloadStateChange]
CollectionsWeaponSkinPagePanel.OnDownloadStateChange = function(self, moduleName, bDownloaded)
  local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  local moduleKey
  local bDownloaded2 = false
  if isvalid(item) then
    if item.randomSkinTag then
      local ownedSkins = Server.CollectionServer:GetOwnedWeaponSkins()
      if CollectionLogic.IsInMp() then
        local weaponProp = CollectionLogic.getWeaponPropFromInventory(item.baseWeaponId)
        if weaponProp and ownedSkins[weaponProp.weapon.skin_id] then
          item = ownedSkins[weaponProp.weapon.skin_id][weaponProp.weapon.skin_gid] or item
        end
      else
        item = ownedSkins[Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(item.baseWeaponId)] and ownedSkins[Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(item.baseWeaponId)][Server.InventoryServer:GetSOLWeaponSkinGUIDFromBaseWeaponID(item.baseWeaponId)] or item
      end
    end
    moduleKey = CollectionLogic.GetDownloadModuleKeyByItemId(item.id or item.baseWeaponId)
    bDownloaded2 = CollectionLogic.CheckDownloadedByItemId(item.id or item.baseWeaponId)
  end
  logerror("[v_dzhanshen] CollectionsWeaponSkinPagePanel:_OnDownloadStateChange moduleKey=" .. moduleKey .. " moduleName=" .. moduleName .. " bDownloaded=" .. tostring(bDownloaded) .. " bDownloaded2=" .. tostring(bDownloaded2))
  if not hasdestroy(self._wtCommonDownload) and moduleName == moduleKey or self._bdownloaded ~= bDownloaded2 then
    if not bDownloaded2 then
      self._wtCommonDownload:SelfHitTestInvisible()
    else
      self._wtCommonDownload:Collapsed()
    end
  end
  self._bdownloaded = bDownloaded2
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1757-1788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnDownloadResult]
CollectionsWeaponSkinPagePanel.OnDownloadResult = function(self, moduleName, bDownloaded, errorCode)
  local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  local moduleKey
  local bDownloaded2 = false
  if isvalid(item) then
    if item.randomSkinTag then
      local ownedSkins = Server.CollectionServer:GetOwnedWeaponSkins()
      if CollectionLogic.IsInMp() then
        local weaponProp = CollectionLogic.getWeaponPropFromInventory(item.baseWeaponId)
        if weaponProp and ownedSkins[weaponProp.weapon.skin_id] then
          item = ownedSkins[weaponProp.weapon.skin_id][weaponProp.weapon.skin_gid]
        end
      elseif ownedSkins[Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(item.baseWeaponId)] then
        item = ownedSkins[Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(item.baseWeaponId)][Server.InventoryServer:GetSOLWeaponSkinGUIDFromBaseWeaponID(item.baseWeaponId)]
      end
    end
    moduleKey = CollectionLogic.GetDownloadModuleKeyByItemId(item.id or item.baseWeaponId)
    bDownloaded2 = CollectionLogic.CheckDownloadedByItemId(item.id or item.baseWeaponId)
  end
  logerror("[v_dzhanshen] CollectionsWeaponSkinPagePanel:_OnDownloadResult moduleKey=" .. moduleKey .. " moduleName=" .. moduleName .. " bDownloaded=" .. tostring(bDownloaded) .. " bDownloaded2=" .. tostring(bDownloaded2))
  if moduleName == moduleKey or self._bdownloaded ~= bDownloaded2 then
    self:_RefreshVisibleItemViews()
    if self._wtMysticalSkinDropDown:IsVisible() == true then
      self._wtMysticalSkinDropDown:RefreshTab()
    end
    self:OnRefreshModel(ESubStage.HallCollectionNew)
    self:_RefreshDownloadBtn()
  end
  self._bdownloaded = bDownloaded2
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1790-1793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnPackStateChanged]
CollectionsWeaponSkinPagePanel.OnPackStateChanged = function(self, moduleName, packState)
  local isSuccess = packState == Module.ExpansionPackCoordinator.Config.PackState.Installed
  self:_OnDownloadResult(moduleName, isSuccess, 0)
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1795-1826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_RefreshDownloadBtn]
CollectionsWeaponSkinPagePanel.RefreshDownloadBtn = function(self)
  if not hasdestroy(self._wtCommonDownload) then
    local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
    if isvalid(item) then
      if item.randomSkinTag then
        local ownedSkins = Server.CollectionServer:GetOwnedWeaponSkins()
        if CollectionLogic.IsInMp() then
          local weaponProp = CollectionLogic.getWeaponPropFromInventory(item.baseWeaponId)
          if weaponProp and ownedSkins[weaponProp.weapon.skin_id] then
            item = ownedSkins[weaponProp.weapon.skin_id][weaponProp.weapon.skin_gid]
          end
        elseif ownedSkins[Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(item.baseWeaponId)] then
          item = ownedSkins[Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(item.baseWeaponId)][Server.InventoryServer:GetSOLWeaponSkinGUIDFromBaseWeaponID(item.baseWeaponId)]
        end
      end
      local moduleKey = CollectionLogic.GetDownloadModuleKeyByItemId(item.id or item.baseWeaponId)
      self._bdownloaded = CollectionLogic.CheckDownloadedByItemId(item.id or item.baseWeaponId)
      logerror("[v_dzhanshen] CollectionsWeaponSkinPagePanel:_RefreshDownloadBtn moduleKey=" .. moduleKey .. " bDownloaded=" .. tostring(self._bdownloaded))
      if not self._bdownloaded then
        self._wtCommonDownload:InitModuleKey(moduleKey)
        self._wtCommonDownload:SetUIPositionType(1, false)
        self._wtCommonDownload:SelfHitTestInvisible()
      else
        self._wtCommonDownload:Collapsed()
      end
    else
      self._wtCommonDownload:Collapsed()
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1848-1854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_ToggleUI]
CollectionsWeaponSkinPagePanel.ToggleUI = function(self)
  if self._bHideUI == true then
    self:_ShowUI()
  elseif self._wtMysticalSkinDropDown:IsChecked() == false then
    self:_HideUI()
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1856-1866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_HideUI]
CollectionsWeaponSkinPagePanel.HideUI = function(self)
  self._bHideUI = true
  self:HideUI(true)
  if IsHD() then
    self._shortcutList = {}
    table.insert(self._shortcutList, {
      actionName = "CollectionShowUI",
      func = self._ShowUI,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    CollectionLogic.RegStackUIInputSummary(self._shortcutList, true)
  else
    Module.CommonBar:SetTopBarVisible(false)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1868-1899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_ShowUI]
CollectionsWeaponSkinPagePanel.ShowUI = function(self)
  self._bHideUI = false
  self:HideUI(false)
  if IsHD() then
    self._shortcutList = {}
    table.insert(self._shortcutList, {
      actionName = "CollectionHideUI",
      func = self._HideUI,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
    if isvalid(item) then
      if Server.CollectionServer:IsOwnedWeaponSkin(item.id) == true then
        if CollectionLogic.CheckIsSkinInRandomPool(item.id, item.gid) then
          table.insert(self._shortcutList, {
            actionName = "GunSkin_RemoveFromRandomPool",
            func = self._RemoveFromRandomSkinPool,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        else
          table.insert(self._shortcutList, {
            actionName = "GunSkin_AddToRandomPool",
            func = self._AddToRandomSkinPool,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        end
        if ItemHelperTool.IsMysticalSkin(item.id) == true then
          table.insert(self._shortcutList, {
            actionName = "GunSkin_Trade",
            func = self._JumpToTradePage,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        end
      elseif ItemHelperTool.IsMysticalSkin(item.id) then
        if self._bIsFocusOnAccessMethods then
          table.insert(self._shortcutList, 1, {
            actionName = "Back_Gamepad",
            func = self._SetDefaultGamepadFocus,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
          CollectionLogic.RegStackUIInputSummary(self._shortcutList, true)
          return
        else
          table.insert(self._shortcutList, {
            actionName = "Collection_AccessMethods_Gamepad",
            func = self._FocusAccessMethods,
            caller = self,
            bUIOnly = false,
            bHideIcon = false
          })
        end
      end
    end
    CollectionLogic.RegStackUIInputSummary(self._shortcutList, false)
  else
    Module.CommonBar:SetTopBarVisible(true)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1901-1959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_ShowSkinDetailPage]
CollectionsWeaponSkinPagePanel.ShowSkinDetailPage = function(self)
  local item
  if self._selectedMysticalPos ~= -1 then
    item = self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1]
  else
    item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  end
  if isvalid(item) then
    if item.randomSkinTag then
      CollectionLogic.OpenRandomSkinUI(item.baseWeaponId)
    else
      Module.Collection:ShowWeaponSkinDetailPage(item)
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1961-1964.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnGunSkinFilterUpdated]
CollectionsWeaponSkinPagePanel.OnGunSkinFilterUpdated = function(self)
  self:_InitWeaponDropDown()
  self:_OnRefreshWeaponSkinItems(true)
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 1966-1999.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnActionBtnClicked]
CollectionsWeaponSkinPagePanel.OnActionBtnClicked = function(self)
  local item
  if self._selectedMysticalPos ~= -1 then
    item = self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1]
  else
    item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  end
  if isvalid(item) then
    if item.randomSkinTag then
      if CollectionLogic.CheckAreAnySkinsInRandomPool(item.baseWeaponId) then
        CollectionLogic.EnableRandomSkin(item.baseWeaponId, not CollectionLogic.CheckIsRandomPoolEnabled(item.baseWeaponId))
      else
        Module.CommonTips:ShowSimpleTip(StringUtil.Key2StrFormat(Module.Collection.Config.Loc.RandomSkinPoolEmptyTip, {
          FirearmName = item.name
        }))
      end
    elseif Server.CollectionServer:IsOwnedWeaponSkin(item.id, item.gid) == true then
      self._applyingWeaponSkinItem = item
      CollectionLogic.ApplyWeaponSkin(CollectionLogic.GetBaseWeaponIdFromSkinId(item.id), item.id, item.gid)
    elseif self._challengeSkinId == item.id then
      if self._canRetrieveSkinId then
        Server.CollectionServer:RetrieveWeaponSkin(item.id)
      else
        self:_JumpToAppearanceChallengePage()
      end
    elseif self._canRetrieveSkinId == item.id then
      Server.CollectionServer:RetrieveWeaponSkin(item.id)
    else
      self:_PurchaseWeaponSkin()
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2001-2006.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnSkinApplied]
CollectionsWeaponSkinPagePanel.OnSkinApplied = function(self, res)
  if not self._bApplied and self._applyingWeaponSkinItem then
    self:_OnSkinAppliedForceRefresh()
  end
  self._applyingWeaponSkinItem = nil
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2008-2064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnSkinAppliedForceRefresh]
CollectionsWeaponSkinPagePanel.OnSkinAppliedForceRefresh = function(self, skinId)
  local item
  item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  if self._selectedMysticalPos ~= -1 then
    table.sort(self._mysticalWeaponSkinItems, CollectionLogic.MysticalSkinInstanceListSort)
    item = self._mysticalWeaponSkinItems[1]
    self:_SetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex, item)
    self._selectedMysticalPos = 0
    if self._wtMysticalSkinDropDown:IsVisible() == true then
      self._wtMysticalSkinDropDown:RefreshTab()
    end
    local skinList = Module.Collection.Field:GetSkinList()
    local tagetSkinlistIndex
    for index, skinItem in ipairs(skinList) do
      if skinItem.id == item.id then
        tagetSkinlistIndex = index
        break
      end
    end
    if tagetSkinlistIndex then
      skinList[tagetSkinlistIndex] = item
    end
  end
  if isvalid(item) then
    if item.randomSkinTag then
      self._wtApplyBtn:SetIsEnabled(true)
      self._wtApplyBtn:SetIsEnabledStyle(not CollectionLogic.CheckIsRandomPoolEnabled(item.baseWeaponId) and CollectionLogic.CheckAreAnySkinsInRandomPool(item.baseWeaponId))
      if CollectionLogic.CheckIsRandomPoolEnabled(item.baseWeaponId) then
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.AppearanceApplied)
      else
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ApplyAppearance)
      end
      self:_RefreshVisibleItemViews()
    elseif not self._bApplied and self._applyingWeaponSkinItem then
      if CollectionLogic.CheckIfSkinAppliedOnWeapon(item.id, item.gid, res) then
        Module.CommonTips:ShowSimpleTip(CollectionConfig.Loc.AppearanceApplied)
        self._bApplied = true
        if not skinId or skinId and skinId == item.id then
          self:_RefreshItemUI(true)
        end
        local baseWeaponId = CollectionLogic.GetBaseWeaponIdFromSkinId(item.id)
        if CollectionLogic.CheckIsRandomPoolEnabled(baseWeaponId) then
          local fCallbackIns = CreateCallBack(function(self, res)
            if res.result == 0 then
              self:_RefreshVisibleItemViews()
            end
          end, self)
          CollectionLogic.EnableRandomSkin(baseWeaponId, false, fCallbackIns)
        else
          self:_RefreshVisibleItemViews()
        end
      else
        Module.CommonTips:ShowSimpleTip(CollectionConfig.Loc.FailedToUse)
      end
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2066-2104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_PurchaseWeaponSkin]
CollectionsWeaponSkinPagePanel.PurchaseWeaponSkin = function(self)
  local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  if item ~= nil then
    local itemConfigRow = ItemConfigTool.GetItemConfigById(item.id)
    local bHasConfig = false
    if itemConfigRow ~= nil then
      local bHasTipInConfig = itemConfigRow.UnlockTip ~= nil and itemConfigRow.UnlockTip ~= ""
      if itemConfigRow.JumpID ~= nil and itemConfigRow.JumpID ~= 0 then
        local bCanJump = Module.Jump:CheckCanJumpByID(itemConfigRow.JumpID)
        if bCanJump then
          self._bIsJumpedByModule = true
          Module.Jump:JumpByID(itemConfigRow.JumpID, nil, nil, nil, Module.Jump.Config.EJumpSourceType.Collection)
        elseif bHasTipInConfig then
          Module.CommonTips:ShowSimpleTip(itemConfigRow.UnlockTip)
        else
          Module.CommonTips:ShowSimpleTip(CollectionConfig.Loc.UnlockTip)
        end
        bHasConfig = true
      end
    end
    if not bHasConfig then
      if CollectionLogic.IsItemInStore(item.id) == true then
        Module.CommonTips:ShowConfirmWindow(string.format(CollectionConfig.Loc.ConfirmPurchase, item.name), function()
          CollectionLogic.PurchaseItem(item.id)
        end, function()
        end, CollectionConfig.Loc.Cancel, CollectionConfig.Loc.Confirm)
      else
        Module.CommonTips:ShowSimpleTip(CollectionConfig.Loc.UnlockTip)
      end
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2106-2114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnShowTipCheckBoxStateChanged]
CollectionsWeaponSkinPagePanel.OnShowTipCheckBoxStateChanged = function(self, bChecked)
  if not IsHD() then
    if bChecked then
      self:_OnShowInstruction()
    else
      self:_OnHideInstruction()
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2116-2126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnShowInstruction]
CollectionsWeaponSkinPagePanel.OnShowInstruction = function(self)
  local datas = {}
  local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  if isvalid(item) and item.randomSkinTag then
    table.insert(datas, {
      textContent = CollectionConfig.Loc.RandomSkinApplyHint,
      styleRowId = "C000"
    })
    self._tipHandle = Module.CommonTips:ShowCommonMessagesWithAnchor(datas, self._wtTipAnchor)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2128-2136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnHideInstruction]
CollectionsWeaponSkinPagePanel.OnHideInstruction = function(self, reason)
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtTipAnchor)
    self._tipHandle = nil
    if reason ~= ETipsTriggerReason.Click then
      self._wtTipCheckBtn:SetSelectState(false, false)
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2138-2140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_OnFilterBtnClick]
CollectionsWeaponSkinPagePanel.OnFilterBtnClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionGunSkinFilterPanel, nil, self)
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2142-2158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_GetSkinItem]
CollectionsWeaponSkinPagePanel.GetSkinItem = function(self, groupIndex, skinIndex)
  groupIndex = groupIndex or self._selectedGroupIndex
  skinIndex = skinIndex or self._selectedSkinIndex
  local group = self._weaponSkinGroups[groupIndex]
  if group then
    if group.randomSkinItem then
      if 1 < skinIndex then
        return group.skinItems[skinIndex - 1]
      elseif skinIndex == 1 then
        return group.randomSkinItem
      end
    else
      return group.skinItems[skinIndex]
    end
  end
  return nil
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2160-2175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_SetSkinItem]
CollectionsWeaponSkinPagePanel.SetSkinItem = function(self, groupIndex, skinIndex, item)
  groupIndex = groupIndex or self._selectedGroupIndex
  skinIndex = skinIndex or self._selectedSkinIndex
  local group = self._weaponSkinGroups[groupIndex]
  if group then
    if group.randomSkinItem then
      if 1 < skinIndex then
        group.skinItems[skinIndex - 1] = item
      elseif skinIndex == 1 then
        group.randomSkinItem = item
      end
    else
      group.skinItems[skinIndex] = item
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2177-2184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_GetSkinItemView]
CollectionsWeaponSkinPagePanel.GetSkinItemView = function(self, groupIndex, skinIndex)
  groupIndex = groupIndex or self._selectedGroupIndex
  skinIndex = skinIndex or self._selectedSkinIndex
  local groupWidget = self._wtWeaponSkinScrollView:GetItemByIndex(groupIndex)
  if not hasdestroy(groupWidget) then
    return groupWidget:GetItemWidgetByIndex(skinIndex)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2186-2209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:_RefreshVisibleItemViews]
CollectionsWeaponSkinPagePanel.RefreshVisibleItemViews = function(self)
  local firstIndex = self._wtWeaponSkinScrollView:GetFirstVisibleItemIndex()
  local lastIndex = self._wtWeaponSkinScrollView:GetLastVisibleItemIndex()
  for groupIndex = firstIndex, lastIndex do
    local group = self._weaponSkinGroups[groupIndex]
    if group then
      local indexOffeset = 0
      local skinItemView
      if group.randomSkinItem then
        skinItemView = self:_GetSkinItemView(groupIndex, 1)
        if not hasdestroy(skinItemView) then
          self:_InitSkinCommonItemView(skinItemView, group.randomSkinItem, true)
        end
        indexOffeset = 1
      end
      for skinIndex, skinItem in ipairs(group.skinItems) do
        skinItemView = self:_GetSkinItemView(groupIndex, skinIndex + indexOffeset)
        if not hasdestroy(skinItemView) then
          self:_InitSkinCommonItemView(skinItemView, skinItem, true)
        end
      end
    end
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2211-2213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:ClosePopup]
CollectionsWeaponSkinPagePanel.ClosePopup = function(self)
  self:_OnHideInstruction()
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2215-2217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:BindSetBackgourndCallback]
CollectionsWeaponSkinPagePanel.BindSetBackgourndCallback = function(self, callback, caller)
  self._setBackgourndCallback = SafeCallBack(callback, caller)
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2220-2224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:UpdateBackground]
CollectionsWeaponSkinPagePanel.UpdateBackground = function(self)
  if self._setBackgourndCallback then
    self._setBackgourndCallback(nil, false)
  end
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2226-2372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnHandleMouseButtonUpEvent]
CollectionsWeaponSkinPagePanel.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  if self._bHandling then
    return
  end
  local curInputType = WidgetUtil.GetCurrentInputType()
  self._bHandling = true
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  if self._wtMysticalSkinDropDown:IsChecked() == true then
    if not IsHD() or not WidgetUtil.IsGamepad() then
      local bShouldIgnoreClick = UIUtil.CheckAbsolutePointInsideWidget(self._wtWeaponSkinScrollView, absolutePoint)
      bShouldIgnoreClick = bShouldIgnoreClick or UIUtil.CheckAbsolutePointInsideWidget(self._wtWeaponSkinScrollView, absolutePoint)
      self._bIgnoredDropDownState = UIUtil.CheckAbsolutePointInsideWidget(self._wtMysticalSkinDropDown, absolutePoint)
      bShouldIgnoreClick = bShouldIgnoreClick or self._bIgnoredDropDownState
      bShouldIgnoreClick = bShouldIgnoreClick or UIUtil.CheckAbsolutePointInsideWidget(self._wtMysticalSkinDropDown._wtScrollGridBox, absolutePoint)
      bShouldIgnoreClick = bShouldIgnoreClick or UIUtil.CheckAbsolutePointInsideWidget(self._wtApplyBtn, absolutePoint)
      bShouldIgnoreClick = bShouldIgnoreClick or UIUtil.CheckAbsolutePointInsideWidget(self._wtItemDetailView, absolutePoint)
      bShouldIgnoreClick = bShouldIgnoreClick or UIUtil.CheckAbsolutePointInsideWidget(self._wtDetailBtn, absolutePoint)
      bShouldIgnoreClick = bShouldIgnoreClick or UIUtil.CheckAbsolutePointInsideWidget(self._wtDetailBtn_PC, absolutePoint)
      bShouldIgnoreClick = bShouldIgnoreClick or UIUtil.CheckAbsolutePointInsideWidget(self._wtTradeBtn, absolutePoint)
      bShouldIgnoreClick = bShouldIgnoreClick or UIUtil.CheckAbsolutePointInsideWidget(self._wtDownloadBtn, absolutePoint)
      bShouldIgnoreClick = bShouldIgnoreClick or UIUtil.CheckAbsolutePointInsideWidget(self._wtToggleRandomBtn, absolutePoint)
      if not bShouldIgnoreClick then
        local bottomBarShowDetailBtn = Module.CommonBar:GetBottomBarItemByActionName("GunSkin_ShowDetail")
        if bottomBarShowDetailBtn then
          bShouldIgnoreClick = UIUtil.CheckAbsolutePointInsideWidget(bottomBarRandomSkinAddBtn, absolutePoint)
        end
      end
      if not bShouldIgnoreClick then
        local bottomBarRandomSkinAddBtn = Module.CommonBar:GetBottomBarItemByActionName("GunSkin_AddToRandomPool")
        if bottomBarRandomSkinAddBtn then
          bShouldIgnoreClick = UIUtil.CheckAbsolutePointInsideWidget(bottomBarRandomSkinAddBtn, absolutePoint)
        end
      end
      if not bShouldIgnoreClick then
        local bottomBarRandomSkinRemoveBtn = Module.CommonBar:GetBottomBarItemByActionName("GunSkin_RemoveFromRandomPool")
        if bottomBarRandomSkinRemoveBtn then
          bShouldIgnoreClick = UIUtil.CheckAbsolutePointInsideWidget(bottomBarRandomSkinRemoveBtn, absolutePoint)
        end
      end
      if not bShouldIgnoreClick then
        local bottomBarTradeBtn = Module.CommonBar:GetBottomBarItemByActionName("GunSkin_Trade")
        if bottomBarTradeBtn then
          bShouldIgnoreClick = UIUtil.CheckAbsolutePointInsideWidget(bottomBarTradeBtn, absolutePoint)
        end
      end
      if not bShouldIgnoreClick then
        local currentStackUI = Facade.UIManager:GetCurrentStackUI()
        if currentStackUI and currentStackUI.UINavID == UIName2ID.CollectionMainPanel then
          local item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
          if isvalid(item) and not item.randomSkinTag and self._selectedCell and isvalid(self._selectedCell.item) then
            local weaponDesc = self._selectedCell.item:GetRawDescObj()
            local weaponSkinInfoParam = weaponDesc:GetPbWeaponSkinInfoParam()
            if self._selectedCell.item and self._selectedCell.item.id == item.id or weaponSkinInfoParam.SkinId == item.id then
              self:_InitSkinCommonItemView(self._selectedCell, item)
            end
          end
          self._bIgnoredDropDownState = bInsideDropDown
          self:_RefreshItemUI(true)
        end
      end
    end
  elseif self._wtMysticalSkinDropDown:IsVisible() == true then
    local bInsideDropDown = UIUtil.CheckAbsolutePointInsideWidget(self._wtMysticalSkinDropDown, absolutePoint)
    if bInsideDropDown == true then
      local item = self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1]
      if isvalid(item) then
        self._wtApplyBtn:SetIsEnabled(true)
        self._wtApplyBtn:SetIsEnabledStyle(true)
        self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.NotUnlocked)
        self._wtApplyBtn:SelfHitTestInvisible()
        self:_AddInputActionForApplyBtn()
        if Server.CollectionServer:IsOwnedWeaponSkin(item.id, item.gid) == true then
          if CollectionLogic.CheckIfSkinAppliedOnWeapon(item.id, item.gid) and not CollectionLogic.CheckIsRandomPoolEnabled(CollectionLogic.GetBaseWeaponIdFromSkinId(item.id)) then
            self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.AppearanceApplied)
            self._wtApplyBtn:SetIsEnabled(false)
            self:_RemoveInputActionForApplyBtn()
          else
            self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ApplyAppearance)
          end
        else
          self._wtApplyBtn:SetMainTitle(CollectionConfig.Loc.ProceedToUnlock)
          if itemConfigRow then
            if itemConfigRow.JumpID ~= nil and itemConfigRow.JumpID ~= 0 then
              if itemConfigRow.ButtonDes ~= nil and itemConfigRow.ButtonDes ~= "" then
                self._wtAlertHintTxt:SetText(itemConfigRow.ButtonDes)
                self._wtAlertHintBox:SelfHitTestInvisible()
              end
              local bCanJump = Module.Jump:CheckCanJumpByID(itemConfigRow.JumpID)
              self._wtApplyBtn:SetIsEnabledStyle(bCanJump)
            elseif itemConfigRow.EndButtonDes ~= nil and itemConfigRow.EndButtonDes ~= "" then
              self._wtAlertHintTxt:SetText(itemConfigRow.EndButtonDes)
              self._wtAlertHintBox:SelfHitTestInvisible()
              self._wtApplyBtn:SetIsEnabled(false)
              self:_RemoveInputActionForApplyBtn()
            elseif CollectionLogic.IsItemInStore(item.id) == true then
              local priceStr = CollectionLogic.GePriceStrByItemId(item.id)
              self._wtApplyBtn:SetMainTitle(priceStr)
            else
              self._wtApplyBtn:SetIsEnabled(false)
              self:_RemoveInputActionForApplyBtn()
            end
          elseif CollectionLogic.IsItemInStore(item.id) == true then
            local priceStr = CollectionLogic.GePriceStrByItemId(item.id)
            self._wtApplyBtn:SetMainTitle(priceStr)
          else
            self._wtApplyBtn:SetIsEnabled(false)
            self:_RemoveInputActionForApplyBtn()
          end
        end
        if self._selectedCell then
          self:_InitSkinCommonItemView(self._selectedCell, item, true)
        end
      end
    end
  end
  self._bHandling = false
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2374-2377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:PreScreenshotShare]
CollectionsWeaponSkinPagePanel.PreScreenshotShare = function(self)
  Module.CommonBar:SetTopBarVisible(false)
  self._wtMainPanel:Hidden()
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2379-2381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:AfterScreenshotShare]
CollectionsWeaponSkinPagePanel.AfterScreenshotShare = function(self)
  Module.CommonBar:SetTopBarVisible(true)
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2383-2385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnShareFlowFinish]
CollectionsWeaponSkinPagePanel.OnShareFlowFinish = function(self)
  self._wtMainPanel:SelfHitTestInvisible()
end

-- Original source @CollectionsWeaponSkinPagePanel.lua, lines 2387-2404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionsWeaponSkinPagePanel][string:OnShareClick]
CollectionsWeaponSkinPagePanel.OnShareClick = function(self)
  local PreScreenshotShare = CreateCallBack(function(self)
    self:PreScreenshotShare()
  end, self)
  local AfterScreenshotShare = CreateCallBack(function(self)
    self:AfterScreenshotShare()
  end, self)
  local item
  if self._selectedMysticalPos ~= -1 then
    item = self._mysticalWeaponSkinItems[self._selectedMysticalPos + 1]
  else
    item = self:_GetSkinItem(self._selectedGroupIndex, self._selectedSkinIndex)
  end
  if item ~= nil then
    Module.Share:ReqShareWeapon(item.id, item, "CollectionWeaponSkinDetailPage", PreScreenshotShare, AfterScreenshotShare)
  end
end

return CollectionsWeaponSkinPagePanel
