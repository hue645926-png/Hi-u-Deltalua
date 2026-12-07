-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>
-- Debug sources: @SystemSettingHDDropDownItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDDropDownIt_truncated = {}

-- Original source @SystemSettingHDDropDownItem.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:Ctor]
SystemSettingHDDropDownIt_truncated.Ctor = function(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
  self.evtOnOptionChanged = LuaEvent:NewIns("evtOnOptionChanged")
  self._colorTableName = nil
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 27-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:OnOpen]
SystemSettingHDDropDownIt_truncated.OnOpen = function(self)
  SystemSettingHDBaseItem.OnOpen(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
  if self.Color then
    self._wtDropDown = UIUtil.WndDropDownBox(self, "WBP_DFTabGroupDroColorDownBox_Pc", self._OnOptionChanged)
    self._wtDropDown:Event("OnDropDownBoxProcessItemWidget", self._OnProcessColorWidget, self)
  else
    self._wtDropDown = UIUtil.WndDropDownBox(self, "WBP_DFTabGroupDroDownBox_Pc", self._OnOptionChanged)
  end
  if self._wtDropDown.MenuAnchor then
    self._wtDropDown:Event("PostOnMenuOpenChanged_GamepadUsed", self._OnDropDownBoxOpenStateChanged, self)
  end
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 43-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:OnShowBegin]
SystemSettingHDDropDownIt_truncated.OnShowBegin = function(self)
  SystemSettingHDBaseItem.OnShowBegin(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
  self._curIndex = CommonSettingLogicHD.GetDataByID(self.ID)
  local row = SettingDataTableLogicHD.GetDataTableRow(self.ID)
  if row then
    self._curIndex = math.floor(self._curIndex - row.Min)
  end
  local Items = CommonSettingLogicHD.GetDropDownOptionsByID(self.ID)
  if self.Color then
    Items = {}
    local tablename = self._colorTableName or "ColorHitEffect"
    local color_table = Facade.TableManager:GetTable(tablename)
    for i, v in pairs(color_table) do
      table.insert(Items, 1, v.ColorKey)
    end
    table.sort(Items, function(a, b)
      return a < b
    end)
    if tablename == "ColorHitEffect" and Server.SDKInfoServer:IsRegionVietnam() then
      table.remove(Items, 1)
      if self._curIndex == 0 then
        self:_OnOptionChanged(3, 0)
      end
    end
  end
  UIUtil.InitDropDownBox(self._wtDropDown, Items, {}, self._curIndex)
  if self.Color then
    if self._colorTableName then
      self._wtDropDown.DFCommonCheckButton:BP_SetColorName(self._colorTableName)
    end
    self._wtDropDown.DFCommonCheckButton:SetColor(self._curIndex)
  end
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 90-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:_OnOptionChanged]
SystemSettingHDDropDownIt_truncated.OnOptionChanged = function(self, curIndex, lastIndex)
  if Server.SDKInfoServer:IsRegionVietnam() and self.Color then
    curIndex = curIndex + 1
  end
  if IsXboxSeries() and self.ID == "CrossplayType" and curIndex ~= lastIndex and not Server.PlatformPrivilegeServer._hasCheckedPlatformPrivileges then
    self._wtDropDown:SetTabIndex(lastIndex, false)
    self._wtDropDown.__cppinst:RefreshDropDownBox(false)
    return
  end
  local row = SettingDataTableLogicHD.GetDataTableRow(self.ID)
  if row then
    curIndex = math.floor(curIndex + row.Min)
  end
  self._curIndex = curIndex
  CommonSettingLogicHD.UpdateHoveringDropDownItem(self.ID, self._curIndex, true)
  CommonSettingLogicHD.SetDataByID(self.ID, curIndex)
  if self.Color then
    self._wtDropDown.DFCommonCheckButton:SetColor(curIndex)
  end
  self.evtOnOptionChanged:Invoke(curIndex, lastIndex)
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 123-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:OnReloadSetting]
SystemSettingHDDropDownIt_truncated.OnReloadSetting = function(self)
  self._curIndex = CommonSettingLogicHD.GetDataByID(self.ID)
  local row = SettingDataTableLogicHD.GetDataTableRow(self.ID)
  if row then
    self._curIndex = math.floor(self._curIndex - row.Min)
  end
  self._curIndex = math.max(0, self._curIndex)
  self._wtDropDown:SetTabIndex(self._curIndex, false)
  if Server.SDKInfoServer:IsRegionVietnam() and self.Color then
    self._curIndex = 4
    self._wtDropDown:SetTabIndex(4, false)
    CommonSettingLogicHD.SetDataByID(self.ID, 4)
  end
  if self.Color then
    self._wtDropDown.DFCommonCheckButton:SetColor(self._curIndex)
  end
  self._wtDropDown.__cppinst:RefreshDropDownBox(false)
  CommonSettingLogicHD.UpdateHoveringDropDownItem(self.ID, self._curIndex, true)
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 147-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:_OnDropDownBoxOpenStateChanged]
SystemSettingHDDropDownIt_truncated.OnDropDownBoxOpenStateChanged = function(self, bOpen)
  if bOpen then
    Module.SystemSetting.Field:SetIsDescriptionPanelLocked(true)
    self:_RegisterNavGroup()
    self:_InitShortCuts()
  else
    Module.SystemSetting.Field:SetIsDescriptionPanelLocked(false)
    if not self:IsHovered() then
      CommonSettingLogicHD.RemoveDesc()
    end
    self:_RemoveNavGroup()
    self:_RemoveShortCusts()
    CommonSettingLogicHD.UpdateHoveringDropDownItem(self.ID, self._curIndex, true)
  end
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 168-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:OnClose]
SystemSettingHDDropDownIt_truncated.OnClose = function(self)
  if self._wtDropDown and self._wtDropDown.MenuAnchor then
    self._wtDropDown:RemoveEvent("PostOnMenuOpenChanged_GamepadUsed")
  end
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 174-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:OnHide]
SystemSettingHDDropDownIt_truncated.OnHide = function(self)
  SystemSettingHDBaseItem.OnHide(self)
  self:_RemoveNavGroup()
  self:_RemoveShortCusts()
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 181-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:_RegisterNavGroup]
SystemSettingHDDropDownIt_truncated.RegisterNavGroup = function(self)
  if not self._NavGroup then
    if self._wtDropDown and self._wtDropDown.ScrollGridBox and not self._NavGroup then
      self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtDropDown.ScrollGridBox, self, "Hittest")
    end
    if self._NavGroup then
      self._NavGroup:AddNavWidgetToArray(self._wtDropDown.ScrollGridBox)
      self._NavGroup:SetScrollRecipient(self._wtDropDown.ScrollGridBox)
      self._NavGroup:MarkIsStackControlGroup()
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
    end
  end
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 198-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:_RemoveNavGroup]
SystemSettingHDDropDownIt_truncated.RemoveNavGroup = function(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 206-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:_InitShortCuts]
SystemSettingHDDropDownIt_truncated.InitShortCuts = function(self)
  if not self._closeDropDownHandler then
    self._closeDropDownHandler = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self._CloseDropDown, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 212-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:_RemoveShortCusts]
SystemSettingHDDropDownIt_truncated.RemoveShortCusts = function(self)
  if self._closeDropDownHandler then
    self:RemoveInputActionBinding(self._closeDropDownHandler)
    self._closeDropDownHandler = nil
  end
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 219-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:_CloseDropDown]
SystemSettingHDDropDownIt_truncated.CloseDropDown = function(self)
  if self._wtDropDown and self._wtDropDown.CloseMenu then
    self._wtDropDown:CloseMenu()
  end
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:SetColorTableName]
SystemSettingHDDropDownIt_truncated.SetColorTableName = function(self, name)
  self._colorTableName = name
end

-- Original source @SystemSettingHDDropDownItem.lua, lines 230-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDDropDownIt<truncated>][string:_OnProcessColorWidget]
SystemSettingHDDropDownIt_truncated.OnProcessColorWidget = function(self, index, widget)
  if widget.DFCommonCheckButton and self._colorTableName then
    widget.DFCommonCheckButton:BP_SetColorTableName(self._colorTableName)
  end
end

return SystemSettingHDDropDownIt_truncated
