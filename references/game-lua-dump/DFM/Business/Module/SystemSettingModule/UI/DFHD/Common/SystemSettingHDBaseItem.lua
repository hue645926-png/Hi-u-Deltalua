-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem
-- Debug sources: @SystemSettingHDBaseItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDBaseItem = {}

-- Original source @SystemSettingHDBaseItem.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem][string:Ctor]
SystemSettingHDBaseItem.Ctor = function(self)
  if self.ID == "None" then
    return
  end
end

-- Original source @SystemSettingHDBaseItem.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem][string:OnOpen]
SystemSettingHDBaseItem.OnOpen = function(self)
  if self.ID == "None" then
    return
  end
  self:Event("OnMouseEnterEvent", self._OnMouseEnter, self)
  self:Event("OnMouseLeaveEvent", self._OnMouseLeave, self)
end

-- Original source @SystemSettingHDBaseItem.lua, lines 27-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem][string:OnShowBegin]
SystemSettingHDBaseItem.OnShowBegin = function(self)
  if self.ID == "None" then
    return
  end
  Module.SystemSetting.Field:AddSettingItemHD(self)
  CommonSettingLogicHD.CheckRrerequest(self.ID)
  if IsHD() then
    CloudSettingCoreLogic.OnReloadSetting(self)
  end
end

-- Original source @SystemSettingHDBaseItem.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem][string:OnHideBegin]
SystemSettingHDBaseItem.OnHideBegin = function(self)
  Module.SystemSetting.Field:RemoveSettingItemHD(self)
end

-- Original source @SystemSettingHDBaseItem.lua, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem][string:OnHide]
SystemSettingHDBaseItem.OnHide = function(self)
  if self._showingDesc then
    CommonSettingLogicHD.RemoveDesc()
    self._showingDesc = false
  end
end

-- Original source @SystemSettingHDBaseItem.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem][string:DisableItem]
SystemSettingHDBaseItem.DisableItem = function(self, bDisable)
  self:SetCppValue("Disabled", bDisable)
  self:SetDisabled()
end

-- Original source @SystemSettingHDBaseItem.lua, lines 57-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem][string:ReloadSetting]
SystemSettingHDBaseItem.ReloadSetting = function(self)
  CommonSettingLogicHD.CheckRrerequest(self.ID)
  self:OnReloadSetting()
  if IsHD() then
    CloudSettingCoreLogic.OnReloadSetting(self)
  end
end

-- Original source @SystemSettingHDBaseItem.lua, lines 65-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem][string:_OnMouseEnter]
SystemSettingHDBaseItem.OnMouseEnter = function(self, _, _)
  if IsConsole() then
    CommonSettingLogicHD.ShowDescByID(CommonSettingLogicHD.GetDescDataByID(self:GetOverridedID()), self.ID)
  else
    CommonSettingLogicHD.ShowDescByID(CommonSettingLogicHD.GetDescDataByID(self.ID), self.ID)
  end
  Module.SystemSetting.Field:SetCurrentSettingItemId(self.ID)
  self._showingDesc = true
end

-- Original source @SystemSettingHDBaseItem.lua, lines 77-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem][string:_OnMouseLeave]
SystemSettingHDBaseItem.OnMouseLeave = function(self, _, _)
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetCurrentSettingItemId(nil)
  self._showingDesc = false
end

-- Original source @SystemSettingHDBaseItem.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDBaseItem][string:OnReloadSetting]
SystemSettingHDBaseItem.OnReloadSetting = function(self)
end

return SystemSettingHDBaseItem
