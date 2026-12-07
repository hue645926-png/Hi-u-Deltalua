-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>
-- Debug sources: @SystemSettingCrosshairManageWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingCrosshairManageWindo_truncated = {}

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 21-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnCodeChanged].<upvalue:SettingObject>[string:SetById]
SystemSettingCrosshairManageWindo_truncated.OnCodeChanged_SetById = function(Id, value)
  if SettingObject._Mobile and SettingObject._Mobile[Id] ~= nil then
    SettingObject._Mobile[Id] = value
  end
  if SettingObject._HD and SettingObject._HD[Id] ~= nil then
    SettingObject._HD[Id] = value
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnCodeChanged].<upvalue:SettingObject>[string:GetById]
SystemSettingCrosshairManageWindo_truncated.OnCodeChanged_GetById = function(id)
  return SettingObject._Mobile and SettingObject._Mobile[id]
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 35-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:Ctor]
SystemSettingCrosshairManageWindo_truncated.Ctor = function(self)
  self._bAutoUpload = CloudSettingCoreLogic.GetAutoUploadState(CrosshairSettingDefine)
  self._wtManageTab = self:Wnd("WBP_DFCommonTabV2S1", DFCommonCheckButtonOnly)
  self._wtManageTab:SetIsChecked(true)
  self._wtManageTab:SetIsLocked(false)
  self._wtManageTab:Event("OnCheckedBoxStateChangedNative", self._OnSwitchToManage, self)
  self._wtManageView = self:Wnd("Panel_Management", UIWidgetBase)
  self._wtImportTab = self:Wnd("WBP_DFCommonTabV2S1_1", DFCommonCheckButtonOnly)
  self._wtImportTab:SetIsChecked(false)
  self._wtImportTab:SetIsLocked(false)
  self._wtImportTab:Event("OnCheckedBoxStateChangedNative", self._OnSwitchToImport, self)
  self._wtImportView = self:Wnd("Panel_Import", UIWidgetBase)
  self._wtCommonPopWin = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local OnClose = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWin:BindCloseCallBack(OnClose)
  self._dfCommonButtons = self._wtCommonPopWin:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.SystemSetting.Config.Loc.Save,
      fClickCallback = self._OnSaveBtnClicked,
      caller = self
    }
  })
  self._wtCrosshairSettingSlots = {}
  table.insert(self._wtCrosshairSettingSlots, self:Wnd("WBP_SetUpComponent_CrosshairSchemeManagement_Child", UIWidgetBase))
  table.insert(self._wtCrosshairSettingSlots, self:Wnd("WBP_SetUpComponent_CrosshairSchemeManagement_Child_1", UIWidgetBase))
  table.insert(self._wtCrosshairSettingSlots, self:Wnd("WBP_SetUpComponent_CrosshairSchemeManagement_Child_2", UIWidgetBase))
  table.insert(self._wtCrosshairSettingSlots, self:Wnd("WBP_SetUpComponent_CrosshairSchemeManagement_Child_3", UIWidgetBase))
  table.insert(self._wtCrosshairSettingSlots, self:Wnd("WBP_SetUpComponent_CrosshairSchemeManagement_Child_4", UIWidgetBase))
  self._wtLocalSaveSlot = self:Wnd("WBP_SetUpComponent_CrosshairSchemeManagement_Child_5", UIWidgetBase)
  table.insert(self._wtCrosshairSettingSlots, self._wtLocalSaveSlot)
  for _, v in pairs(self._wtCrosshairSettingSlots) do
    v:Collapsed()
    v:SetCallback(CreateCallBack(self._OnHoverSlot, self), CreateCallBack(self._OnRequestRefocus, self), OnClose)
  end
  self._wtCrosshairSettingSlotCount = self:Wnd("DFTextBlock_2", UITextBlock)
  self._wtTipsAnchorCloud = UIUtil.WndTipsAnchor(self, "DFTipsAnchor", self._OnShowCloudTips, self._OnHideCloudTips, nil)
  self._wtTipsAnchorLocal = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_286", self._OnShowLocalTips, self._OnHideLocalTips, nil)
  self._wtSaveToCloud = self:Wnd("DFCanvasPanel_180", UIWidgetBase)
  self._wtSaveToCloudBtn = self:Wnd("DFButton_244", UIWidgetBase)
  self._wtSaveToCloudBtn:Event("OnClicked", self._OnSaveToCloudButtonClicked, self)
  self._wtSaveToCloudBtn:Event("OnHovered", self._OnSaveToXButtonHovered, self)
  self._wtSaveToCloudBtn:Event("OnUnhovered", self._OnSaveToXButtonUnhovered, self)
  self._wtSaveToLocal = self:Wnd("DFCanvasPanel", UIWidgetBase)
  self._wtSaveToLocalBtn = self:Wnd("DFButton", UIWidgetBase)
  self._wtSaveToLocalBtn:Event("OnClicked", self._OnSaveToLocalButtonClicked, self)
  self._wtSaveToLocalBtn:Event("OnHovered", self._OnSaveToXButtonHovered, self)
  self._wtSaveToLocalBtn:Event("OnUnhovered", self._OnSaveToXButtonUnhovered, self)
  local OnInputChanges = CreateCallBack(self._OnInputShareCodeChanged, self)
  local OnInputComplete = CreateCallBack(self._OnInputComplete, self)
  self._wtNewNameInput = UIUtil.WndInputBoxWithBtn(self, "WBP_InputBoxWithBtn_1", 56, nil, OnInputChanges, OnInputComplete)
  self:Wnd("WBP_CommonIconButton", DFCommonButtonOnly):Event("OnClicked", self._OnDecodeButtonClicked, self)
  self._currentHoveredSlot = nil
  self._pushedSetting = nil
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 103-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_BeginPreview]
SystemSettingCrosshairManageWindo_truncated.BeginPreview = function(self)
  self._pushedSetting = CrosshairSettingDefine.GetAppliedSetting()
  SettingObject.SetById("bUseCustomCrossHair", false)
  self:_OnCodeChanged()
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 109-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_EndPreview]
SystemSettingCrosshairManageWindo_truncated.EndPreview = function(self)
  self:_ApplyToSettingObj(self._pushedSetting)
  self._pushedSetting = nil
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 114-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_ApplyToSettingObj]
SystemSettingCrosshairManageWindo_truncated.ApplyToSettingObj = function(self, setting)
  if setting then
    for _, id in ipairs(Module.SystemSetting.Config.CrossHairCloudSettingIDs) do
      if setting[id] then
        SettingObject.SetById(id, setting[id])
      end
    end
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 125-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnInputComplete]
SystemSettingCrosshairManageWindo_truncated.OnInputComplete = function(self)
  Timer.DelayCall(0, function()
    if self._wtCommonPopWin then
      self._wtCommonPopWin:SetPopIsOnClose(true)
    end
  end, self)
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 133-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnInputShareCodeChanged]
SystemSettingCrosshairManageWindo_truncated.OnInputShareCodeChanged = function(self)
  local newCode = ""
  if self._wtNewNameInput and self._wtNewNameInput.wtEditableTextBox then
    newCode = tostring(self._wtNewNameInput.wtEditableTextBox:GetText())
  end
  local code = newCode
  local lastDashIndex = string.find(newCode, "-")
  if lastDashIndex then
    code = newCode:sub(lastDashIndex + 1)
  end
  self._code = code
  self:_OnCodeChanged()
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 151-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnCodeChanged]
SystemSettingCrosshairManageWindo_truncated.OnCodeChanged = function(self)
  if not self._parserCodeTimer and self._code then
    local setting = CrosshairSettingDefine.DecodeShareCode(self._code)
    if setting then
      self:_ApplyToSettingObj(setting)
      self._parserCodeTimer = Timer.DelayCall(0.2, function()
        self._parserCodeTimer = nil
      end, self)
      for _, btn in pairs(self._dfCommonButtons) do
        btn:SelfHitTestInvisible()
      end
    else
      for _, btn in pairs(self._dfCommonButtons) do
        btn:Collapsed()
      end
      SettingObject.SetById("bUseCustomCrossHair", false)
    end
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 171-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnDecodeButtonClicked]
SystemSettingCrosshairManageWindo_truncated.OnDecodeButtonClicked = function(self)
  if self._code then
    local setting = CrosshairSettingDefine.DecodeShareCode(self._code)
    if setting then
      self:_ApplyToSettingObj(setting)
    else
      Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.CrossHair.ShareCodeError)
    end
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 182-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:OnShow]
SystemSettingCrosshairManageWindo_truncated.OnShow = function(self)
  self:_OnSwitchToManage()
  self:_UpdateSlotsDisplay()
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtCloudCrossHairSettingSlotStateChanged, self._OnCrosshairSettingSlotStateChanged, self)
  if IsHD() then
    self:_RegisterNavGroup()
    self._handleToggleTips = self:AddHoldInputActionBinding("Common_ToggleTip", self._ToggleCloudTips, self, EDisplayInputActionPriority.UI_Pop)
    self._handleChangeName = self:AddInputActionBinding("ChangeSlotName_Gamepad", EInputEvent.IE_Pressed, self._OnSlotEditButtonClicked, self, EDisplayInputActionPriority.UI_Pop)
    self._handleDelete = self:AddHoldInputActionBinding("DeleteReadMail_Gamepad", self._OnSlotDeleteButtonClicked, self, EDisplayInputActionPriority.UI_Pop)
    self._handleShare = self:AddInputActionBinding("CrosshairShare_Gamepad", EInputEvent.IE_Pressed, self._OnSlotShareButtonClicked, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 199-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:OnHide]
