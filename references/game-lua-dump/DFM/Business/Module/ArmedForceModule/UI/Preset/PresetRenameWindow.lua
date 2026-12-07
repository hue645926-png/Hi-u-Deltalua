-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.PresetRenameWindow
-- Debug source: @PresetRenameWindow.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Preset/PresetRenameWindow.lua
-- Native chunk: module_bytecode/000247_PresetRenameWindow.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local PresetRenameWindow = ui("PresetRenameWindow")
local PresetSvr = Server.PresetServer
local ArmedForceConfig = Module.ArmedForce.Config
local MAX_PRESET_NAME_BASE_LENGTH = 12
local MAX_PRESET_NAME_CHAR_LENGTH = 4

function PresetRenameWindow:Ctor()
  self._presetId = 0
  self._wtInputPresetName = self:Wnd("PresetNameInput", UIWidgetBase)
  self._wtInputPresetName:Event("OnTextChanged", self.OnInputTextChanged, self)
  self._wtBtnClose = self:Wnd("CloseBtn", UIButton)
  self._wtBtnClose:Event("OnClicked", self.OnCloseBtnClicked, self)
  self._wtBtnConfirm = self:Wnd("ConfirmBtn", UIWidgetBase):Wnd("Button_49", UIButton)
  self._wtBtnConfirm:Event("OnClicked", self.OnConfirmBtnClicked, self)
  self._wtBtnCancel = self:Wnd("CancelBtn", UIWidgetBase):Wnd("Button_49", UIButton)
  self._wtBtnCancel:Event("OnClicked", self.OnCancelBtnClicked, self)
  self:Wnd("G_Common_PopWindows_01", UIWidgetBase):Wnd("G_Common_PopWindows_Bg", UIWidgetBase):Wnd("Button_0", UIButton):Event("OnClicked", self.OnCloseBtnClicked, self)
end

function PresetRenameWindow:OnOpen()
end

function PresetRenameWindow:OnClose()
end

function PresetRenameWindow:OnInitExtraData(presetId)
  self._presetId = presetId
  local preset = PresetSvr:GetPresetById(presetId)
  if preset then
    self._wtInputPresetName:SetHintText(preset.presetName)
  end
end

function PresetRenameWindow:OnInputTextChanged(textInput)
  loginfo(string.len(tostring(textInput)))
  if string.len(tostring(textInput)) > MAX_PRESET_NAME_BASE_LENGTH then
  end
end

function PresetRenameWindow:OnCloseBtnClicked()
  ArmedForceConfig.evtRenameWindowClosed:Invoke(self._presetId)
  Facade.UIManager:CloseUI(self)
end

function PresetRenameWindow:OnConfirmBtnClicked()
  local newPresetName = tostring(self._wtInputPresetName:GetText())
  if string.len(tostring(newPresetName)) > MAX_PRESET_NAME_BASE_LENGTH then
    Module.CommonTips:ShowSimpleTip(string.format(Module.CommonWidget.Config.Loc.InputName2Long, MAX_PRESET_NAME_CHAR_LENGTH))
  elseif string.len(tostring(newPresetName)) < 1 then
    Module.CommonTips:ShowSimpleTip(Module.CommonWidget.Config.Loc.InputNameEmpty)
  else
    local callbackIns = CreateCallBack(function(self)
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.SavePresetSuccess)
      self:OnCloseBtnClicked()
    end, self)
    local preset = PresetSvr:GetPresetById(self._presetId)
    preset.presetName = newPresetName
    preset:SavePreset(true, callbackIns)
  end
end

function PresetRenameWindow:OnCancelBtnClicked()
  self:OnCloseBtnClicked()
end

return PresetRenameWindow
