-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItemSub
-- Debug sources: @InputFunctionKeyItemSub.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputFunctionKeyItemSub = {}

-- Original source @InputFunctionKeyItemSub.lua, lines 13-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItemSub][string:Ctor]
InputFunctionKeyItemSub.Ctor = function(self)
  self:_BindWidget()
  self.businessOption2dropDownOptionMap = {}
  self.dropDownOption2businessOptionMap = {}
end

-- Original source @InputFunctionKeyItemSub.lua, lines 20-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItemSub][string:_BindWidget]
InputFunctionKeyItemSub.BindWidget = function(self)
  self._wtModeSelectorDropDownBox = UIUtil.WndDropDownBox(self, "WBP_DFTabGroupDroDownBox_Pc", CreateCallBack(self._OnClickDroDownItem, self))
end

-- Original source @InputFunctionKeyItemSub.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItemSub][string:OnOpen]
InputFunctionKeyItemSub.OnOpen = function(self)
end

-- Original source @InputFunctionKeyItemSub.lua, lines 33-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItemSub][string:InitFunctionKeyItemSub]
InputFunctionKeyItemSub.InitFunctionKeyItemSub = function(self, settingTableRow, functionKeyItem)
  self.businessOption2dropDownOptionMap = {}
  self.dropDownOption2businessOptionMap = {}
  self.rowInfo = settingTableRow
  self.functionKeyItem = functionKeyItem
  self.__cppinst.Title = self.rowInfo.FunctionName
  if self.rowInfo.KeyActionLogic ~= 0 then
    self.__cppinst.Disabled = false
    UIUtil.InitDropDownBox(self._wtModeSelectorDropDownBox, self.functionKeyItem.FunctionKeyItemDroDownLoc_KeyActionLogic, {}, self.rowInfo.KeyActionLogic - 1)
  elseif self.rowInfo.FunctionBusinessLogic ~= 0 then
    local optionsTxt = {}
    local dropIndex = 0
    for index, value in ipairs(self.rowInfo.FunctionBusinessLogicOptions) do
      self.businessOption2dropDownOptionMap[value] = dropIndex
      self.dropDownOption2businessOptionMap[dropIndex] = value
      table.insert(optionsTxt, self.functionKeyItem.FunctionKeyItemDroDownLoc_BusinessLogic[value])
      dropIndex = dropIndex + 1
    end
    self.__cppinst.Disabled = false
    UIUtil.InitDropDownBox(self._wtModeSelectorDropDownBox, optionsTxt, {}, self.businessOption2dropDownOptionMap[self.rowInfo.FunctionBusinessLogic])
    if self.functionKeyItem.inputPanel.__cppinst.KeySettingManager.GetThrownFixChangeableType and self.rowInfo.FunctionBusinessLogic >= EFunctionBusinessLogic.ThrownDefault and self.rowInfo.FunctionBusinessLogic <= EFunctionBusinessLogic.ThrownQuick then
      local HeroThrownFixChangeableType = self.functionKeyItem.inputPanel.__cppinst.KeySettingManager:GetThrownFixChangeableType(self.rowInfo.ActionOrAxisName)
      if HeroThrownFixChangeableType ~= 0 then
        self.__cppinst.Disabled = true
        local txt = string.format(SettingConfig.Loc.HDSetting.ThrownDefaultFixTxt, SettingConfig.Loc.HDSetting.ThrownInHandTxt)
        if HeroThrownFixChangeableType ~= EFunctionBusinessLogic.ThrownInHand then
          txt = string.format(SettingConfig.Loc.HDSetting.ThrownDefaultFixTxt, SettingConfig.Loc.HDSetting.ThrownQuickTxt)
        end
        UIUtil.InitDropDownBox(self._wtModeSelectorDropDownBox, {txt}, {}, 0)
      end
    end
  else
    self.__cppinst.Disabled = true
  end
  self:SetStyle()
  self.functionKeyItem.InputFunctionKeyItemSubsTable[self.rowInfo.ActionOrAxisName] = self
end

-- Original source @InputFunctionKeyItemSub.lua, lines 78-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItemSub][string:_OnClickDroDownItem]
InputFunctionKeyItemSub.OnClickDroDownItem = function(self, dropDownBoxOuter, curIndex, lastIndex)
  self.functionKeyItem:_OnItemSubClickDroDownItem(self, curIndex, lastIndex)
end

return InputFunctionKeyItemSub
