-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.AssemblySaveCustomOutfitConfirmWindow
-- Debug source: @AssemblySaveCustomOutfitConfirmWindow.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Preset/AssemblySaveCustomOutfitConfirmWindow.lua
-- Native chunk: module_bytecode/000239_AssemblySaveCustomOutfitConfirmWindow.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local CommonPopWindows = require("DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows")
local OutfitDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.OutfitDataLogic")
local AssemblySaveCustomOutfitConfirmWindow = ui("AssemblySaveCustomOutfitConfirmWindow")

local function log(...)
  loginfo("[AssemblySaveCustomOutfitConfirmWindow]", ...)
end

function AssemblySaveCustomOutfitConfirmWindow:Ctor()
  self._curCustomOutfit = nil
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtMainRoot = self:Wnd("CanvasPanel_1", UIWidgetBase)
  local dfCommonButtons = self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.ArmedForce.Config.Loc.Confirm,
      fClickCallback = self._OnConfirmBtnClicked,
      caller = self
    }
  })
  self._wtContent = self:Wnd("DFRichTextBlock_0", UITextBlock)
end

function AssemblySaveCustomOutfitConfirmWindow:OnOpen()
end

function AssemblySaveCustomOutfitConfirmWindow:OnClose()
end

function AssemblySaveCustomOutfitConfirmWindow:OnShowBegin()
  self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtMainRoot, self, "Hittest")
  if self._NavGroup then
    self._NavGroup:MarkIsStackControlGroup()
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

function AssemblySaveCustomOutfitConfirmWindow:OnHide()
end

function AssemblySaveCustomOutfitConfirmWindow:OnInitExtraData(customOutfit)
  self._curCustomOutfit = customOutfit
  local schemeIndex = Module.ArmedForce:Index_To_SchemeIndex(self._curCustomOutfit.index)
  local defaultName = string.format(Module.ArmedForce.Config.Loc.DefaultPlanString, Module.ArmedForce:Index_To_SchemeIndex(self._curCustomOutfit.index))
  local name = not string.isempty(self._curCustomOutfit.name) and self._curCustomOutfit.name or defaultName
  self._wtContent:SetText(string.format(Module.ArmedForce.Config.Loc.NewSchemeConfirmStr, name))
end

function AssemblySaveCustomOutfitConfirmWindow:_OnCloseBtnClicked()
  Facade.UIManager:CloseUI(self)
end

function AssemblySaveCustomOutfitConfirmWindow:_OnConfirmBtnClicked()
  OutfitDataLogic.SaveCustomOutfitReq(self._curCustomOutfit.index)
end

return AssemblySaveCustomOutfitConfirmWindow
