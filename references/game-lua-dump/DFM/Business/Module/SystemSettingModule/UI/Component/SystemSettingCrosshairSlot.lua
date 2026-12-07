-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot
-- Debug sources: @SystemSettingCrosshairSlot.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingCrosshairSlot = {}

-- Original source @SystemSettingCrosshairSlot.lua, lines 12-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:Ctor]
SystemSettingCrosshairSlot.Ctor = function(self)
  self:BP_SetColorTable("ColorCrosshair")
  self._wtName = self:Wnd("DFTextBlock_73", UITextBlock)
  self._wtInUse = self:Wnd("DFImage_46", UIWidgetBase)
  self._wtHoverDetecter = self:Wnd("DFButton_160", UIButton)
  self._wtEditBtn = self:Wnd("DFButton_116", UIButton)
  self._wtDeleteKey = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
  self._wtDeleteBtn = self:Wnd("WBP_CommonIconButton", DFCommonButtonOnly)
  self._wtShareBtn = self:Wnd("WBP_CommonButtonV2S2", DFCommonButtonOnly)
  self._wtApplyBtn = self:Wnd("WBP_CommonButtonV2S1_147", DFCommonButtonOnly)
  self._wtEditBtn:Event("OnClicked", self.OnEditButtonClicked, self)
  self._wtDeleteBtn:Event("OnClicked", self.OnDeleteButtonClicked, self)
  self._wtShareBtn:Event("OnClicked", self._OnShareButtonClicked, self)
  self._wtApplyBtn:Event("OnClicked", self._OnApplyButtonClicked, self)
  if self._wtHoverDetecter then
    self._wtHoverDetecter:Event("OnHovered", self._OnHoverSlot, self)
    self._wtHoverDetecter:Event("OnUnhovered", self._OnUnhoverSlot, self)
    self._wtSlotBtn = self._wtHoverDetecter
    self._wtSlotBtn:Event("OnClicked", self._OnGamepadApplyButtonClicked, self)
  end
  self._wtApplyBtn:SetDisplayInputAction("ApplySettingSlot_Gamepad", true, nil, true)
  self._wtShareBtn:SetDisplayInputAction("CrosshairShare_Gamepad", true, nil, true)
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:OnShow]
SystemSettingCrosshairSlot.OnShow = function(self)
  self._wtShareBtn:SetKeyIconVisibility(false)
  self._wtApplyBtn:SetKeyIconVisibility(false)
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 45-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:_OnHoverSlot]
SystemSettingCrosshairSlot.OnHoverSlot = function(self)
  self._wtDeleteKey:SelfHitTestInvisible()
  if self._fHoverCallback then
    self._fHoverCallback(self, true)
  end
  self._handleApply = not self._applied
  self._wtShareBtn:SetKeyIconVisibility(true)
  if not self._applied then
    self._wtApplyBtn:SetKeyIconVisibility(true)
  end
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 59-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:_OnUnhoverSlot]
SystemSettingCrosshairSlot.OnUnhoverSlot = function(self)
  self._wtDeleteKey:Collapsed()
  if self._fHoverCallback then
    self._fHoverCallback(self, false)
  end
  self._handleApply = false
  self._wtShareBtn:SetKeyIconVisibility(false)
  self._wtApplyBtn:SetKeyIconVisibility(false)
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 70-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:OnEditButtonClicked]
SystemSettingCrosshairSlot.OnEditButtonClicked = function(self)
  local crosshairName = ""
  local settingData = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, self.index)
  if settingData then
    crosshairName = settingData.name
  end

  local function fOnNameConfirmed(newName)
    loginfo("[SystemSettingCrosshairSlot.OnEditButtonClicked] newName", newName)
    if newName then
      self._wtName:SetText(CloudSettingCoreLogic.GetDisplayNameFromCloudName(CrosshairSettingDefine, newName))
      CloudSettingCoreLogic.SetName(CrosshairSettingDefine, self.index, newName)
      CrosshairSettingDefine.OnSlotChanged()
    end
    self._fRequestRefocus()
  end

  CloudSettingCoreLogic.CreateNameWindow(CrosshairSettingDefine, fOnNameConfirmed, nil, crosshairName, UIName2ID.SystemSettingCrosshairChangeName)
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 88-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:OnDeleteButtonClicked]
SystemSettingCrosshairSlot.OnDeleteButtonClicked = function(self)
  local function OnConfirm()
    CloudSettingCoreLogic.DeleteIndex({CrosshairSettingDefine}, self.index)
    
    self._fRequestRefocus()
  end

  local function OnCancel()
    self._fRequestRefocus()
  end

  local str = string.format(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.ConfirmDelete, CloudSettingCoreLogic.GetDisplayNameFromIndex(CrosshairSettingDefine, self.index))
  Module.CommonTips:ShowConfirmWindow(str, OnConfirm, OnCancel)
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 101-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:_OnShareButtonClicked]
SystemSettingCrosshairSlot.OnShareButtonClicked = function(self)
  local settingData = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, self.index)
  if settingData then
    local shareCode = CrosshairSettingDefine.GenerateShareCode(settingData)
    ULuautils.ClipboardCopy(Module.SystemSetting.Config.Loc.CrossHair.ShareCodePrefix .. "-" .. shareCode)
    local str = string.format(Module.SystemSetting.Config.Loc.CrossHair.CopiedShareCode, CloudSettingCoreLogic.GetDisplayNameFromIndex(CrosshairSettingDefine, self.index))
    Module.CommonTips:ShowSimpleTip(str)
  end
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 112-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:_OnGamepadApplyButtonClicked]
SystemSettingCrosshairSlot.OnGamepadApplyButtonClicked = function(self)
  if self._handleApply and WidgetUtil.IsGamepad() then
    self:_OnApplyButtonClicked()
  end
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 118-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:_OnApplyButtonClicked]
SystemSettingCrosshairSlot.OnApplyButtonClicked = function(self)
  CloudSettingCoreLogic.CheckCurrentSlotModifiedAndSend(CrosshairSettingDefine)
  CloudSettingCoreLogic.ApplyIndex({CrosshairSettingDefine}, self.index)
  local str = string.format(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.ApplySuccess, CloudSettingCoreLogic.GetDisplayNameFromIndex(CrosshairSettingDefine, self.index))
  Module.CommonTips:ShowSimpleTip(str)
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:_SetName]
SystemSettingCrosshairSlot.SetName = function(self, Name)
  self._wtName:SetText(Name)
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 130-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:_SetIsApplied]
SystemSettingCrosshairSlot.SetIsApplied = function(self, bApplied)
  self._applied = bApplied
  self._wtApplyBtn:SetIsEnabled(not bApplied)
  local applyBtnText = bApplied and Module.SystemSetting.Config.Loc.HDSetting.ApplyingTxt or Module.SystemSetting.Config.Loc.HDSetting.ApplyTxt
  self._wtApplyBtn:SetMainTitle(applyBtnText)
  if bApplied then
    self._wtInUse:SelfHitTestInvisible()
    self._wtApplyBtn:SetKeyIconVisibility(false)
  else
    self._wtInUse:Collapsed()
  end
  self._autoSave = bApplied and (CloudSettingCoreLogic.IsLocal(CrosshairSettingDefine, self.index) or CloudSettingCoreLogic.GetAutoUploadState(CrosshairSettingDefine))
  if self._applied then
    self._handleApply = false
  end
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:_SetCrosshair]
SystemSettingCrosshairSlot.SetCrosshair = function(self, shape, color)
  self:BP_SetImageIndexAndColor(shape, color)
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 153-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:SetIndex]
SystemSettingCrosshairSlot.SetIndex = function(self, index)
  if not index then
    self:Collapsed()
    self.index = nil
    return
  end

  local function UpdateSlotDisplay()
    local bApplied = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(CrosshairSettingDefine) == index
    self.index = index
    local settingData = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, index)
    if settingData then
      self:_SetName(CloudSettingCoreLogic.GetDisplayNameFromCloudName(CrosshairSettingDefine, settingData.name))
      self:_SetCrosshair(settingData.CustomCrossHairCategory or 0, settingData.CustomCrossHairColor or 0)
    end
    self:SelfHitTestInvisible()
    self:_SetIsApplied(bApplied)
  end

  if CloudSettingCoreLogic.IsLocal(CrosshairSettingDefine, index) then
    UpdateSlotDisplay()
  else
    local meta = CrosshairSettingDefine.GetMeta()
    if meta and meta.Slots and CrosshairSettingDefine.GetAllSetting() then
      for _, v in ipairs(meta.Slots) do
        if v.index == index then
          UpdateSlotDisplay()
          break
        end
      end
    end
  end
end

-- Original source @SystemSettingCrosshairSlot.lua, lines 187-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSlot][string:SetCallback]
SystemSettingCrosshairSlot.SetCallback = function(self, fHoverCallback, fRequestRefocus, fRequestClose)
  self._fHoverCallback = fHoverCallback
  self._fRequestRefocus = fRequestRefocus
  self._fRequestClose = fRequestClose
end

return SystemSettingCrosshairSlot
