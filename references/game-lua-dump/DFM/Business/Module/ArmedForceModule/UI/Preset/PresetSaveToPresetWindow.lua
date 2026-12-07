-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.PresetSaveToPresetWindow
-- Debug source: @PresetSaveToPresetWindow.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Preset/PresetSaveToPresetWindow.lua
-- Native chunk: module_bytecode/000248_PresetSaveToPresetWindow.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local PresetSaveToPresetWindow = ui("PresetSaveToPresetWindow")
local PresetSingleConfigView = require("DFM.Business.Module.ArmedForceModule.UI.Preset.PresetSingleConfigView")
local PresetSvr = Server.PresetServer
local ArmedForceConfig = Module.ArmedForce.Config

function PresetSaveToPresetWindow:Ctor()
  self.chosenPresetID = nil
  self._wtBtnConfirm = self:Wnd("CommonButton_V1_02", UIWidgetBase):Wnd("Button_Common", UIButton)
  self._wtBtnConfirm:Event("OnClicked", self.OnConfirmBtnClicked, self)
  self._wtWrapboxChoose = self:Wnd("WrapBox_0", UIWidgetBase)
  self._wtBtnClose = self:Wnd("CloseBtn", UIButton)
  self._wtBtnClose:Event("OnClicked", self.OnCloseBtnClicked, self)
  self.OnSaveCurrentViewClose = LuaEvent:NewIns("OnSaveCurrentViewClose")
  self:AddLuaEvent(PresetSingleConfigView.evtPresetConfigChosen, self.OnPresetConfigChosenCallback, self)
end

function PresetSaveToPresetWindow:OnOpen()
  self:InitPresetChooseViews()
end

function PresetSaveToPresetWindow:InitPresetChooseViews()
  local presetIdArray = {}
  self.chosenPresetID = nil
  Facade.UIManager:ClearSubUIByParent(self, self._wtWrapboxChoose)
  self._presetConfigUIList = {}
  for id, preset in pairs(PresetSvr:GetPlayerPresets()) do
    table.insert(presetIdArray, id)
  end
  table.sort(presetIdArray, function(a, b)
    return a < b
  end)
  for _, id in ipairs(presetIdArray) do
    local preset = PresetSvr:GetPresetById(id)
    if not preset.bIsLocked then
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.PresetSingleConfigView, self._wtWrapboxChoose, nil, id)
      local presetUI = getfromweak(weakUIIns)
      table.insert(self._presetConfigUIList, presetUI)
      if preset:GetIsEmptyPreset() and self.chosenPresetID == nil then
        print("预先选择", preset.presetName)
        presetUI:SetSelected(true)
        self.chosenPresetID = Id
      else
        presetUI:SetSelected(false)
      end
    end
  end
  if self.chosenPresetID then
    self._wtBtnConfirm:SetIsEnabled(true)
  else
    self._wtBtnConfirm:SetIsEnabled(false)
  end
end

function PresetSaveToPresetWindow:OnPresetConfigChosenCallback(presetID)
  for k, v in pairs(self._presetConfigUIList) do
    if v:GetPresetId() == presetID then
      self.chosenPresetID = presetID
      local preset = PresetSvr:GetPresetById(self.chosenPresetID)
      print("选中了", preset.presetName)
      v:SetSelected(true)
    else
      v:SetSelected(false)
    end
  end
  if self.chosenPresetID then
    self._wtBtnConfirm:SetIsEnabled(true)
    Module.ArmedForce.Field:SetCurChosenPresetId(self.chosenPresetID)
  else
    self._wtBtnConfirm:SetIsEnabled(false)
  end
end

function PresetSaveToPresetWindow:OnConfirmBtnClicked()
  local preset = PresetSvr:GetPresetById(self.chosenPresetID)
  local newPresetName = preset.presetName
  if not self.chosenPresetID then
    Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.NotChoosePresetSave)
  else
    PresetSvr:SaveCurrentToPresetById(self.chosenPresetID, newPresetName)
    self:OnCloseBtnClicked()
  end
end

function PresetSaveToPresetWindow:OnCloseBtnClicked()
  self.OnSaveCurrentViewClose:Invoke()
  Facade.UIManager:CloseUI(self)
end

function PresetSaveToPresetWindow:OnClose()
  self:RemoveLuaEvent(self.OnPresetConfigChosen)
end

return PresetSaveToPresetWindow
