-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain
-- Debug sources: @CustomLayoutMain.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutMain = {}

-- Original source @CustomLayoutMain.lua, lines 15-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:Ctor]
CustomLayoutMain.Ctor = function(self)
  self._wtBtnRevoke = self:Wnd("Revoke", UIWidgetBase):Wnd("DFButton_24", UIButton)
  self._wtBtnRevoke:Event("OnClicked", self._OnRevokeBtnClick, self)
  self._wtBtnRestore = self:Wnd("Restore", UIWidgetBase):Wnd("DFButton_24", UIButton)
  self._wtBtnRestore:Event("OnClicked", self._OnRestoreBtnClick, self)
  self._wtBtnResetLayout = self:Wnd("ResetLayout", DFCommonButtonOnly)
  self._wtBtnResetLayout:Event("OnClicked", self._OnResetLayoutBtnClick, self)
  self._wtBtnStore = self:Wnd("Store", DFCommonButtonOnly)
  self._wtBtnStore:Event("OnClicked", self._OnStoreBtnClick, self)
  self._wtBtnManager = self:Wnd("Manager", DFCommonButtonOnly)
  self._wtBtnManager:Event("OnClicked", self._OnManagerBtnClick, self)
  self._wtTxtManager = self:Wnd("Manager", UIWidgetBase):Wnd("RichTextBlock_Common", UITextBlock)
  self._wtBtnQuit = self:Wnd("Quit", UIButton)
  self._wtBtnQuit:Event("OnClicked", self._OnQuitBtnClick, self)
  self._wtBtnBG = self:Wnd("ButtonBG", UIButton)
  self._wtBtnBG:Event("OnClicked", self._OnBGBtnClick, self)
  self._wtShareImage = self:Wnd("wtShareImage", UIButton)
  self._wtShare = self:Wnd("Share", UIButton)
  self._wtShare:Event("OnClicked", self.ShareCustomLayout, self)
  self._wtSync = self:Wnd("Sync", UIButton)
  self._wtSync:Event("OnClicked", self._OnSyncClick, self)
  self._wtAttachPanel = self:Wnd("WBP_Custom_Edit", UIWidgetBase)
  self._wtNamedSlotLayout = self:Wnd("NamedSlot_76", UIWidgetBase)
  self._wtTopPanel = self:Wnd("CanvasPanel_3", UIWidgetBase)
  self._wtCheckBoxTop = self:Wnd("CheckBox_219", UICheckBox)
  self._wtCheckBoxTop:SetCallback(self._TopPanelChange, self)
  self._wtTxtLayoutName = self:Wnd("RichTextBlock", UITextBlock)
  self._wtTxtPlayerName = self:Wnd("RichTextBlock_101", UITextBlock)
  self._curLayoutName = "SOLLayout"
  self._isSharedLayout = false
  self._bIsChange = false
  self._custLayoutDCCDO = UMobileCustomLayoutDataCenter.Get(GetGameInstance())
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  self._LayoutImagePathTbl = {
    SOLLayout = "PaperSprite'/Game/UI/UIAtlas/System/Custom/BakedSprite/Custom_Icon_0002.Custom_Icon_0002'",
    BattleLayout = "PaperSprite'/Game/UI/UIAtlas/System/Custom/BakedSprite/Custom_Icon_0001.Custom_Icon_0001'"
  }
end

-- Original source @CustomLayoutMain.lua, lines 77-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:OnOpen]
CustomLayoutMain.OnOpen = function(self)
  self._curLayoutName = EGameRule2LayoutName[Module.SystemSetting.Field:GetGameRule()]
  self._custLayoutDCCDO:UpdateLayoutNameIncustom(self._curLayoutName)
  self._wtBtnManager:Visible()
  self._wtShare:Visible()
  self._wtShareImage:Visible()
  self._wtBtnStore:Collapsed()
  self:AddLuaEvent(Server.SystemSettingServer.Events.evtRecvSearchShareLayout, self._OnRecvSearchShareLayout, self)
  self:AddLuaEvent(Server.SystemSettingServer.Events.evtLoadSchemeData, self._OnRecvSchemeShareLayout, self)
  UClientSettingDelagate.Get(self).OnCusmtomButtonChange:Add(CreateCPlusCallBack(self._OnCusmtomButtonChange, self))
  Module.CommonBar:SetTopBarVisible(false)
  self:FetchLayoutPanel()
  self:RefreshVisibleLayoutName()
  self._wtSync:AsyncSetImageIconPathAllState(self._LayoutImagePathTbl[self._curLayoutName], true)
  self._custLayoutDCCDO:SetPrecisePosMatch(true)
end

