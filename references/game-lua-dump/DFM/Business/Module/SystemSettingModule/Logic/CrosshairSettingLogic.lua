-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic
-- Debug sources: @CrosshairSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CrosshairSettingLogic = {}

-- Original source @CrosshairSettingLogic.lua, lines 16-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairCenterPoint].<upvalue:ApplyCrosshairFunc>
CrosshairSettingLogic.ProcessCustomCrossHairCenterPoint = function(key)
  if CrosshairSettingDefine.bApplying then
    return
  end
  local appliedIndex = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(CrosshairSettingDefine)
  if appliedIndex then
    local setting = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, appliedIndex)
    if setting then
      setting[key] = clientCrosshairSetting[key]
      CloudSettingCoreLogic.SendSetting(CrosshairSettingDefine, appliedIndex)
    end
  end
  Module.SystemSetting.Config.Event.evtCloudCrossHairSettingSlotStateChanged:Invoke()
end

-- Original source @CrosshairSettingLogic.lua, lines 32-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairColor]
CrosshairSettingLogic.ProcessCustomCrossHairColor = function(customCrossHairColor)
  logerror("NOT ERROR: ProcessCustomCrossHairColor called with customCrossHairColor = " .. tostring(customCrossHairColor))
  if clientCrosshairSetting then
    clientCrosshairSetting.CustomCrossHairColor = customCrossHairColor
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("CustomCrossHairColor")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 42-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessUseCustomCrossHair]
CrosshairSettingLogic.ProcessUseCustomCrossHair = function(bUseCustomCrossHair)
  logerror("NOT ERROR: ProcessUseCustomCrossHair called with bUseCustomCrossHair = " .. tostring(bUseCustomCrossHair))
  if clientCrosshairSetting then
    clientCrosshairSetting.bUseCustomCrossHair = bUseCustomCrossHair == 1 or bUseCustomCrossHair == true
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("bUseCustomCrossHair")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 52-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairCategory]
CrosshairSettingLogic.ProcessCustomCrossHairCategory = function(customCrossHairCategory)
  logerror("NOT ERROR: ProcessCustomCrossHairCategory called with customCrossHairCategory = " .. tostring(customCrossHairCategory))
  if clientCrosshairSetting then
    clientCrosshairSetting.CustomCrossHairCategory = customCrossHairCategory
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("CustomCrossHairCategory")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 82-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessHideCustomCrossHairWhenRunning]
CrosshairSettingLogic.ProcessHideCustomCrossHairWhenRunning = function(bHideCustomCrossHairWhenRunning)
  logerror("NOT ERROR: ProcessHideCustomCrossHairWhenRunning called with bHideCustomCrossHairWhenRunning = " .. tostring(bHideCustomCrossHairWhenRunning))
  if clientCrosshairSetting then
    clientCrosshairSetting.bHideCustomCrossHairWhenRunning = bHideCustomCrossHairWhenRunning
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("bHideCustomCrossHairWhenRunning")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 92-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairStyle]
CrosshairSettingLogic.ProcessCustomCrossHairStyle = function(customCrossHairStyle)
  logerror("NOT ERROR: ProcessCustomCrossHairStyle called with customCrossHairStyle = " .. tostring(customCrossHairStyle))
  if clientCrosshairSetting then
    clientCrosshairSetting.CustomCrossHairStyle = customCrossHairStyle
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("CustomCrossHairStyle")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 102-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessShowCustomCrossHairMoveDelta]
CrosshairSettingLogic.ProcessShowCustomCrossHairMoveDelta = function(bShowCustomCrossHairMoveDelta)
  logerror("NOT ERROR: ProcessShowCustomCrossHairMoveDelta called with bShowCustomCrossHairMoveDelta = " .. tostring(bShowCustomCrossHairMoveDelta))
  if clientCrosshairSetting then
    clientCrosshairSetting.bShowCustomCrossHairMoveDelta = bShowCustomCrossHairMoveDelta
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("bShowCustomCrossHairMoveDelta")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 112-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessMoveDeltaCustomCrossHairFactor]
CrosshairSettingLogic.ProcessMoveDeltaCustomCrossHairFactor = function(moveDeltaCustomCrossHairFactor)
  logerror("NOT ERROR: ProcessMoveDeltaCustomCrossHairFactor called with moveDeltaCustomCrossHairFactor = " .. tostring(moveDeltaCustomCrossHairFactor))
  if clientCrosshairSetting then
    clientCrosshairSetting.MoveDeltaCustomCrossHairFactor = moveDeltaCustomCrossHairFactor
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("MoveDeltaCustomCrossHairFactor")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 122-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessShowCustomCrossHairFireDelta]
CrosshairSettingLogic.ProcessShowCustomCrossHairFireDelta = function(bShowCustomCrossHairFireDelta)
  logerror("NOT ERROR: ProcessShowCustomCrossHairFireDelta called with bShowCustomCrossHairFireDelta = " .. tostring(bShowCustomCrossHairFireDelta))
  if clientCrosshairSetting then
    clientCrosshairSetting.bShowCustomCrossHairFireDelta = bShowCustomCrossHairFireDelta
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("bShowCustomCrossHairFireDelta")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 132-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessFireDeltaCustomCrossHairFactor]
CrosshairSettingLogic.ProcessFireDeltaCustomCrossHairFactor = function(fireDeltaCustomCrossHairFactor)
  logerror("NOT ERROR: ProcessFireDeltaCustomCrossHairFactor called with fireDeltaCustomCrossHairFactor = " .. tostring(fireDeltaCustomCrossHairFactor))
  if clientCrosshairSetting then
    clientCrosshairSetting.FireDeltaCustomCrossHairFactor = fireDeltaCustomCrossHairFactor
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("FireDeltaCustomCrossHairFactor")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 142-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessAffectedByWeapon]
CrosshairSettingLogic.ProcessAffectedByWeapon = function(bAffectedByWeapon)
  logerror("NOT ERROR: ProcessAffectedByWeapon called with bAffectedByWeapon = " .. tostring(bAffectedByWeapon))
  if clientCrosshairSetting then
    clientCrosshairSetting.bAffectedByWeapon = bAffectedByWeapon
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("bAffectedByWeapon")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 152-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairOuterLength]
CrosshairSettingLogic.ProcessCustomCrossHairOuterLength = function(customCrossHairOuterLength)
  logerror("NOT ERROR: ProcessCustomCrossHairOuterLength called with customCrossHairOuterLength = " .. tostring(customCrossHairOuterLength))
  if clientCrosshairSetting then
    clientCrosshairSetting.CustomCrossHairOuterLength = customCrossHairOuterLength
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("CustomCrossHairOuterLength")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 162-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairOuterThickness]
CrosshairSettingLogic.ProcessCustomCrossHairOuterThickness = function(customCrossHairOuterThickness)
  logerror("NOT ERROR: ProcessCustomCrossHairOuterThickness called with customCrossHairOuterLength = " .. tostring(customCrossHairOuterThickness))
  if clientCrosshairSetting then
    clientCrosshairSetting.CustomCrossHairOuterThickness = customCrossHairOuterThickness
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("CustomCrossHairOuterThickness")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 172-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairOuterSpacing]
CrosshairSettingLogic.ProcessCustomCrossHairOuterSpacing = function(customCrossHairOuterSpacing)
  logerror("NOT ERROR: ProcessCustomCrossHairOuterSpacing called with customCrossHairOuterSpacing = " .. tostring(customCrossHairOuterSpacing))
  if clientCrosshairSetting then
    clientCrosshairSetting.CustomCrossHairOuterSpacing = customCrossHairOuterSpacing
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("CustomCrossHairOuterSpacing")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 182-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairOuterOpacity]
CrosshairSettingLogic.ProcessCustomCrossHairOuterOpacity = function(customCrossHairOuterOpacity)
  logerror("NOT ERROR: ProcessCustomCrossHairOuterOpacity called with customCrossHairOuterOpacity = " .. tostring(customCrossHairOuterOpacity))
  if clientCrosshairSetting then
    clientCrosshairSetting.CustomCrossHairOuterOpacity = customCrossHairOuterOpacity
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("CustomCrossHairOuterOpacity")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 192-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairOutline]
CrosshairSettingLogic.ProcessCustomCrossHairOutline = function(bCustomCrossHairOutline)
  logerror("NOT ERROR: ProcessCustomCrossHairOutline called with bCustomCrossHairOutline = " .. tostring(bCustomCrossHairOutline))
  if clientCrosshairSetting then
    clientCrosshairSetting.bCustomCrossHairOutline = bCustomCrossHairOutline
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("bCustomCrossHairOutline")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 202-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairOutlineThickness]
CrosshairSettingLogic.ProcessCustomCrossHairOutlineThickness = function(customCrossHairOuterOutlineThickness)
  logerror("NOT ERROR: ProcessCustomCrossHairOutlineThickness called with customCrossHairOuterOutlineThickness = " .. tostring(customCrossHairOuterOutlineThickness))
  if clientCrosshairSetting then
    clientCrosshairSetting.CustomCrossHairOutlineThickness = customCrossHairOuterOutlineThickness
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("CustomCrossHairOutlineThickness")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 212-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairCenterPoint]
CrosshairSettingLogic.ProcessCustomCrossHairCenterPoint__L212_219 = function(bCustomCrossHairCenterPoint)
  logerror("NOT ERROR: ProcessCustomCrossHairCenterPoint called with bCustomCrossHairCenterPoint = " .. tostring(bCustomCrossHairCenterPoint))
  if clientCrosshairSetting then
    clientCrosshairSetting.bCustomCrossHairCenterPoint = bCustomCrossHairCenterPoint
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("bCustomCrossHairCenterPoint")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 222-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairCenterPointOpacity]
CrosshairSettingLogic.ProcessCustomCrossHairCenterPointOpacity = function(customCrossHairCenterPointOpacity)
  logerror("NOT ERROR: ProcessCustomCrossHairCenterPointOpacity called with customCrossHairCenterPointOpacity = " .. tostring(customCrossHairCenterPointOpacity))
  if clientCrosshairSetting then
    clientCrosshairSetting.CustomCrossHairCenterPointOpacity = customCrossHairCenterPointOpacity
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("CustomCrossHairCenterPointOpacity")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 232-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessCustomCrossHairCenterPointThickness]
CrosshairSettingLogic.ProcessCustomCrossHairCenterPointThickness = function(customCrossHairCenterPointThickness)
  logerror("NOT ERROR: ProcessCustomCrossHairCenterPointThickness called with customCrossHairCenterPointThickness = " .. tostring(customCrossHairCenterPointThickness))
  if clientCrosshairSetting then
    clientCrosshairSetting.CustomCrossHairCenterPointThickness = customCrossHairCenterPointThickness
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("CustomCrossHairCenterPointThickness")
  end
end

-- Original source @CrosshairSettingLogic.lua, lines 242-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.CrosshairSettingLogic][string:ProcessUseCustomCrossHairForAbilityItem]
CrosshairSettingLogic.ProcessUseCustomCrossHairForAbilityItem = function(bUseCustomCrossHairForAbilityItem)
  logerror("NOT ERROR: ProcessUseCustomCrossHairForAbilityItem called with bUseCustomCrossHairForAbilityItem = " .. tostring(bUseCustomCrossHairForAbilityItem))
  if clientCrosshairSetting then
    clientCrosshairSetting.bUseCustomCrossHairForAbilityItem = bUseCustomCrossHairForAbilityItem
    clientCrosshairSetting:SaveDataConfig()
    ApplyCrosshairFunc("bUseCustomCrossHairForAbilityItem")
  end
end

return CrosshairSettingLogic
