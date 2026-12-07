-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.AssemblySaveSchemeItem
-- Debug source: @AssemblySaveSchemeItem.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Preset/AssemblySaveSchemeItem.lua
-- Native chunk: module_bytecode/000240_AssemblySaveSchemeItem.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local IVSelectedComponent = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSelectedComponent")
local AssemblySaveSchemeItem = ui("AssemblySaveSchemeItem")

local function log(...)
  loginfo("[AssemblySaveSchemeItem]", ...)
end

function AssemblySaveSchemeItem:Ctor()
  self._wtIndexText = self:Wnd("DFTextBlock_154", UITextBlock)
  self._wtCustomOutfitName = self:Wnd("DFTextBlock_243", UITextBlock)
  self._wtCompSelected = self:Wnd("WBP_SlotCompSelected_32", IVSelectedComponent)
  self._wtEditNameBtn = self:Wnd("WBP_CommonIconButton", DFCommonButtonOnly)
  self._wtEditNameBtn:Event("OnClicked", self._OnEditNameBtnClicked, self)
  self._wtDFButton = self:Wnd("DFButton_0", UIButton)
  self._wtDFButton:Event("OnClicked", self.OnClicked, self)
  self._OnClickedCallBack = nil
  self._OnEditSchemeItemNameClicked = nil
  self._schemeIndex = 0
  self._myCustomOutfit = nil
  if IsHD() then
    self:Event("OnMouseEnterEvent", self._InitShortcuts, self)
    self:Event("OnMouseLeaveEvent", self._RemoveShortcuts, self)
  end
end

function AssemblySaveSchemeItem:OnOpen()
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnSchemeItemClicked, self._OnSchemeItemClicked, self)
  self:AddLuaEvent(Server.PresetServer.Events.evtCustomOutfitNameUpdate, self._OnRefreshCustomOutfitName, self)
end

function AssemblySaveSchemeItem:OnClose()
  if IsHD() then
    self:RemoveEvent("OnMouseEnterEvent")
    self:RemoveEvent("OnMouseLeaveEvent")
    self:_RemoveShortcuts()
  end
end

function AssemblySaveSchemeItem:OnShow()
end

function AssemblySaveSchemeItem:OnHide()
end

function AssemblySaveSchemeItem:OnInitExtraData()
end

function AssemblySaveSchemeItem:OnClicked()
  if self._OnClickedCallBack then
    self._OnClickedCallBack(self._outfitID)
  end
end

function AssemblySaveSchemeItem:InitData(customOutfit, curSelectOutfitID, fOnClickedCallBack, fOnEditSchemeItemNameClicked)
  self._myCustomOutfit = customOutfit
  self._OnClickedCallBack = fOnClickedCallBack
  self._OnEditSchemeItemNameClicked = fOnEditSchemeItemNameClicked
  self._schemeIndex = Module.ArmedForce:Index_To_SchemeIndex(customOutfit.index)
  self._outfitID = Module.ArmedForce:Index_To_OutfitID(customOutfit.index)
  self:RefreshView()
  self:SetSelected(curSelectOutfitID == 0 and self._outfitID == -1 or self._outfitID == curSelectOutfitID)
end

function AssemblySaveSchemeItem:SetSelected(bSelected)
  self._wtCompSelected:EnableComponent(bSelected)
end

function AssemblySaveSchemeItem:RefreshView()
  self._wtIndexText:SetText(self._schemeIndex)
  local name = self._myCustomOutfit.name ~= "" and self._myCustomOutfit.name or Module.ArmedForce.Config.Loc.EmptyPlanString
  self._wtCustomOutfitName:SetText(name)
end

function AssemblySaveSchemeItem:_OnEditNameBtnClicked()
  if self._OnEditSchemeItemNameClicked then
    self._OnEditSchemeItemNameClicked(self._outfitID)
  end
end

function AssemblySaveSchemeItem:_OnSchemeItemClicked(outfitID)
  self:SetSelected(outfitID == 0 and self._outfitID == -1 or self._outfitID == outfitID)
end

function AssemblySaveSchemeItem:_OnRefreshCustomOutfitName(index)
  if self._myCustomOutfit and self._myCustomOutfit.index == index then
    local customOutfit = Server.PresetServer:GetSOLArmedForceOutfit(index)
    self._myCustomOutfit = customOutfit
    local name = self._myCustomOutfit.name ~= "" and self._myCustomOutfit.name or Module.ArmedForce.Config.Loc.EmptyPlanString
    self._wtCustomOutfitName:SetText(name)
  end
end

function AssemblySaveSchemeItem:_InitShortcuts()
  self:_RemoveShortcuts()
  self._EditSchemeNameHandle = self:AddInputActionBinding("Assembly_Preset_Naming_Gamepad", EInputEvent.IE_Pressed, self._OnEditNameBtnClicked, self, EDisplayInputActionPriority.UI_Pop)
end

function AssemblySaveSchemeItem:_RemoveShortcuts()
  if self._EditSchemeNameHandle then
    self:RemoveInputActionBinding(self._EditSchemeNameHandle)
    self._EditSchemeNameHandle = nil
  end
end

return AssemblySaveSchemeItem