-- Original source @CustomLayoutMain.lua, lines 97-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:FetchLayoutPanel]
CustomLayoutMain.FetchLayoutPanel = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtNamedSlotLayout)
  if self._curLayoutName == "SOLLayout" then
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CustomLayoutSOL, self._wtNamedSlotLayout)
    local newCell = getfromweak(weakUIIns)
    if newCell then
      self._wtCustomLayout = newCell
      self._wtCustomLayout:SetAttachPanel(self._wtAttachPanel)
      self._wtCustomBaseLayout = self._wtCustomLayout:Wnd("WBP_CustomBaseTemplate", UIWidgetBase)
    end
  else
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CustomLayoutBattle, self._wtNamedSlotLayout)
    local newCell = getfromweak(weakUIIns)
    if newCell then
      self._wtCustomLayout = newCell
      self._wtCustomLayout:SetAttachPanel(self._wtAttachPanel)
      self._wtCustomBaseLayout = self._wtCustomLayout:Wnd("WBP_CustomBaseTemplate", UIWidgetBase)
    end
  end
end

-- Original source @CustomLayoutMain.lua, lines 129-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:OnShow]
CustomLayoutMain.OnShow = function(self)
  self:_ClearCheckOutOfViewportTimer()
  self._checkOutOfViewportTimerHandle = Timer.DelayCall(0.1, self.CheckOutOfViewport, self)
end

-- Original source @CustomLayoutMain.lua, lines 134-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:_OnResetLayoutBtnClick]
CustomLayoutMain.OnResetLayoutBtnClick = function(self)
  self._wtCustomBaseLayout:OnAttachNewDragBtn(nil)

  local function f()
    self._wtCustomLayout:ResetConfig(self._curLayoutName)
  end

  Timer.DelayCall(0.1, f, self)
  self._wtBtnStore:Visible()
  self._wtBtnManager:Collapsed()
  self._wtShare:HitTestInvisible()
  self._wtShareImage:Collapsed()
  self._bIsChange = true
end

-- Original source @CustomLayoutMain.lua, lines 148-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:_OnStoreBtnClick]
CustomLayoutMain.OnStoreBtnClick = function(self)
  self._wtAttachPanel:AttachDragBtnPress(nil)
  self._wtCustomBaseLayout:OnAttachNewDragBtn(nil)

  local function f()
    self._wtCustomLayout:SaveConfig(self._curLayoutName)
    Server.SystemSettingServer:SendCustomLayoutInfo(self._curLayoutName, "StoreBtn")
    local rotationMode = self._wtCustomLayout:GetFunctionBtnRotationMode()
    Module.SystemSetting.Config.Event.evtFunctionBtnRotationModeChange:Invoke(rotationMode)
    self._bIsChange = false
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game or Server.IrisSafeHouseServer.bIsInRange then
      UDFMMobileCustomLayoutBPLibrary.TouchAreaTGPAReportForCustomPanel()
    end
  end

  Timer.DelayCall(0.1, f, self)
  self._wtBtnStore:Collapsed()
  self._wtBtnManager:Visible()
  self._wtShare:Visible()
  self._wtShareImage:Visible()
end

-- Original source @CustomLayoutMain.lua, lines 171-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:ChangeLayout]
CustomLayoutMain.ChangeLayout = function(self, layoutName)
  self._wtCustomLayout:ClearCustomLayoutStack()
  Server.SystemSettingServer:SendCurrentUsingLayout("BaseLayout", layoutName, nil, "CustomLayoutMain:ChangeLayout")
  self._wtCustomLayout:ApplyConfig()
end

-- Original source @CustomLayoutMain.lua, lines 177-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:OnClose]
CustomLayoutMain.OnClose = function(self)
  loginfo("Close")
  self._custLayoutDCCDO:SetPrecisePosMatch(false)
end

-- Original source @CustomLayoutMain.lua, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:OnShowBegin]
CustomLayoutMain.OnShowBegin = function(self)
  self:BindBackAction(self._OnBackBtnClick, self)
end

-- Original source @CustomLayoutMain.lua, lines 186-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:OnHideBegin]
CustomLayoutMain.OnHideBegin = function(self)
  self:UnBindBackAction()
  self:_ClearCheckOutOfViewportTimer()
end

-- Original source @CustomLayoutMain.lua, lines 191-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:_OnBackBtnClick]
CustomLayoutMain.OnBackBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomLayoutMain.lua, lines 195-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutMain][string:OutOfViewportResetConfig]
CustomLayoutMain.OutOfViewportResetConfig = function(self)
  self._wtCustomBaseLayout:OnAttachNewDragBtn(nil)

  local function f()
    self._wtCustomLayout:ResetOutOfViewportHudConfig(self._curLayoutName)
  end

  Timer.DelayCall(0.1, f, self)
  self._wtBtnStore:Visible()
  self._wtBtnManager:Collapsed()
  self._wtShare:HitTestInvisible()
  self._wtShareImage:Collapsed()
  self._bIsChange = true
end

return CustomLayoutMain
