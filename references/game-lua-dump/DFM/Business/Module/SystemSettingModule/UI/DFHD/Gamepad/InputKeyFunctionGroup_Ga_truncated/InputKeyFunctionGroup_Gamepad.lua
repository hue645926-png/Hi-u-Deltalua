-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyFunctionGroup_Ga<truncated>
-- Debug sources: @InputKeyFunctionGroup_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputKeyFunctionGroup_Ga_truncated = {}

-- Original source @InputKeyFunctionGroup_Gamepad.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyFunctionGroup_Ga<truncated>][string:Ctor]
InputKeyFunctionGroup_Ga_truncated.Ctor = function(self)
  self:_BindWidget()
  self._SubUIIDlist = {}
end

-- Original source @InputKeyFunctionGroup_Gamepad.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyFunctionGroup_Ga<truncated>][string:_BindWidget]
InputKeyFunctionGroup_Ga_truncated.BindWidget = function(self)
  self._wtTitleTextBlock = self:Wnd("Title", UIWidgetBase):Wnd("TextBlock", UITextBlock)
  self._wtFunctionList = self:Wnd("FunctionList", UIWidgetBase)
end

-- Original source @InputKeyFunctionGroup_Gamepad.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyFunctionGroup_Ga<truncated>][string:OnOpen]
InputKeyFunctionGroup_Ga_truncated.OnOpen = function(self)
end

-- Original source @InputKeyFunctionGroup_Gamepad.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyFunctionGroup_Ga<truncated>][string:OnHide]
InputKeyFunctionGroup_Ga_truncated.OnHide = function(self)
  self._SubUIIDlist = {}
  Facade.UIManager:RemoveSubUIByParent(self.inputPanel.SettingMainView, self._wtFunctionList)
end

-- Original source @InputKeyFunctionGroup_Gamepad.lua, lines 41-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyFunctionGroup_Ga<truncated>][string:InitFunctionGroup]
InputKeyFunctionGroup_Ga_truncated.InitFunctionGroup = function(self, keyFunctionType, groupIndex, inputPanel)
  loginfo("[george]<InputPanel_Gamepad> InitFunctionGroup() keyFunctionType:" .. keyFunctionType)
  self.keyFunctionType = keyFunctionType
  self.inputPanel = inputPanel
  if groupIndex == 1 and self.keyFunctionType == 3 then
    self.__cppinst.Type = 0
  else
    self.__cppinst.Type = 1
  end
  self:SetType()
  self:UpdateTitle(self.keyFunctionType)
  self:InitFunctionList()
end

-- Original source @InputKeyFunctionGroup_Gamepad.lua, lines 62-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyFunctionGroup_Ga<truncated>][string:UpdateTitle]
InputKeyFunctionGroup_Ga_truncated.UpdateTitle = function(self, keyFunctionType)
  self.KeyFunctionTypeDataTable = setdefault(self.KeyFunctionTypeDataTable, Facade.TableManager:GetTable("KeyMappings/Gamepad/KeyFunctionType_Gamepad"))
  local titleTxt = "NOTFOUND"
  for _, row in pairs(self.KeyFunctionTypeDataTable) do
    if row.keyFunctionType == keyFunctionType then
      titleTxt = row.TypeName
      break
    end
  end
  self._wtTitleTextBlock:SetText(titleTxt)
end

-- Original source @InputKeyFunctionGroup_Gamepad.lua, lines 75-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyFunctionGroup_Ga<truncated>][string:InitFunctionList]
InputKeyFunctionGroup_Ga_truncated.InitFunctionList = function(self)
  loginfo("[george]<InputPanel_Gamepad> InitFunctionList()")
  if not isvalid(self.keyFunctionType) then
    return
  end
  local GameplayInputManager = UDFMGameplayInputManager.Get(GetGameInstance())
  local inputTriggerList = GameplayInputManager:GetInputTriggersCombinedDedublicatedByFunctionType(self.keyFunctionType)
  for i, inputTrigger in ipairs(inputTriggerList) do
    local bSkip = false
    if inputTrigger then
      local inputMappingRow = inputTrigger:GetDefaultInputMappingData()
      if (inputMappingRow.Key1.KeyName == "Gamepad_Special_Left" or inputMappingRow.Key1.KeyName == "Gamepad_Special_Right") and inputMappingRow.Key2.KeyName == "None" then
        bSkip = true
      else
      end
    end
    if not bSkip then
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self.inputPanel.SettingMainView, UIName2ID.InputFunctionKeyItem_Gamepad, self._wtFunctionList)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:InitFunctionKeyItem(inputTrigger, self.inputPanel, self)
      end
      self._SubUIIDlist[inputTrigger] = instanceID
    end
  end
end

-- Original source @InputKeyFunctionGroup_Gamepad.lua, lines 114-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyFunctionGroup_Ga<truncated>][string:UpdateFunctionGroup]
InputKeyFunctionGroup_Ga_truncated.UpdateFunctionGroup = function(self)
  for inputTrigger, itemInsID in pairs(self._SubUIIDlist) do
    local weakUIIns, instanceID = Facade.UIManager:GetSubUI(self.inputPanel.SettingMainView, UIName2ID.InputFunctionKeyItem_Gamepad, itemInsID)
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:UpdateFunctionKeyItem()
    end
  end
end

return InputKeyFunctionGroup_Ga_truncated
