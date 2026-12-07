-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideConfig_OS
-- Debug sources: @GuideConfig_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideConfig_OS = {}

-- Original source @GuideConfig_OS.lua, lines 112-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig_OS][string:GetWidgetConfig].<upvalue:_ShallowCopyCfg>
GuideConfig_OS.GetWidgetConfig = function(cfg, widgetName)
  return {
    Id = cfg.Id,
    BpPath = cfg.BpPath,
    WidgetName = widgetName,
    UIName = cfg.UIName,
    IsHudUI = cfg.IsHudUI,
    HudConfigName = cfg.HudConfigName,
    RowDescription = cfg.RowDescription
  }
end

-- Original source @GuideConfig_OS.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig_OS][string:IsWidgetRemapActive]
GuideConfig_OS.IsWidgetRemapActive = function()
  return REGION_OVERSEAS and DirectLoginLogic.IsV2()
end

-- Original source @GuideConfig_OS.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig_OS][string:IsMobileV2LoadoutGuideRemapActive]
GuideConfig_OS.IsMobileV2LoadoutGuideRemapActive = function()
  return GuideConfig_OS.IsWidgetRemapActive() and not IsHD()
end

-- Original source @GuideConfig_OS.lua, lines 134-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig_OS][string:GetWidgetConfig].<upvalue:_CopySyntheticRow>
GuideConfig_OS.GetWidgetConfig__L134_143 = function(row)
  return {
    Id = row.Id,
    BpPath = row.BpPath,
    WidgetName = row.WidgetName,
    UIName = row.UIName,
    IsHudUI = row.IsHudUI,
    RowDescription = row.RowDescription
  }
end

-- Original source @GuideConfig_OS.lua, lines 146-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig_OS][string:EnsureSyntheticRows].<upvalue:_ApplySyntheticRows>
GuideConfig_OS.EnsureSyntheticRows = function(targetTable)
  for id, row in pairs(GuideConfig_OS.SyntheticConfigById) do
    if not targetTable[id] then
      targetTable[id] = _CopySyntheticRow(row)
    else
      logwarning("[GuideConfig_OS] synthetic id exists in GuideWidgetConfig, skip inject id=", id, "trunkWidget=", targetTable[id].WidgetName, "osWidget=", row.WidgetName)
    end
  end
end

-- Original source @GuideConfig_OS.lua, lines 157-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig_OS][string:EnsureSyntheticRows]
GuideConfig_OS.EnsureSyntheticRows__L157_164 = function()
  if _syntheticApplied then
    return
  end
  _syntheticApplied = true
  _ApplySyntheticRows(GuideConfig.TableGuideWidgetConfig)
  loginfo("[GuideConfig_OS] synthetic widget rows ready")
end

-- Original source @GuideConfig_OS.lua, lines 169-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig_OS][string:GetWidgetConfig]
GuideConfig_OS.GetWidgetConfig__L169_199 = function(widgetId, cfg)
  if not GuideConfig_OS.IsWidgetRemapActive() then
    return cfg
  end
  GuideConfig_OS.EnsureSyntheticRows()
  local osSynthetic = GuideConfig_OS.SyntheticConfigById[widgetId]
  if osSynthetic then
    cfg = _CopySyntheticRow(osSynthetic)
  else
    cfg = cfg or GuideConfig.TableGuideWidgetConfig[widgetId]
  end
  if not cfg then
    return nil
  end
  local overrideName = GuideConfig_OS.WidgetNameOverrideById[widgetId]
  if not overrideName and not IsHD() then
    if GuideConfig_OS.IsMobileV2LoadoutGuideRemapActive() then
      overrideName = GuideConfig_OS.WidgetNameOverrideMobileV2LoadoutById[widgetId]
    end
    overrideName = overrideName or GuideConfig_OS.WidgetNameOverrideMobileById[widgetId]
  end
  if overrideName and overrideName ~= cfg.WidgetName then
    loginfo("[GuideConfig_OS] remap widgetId", widgetId, cfg.WidgetName, "->", overrideName)
    return _ShallowCopyCfg(cfg, overrideName)
  end
  return cfg
end

-- Original source @GuideConfig_OS.lua, lines 204-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig_OS][string:GetGuideClickConfig].<upvalue:_BuildClickCfgOverride>
GuideConfig_OS.GetGuideClickConfig = function(cfg, patch)
  local copy = {
    UIWidgetId = patch.UIWidgetId or cfg.UIWidgetId,
    UIWidgetIdForCalSizeAndPos = patch.UIWidgetIdForCalSizeAndPos ~= nil and patch.UIWidgetIdForCalSizeAndPos or cfg.UIWidgetIdForCalSizeAndPos
  }
  if patch.UIWidgetIdOnlyDisplay then
    copy.UIWidgetIdOnlyDisplay = patch.UIWidgetIdOnlyDisplay
  end
  setmetatable(copy, {__index = cfg})
  return copy
end

-- Original source @GuideConfig_OS.lua, lines 219-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig_OS][string:GetGuideClickConfig]
GuideConfig_OS.GetGuideClickConfig__L219_235 = function(clickId)
  local cfg = GuideConfig.TableGuideClickConfig[clickId]
  if not cfg or not GuideConfig_OS.IsWidgetRemapActive() then
    return cfg
  end
  local patch = GuideConfig_OS.ClickOverrideById[clickId]
  if not patch then
    return cfg
  end
  local copy = _BuildClickCfgOverride(cfg, patch)
  local idList = {}
  for _, wid in ipairs(copy.UIWidgetId or {}) do
    idList[#idList + 1] = tostring(wid)
  end
  loginfo("[GuideConfig_OS] GuideClick override", clickId, "UIWidgetId=", table.concat(idList, ","))
  return copy
end

-- Original source @GuideConfig_OS.lua, lines 254-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig_OS][string:ResolvePopWBPPath]
GuideConfig_OS.ResolvePopWBPPath = function(wbpName)
  if not REGION_OVERSEAS or not wbpName then
    return nil
  end
  if not DirectLoginLogic.IsV2() then
    return nil
  end
  return kOverseaWBPPathByName[wbpName]
end

return GuideConfig_OS