SystemSettingCrosshairManageWindo_truncated.OnHide = function(self)
  self:_EndPreview()
  self:_OnHideCloudTips()
  self:_OnHideLocalTips()
  self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtCloudCrossHairSettingSlotStateChanged, self)
  if IsHD() then
    self:_RemoveNavGroup()
    
    local function RemoveBinding(handle)
      if handle then
        self:RemoveInputActionBinding(handle)
      end
      return nil
    end
    
    self._handleToggleTips = RemoveBinding(self._handleToggleTips)
    self._handleChangeName = RemoveBinding(self._handleChangeName)
    self._handleDelete = RemoveBinding(self._handleDelete)
    self._handleShare = RemoveBinding(self._handleShare)
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 219-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnSwitchToManage]
SystemSettingCrosshairManageWindo_truncated.OnSwitchToManage = function(self, bIsChecked)
  self._wtManageTab:SetIsChecked(true)
  self._wtImportTab:SetIsChecked(false)
  self._wtManageView:SelfHitTestInvisible()
  self._wtImportView:Collapsed()
  for _, btn in pairs(self._dfCommonButtons) do
    btn:Collapsed()
  end
  self:_EndPreview()
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 230-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnSwitchToImport]
SystemSettingCrosshairManageWindo_truncated.OnSwitchToImport = function(self, bIsChecked)
  self._wtManageTab:SetIsChecked(false)
  self._wtImportTab:SetIsChecked(true)
  self._wtManageView:Collapsed()
  self._wtImportView:SelfHitTestInvisible()
  self:_BeginPreview()
  self:_OnCodeChanged()
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 239-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnSaveToXButtonHovered]
SystemSettingCrosshairManageWindo_truncated.OnSaveToXButtonHovered = function(self)
  local bHoverIn = WidgetUtil.IsGamepad()
  self._wtCommonPopWin:SetConfirmSummaryState(bHoverIn, "Select_Gamepad")
  self:_OnHideCloudTips()
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 245-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnSaveToXButtonUnhovered]
SystemSettingCrosshairManageWindo_truncated.OnSaveToXButtonUnhovered = function(self)
  self._wtCommonPopWin:SetConfirmSummaryState(false)
  self:_OnHideCloudTips()
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 250-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnSaveToCloudButtonClicked]
SystemSettingCrosshairManageWindo_truncated.OnSaveToCloudButtonClicked = function(self)
  self._creatingLocalSlot = false
  local fOnNameConfirmed = CreateCallBack(self._OnNameConfirmed, self)
  CloudSettingCoreLogic.CreateNameWindow(CrosshairSettingDefine, fOnNameConfirmed, false, nil, UIName2ID.SystemSettingCrosshairChangeName)
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 256-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnSaveToLocalButtonClicked]
SystemSettingCrosshairManageWindo_truncated.OnSaveToLocalButtonClicked = function(self)
  self._creatingLocalSlot = true
  local fOnNameConfirmed = CreateCallBack(self._OnNameConfirmed, self)
  CloudSettingCoreLogic.CreateNameWindow(CrosshairSettingDefine, fOnNameConfirmed, true, nil, UIName2ID.SystemSettingCrosshairChangeName)
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 262-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnSlotEditButtonClicked]
SystemSettingCrosshairManageWindo_truncated.OnSlotEditButtonClicked = function(self)
  if not self._currentHoveredSlot then
    return
  end
  self._currentHoveredSlot:OnEditButtonClicked()
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 269-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnSlotDeleteButtonClicked]
SystemSettingCrosshairManageWindo_truncated.OnSlotDeleteButtonClicked = function(self)
  if not self._currentHoveredSlot then
    return
  end
  self._currentHoveredSlot:OnDeleteButtonClicked()
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 276-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnHoverSlot]
SystemSettingCrosshairManageWindo_truncated.OnHoverSlot = function(self, Slot, bHoverIn)
  local _bHoverIn = bHoverIn and WidgetUtil.IsGamepad()
  if bHoverIn then
    self._currentHoveredSlot = Slot
  elseif self._currentHoveredSlot == Slot then
    self._currentHoveredSlot = nil
  else
    logerror("SystemSettingCrosshairManageWindow:_OnHoverSlot: self._currentHoveredSlot is not me when unhovering")
  end
  self._wtCommonPopWin:SetConfirmSummaryState(_bHoverIn, "ChangeSlotName_Gamepad")
  self:_OnHideCloudTips()
  self:_OnHideLocalTips()
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 290-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnRequestRefocus]
SystemSettingCrosshairManageWindo_truncated.OnRequestRefocus = function(self)
  if IsHD() then
    Timer.DelayCall(0.1, function(this)
      if this._NavGroup and WidgetUtil.IsGamepad() and not WidgetUtil.TryFocusLastGroupByOwner(this) then
        WidgetUtil.TryFocusDefaultWidgetByGroup(this._NavGroup)
      end
    end, self)
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 302-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnCloseBtnClicked]
SystemSettingCrosshairManageWindo_truncated.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 306-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnCrosshairSettingSlotStateChanged]
SystemSettingCrosshairManageWindo_truncated.OnCrosshairSettingSlotStateChanged = function(self)
  self:_UpdateSlotsDisplay()
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 310-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_ToggleCloudTips]
SystemSettingCrosshairManageWindo_truncated.ToggleCloudTips = function(self)
  if self._tipsHandleCloud then
    self:_OnHideCloudTips()
  else
    self:_OnShowCloudTips()
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 318-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnShowCloudTips]
SystemSettingCrosshairManageWindo_truncated.OnShowCloudTips = function(self)
  self._tipsHandleCloud = Module.CommonTips:ShowCommonMessageWithAnchor(Module.SystemSetting.Config.Loc.CrossHair.CloudSettingTip, self._wtTipsAnchorCloud)
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 322-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnHideCloudTips]
SystemSettingCrosshairManageWindo_truncated.OnHideCloudTips = function(self)
  if self._tipsHandleCloud and self._tipsHandleCloud.GetUIIns then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipsHandleCloud, self._wtTipsAnchorCloud)
    self._tipsHandleCloud = nil
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 329-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_ToggleLocalTips]
SystemSettingCrosshairManageWindo_truncated.ToggleLocalTips = function(self)
  if self._tipsHandleLocal then
    self:_OnHideLocalTips()
  else
    self:_OnShowLocalTips()
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 337-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnShowLocalTips]
SystemSettingCrosshairManageWindo_truncated.OnShowLocalTips = function(self)
  self._tipsHandleLocal = Module.CommonTips:ShowCommonMessageWithAnchor(Module.SystemSetting.Config.Loc.CrossHair.LocalSettingTip, self._wtTipsAnchorLocal)
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 341-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnHideLocalTips]
SystemSettingCrosshairManageWindo_truncated.OnHideLocalTips = function(self)
  if self._tipsHandleLocal and self._tipsHandleLocal.GetUIIns then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipsHandleLocal, self._wtTipsAnchorLocal)
    self._tipsHandleLocal = nil
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 348-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnSaveBtnClicked]
SystemSettingCrosshairManageWindo_truncated.OnSaveBtnClicked = function(self)
  CrosshairSettingDefine.SetPendingSetting(CrosshairSettingDefine.GetAppliedSetting())
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingCrosshairSaveWindow)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 355-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_OnNameConfirmed]
SystemSettingCrosshairManageWindo_truncated.OnNameConfirmed = function(self, newName)
  loginfo("[SystemSettingCrosshairManageWindow._OnNameConfirmed] newName", newName)
  if newName then
    local index = self._creatingLocalSlot and CrosshairSettingDefine.LocalSlotIndex or CloudSettingCoreLogic.GetFreeIndex(CrosshairSettingDefine)
    CloudSettingCoreLogic.SetName(CrosshairSettingDefine, index, newName, true)
    CloudSettingCoreLogic.UpdateSaveTime(CrosshairSettingDefine, index)
    CrosshairSettingDefine.OnSlotChanged()
  end
  self:_OnRequestRefocus()
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 366-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_UpdateSlotsDisplay]
SystemSettingCrosshairManageWindo_truncated.UpdateSlotsDisplay = function(self)
  local meta = CrosshairSettingDefine.GetMeta()
  local crosshairSettingCount = 0
  for i, slotWidget in ipairs(self._wtCrosshairSettingSlots) do
    local index = meta and meta.Slots and meta.Slots[i] and meta.Slots[i].index or nil
    slotWidget:SetIndex(index)
    if index then
      crosshairSettingCount = crosshairSettingCount + 1
    end
  end
  if crosshairSettingCount >= CrosshairSettingDefine.CloudSlotCount then
    self._wtSaveToCloud:Collapsed()
  else
    self._wtSaveToCloud:SelfHitTestInvisible()
  end
  self._wtCrosshairSettingSlotCount:SetText("(" .. tostring(crosshairSettingCount) .. "/" .. tostring(CrosshairSettingDefine.CloudSlotCount) .. ")")
  local setting = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, CrosshairSettingDefine.LocalSlotIndex)
  local index = setting and setting.name and CrosshairSettingDefine.LocalSlotIndex or nil
  self._wtLocalSaveSlot:SetIndex(index)
  if index then
    self._wtSaveToLocal:Collapsed()
  else
    self._wtSaveToLocal:SelfHitTestInvisible()
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 399-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_RegisterNavGroup]
SystemSettingCrosshairManageWindo_truncated.RegisterNavGroup = function(self)
  local wtRoot = self:Wnd("DFCanvas Panel_Management", UIWidgetBase)
  local wtDFScrollBox = self:Wnd("DFScrollBox_280", UIWidgetBase)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(wtRoot, self, "Hittest")
  end
  if not self._NavGroupList then
    self._NavGroupList = WidgetUtil.RegisterNavigationGroup(wtDFScrollBox, self, "Grid1D")
  end
  if self._NavGroupList then
    for _, v in ipairs(self._wtCrosshairSettingSlots) do
      self._NavGroup:AddNavWidgetToArray(v)
    end
    self._NavGroup:SetScrollRecipient(wtDFScrollBox)
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(self._wtSaveToCloud)
    self._NavGroup:AddNavWidgetToArray(self._wtSaveToLocal)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingCrosshairManageWindow.lua, lines 424-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairManageWindo<truncated>][string:_RemoveNavGroup]
SystemSettingCrosshairManageWindo_truncated.RemoveNavGroup = function(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  if self._NavGroupList then
    self._NavGroupList = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

return SystemSettingCrosshairManageWindo_truncated
