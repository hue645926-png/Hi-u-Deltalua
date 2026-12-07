-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.AssemblySaveSchemeWindow
-- Debug source: @AssemblySaveSchemeWindow.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Preset/AssemblySaveSchemeWindow.lua
-- Native chunk: module_bytecode/000241_AssemblySaveSchemeWindow.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local EGPUINavWidgetFocusedAction = import("EGPUINavWidgetFocusedAction")
local UGPInputDelegates = import("GPInputDelegates")
local EGPInputType = import("EGPInputType")
local CommonPopWindows = require("DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows")
local OutfitDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.OutfitDataLogic")
local AssemblySaveSchemeWindow = ui("AssemblySaveSchemeWindow")

local function log(...)
  loginfo("[AssemblySaveSchemeWindow]", ...)
end

function AssemblySaveSchemeWindow:Ctor()
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  local dfCommonButtons = self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.ArmedForce.Config.Loc.SavedBtnStr,
      fClickCallback = self._OnSavedBtnClicked,
      caller = self
    }
  })
  self._wtWaterFallList = UIUtil.WndWaterfallScrollBox(self, "DFWaterfallScrollView_70", self._OnGetItemCount, self._OnProcessItemWidget)
end

function AssemblySaveSchemeWindow:OnOpen()
end

function AssemblySaveSchemeWindow:OnClose()
end

function AssemblySaveSchemeWindow:OnShow()
end

function AssemblySaveSchemeWindow:OnShowBegin()
  self._curSelectOutfitID = Module.ArmedForce.Field:GetCurOperationOutfitID()
  self._wtWaterFallList:RefreshAllItems()
  Timer.DelayCall(0.1, function()
    self._wtWaterFallList:ScrollToStart()
  end)
  if IsHD() then
    self:_EnableGamepadFeature()
  end
end

function AssemblySaveSchemeWindow:OnHideBegin()
  if IsHD() then
    self:_DisableGamepadFeature()
  end
end

function AssemblySaveSchemeWindow:OnHide()
end

function AssemblySaveSchemeWindow:OnInitExtraData()
end

function AssemblySaveSchemeWindow:OnNavBack()
  return false
end

function AssemblySaveSchemeWindow:_OnCloseBtnClicked()
  Facade.UIManager:CloseUI(self)
end

function AssemblySaveSchemeWindow:_OnSavedBtnClicked()
  local index = Module.ArmedForce:OutfitID_To_Index(self._curSelectOutfitID)
  local customOutfit = Server.PresetServer:GetSOLArmedForceOutfit(index)
  if customOutfit then
    if not table.isempty(customOutfit.items) then
      Facade.UIManager:AsyncShowUI(UIName2ID.AssemblySaveCustomOutfitConfirmWindow, nil, self, customOutfit)
    else
      OutfitDataLogic.SaveCustomOutfitReq(index)
    end
  end
end

function AssemblySaveSchemeWindow:_OnGetItemCount()
  local customOutfits = Server.PresetServer:GetSOLArmedForceOutfit()
  return table.nums(customOutfits)
end

function AssemblySaveSchemeWindow:_OnProcessItemWidget(position, itemWidget)
  local index = position - 1
  local customOutfit = Server.PresetServer:GetSOLArmedForceOutfit(index)
  if customOutfit then
    itemWidget:InitData(customOutfit, self._curSelectOutfitID, CreateCallBack(self._OnSaveSchemeItemClicked, self), CreateCallBack(self._OnEditSchemeItemNameClicked, self))
    if index == Module.ArmedForce:OutfitID_To_Index(self._curSelectOutfitID) then
      WidgetUtil.SetUserFocusToWidget(itemWidget, true)
    end
  else
    itemWidget:Collapsed()
  end
end

function AssemblySaveSchemeWindow:_OnSaveSchemeItemClicked(outfitID)
  self._curSelectOutfitID = outfitID
  Module.ArmedForce.Config.evtOnSchemeItemClicked:Invoke(outfitID)
end

function AssemblySaveSchemeWindow:_OnEditSchemeItemNameClicked(outfitID)
  Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyChangeNameWindow, nil, self, outfitID)
end

function AssemblySaveSchemeWindow:_EnableGamepadFeature()
  if not IsHD() then
    return
  end
  if self._wtCommonPopWinV2 then
    self._wtCommonPopWinV2:OverrideGamepadSetting("Assembly_Preset_Saved_Gamepad", nil, WidgetUtil.EUINavDynamicType.NoA_Direction, false)
  end
  if not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
    local curInputType = WidgetUtil.GetCurrentInputType()
    self:_OnInputTypeChanged(curInputType)
  end
  self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtWaterFallList, self, "Hittest")
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(self._wtWaterFallList)
    self._NavGroup:SetScrollRecipient(self._wtWaterFallList)
    self._NavGroup:SetNavSelectorWidgetVisibility(true)
    self._NavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
    self._NavGroup:MarkIsStackControlGroup()
    WidgetUtil.BindCustomFocusProxy(self._NavGroup, self._WaterfallFocusProxyMaker, self._WaterfallFocusProxyResolver, self)
  end
end

function AssemblySaveSchemeWindow:_DisableGamepadFeature()
  if not IsHD() then
    return
  end
  WidgetUtil.RemoveNavigationGroup(self)
  self._NavGroup = nil
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  if self._wtCommonPopWinV2 then
    self._wtCommonPopWinV2:RemoveSummaries()
  end
end

function AssemblySaveSchemeWindow:_WaterfallFocusProxyMaker(inWidget)
  local row = WidgetUtil.GetParentWidgetByClassName(inWidget, "WBP_AssemblySaveSchemeItem_C")
  local rowIndex = self._wtWaterFallList:GetIndexByItem(row)
  return {rowIndex}
end

function AssemblySaveSchemeWindow:_WaterfallFocusProxyResolver(inProxyHandle)
  local rowIndex = inProxyHandle[1]
  self._wtWaterFallList:ScrollToIndexToScreen(rowIndex, 0.5, 0.5)
  local row = self._wtWaterFallList:GetItemByIndex(rowIndex)
  if row then
    return row
  end
  return nil
end

function AssemblySaveSchemeWindow:_OnInputTypeChanged(InputType)
  if not IsHD() then
    return
  end
  if not self._wtCommonPopWinV2 then
    return
  end
  if InputType == EGPInputType.Gamepad then
    self._wtCommonPopWinV2:AddSummaries({
      "Assembly_Preset_Naming_Gamepad"
    })
  else
    self._wtCommonPopWinV2:RemoveSummaries()
  end
end

return AssemblySaveSchemeWindow
