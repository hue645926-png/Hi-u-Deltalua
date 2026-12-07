-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.AssemblyChangeNameWindow
-- Debug source: @AssemblyChangeNameWindow.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Preset/AssemblyChangeNameWindow.lua
-- Native chunk: module_bytecode/000238_AssemblyChangeNameWindow.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local CommonPopWindows = require("DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows")
local AssemblyChangeNameWindow = ui("AssemblyChangeNameWindow")

local function log(...)
  loginfo("[AssemblyChangeNameWindow]", ...)
end

local InputMaxLength = 14

function AssemblyChangeNameWindow:Ctor()
  self._curName = ""
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  local dfCommonButtons = self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.ArmedForce.Config.Loc.Confirm,
      fClickCallback = self._OnConfirmBtnClicked,
      caller = self
    }
  })
  local tipStr = Module.ArmedForce.Config.Loc.TextMaxCommonTip
  local fOnChangedCallbackIns = CreateCallBack(self._OnCommonInputBoxTextChange, self)
  local fOnCommittedCallbackIns, fOnRBtnClickCallbackIns
  local fOnGetPreTxtCallbackIns = CreateCallBack(self._GetPreSavedInputText, self)
  local fOnSavedTxtCallbackIns
  self._wtCommonInputBoxWithBtn = UIUtil.WndInputBoxWithBtn(self, "WBP_InputBoxWithBtn", InputMaxLength, tipStr, fOnChangedCallbackIns, fOnCommittedCallbackIns, fOnRBtnClickCallbackIns, fOnGetPreTxtCallbackIns, fOnSavedTxtCallbackIns)
  self._wtDFEditableTextBox = self._wtCommonInputBoxWithBtn:Wnd("wtDFEditableTextBox", UIWidgetBase)
end

function AssemblyChangeNameWindow:OnOpen()
end

function AssemblyChangeNameWindow:OnClose()
end

function AssemblyChangeNameWindow:OnShow()
end

function AssemblyChangeNameWindow:OnHide()
end

function AssemblyChangeNameWindow:OnShowBegin()
  if IsHD() then
    self:_EnableGamepadFeature()
  end
end

function AssemblyChangeNameWindow:OnHideBegin()
  if IsHD() then
    self:_DisableGamepadFeature()
  end
end

function AssemblyChangeNameWindow:OnInitExtraData(outfitID)
  self._outfitID = outfitID
  local defaultName = tostring(string.format(Module.ArmedForce.Config.Loc.DefaultPlanString, Module.ArmedForce:OutfitID_To_SchemeIndex(self._outfitID)))
  local customOutfit = Server.PresetServer:GetSOLArmedForceOutfit(Module.ArmedForce:OutfitID_To_Index(self._outfitID))
  local curName = not string.isempty(customOutfit.name) and customOutfit.name or defaultName
  self._wtCommonInputBoxWithBtn.SetText(curName)
end

function AssemblyChangeNameWindow:OnNavBack()
  return false
end

function AssemblyChangeNameWindow:_OnConfirmBtnClicked()
  if string.isempty(self._curName) then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.SchemeNameCannotBeEmpty)
    return
  end
  local index = Module.ArmedForce:OutfitID_To_Index(self._outfitID)
  Server.PresetServer:UpdateOutfitName(index, self._curName)
end

function AssemblyChangeNameWindow:_OnCloseBtnClicked()
  Facade.UIManager:CloseUI(self)
end

function AssemblyChangeNameWindow:_OnCommonInputBoxTextChange(fixText)
  loginfo("AssemblyChangeNameWindow _OnCommonInputBoxTextChange", fixText)
  self._curName = fixText
end

function AssemblyChangeNameWindow:_GetPreSavedInputText()
  loginfo("AssemblyChangeNameWindow _GetPreSavedInputText", self._curName)
  return self._curName
end

function AssemblyChangeNameWindow:_EnableGamepadFeature()
  if not IsHD() then
    return
  end
  if self._wtCommonPopWinV2 then
    self._wtCommonPopWinV2:OverrideGamepadSetting("Common_ButtonLeft", nil, WidgetUtil.EUINavDynamicType.Default, false)
  end
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtCommonInputBoxWithBtn, self, "Grid1D")
    if self._NavGroup then
      self._NavGroup:AddNavWidgetToArray(self._wtCommonInputBoxWithBtn)
      self._NavGroup:MarkIsStackControlGroup()
      local LitterNavStrategy = self._NavGroup:GetOwnerNavStrategy()
      if LitterNavStrategy then
        LitterNavStrategy:SetIsVerticalType(false)
      end
    end
  end
  Timer.DelayCall(0, function()
    WidgetUtil.SetUserFocusToWidget(self._wtDFEditableTextBox, true)
  end, self)
end

function AssemblyChangeNameWindow:_DisableGamepadFeature()
  if not IsHD() then
    return
  end
  if self._NavGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._NavGroup = nil
  end
end

return AssemblyChangeNameWindow
