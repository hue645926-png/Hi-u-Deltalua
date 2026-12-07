-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.ThemeHelperTool
-- Debug sources: @ThemeHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ThemeHelperTool = {}

-- Original source @ThemeHelperTool.lua, lines 6-30.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ThemeHelperTool][string:TryGetItemThemeResRow]
ThemeHelperTool.TryGetItemThemeResRow = function(themeID, itemID)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return nil
  end
  themeID = setdefault(themeID, EThemeIDType.CrossOver)
  themeID = tostring(themeID)
  if not UGPUserInterfaceUtil.IsThemeIDValid(themeID) then
    return nil
  end
  local ThemeItemConfig = Facade.TableManager:GetTable("Theme/ThemeItemConfig")
  if ThemeItemConfig == nil or not isvalid(ThemeItemConfig) then
    return nil
  end
  local themeIDStr = tostring(themeID)
  local itemIDStr = tostring(itemID)
  local itemThemeResRow = ThemeItemConfig:GetRowByTwoColumns("ThemeID", themeIDStr, "ItemID", itemIDStr)
  if itemThemeResRow == nil then
    local idClass = ItemHelperTool.GetCombinedTypeById(itemID)
    if idClass then
      local idClassStr = tostring(idClass)
      itemThemeResRow = ThemeItemConfig:GetRowByTwoColumns("ThemeID", themeIDStr, "ItemID", idClassStr)
    end
  end
  return itemThemeResRow
end

-- Original source @ThemeHelperTool.lua, lines 32-41.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ThemeHelperTool][string:TryGetItemThemeIDRow]
ThemeHelperTool.TryGetItemThemeIDRow = function(itemID)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return nil
  end
  local itemThemeIDRow = Facade.TableManager:GetRowByKey("Theme/ThemeItemMapConfig", tostring(itemID))
  if itemThemeIDRow and itemThemeIDRow.ThemeID and UGPUserInterfaceUtil.IsThemeIDValid(itemThemeIDRow.ThemeID) then
    return itemThemeIDRow
  end
  return nil
end

-- Original source @ThemeHelperTool.lua, lines 43-52.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ThemeHelperTool][string:TryGetItemMapThemeID]
ThemeHelperTool.TryGetItemMapThemeID = function(itemID)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return nil
  end
  local itemThemeIDRow = Facade.TableManager:GetRowByKey("Theme/ThemeItemMapConfig", tostring(itemID))
  if itemThemeIDRow and itemThemeIDRow.ThemeID and UGPUserInterfaceUtil.IsThemeIDValid(itemThemeIDRow.ThemeID) then
    return itemThemeIDRow.ThemeID
  end
  return nil
end

-- Original source @ThemeHelperTool.lua, lines 54-65.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ThemeHelperTool][string:CheckIsThemeItemById]
ThemeHelperTool.CheckIsThemeItemById = function(itemID)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return false
  end
  if itemID then
    local itemThemeIDRow = Facade.TableManager:GetRowByKey("Theme/ThemeItemMapConfig", tostring(itemID))
    if itemThemeIDRow and itemThemeIDRow.ThemeID and UGPUserInterfaceUtil.IsThemeIDValid(itemThemeIDRow.ThemeID) then
      return true
    end
  end
  return false
end

-- Original source @ThemeHelperTool.lua, lines 67-78.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ThemeHelperTool][string:CheckIsThemeItem]
ThemeHelperTool.CheckIsThemeItem = function(item)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return false
  end
  if item then
    local itemThemeIDRow = Facade.TableManager:GetRowByKey("Theme/ThemeItemMapConfig", tostring(item.id))
    if itemThemeIDRow and itemThemeIDRow.ThemeID and UGPUserInterfaceUtil.IsThemeIDValid(itemThemeIDRow.ThemeID) then
      return true
    end
  end
  return false
end

return ThemeHelperTool
