-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Util.UIThemeUtil
-- Debug sources: @UIThemeUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIThemeUtil = {}

-- Original source @UIThemeUtil.lua, lines 14-36.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIThemeUtil][string:CheckIfAutoApplyTheme]
UIThemeUtil.CheckIfAutoApplyTheme = function(commonCaller)
  if ULAI.IsSubClassOf(commonCaller, UDFCommonTabWidget) or ULAI.IsSubClassOf(commonCaller, UDFCommonCheckButton) then
    commonCaller.OnApplyThemeIDChanged = UIThemeUtil.OnApplyThemeIDChanged_CommonCheckButton
  elseif ULAI.IsSubClassOf(commonCaller, UDFCommonButton) then
    commonCaller.OnApplyThemeIDChanged = UIThemeUtil.OnApplyThemeIDChanged_CommonButton
  elseif ULAI.IsSubClassOf(commonCaller, UDFCommonPopWindow) then
    commonCaller.OnApplyThemeIDChanged = UIThemeUtil.OnApplyThemeIDChanged_CommonPopWindowV2
  elseif ULAI.IsSubClassOf(commonCaller, UDFThemeImage) then
    commonCaller.OnApplyThemeIDChanged = UIThemeUtil.OnApplyThemeIDChanged_ThemeImage
  elseif ULAI.IsSubClassOf(commonCaller, UDFThemeShadowImage) then
    commonCaller.OnApplyThemeIDChanged = UIThemeUtil.OnApplyThemeIDChanged_ThemeShadowImage
  elseif ULAI.IsSubClassOf(commonCaller, ULuaUIBaseView) then
    commonCaller.OnApplyThemeIDChanged = UIThemeUtil.OnApplyThemeIDChanged_LuaUIBaseView
  end
  commonCaller.SetIsAutoApplyThemeID = UIThemeUtil.SetIsAutoApplyThemeID
  if commonCaller.bAutoApplyThemeID then
    local themeID = Facade.UIManager:GetAutoApplyThemeID()
    commonCaller:OnApplyThemeIDChanged(themeID)
    if Facade.UIManager.Events.evtApplyThemeIDChanged then
      commonCaller:AddLuaEvent(Facade.UIManager.Events.evtApplyThemeIDChanged, commonCaller.OnApplyThemeIDChanged, commonCaller)
    end
  end
end

-- Original source @UIThemeUtil.lua, lines 38-47.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIThemeUtil][string:CheckCallerValid]
UIThemeUtil.CheckCallerValid = function(commonCaller)
  if not iscppvalid(commonCaller) then
    if commonCaller.RemoveAllLuaEvent then
      commonCaller:RemoveAllLuaEvent()
    end
    return false
  else
    return true
  end
end

-- Original source @UIThemeUtil.lua, lines 50-74.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIThemeUtil][string:OnApplyThemeIDChanged_CommonButton]
UIThemeUtil.OnApplyThemeIDChanged_CommonButton = function(commonBtnCaller, themeID)
  if not UIThemeUtil.CheckCallerValid(commonBtnCaller) then
    return
  end
  if themeID == NONE_THEME_ID then
    if commonBtnCaller.ClearThemeStyle then
      commonBtnCaller:ClearThemeStyle()
    end
    return
  elseif commonBtnCaller.AutoPresetStyleType and (commonBtnCaller.AutoPresetStyleType == EDFButtonPresetStyleType.ThemeV1 or commonBtnCaller.AutoPresetStyleType == EDFButtonPresetStyleType.ThemeV2 or commonBtnCaller.AutoPresetStyleType == EDFButtonPresetStyleType.ThemeV3 or commonBtnCaller.AutoPresetStyleType == EDFButtonPresetStyleType.ThemeV4) then
    local themeIDStr = tostring(themeID)
    if commonBtnCaller.SetThemeStyleByID then
      commonBtnCaller:SetThemeStyleByID(commonBtnCaller.AutoPresetStyleType, themeIDStr)
    end
    return
  end
  logerror("[AutoApplyTheme] DFCommonButtonOnly:OnApplyThemeIDChanged(themeID) 当前需要自动切换主题的通用UI所配置的主题类型错误! 必须为ThemeV1||ThemeV2||ThemeV3||ThemeV4", commonBtnCaller)
end

