-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatReport
-- Debug sources: @ChatReport.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatReport = {}

-- Original source @ChatReport.lua, lines 12-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatReport][string:Ctor]
ChatReport.Ctor = function(self)
  self._wtBtnCopy = self:Wnd("wtCopyBtn", DFCommonButtonOnly)
  self._wtBtnCopy:SetMainTitle(Module.Chat.Config.Loc.Copy)
  self._wtBtnCopy:Event("OnClicked", self._OnCopyBtnClick, self)
  self._wtBtnReport = self:Wnd("wtReportBtn", DFCommonButtonOnly)
  self._wtBtnReport:SetMainTitle(Module.Chat.Config.Loc.Report)
  self._wtBtnReport:Event("OnClicked", self._OnReportBtnClick, self)
  self._wtBgReport = self:Wnd("Image", UIImage)
  self._root = self:Wnd("DFCanvasPanel_32", UIWidgetBase)
end

-- Original source @ChatReport.lua, lines 29-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatReport][string:OnInitExtraData]
ChatReport.OnInitExtraData = function(self, reportInfo, parent)
  self._showText = reportInfo.showText
  self._playerInfo = reportInfo.playerInfo
  self._parent = parent
  self._copyText = Module.Chat.Field:ConvertShowText(self._showText)
  self:UpdatePosition()
end

-- Original source @ChatReport.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatReport][string:OnOpen]
ChatReport.OnOpen = function(self)
  self._OnMouseButtonDownEventHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnMouseButtonDown, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self._ShowModuleNtf, self)
  self:AddLuaEvent(Module.Mail.Config.evtCloseTipUI, self.CloseTipUI, self)
  self:_CheckShowModule()
end

-- Original source @ChatReport.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatReport][string:_CheckShowModule]
ChatReport.CheckShowModule = function(self)
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemTssReport) == EFirstLockResult.Open then
    self._wtBtnReport:Visible()
  else
    self._wtBtnReport:Collapsed()
  end
end

-- Original source @ChatReport.lua, lines 53-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatReport][string:_ShowModuleNtf]
ChatReport.ShowModuleNtf = function(self, moduleId, isUnLock)
  if moduleId == SwitchSystemID.SwitchSyetemTssReport then
    if isUnLock then
      self._wtBtnReport:Visible()
    else
      self._wtBtnReport:Collapsed()
    end
  end
end

-- Original source @ChatReport.lua, lines 64-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatReport][string:_OnCopyBtnClick]
ChatReport.OnCopyBtnClick = function(self)
  loginfo("ChatReport:_OnCopyBtnClick()")
  Module.Chat.Config.evtCopyText:Invoke(self._copyText)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ChatReport.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatReport][string:_OnReportBtnClick]
ChatReport.OnReportBtnClick = function(self)
  Module.Report:ReportPlayer(self._playerInfo, 1, nil, self._copyText, nil, ReportEntrance.ReportComment)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ChatReport.lua, lines 76-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatReport][string:_OnMouseButtonDown]
ChatReport.OnMouseButtonDown = function(self, mouseEvent)
  local sceenPos = mouseEvent:GetScreenSpacePosition()
  local geometry = self._wtBgReport:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
  if not isUnder then
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @ChatReport.lua, lines 85-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatReport][string:UpdatePosition]
ChatReport.UpdatePosition = function(self)
  if self._parent == nil then
    return
  end
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  local targetAbsolutePos = self._parent:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(1, 0))
  local targetLocalPosition = viewportGeometry:AbsoluteToLocal(targetAbsolutePos)
  local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._root)
  local anchor = FAnchors()
  anchor.Minimum = FVector2D(0, 0)
  anchor.Maximum = FVector2D(0, 0)
  slot:SetAnchors(anchor)
  slot:SetAlignment(FVector2D(0, 0))
  slot:SetPosition(targetLocalPosition)
end

-- Original source @ChatReport.lua, lines 102-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatReport][string:OnClose]
ChatReport.OnClose = function(self)
  self:RemoveAllLuaEvent()
  if self._OnMouseButtonDownEventHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._OnMouseButtonDownEventHandle)
  end
end

-- Original source @ChatReport.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatReport][string:CloseTipUI]
ChatReport.CloseTipUI = function(self)
  Facade.UIManager:CloseUI(self)
end

return ChatReport
