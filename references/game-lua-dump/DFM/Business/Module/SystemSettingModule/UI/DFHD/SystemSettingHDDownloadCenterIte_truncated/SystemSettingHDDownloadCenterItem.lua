-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterIte<truncated>
-- Debug sources: @SystemSettingHDDownloadCenterItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDDownloadCenterIte_truncated = {}

-- Original source @SystemSettingHDDownloadCenterItem.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterIte<truncated>][string:Ctor]
SystemSettingHDDownloadCenterIte_truncated.Ctor = function(self)
  self._wtExpansionPackCategoryScrollGridBox = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_22", self._OnGetListCount, self._OnProcessListWidget)
  self._wtExpansionPackCategoryTitle = self:Wnd("wtDFTextBlockTitle_2", UITextBlock)
  self._curCategoryTableData = {}
end

-- Original source @SystemSettingHDDownloadCenterItem.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterIte<truncated>][string:OnOpen]
SystemSettingHDDownloadCenterIte_truncated.OnOpen = function(self)
end

-- Original source @SystemSettingHDDownloadCenterItem.lua, lines 28-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterIte<truncated>][string:SetShowCategory]
SystemSettingHDDownloadCenterIte_truncated.SetShowCategory = function(self, showCategory)
  loginfo("SystemSettingHDDownloadCenterItem:SetShowCategory" .. showCategory)
  local categories = Module.ExpansionPackCoordinator:GetExpansionPackTableDataList()
  self._curCategoryTableData = categories[showCategory]
  if self._curCategoryTableData then
    loginfo("self.curCategoryItemsList")
    LogUtil.LogTable(self._curCategoryTableData)
    self._wtExpansionPackCategoryTitle:SetText(self._curCategoryTableData.CategoryTitle)
    self._wtExpansionPackCategoryScrollGridBox:RefreshVisibleItems()
  end
end

-- Original source @SystemSettingHDDownloadCenterItem.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterIte<truncated>][string:_OnGetListCount]
SystemSettingHDDownloadCenterIte_truncated.OnGetListCount = function(self)
  return #self._curCategoryTableData.Quests
end

-- Original source @SystemSettingHDDownloadCenterItem.lua, lines 44-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDDownloadCenterIte<truncated>][string:_OnProcessListWidget]
SystemSettingHDDownloadCenterIte_truncated.OnProcessListWidget = function(self, position, itemWidget)
  loginfo("SystemSettingHDDownloadCenterItem:OnProcessCostListWidget", position, itemWidget)
  local item = self._curCategoryTableData.Quests[position + 1]
  loginfo("item")
  LogUtil.LogTable(item)
  if item then
    itemWidget:InitItem(item.QuestID)
  else
    logerror("SystemSettingHDDownloadCenterItem:Missing item info for position", position)
  end
end

return SystemSettingHDDownloadCenterIte_truncated
