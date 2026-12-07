-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyFunctionGroup
-- Debug sources: @InputKeyFunctionGroup.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputKeyFunctionGroup = {}

-- Original source @InputKeyFunctionGroup.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyFunctionGroup][string:Ctor]
InputKeyFunctionGroup.Ctor = function(self)
  self:_BindWidget()
  self._SubUIIDlist = {}
end

-- Original source @InputKeyFunctionGroup.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyFunctionGroup][string:_BindWidget]
InputKeyFunctionGroup.BindWidget = function(self)
  self._wtTitleTextBlock = self:Wnd("Title", UIWidgetBase):Wnd("TextBlock", UITextBlock)
  self._wtFunctionList = self:Wnd("FunctionList", UIWidgetBase)
end

-- Original source @InputKeyFunctionGroup.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyFunctionGroup][string:OnOpen]
InputKeyFunctionGroup.OnOpen = function(self)
end

-- Original source @InputKeyFunctionGroup.lua, lines 26-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyFunctionGroup][string:OnHide]
InputKeyFunctionGroup.OnHide = function(self)
  Facade.UIManager:RemoveSubUIByParent(self.inputPanel.SettingMainView, self._wtFunctionList)
  self._SubUIIDlist = {}
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
end

-- Original source @InputKeyFunctionGroup.lua, lines 43-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyFunctionGroup][string:InitFunctionGroup]
InputKeyFunctionGroup.InitFunctionGroup = function(self, keyFunctionType, groupIndex, inputPanel)
  loginfo("[george]<InputPanel> InitFunctionGroup() keyFunctionType:" .. keyFunctionType)
  self.keyFunctionType = keyFunctionType
  self.inputPanel = inputPanel
  if groupIndex == 1 then
    self.__cppinst.Type = 0
  else
    self.__cppinst.Type = 1
  end
  self:SetType()
  self:UpdateTitle(self.keyFunctionType)
  self:UpdateFunctionList()
end

-- Original source @InputKeyFunctionGroup.lua, lines 64-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyFunctionGroup][string:UpdateTitle]
InputKeyFunctionGroup.UpdateTitle = function(self, keyFunctionType)
  self.KeyFunctionTypeDataTable = setdefault(self.KeyFunctionTypeDataTable, Facade.TableManager:GetTable("KeyMappings/KeyFunctionType"))
  local titleTxt = "NOTFOUND"
  for _, row in pairs(self.KeyFunctionTypeDataTable) do
    if row.keyFunctionType == keyFunctionType then
      titleTxt = row.TypeName
      break
    end
  end
  self._wtTitleTextBlock:SetText(titleTxt)
end

-- Original source @InputKeyFunctionGroup.lua, lines 77-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyFunctionGroup][string:UpdateFunctionList]
InputKeyFunctionGroup.UpdateFunctionList = function(self)
  loginfo("[george]<InputPanel> UpdateFunctionList()")
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  if not isvalid(self.keyFunctionType) then
    return
  end
  if not isvalid(self.KeySettingManager) then
    self.KeySettingManager = self.inputPanel.__cppinst.KeySettingManager
  end
  local SettingTableRows = self.KeySettingManager:GetCurKMSettingTableFilterFunctionType(self.keyFunctionType, true)
  self.validRows = {}
  for i, row in ipairs(SettingTableRows) do
    local directRow = self.KeySettingManager:GetRowByActionOrAxisName(row.ActionOrAxisName, row.AxisScale, false)
    if directRow.FunctionBindType ~= EKeyFunctionBindType.FixedBind then
      Facade.LuaFramingManager:RegisterFrameTask(self.AddInputFunctionKeyItem, self, {directRow})
    end
  end
end

-- Original source @InputKeyFunctionGroup.lua, lines 117-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputKeyFunctionGroup][string:AddInputFunctionKeyItem]
InputKeyFunctionGroup.AddInputFunctionKeyItem = function(self, row)
  local binderRows = self.KeySettingManager:GetBinderRowsByActionOrAxisName(row.ActionOrAxisName, EKeyFunctionBindType.None)
  self.validRows[#self.validRows + 1] = row
  local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self.inputPanel.SettingMainView, UIName2ID.InputFunctionKeyItem, self._wtFunctionList)
  local uiIns = getfromweak(weakUIIns)
  if uiIns then
    uiIns:InitFunctionKeyItem(row, self.inputPanel, binderRows)
    uiIns:SetGroup(self)
  end
  self._SubUIIDlist[#self.validRows] = instanceID
end

return InputKeyFunctionGroup
