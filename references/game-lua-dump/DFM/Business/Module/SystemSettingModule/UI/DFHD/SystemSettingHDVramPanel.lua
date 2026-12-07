-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVramPanel
-- Debug sources: @SystemSettingHDVramPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDVramPanel = {}

-- Original source @SystemSettingHDVramPanel.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVramPanel][string:Ctor]
SystemSettingHDVramPanel.Ctor = function(self)
  self:ReloadVRam()
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_161", self.ShowTips, self.CloseTips)
end

-- Original source @SystemSettingHDVramPanel.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVramPanel][string:OnShow]
SystemSettingHDVramPanel.OnShow = function(self)
  VRamSettingLogicHD.InitVRamUsage()
end

-- Original source @SystemSettingHDVramPanel.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVramPanel][string:OnHide]
SystemSettingHDVramPanel.OnHide = function(self)
end

-- Original source @SystemSettingHDVramPanel.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVramPanel][string:OnOpen]
SystemSettingHDVramPanel.OnOpen = function(self)
  Module.SystemSetting.Field:SetVramPanel(self)
end

-- Original source @SystemSettingHDVramPanel.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVramPanel][string:OnClose]
SystemSettingHDVramPanel.OnClose = function(self)
  Module.SystemSetting.Field:SetVramPanel(nil)
end

-- Original source @SystemSettingHDVramPanel.lua, lines 49-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVramPanel][string:UpdateEstimatedVram]
SystemSettingHDVramPanel.UpdateEstimatedVram = function(self, inGameVRam)
  inGameVRam = math.max(0, inGameVRam)
  self:BP_SetTarget(self._VRamTarget / self._TotalVRam)
  if inGameVRam < self._VRamTarget then
    if inGameVRam + self._OtherVRam > self._TotalVRam then
      self:BP_SetProgress(inGameVRam / self._TotalVRam, 1)
      self:BP_SetBarStyle(true, false)
      self:BP_SetTextStyle(true, false, false)
      self:PlayAnimation(self.WBP_TestVRam_Type01, 0, 0, EUMGSequencePlayMode.Forward, 1, true)
      self:StopAnimation(self.WBP_TestVRam_Type02)
      self:StopAnimation(self.WBP_TestVRam_Type03)
    else
      self:BP_SetProgress(inGameVRam / self._TotalVRam, (inGameVRam + self._OtherVRam) / self._TotalVRam)
      self:BP_SetBarStyle(true, true)
      self:BP_SetTextStyle(true, true, true)
      self:StopAnimation(self.WBP_TestVRam_Type01)
      self:StopAnimation(self.WBP_TestVRam_Type02)
      self:StopAnimation(self.WBP_TestVRam_Type03)
    end
  elseif inGameVRam >= self._VRamTarget and inGameVRam < self._TotalVRam then
    if inGameVRam + self._OtherVRam > self._TotalVRam then
      self:BP_SetProgress(inGameVRam / self._TotalVRam, 1)
      self:BP_SetBarStyle(false, false)
      self:BP_SetTextStyle(false, false, false)
      self:PlayAnimation(self.WBP_TestVRam_Type03, 0, 0, EUMGSequencePlayMode.Forward, 1, true)
      self:StopAnimation(self.WBP_TestVRam_Type01)
      self:StopAnimation(self.WBP_TestVRam_Type02)
    else
      self:BP_SetProgress(inGameVRam / self._TotalVRam, (inGameVRam + self._OtherVRam) / self._TotalVRam)
      self:BP_SetBarStyle(false, true)
      self:BP_SetTextStyle(false, true, true)
      self:PlayAnimation(self.WBP_TestVRam_Type02, 0, 0, EUMGSequencePlayMode.Forward, 1, true)
      self:StopAnimation(self.WBP_TestVRam_Type01)
      self:StopAnimation(self.WBP_TestVRam_Type03)
    end
  else
    self:BP_SetProgress(1, 1)
    self:BP_SetBarStyle(false, false)
    self:BP_SetTextStyle(false, false, false)
    self:PlayAnimation(self.WBP_TestVRam_Type03, 0, 0, EUMGSequencePlayMode.Forward, 1, true)
    self:StopAnimation(self.WBP_TestVRam_Type01)
    self:StopAnimation(self.WBP_TestVRam_Type02)
  end
  self._wtTextContent_3:SetText(string.format(SystemSettingConfig.Loc.HDSetting.EstimatedVRamTxt, inGameVRam + self._OtherVRam, self._TotalVRam))
  self._wtTextContent_1:SetText(string.format(SystemSettingConfig.Loc.HDSetting.GameVRamTxt, inGameVRam, self._VRamTarget))
  self._wtTextContent_2:SetText(string.format(SystemSettingConfig.Loc.HDSetting.OtherVRamTxt, self._OtherVRam))
end

-- Original source @SystemSettingHDVramPanel.lua, lines 99-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVramPanel][string:ReloadVRam]
SystemSettingHDVramPanel.ReloadVRam = function(self)
  self._TotalVRam = VRamSettingLogicHD.GetTotalVRam()
  self._OtherVRam = VRamSettingLogicHD.GetCurrentUsedVRam() - VRamSettingLogicHD.GetGameVRam()
  self._VRamTarget = self._TotalVRam * 0.8
  self._VRamTarget = math.min(self._VRamTarget, self._TotalVRam)
end

-- Original source @SystemSettingHDVramPanel.lua, lines 106-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVramPanel][string:ShowTips]
SystemSettingHDVramPanel.ShowTips = function(self)
  self:CloseTips()
  self._VRamTipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(Module.SystemSetting.Config.Loc.HDSetting.VRamTipTxt, self._wtDFTipsAnchor)
end

-- Original source @SystemSettingHDVramPanel.lua, lines 111-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDVramPanel][string:CloseTips]
SystemSettingHDVramPanel.CloseTips = function(self)
  if self._VRamTipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._VRamTipHandle, self._wtDFTipsAnchor)
    self._VRamTipHandle = nil
  end
end

return SystemSettingHDVramPanel
