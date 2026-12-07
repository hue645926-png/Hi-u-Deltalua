-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Color.ColorManager
-- Debug sources: @ColorManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ColorManager = {}

-- Original source @ColorManager.lua, lines 15-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:Ctor]
ColorManager.Ctor = function(self)
  loginfo("ColorManager:Ctor")
  self._cachedLinerColorMap = {}
  self._cachedSlateColorMap = {}
  self._cachedImageColorKey2RowName = {}
  self._cachedTextColorKey2RowName = {}
end

-- Original source @ColorManager.lua, lines 57-63.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:Destroy]
ColorManager.Destroy = function(self)
  loginfo("ColorManager:Destroy")
  self._cachedLinerColorMap = {}
  self._cachedSlateColorMap = {}
  self._cachedImageColorKey2RowName = {}
  self._cachedTextColorKey2RowName = {}
end

-- Original source @ColorManager.lua, lines 65-71.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetLinerColor]
ColorManager.GetLinerColor = function(self, colorKey, opacity)
  local rowName = self:GetLinerRowNameByColorKey(colorKey)
  if rowName ~= "" then
    return self:GetLinerColorByRowName(rowName, opacity)
  end
  return FLinearColor()
end

-- Original source @ColorManager.lua, lines 74-91.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetLinerColorByRowName]
ColorManager.GetLinerColorByRowName = function(self, rowName, opacity)
  rowName = setdefault(rowName, "")
  opacity = setdefault(opacity, -1)
  if rowName ~= "" then
    local key = rowName .. "_" .. opacity
    if self._cachedLinerColorMap[key] ~= nil then
      return self._cachedLinerColorMap[key]
    else
      local linerColor = self:GetDefaultLinerColorByRowName(rowName)
      if opacity ~= -1 then
        linerColor.A = opacity
      end
      self._cachedLinerColorMap[key] = linerColor
      return self._cachedLinerColorMap[key]
    end
  end
  return FLinearColor()
end

-- Original source @ColorManager.lua, lines 93-99.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetSlateColor]
ColorManager.GetSlateColor = function(self, colorKey, opacity)
  local rowName = self:GetSlateRowNameByColorKey(colorKey)
  if rowName ~= "" then
    return self:GetSlateColorByRowName(rowName, opacity)
  end
  return FSlateColor()
end

-- Original source @ColorManager.lua, lines 102-124.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetSlateColorByRowName]
ColorManager.GetSlateColorByRowName = function(self, rowName, opacity, bTextUseConsoleColor)
  rowName = setdefault(rowName, "")
  opacity = setdefault(opacity, -1)
  bTextUseConsoleColor = setdefault(bTextUseConsoleColor, false)
  if rowName ~= "" then
    local key = rowName .. "_" .. opacity
    if self._cachedSlateColorMap[key] ~= nil then
      return self._cachedSlateColorMap[key]
    else
      local originSlateColor = self:GetDefaultSlateColorByRowName(rowName, bTextUseConsoleColor)
      if opacity ~= -1 then
        local linerColor = FLinearColor(self:GetHexBySlateColor(originSlateColor))
        linerColor.A = opacity
        local slateColor = FSlateColor(linerColor)
        self._cachedSlateColorMap[key] = slateColor
      else
        self._cachedSlateColorMap[key] = originSlateColor
      end
      return self._cachedSlateColorMap[key]
    end
  end
  return FSlateColor()
end

-- Original source @ColorManager.lua, lines 129-133.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetTextColorInfoByKey]
ColorManager.GetTextColorInfoByKey = function(self, colorKey)
  if colorKey and self._cachedSlateColorInfo then
    return self._cachedSlateColorInfo[colorKey]
  end
end

-- Original source @ColorManager.lua, lines 135-140.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetTextColorOutlineSetting]
ColorManager.GetTextColorOutlineSetting = function(self, colorKey)
  local colorInfo = self:GetTextColorInfoByKey(colorKey)
  if colorInfo then
    return colorInfo.outlineSetting
  end
end

-- Original source @ColorManager.lua, lines 142-147.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetTextColorShadowOffset]
ColorManager.GetTextColorShadowOffset = function(self, colorKey)
  local colorInfo = self:GetTextColorInfoByKey(colorKey)
  if colorInfo then
    return colorInfo.shadowOffset
  end
end

