-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD
-- Debug sources: @CommonSettingDefineHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeySettingDefineHD = {}

-- Original source @CommonSettingDefineHD.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD][string:GetMeta]
KeySettingDefineHD.GetMeta = function()
  return Module.SystemSetting.Field:GetCloudSettingMeta()
end

-- Original source @CommonSettingDefineHD.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD][string:SetMeta]
KeySettingDefineHD.SetMeta = function(meta)
  Module.SystemSetting.Field:SetCloudSettingMeta(meta)
end

-- Original source @CommonSettingDefineHD.lua, lines 99-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD][string:GetAppliedIndexFromMeta]
KeySettingDefineHD.GetAppliedIndexFromMeta = function(meta)
  if meta and meta.Slots then
    return meta.AppliedIndex
  end
  return nil
end

-- Original source @CommonSettingDefineHD.lua, lines 108-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSetting.KeySettingDefineHD][string:SetAppliedIndexToMeta]
KeySettingDefineHD.SetAppliedIndexToMeta = function(meta, index)
  if meta and meta.Slots then
    meta.AppliedIndex = index
  end
end

return KeySettingDefineHD
