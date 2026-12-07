-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic
-- Debug sources: @UIManager_ThemeLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_ThemeLogic = {}

-- Original source @UIManager_ThemeLogic.lua, lines 15-18.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic][string:Ctor]
UIManager_ThemeLogic.Ctor = function(self)
  self._autoApplyThemeID = NONE_THEME_ID
  self._curApplyThemeIDChangeReason = EApplyThemeIDChangeReason.None
end

-- Original source @UIManager_ThemeLogic.lua, lines 23-37.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic][string:SetAutoApplyThemeID]
UIManager_ThemeLogic.SetAutoApplyThemeID = function(self, themeID, eApplyThemeIDChangeReason)
  eApplyThemeIDChangeReason = setdefault(eApplyThemeIDChangeReason, EApplyThemeIDChangeReason.TabSelection)
  themeID = tostring(themeID)
  if self._autoApplyThemeID ~= themeID then
    if not UGPUserInterfaceUtil.IsThemeIDValid(themeID) then
      themeID = NONE_THEME_ID
    end
    local bLoadDefault = themeID == NONE_THEME_ID
    if self:ShouldThemeReasonCover(bLoadDefault, eApplyThemeIDChangeReason) then
      self._autoApplyThemeID = themeID
      self.Events.evtApplyThemeIDChanged:Invoke(themeID)
      logwarning("[AutoApplyTheme] UIManager:SetAutoApplyThemeID(themeID) 主题切换了", themeID)
    end
  end
end

-- Original source @UIManager_ThemeLogic.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic][string:ResetAutoApplyThemeID]
UIManager_ThemeLogic.ResetAutoApplyThemeID = function(self)
  self:SetAutoApplyThemeID(NONE_THEME_ID, EApplyThemeIDChangeReason.Superuser)
end

-- Original source @UIManager_ThemeLogic.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic][string:GetAutoApplyThemeID]
UIManager_ThemeLogic.GetAutoApplyThemeID = function(self)
  return self._autoApplyThemeID
end

-- Original source @UIManager_ThemeLogic.lua, lines 55-68.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic][string:ShouldThemeReasonCover]
UIManager_ThemeLogic.ShouldThemeReasonCover = function(self, bLoadDefault, eApplyThemeIDChangeReason)
  eApplyThemeIDChangeReason = setdefault(eApplyThemeIDChangeReason, EApplyThemeIDChangeReason.TabSelection)
  if eApplyThemeIDChangeReason <= self._curApplyThemeIDChangeReason then
    loginfo("[AutoApplyTheme] ---------- ShouldThemeReasonCover, eApplyThemeIDChangeReason", __DebugOnly_ApplyThemeIDChangeReason(eApplyThemeIDChangeReason), "bLoadDefault", bLoadDefault)
    if bLoadDefault then
      self:SetAutoThemeIDReason(EApplyThemeIDChangeReason.None)
    else
      self:SetAutoThemeIDReason(eApplyThemeIDChangeReason)
    end
    return true
  end
  logerror("[AutoApplyTheme] ---------- 当前主题操作无法被低优先级原因打断 ShouldThemeReasonCover, eApplyThemeIDChangeReason", __DebugOnly_ApplyThemeIDChangeReason(eApplyThemeIDChangeReason), "bLoadDefault", bLoadDefault)
  return false
end

-- Original source @UIManager_ThemeLogic.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic][string:SetAutoThemeIDReason]
UIManager_ThemeLogic.SetAutoThemeIDReason = function(self, eApplyThemeIDChangeReason)
  self._curApplyThemeIDChangeReason = setdefault(eApplyThemeIDChangeReason, EApplyThemeIDChangeReason.None)
end

-- Original source @UIManager_ThemeLogic.lua, lines 75-76.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic][string:Destroy]
UIManager_ThemeLogic.Destroy = function(self)
end

return UIManager_ThemeLogic