-- Original source @ColorManager.lua, lines 149-154.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetTextColorShadowColorAndOpacity]
ColorManager.GetTextColorShadowColorAndOpacity = function(self, colorKey)
  local colorInfo = self:GetTextColorInfoByKey(colorKey)
  if colorInfo then
    return colorInfo.shadowColorAndOpacity
  end
end

-- Original source @ColorManager.lua, lines 156-161.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetTextColormargin]
ColorManager.GetTextColormargin = function(self, colorKey)
  local colorInfo = self:GetTextColorInfoByKey(colorKey)
  if colorInfo then
    return colorInfo.margin
  end
end

-- Original source @ColorManager.lua, lines 163-168.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetTextColorLineHeightPercentage]
ColorManager.GetTextColorLineHeightPercentage = function(self, colorKey)
  local colorInfo = self:GetTextColorInfoByKey(colorKey)
  if colorInfo then
    return colorInfo.lineHeightPercentage
  end
end

-- Original source @ColorManager.lua, lines 173-191.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetLinerRowNameByColorKey]
ColorManager.GetLinerRowNameByColorKey = function(self, colorKey)
  colorKey = setdefault(colorKey, "")
  if colorKey ~= "" then
    if self._cachedImageColorKey2RowName[colorKey] then
      return self._cachedImageColorKey2RowName[colorKey]
    end
    local linerColorConfigTable = Facade.TableManager:GetTable("ColorStyleTable_Image")
    if linerColorConfigTable then
      for k, v in pairs(linerColorConfigTable) do
        if v.ColorKey == colorKey then
          self._cachedImageColorKey2RowName[colorKey] = k
          return k
        end
      end
    end
  end
  return ""
end

-- Original source @ColorManager.lua, lines 193-210.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetSlateRowNameByColorKey]
ColorManager.GetSlateRowNameByColorKey = function(self, colorKey)
  colorKey = setdefault(colorKey, "")
  if colorKey ~= "" then
    if self._cachedTextColorKey2RowName[colorKey] then
      return self._cachedTextColorKey2RowName[colorKey]
    end
    local slateColorConfigTable = Facade.TableManager:GetTable("ColorStyleTable_Text")
    if slateColorConfigTable then
      for k, v in pairs(slateColorConfigTable) do
        if v.ColorKey == colorKey then
          self._cachedTextColorKey2RowName[colorKey] = k
          return k
        end
      end
    end
  end
  return ""
end

-- Original source @ColorManager.lua, lines 212-218.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetDefaultLinerColorByRowName]
ColorManager.GetDefaultLinerColorByRowName = function(self, rowName)
  local linerColorConfigTable = Facade.TableManager:GetTable("ColorStyleTable_Image")
  if linerColorConfigTable[rowName] then
    return linerColorConfigTable[rowName].ColorAndOpacity
  end
  return FLinearColor()
end

-- Original source @ColorManager.lua, lines 220-231.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetDefaultSlateColorByRowName]
ColorManager.GetDefaultSlateColorByRowName = function(self, rowName, bTextUseConsoleColor)
  bTextUseConsoleColor = setdefault(bTextUseConsoleColor, false)
  local slateColorConfigTable = Facade.TableManager:GetTable("ColorStyleTable_Text")
  if slateColorConfigTable[rowName] then
    if bTextUseConsoleColor and IsConsole() and slateColorConfigTable[rowName].bEnableConsoleColor then
      return slateColorConfigTable[rowName].ColorAndOpacity_Console
    else
      return slateColorConfigTable[rowName].ColorAndOpacity
    end
  end
  return FSlateColor()
end

-- Original source @ColorManager.lua, lines 234-237.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetHexByKey]
ColorManager.GetHexByKey = function(self, colorKey)
  local linerColor = self:_GetLinerColorByKey(colorKey)
  self:GetHexByLinerColor(linerColor)
end

-- Original source @ColorManager.lua, lines 239-248.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetHexByLinerColor]
ColorManager.GetHexByLinerColor = function(self, linerColor)
  if linerColor then
    local myColor = linerColor:ToFColor(false)
    if myColor then
      return myColor:ToHex()
    else
      return nil
    end
  end
end

-- Original source @ColorManager.lua, lines 250-254.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Color.ColorManager][string:GetHexBySlateColor]
ColorManager.GetHexBySlateColor = function(self, slateColor)
  if slateColor then
    return self:GetHexByLinerColor(slateColor:GetSpecifiedColor())
  end
end

return ColorManager
