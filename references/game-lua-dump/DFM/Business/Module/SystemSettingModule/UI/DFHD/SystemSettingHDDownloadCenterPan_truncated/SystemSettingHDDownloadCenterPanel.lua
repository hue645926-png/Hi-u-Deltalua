-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>
-- Debug sources: @SystemSettingHDDownloadCenterPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDDownloadCenterPan_truncated = {}

-- Original source @SystemSettingHDDownloadCenterPanel.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>][string:Ctor]
SystemSettingHDDownloadCenterPan_truncated.Ctor = function(self)
  self:_BindWidget()
end

-- Original source @SystemSettingHDDownloadCenterPanel.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>][string:_BindWidget]
SystemSettingHDDownloadCenterPan_truncated.BindWidget = function(self)
  self._wtDownloadScrollBox = UIUtil.WndWaterfallScrollBox(self, "DFWaterfallScrollView_64", self._OnGetDownloadTypeCount, self._OnProcessDownloadTypeWidget)
  self._wtDownloadScrollBox:RefreshAllItems()
  loginfo("SystemSettingHDDownloadCenterPanel:_OnGetDownloadTypeCount:" .. Module.ExpansionPackCoordinator:GetExpansionPackTableDataListCnt())
end

-- Original source @SystemSettingHDDownloadCenterPanel.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>][string:OnOpen]
SystemSettingHDDownloadCenterPan_truncated.OnOpen = function(self)
  loginfo("SystemSettingHDDownloadCenterPanel:OnOpen")
end

-- Original source @SystemSettingHDDownloadCenterPanel.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>][string:OnShowBegin]
SystemSettingHDDownloadCenterPan_truncated.OnShowBegin = function(self)
  self:_InitializeGamepadFeature()
end

-- Original source @SystemSettingHDDownloadCenterPanel.lua, lines 38-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>][string:OnHide]
SystemSettingHDDownloadCenterPan_truncated.OnHide = function(self)
end

-- Original source @SystemSettingHDDownloadCenterPanel.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>][string:OnHideBegin]
SystemSettingHDDownloadCenterPan_truncated.OnHideBegin = function(self)
  self:_DisableGamepadFeature()
end

-- Original source @SystemSettingHDDownloadCenterPanel.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>][string:_OnGetDownloadTypeCount]
SystemSettingHDDownloadCenterPan_truncated.OnGetDownloadTypeCount = function(self)
  return Module.ExpansionPackCoordinator:GetExpansionPackTableDataListCnt()
end

-- Original source @SystemSettingHDDownloadCenterPanel.lua, lines 52-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>][string:_OnProcessDownloadTypeWidget]
SystemSettingHDDownloadCenterPan_truncated.OnProcessDownloadTypeWidget = function(self, position, itemWidget)
  loginfo("SystemSettingHDDownloadCenterPanel:_OnProcessDownloadTypeWidget" .. position)
  local categories = Module.ExpansionPackCoordinator:GetExpansionPackTableDataList()
  local curCategory
  local idx = 1
  for k, v in pairs(categories) do
    if v then
      if idx == position then
        curCategory = k
      end
      idx = idx + 1
    end
  end
  loginfo("curCategory:" .. curCategory)
  if curCategory then
    itemWidget:SetShowCategory(curCategory)
  end
end

-- Original source @SystemSettingHDDownloadCenterPanel.lua, lines 71-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>][string:_InitializeGamepadFeature]
SystemSettingHDDownloadCenterPan_truncated.InitializeGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if not self._wtNavGroup then
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtDownloadScrollBox, self, "Hittest")
    if self._wtNavGroup then
      self._wtNavGroup:AddNavWidgetToArray(self._wtDownloadScrollBox)
      self._wtNavGroup:SetScrollRecipient(self._wtDownloadScrollBox)
      self._wtNavGroup:MarkIsStackControlGroup()
    end
  end
  WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
end

-- Original source @SystemSettingHDDownloadCenterPanel.lua, lines 86-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterPan<truncated>][string:_DisableGamepadFeature]
SystemSettingHDDownloadCenterPan_truncated.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtNavGroup then
    self._wtNavGroup = nil
    WidgetUtil.RemoveNavigationGroup(self)
  end
end

return SystemSettingHDDownloadCenterPan_truncated