-- Original source @UIThemeUtil.lua, lines 76-107.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIThemeUtil][string:OnApplyThemeIDChanged_CommonCheckButton]
UIThemeUtil.OnApplyThemeIDChanged_CommonCheckButton = function(commonCheckBtnCaller, themeID)
  if not UIThemeUtil.CheckCallerValid(commonCheckBtnCaller) then
    return
  end
  if themeID == NONE_THEME_ID then
    if commonCheckBtnCaller.ClearThemeStyle then
      commonCheckBtnCaller:ClearThemeStyle()
    end
    return
  elseif commonCheckBtnCaller.AutoPresetStyleType and (commonCheckBtnCaller.AutoPresetStyleType == EDFCheckButtonPresetStyleType.ThemeV1 or commonCheckBtnCaller.AutoPresetStyleType == EDFCheckButtonPresetStyleType.ThemeV2 or commonCheckBtnCaller.AutoPresetStyleType == EDFCheckButtonPresetStyleType.ThemeV3 or commonCheckBtnCaller.AutoPresetStyleType == EDFCheckButtonPresetStyleType.ThemeV4) then
    local themeIDStr = tostring(themeID)
    if commonCheckBtnCaller.SetThemeStyleByID then
      commonCheckBtnCaller:SetThemeStyleByID(commonCheckBtnCaller.AutoPresetStyleType, themeIDStr)
    end
    if ULAI.IsSubClassOf(commonCheckBtnCaller, UDFCommonTabWidget) then
      logwarning("DFCommonButtonOnly:OnApplyThemeIDChanged(themeID) 当前页签组切换主题为", commonCheckBtnCaller, themeID)
    end
    return
  end
  if ULAI.IsSubClassOf(commonCheckBtnCaller, UDFCommonTabWidget) then
    logerror("[AutoApplyTheme] DFCommonCheckButtonOnly:OnApplyThemeIDChanged(themeID) 当前需要自动切换主题的页签组所配置的主题类型错误! 必须为ThemeV1||ThemeV2||ThemeV3||ThemeV4", commonCheckBtnCaller)
  else
    logerror("[AutoApplyTheme] DFCommonCheckButtonOnly:OnApplyThemeIDChanged(themeID) 当前需要自动切换主题的通用UI所配置的主题类型错误! 必须为ThemeV1||ThemeV2||ThemeV3||ThemeV4", commonCheckBtnCaller)
  end
end

-- Original source @UIThemeUtil.lua, lines 109-123.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIThemeUtil][string:OnApplyThemeIDChanged_CommonPopWindowV2]
UIThemeUtil.OnApplyThemeIDChanged_CommonPopWindowV2 = function(commonPopWindowV2Caller, themeID)
  if not UIThemeUtil.CheckCallerValid(commonPopWindowV2Caller) then
    return
  end
  if themeID == NONE_THEME_ID then
    if commonPopWindowV2Caller.ClearThemeStyle then
      commonPopWindowV2Caller:ClearThemeStyle()
    end
  else
    local themeIDStr = tostring(themeID)
    if commonPopWindowV2Caller.SetThemeStyleByID then
      commonPopWindowV2Caller:SetThemeStyleByID(EDFCommonPopWindowStyleType.ThemeV1, themeIDStr)
    end
  end
end

-- Original source @UIThemeUtil.lua, lines 125-135.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIThemeUtil][string:OnApplyThemeIDChanged_ThemeImage]
UIThemeUtil.OnApplyThemeIDChanged_ThemeImage = function(themeImageCaller, themeID)
  if not UIThemeUtil.CheckCallerValid(themeImageCaller) then
    return
  end
  local themeIDStr = tostring(themeID)
  if themeImageCaller.SetThemeID then
    themeImageCaller:SetThemeID(themeIDStr, true)
  else
    logerror("[AutoApplyTheme] UIThemeUtil.OnApplyThemeIDChanged_ThemeImage themeImageCaller is valid")
  end
end

-- Original source @UIThemeUtil.lua, lines 137-147.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIThemeUtil][string:OnApplyThemeIDChanged_ThemeShadowImage]
UIThemeUtil.OnApplyThemeIDChanged_ThemeShadowImage = function(themeShadowImageCaller, themeID)
  if not UIThemeUtil.CheckCallerValid(themeShadowImageCaller) then
    return
  end
  local themeIDStr = tostring(themeID)
  if themeShadowImageCaller.SetThemeID then
    themeShadowImageCaller:SetThemeID(themeIDStr, true)
  else
    logerror("[AutoApplyTheme] UIThemeUtil.OnApplyThemeIDChanged_ThemeImage themeShadowImageCaller is valid")
  end
end

-- Original source @UIThemeUtil.lua, lines 149-159.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIThemeUtil][string:OnApplyThemeIDChanged_LuaUIBaseView]
UIThemeUtil.OnApplyThemeIDChanged_LuaUIBaseView = function(luaUIBaseViewCaller, themeID)
  if not UIThemeUtil.CheckCallerValid(luaUIBaseViewCaller) then
    return
  end
  local themeIDStr = tostring(themeID)
  if luaUIBaseViewCaller.UpdateThemeIDOnly then
    luaUIBaseViewCaller:UpdateThemeIDOnly(themeIDStr)
  else
    logerror("[AutoApplyTheme] UIThemeUtil.OnApplyThemeIDChanged_LuaUIBaseView luaUIBaseViewCaller is valid")
  end
end

-- Original source @UIThemeUtil.lua, lines 161-178.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIThemeUtil][string:SetIsAutoApplyThemeID]
UIThemeUtil.SetIsAutoApplyThemeID = function(commonCaller, bAutoApplyThemeID)
  if commonCaller.bAutoApplyThemeID ~= bAutoApplyThemeID then
    if not type(bAutoApplyThemeID) == "boolean" then
      bAutoApplyThemeID = false
    end
    commonCaller:SetCppValue("bAutoApplyThemeID", bAutoApplyThemeID)
    if not bAutoApplyThemeID then
      Facade.UIManager.Events.evtApplyThemeIDChanged:RemoveListener(commonCaller.OnApplyThemeIDChanged, commonCaller)
      if commonCaller.ClearThemeStyle then
        commonCaller:ClearThemeStyle()
      end
    else
      local themeID = Facade.UIManager:GetAutoApplyThemeID()
      commonCaller:OnApplyThemeIDChanged(themeID)
      commonCaller:AddLuaEvent(Facade.UIManager.Events.evtApplyThemeIDChanged, commonCaller.OnApplyThemeIDChanged, commonCaller)
    end
  end
end

return UIThemeUtil
