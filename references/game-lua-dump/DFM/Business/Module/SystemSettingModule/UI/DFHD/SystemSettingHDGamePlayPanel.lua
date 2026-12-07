-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel
-- Debug sources: @SystemSettingHDGamePlayPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDGamePlayPanel = {}

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 16-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:Ctor]
SystemSettingHDGamePlayPanel.Ctor = function(self)
  self:_BindWidget()
  self._OrderListOpened = false
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 24-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_BindWidget]
SystemSettingHDGamePlayPanel.BindWidget = function(self)
  self._wtDescRootPanel = self:Wnd("DescRootPanel", UILightWidget)
  self._wtSortOrderList = self:Wnd("wtSortOrderList", UIWidgetBase)
  self._wtSortlistExpandable = self:Wnd("wtSortlistExpandable", UIWidgetBase)
  self._wtRootScrollBox = self:Wnd("wtRootScrollBox", UILightWidget)
  self._wtItemPanel = self:Wnd("wtItemPanel", UILightWidget)
  self._wtAutoNewlineBtn = self:Wnd("WBP_SetUpComponent_Check_3", UIWidgetBase)
  self._wtSortEveryEnterBtn = self:Wnd("WBP_SetUpComponent_Check_4", UIWidgetBase)
  self._wtRepairMergeBtn = self:Wnd("WBP_SetUpComponent_RepairMerge", UIWidgetBase)
  self._wtCompleteArmorFirstBtn = self:Wnd("WBP_SetUpComponent_Check_V1", UIWidgetBase)
  self._wtDrugDurationSlider = self:Wnd("WBP_SetUpComponent", UIWidgetBase)
  self._wtSecondLanguageForPeakGameBtn = self:Wnd("SecondLanguageForPeakGame", UIWidgetBase)
  self._wtSecondLanguageTxt = self._wtSecondLanguageForPeakGameBtn:Wnd("TextBlock", UITextBlock)
  self._wtSecondLanguageForPeakGameBtn:Wnd("_wtJumpBtn", UIButton):Event("OnClicked", self._OpenSecondLanguage, self)
  self._wtInGameTextChatSwitcher = self:Wnd("wtInGameTextChatSwitcher", UIWidgetBase)
  self._wtSortListSlot = self._wtSortlistExpandable:Wnd("DFNamedSlot_97", UIWidgetBase)
  self._wtSetUpComponent_Cycle = self:Wnd("WBP_SetUpComponent_Cycle", UIWidgetBase)
  self._wtSetUpComponent_Check_System_2 = self:Wnd("Check_System_2", UIWidgetBase)
  self._wtSetUpComponent_ListTitle_Crossplay = self:Wnd("WBP_SetUpComponent_ListTitle_Crossplay", UIWidgetBase)
  self._wtSetUpComponent_Crossplay_Type = self:Wnd("WBP_SetUpComponent_Crossplay_Type", UIWidgetBase)
  self._wtSortPanel = self:Wnd("WBP_SetUp_Game_SortPanel", SystemSettingPanelSortPanelHD)
  self._wtSetUpComponent_SplitBtn_3 = self:Wnd("WBP_SetUpComponent_SplitBtn_3", UIWidgetBase)
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 50-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_BindBtnEvent]
SystemSettingHDGamePlayPanel.BindBtnEvent = function(self)
  self._wtSortlistExpandable:Event("OnExpandStateChanged", self._OnSortlistExpandStateChanged, self)
  self._wtAutoNewlineBtn:Event("OnStageChanged", self._OnAutoNewlineBtnStageChanged, self)
  self._wtSortEveryEnterBtn:Event("OnStageChanged", self._OnSortEveryEnterBtnStageChanged, self)
  self._wtRepairMergeBtn:Event("OnStageChanged", self._OnRepairMergeBtnStageChanged, self)
  self:AddLuaEvent(self._wtSortPanel.evtOnFocusLost, self._OnSortPanelFocusLost, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSetUserFocusToCrossplay, self.SetFocusToCrossplay, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSetSecondLanguage, self.OnSetSecondLanguage, self)
  if IsXboxSeries() then
    self:AddLuaEvent(Server.PlatformPrivilegeServer.Events.evtOnCrossPlayPrivilegeChanged, self._OnPlatCrossPlayChanged, self)
  end
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 65-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_OnSortlistExpandStateChanged]
SystemSettingHDGamePlayPanel.OnSortlistExpandStateChanged = function(self, bExpanded)
  if bExpanded then
    self._wtRootScrollBox:ScrollToEnd()
    self:_RegisterSortListNav()
    self._OrderListOpened = true
  else
    self:_RemoveSortListNav()
    self._OrderListOpened = false
  end
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_OnSortEveryEnterBtnStageChanged]
SystemSettingHDGamePlayPanel.OnSortEveryEnterBtnStageChanged = function(self, stage)
  self:_MarkSettingChange()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_OnRepairMergeBtnStageChanged]
SystemSettingHDGamePlayPanel.OnRepairMergeBtnStageChanged = function(self, bOpen)
  if bOpen then
    self._wtCompleteArmorFirstBtn:SelfHitTestInvisible()
  else
    self._wtCompleteArmorFirstBtn:Collapsed()
  end
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 94-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_OnPlatCrossPlayChanged]
SystemSettingHDGamePlayPanel.OnPlatCrossPlayChanged = function(self, bCrossplay)
  self:_UpdateCrossplayItemEnabled()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 99-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_UpdateCrossplayItemEnabled]
SystemSettingHDGamePlayPanel.UpdateCrossplayItemEnabled = function(self)
  if IsConsole() and IsConsole() and self._wtSetUpComponent_ListTitle_Crossplay and self._wtSetUpComponent_Crossplay_Type and IsXboxSeries() then
    if Server.PlatformPrivilegeServer._hasCheckedPlatformPrivileges and not Server.PlatformPrivilegeServer.hasCrossPlayPrivilege then
      self._wtSetUpComponent_Crossplay_Type:DisableItem(true)
    else
      self._wtSetUpComponent_Crossplay_Type:DisableItem(false)
    end
  end
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 115-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:OnOpen]
SystemSettingHDGamePlayPanel.OnOpen = function(self)
  if IsConsole() then
    self._wtSetUpComponent_Cycle:Collapsed()
    self._wtSetUpComponent_Check_System_2:Collapsed()
    if IsConsole() and self._wtSetUpComponent_ListTitle_Crossplay and self._wtSetUpComponent_Crossplay_Type then
      self._wtSetUpComponent_ListTitle_Crossplay:Visible()
      self._wtSetUpComponent_Crossplay_Type:Visible()
    end
  else
    self._wtSetUpComponent_Cycle:Visible()
  end
  if (not IsConsole() or Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game) and self._wtSetUpComponent_ListTitle_Crossplay and self._wtSetUpComponent_Crossplay_Type then
    self._wtSetUpComponent_ListTitle_Crossplay:Collapsed()
    self._wtSetUpComponent_Crossplay_Type:Collapsed()
  end
  if IsBuildRegionCN() then
    self._wtSecondLanguageForPeakGameBtn:Collapsed()
  end
  self:_BindBtnEvent()
  CommonSettingLogicHD.RefreshItemUIBackground(self._wtItemPanel)
  self:InitSecondLanguageTxt()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 154-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:SetFocusToCrossplay]
SystemSettingHDGamePlayPanel.SetFocusToCrossplay = function(self)
  Timer.DelayCall(0.01, function()
    if self._wtSetUpComponent_Crossplay_Type then
      WidgetUtil.SetUserFocusToWidget(self._wtSetUpComponent_Crossplay_Type, true)
    end
  end)
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 162-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:InitSecondLanguageTxt]
SystemSettingHDGamePlayPanel.InitSecondLanguageTxt = function(self)
  local clientGameSettingHD = import("ClientGameSettingHD").Get()
  if clientGameSettingHD then
    local cultureSign = clientGameSettingHD.SecondLanguage
    local displayLanguageText = ""
    if cultureSign and cultureSign ~= "" then
      displayLanguageText = string.format("<dfmrichtext type=\"img\" id=\"SetUpText_%s\"/>", cultureSign)
    else
      displayLanguageText = Module.SystemSetting.Config.Loc.NotSelect
    end
    if cultureSign == "zh-Hans" then
      displayLanguageText = "<dfmrichtext type=\"img\" id=\"SetUpText_zh\"/>"
    end
    self._wtSecondLanguageTxt:SetText(string.format(Module.SystemSetting.Config.Loc.SecondLanguageIs, displayLanguageText))
  end
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:OnSetSecondLanguage]
SystemSettingHDGamePlayPanel.OnSetSecondLanguage = function(self, txt)
  self._wtSecondLanguageTxt:SetText(string.format(Module.SystemSetting.Config.Loc.SecondLanguageIs, txt))
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 184-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:OnShowBegin]
SystemSettingHDGamePlayPanel.OnShowBegin = function(self)
  if ItemOperaTool.IsAutoLootEnabled() then
    self._wtSetUpComponent_SplitBtn_3:SelfHitTestInvisible()
  else
    self._wtSetUpComponent_SplitBtn_3:Collapsed()
  end
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.GamePlaySetting and not IsConsole() then
    local list = {
      {
        actionName = "Setting_Confirm_Gamepad",
        func = nil,
        caller = nil,
        bUIOnly = true
      },
      {
        actionName = "Reset",
        func = self._OnReset,
        caller = self
      }
    }
    local globolList = Module.SystemSetting.Field:GetGlobalSummaryList()
    for _, v in ipairs(globolList) do
      table.insert(list, v)
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(list, false)
    self:_RegisterNavGroup()
  end
  if IsConsole() and IsConsole() and self._wtSetUpComponent_ListTitle_Crossplay and self._wtSetUpComponent_Crossplay_Type then
    self:_UpdateCrossplayItemEnabled()
  end
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 222-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:OnShow]
SystemSettingHDGamePlayPanel.OnShow = function(self)
  Module.CommonBar:BindBackHandler(function()
    local CloudSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD")
    CloudSettingLogicHD.CheckUnsave()
  end, self)
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.GamePlaySetting then
    Module.SystemSetting.Field:SetDescRootPanelHD(self._wtDescRootPanel)
    Module.SystemSetting.Field:SetCurrentSettingPanelHD(self)
    self:_InitOrderList()
    if IsConsole() then
      Module.CommonBar:SetBottomBarTempInputSummaryList({
        {
          actionName = "Setting_Confirm_Gamepad",
          func = nil,
          caller = nil,
          bUIOnly = true
        },
        {
          actionName = "Reset",
          func = self._OnReset,
          caller = self
        }
      }, false)
      self:_RegisterNavGroup()
    end
  end
  self._wtDrugDurationSlider:SelfHitTestInvisible()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 256-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_OnReset]
SystemSettingHDGamePlayPanel.OnReset = function(self)
  local function fReset()
    SettingLogicHD.ResetCurrentSettings()
    
    self:ResetSecondLanguage()
    self:ResetRouletteItems()
  end

  local resetInputTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetGamePlayTxt
  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  Module.CommonTips:ShowConfirmWindow(resetInputTxt, CreateCallBack(fReset, self), nil, cancelTxt, confirmTxt)
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 268-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:OnHideBegin]
SystemSettingHDGamePlayPanel.OnHideBegin = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  if self._bSettingChange then
    self._bSettingChange = false
    Server.InventoryServer:DoChangeSortConfig()
  end
  self:_RemoveNavGroup()
  self:_CloseSortList()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 280-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:OnHide]
SystemSettingHDGamePlayPanel.OnHide = function(self)
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetDescRootPanelHD(nil)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
  if self._reorderableListComponent then
    self._reorderableListComponent:Reset()
  end
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 289-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_InitOrderList]
SystemSettingHDGamePlayPanel.InitOrderList = function(self)
  self._mapClsID2OrderCell = {}
  self._wtSortOrderList:ClearChildren()
  local sortOrderList = Server.InventoryServer:GetSortClsOrder()
  for _, clsType in ipairs(sortOrderList) do
    local newCell = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.SystemSettingPanelSortOrderCellHD)
    newCell:Init(clsType)
    newCell:BindClickedCallback(self._OnCellClicked, self)
    self._mapClsID2OrderCell[clsType] = newCell
    self._wtSortOrderList:AddChild(newCell)
  end

  local function fOnDragStart(cell)
    cell:SetSelected(true)
  end

  local function fOnDragStop(cell)
    cell:SetSelected(false)
  end

  local function fOnSwapPosEachStep(lastIndex, newIndex)
  end

  local function fOnShiftPosFinally(lastIndex, newIndex)
    Server.InventoryServer:ShiftSwapSortOrder(lastIndex, newIndex)
    self:_MarkSettingChange()
  end

  local params = {
    verticalBox = self._wtSortOrderList,
    rootScrollBox = self._wtRootScrollBox,
    upAutoScrollArea = self._wtUpAutoScrollArea,
    downAutoScrollArea = self._wtDownAutoScrollArea,
    fOnDragStart = fOnDragStart,
    fOnDragStop = fOnDragStop,
    fOnShiftPosFinally = fOnShiftPosFinally
  }
  self._reorderableListComponent = Module.CommonWidget:InitReorderableList(params)
  local gamepadParams = {
    ownerWidget = self,
    fOnGamepadMoveBegin = self._fOnGamepadMoveBegin,
    fOnGamepadMoveFinish = self._fOnGamepadMoveFinish,
    fOnGamepadMoveCancel = self._fOnGamepadMoveCancel
  }
  self._reorderableListComponent:InitGamepadParams(gamepadParams)
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 347-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_MarkSettingChange]
SystemSettingHDGamePlayPanel.MarkSettingChange = function(self)
  self._bSettingChange = true
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 351-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_OnClickBtn]
SystemSettingHDGamePlayPanel.OnClickBtn = function(self)
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 354-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_OpenSecondLanguage]
SystemSettingHDGamePlayPanel.OpenSecondLanguage = function(self)
  Module.Guide:SendMsg(EGuideMsgSig.SystemSettingSecondLanguageClicked)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingSecondLanguagePopView)
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 361-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_RegisterNavGroup]
SystemSettingHDGamePlayPanel.RegisterNavGroup = function(self)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtRootScrollBox, self, "Grid1D")
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(self._wtRootScrollBox)
    self._NavGroup:SetScrollRecipient(self._wtRootScrollBox)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 374-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_RemoveNavGroup]
SystemSettingHDGamePlayPanel.RemoveNavGroup = function(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 381-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_RegisterSortListNav]
SystemSettingHDGamePlayPanel.RegisterSortListNav = function(self)
  self:_RemoveSortListNav()
  if not self._SortListNavGroup then
    self._SortListNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtSortListSlot, self._wtSortListSlot, "Hittest")
  end
  if self._SortListNavGroup then
    self._SortListNavGroup:AddNavWidgetToArray(self._wtSortListSlot)
    self._SortListNavGroup:SetScrollRecipient(self._wtRootScrollBox)
    self._SortListNavGroup:MarkIsStackControlGroup()
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._SortListNavGroup)
  end
  self._normalSettingInputSnapshot = Module.CommonBar:TakeBottomBarTempInputSummarySnapshot()
  self:_SetInputSummaryToOrederList()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 401-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_RemoveSortListNav]
SystemSettingHDGamePlayPanel.RemoveSortListNav = function(self)
  if self._SortListNavGroup then
    WidgetUtil.RemoveNavigationGroup(self._wtSortListSlot)
    self._SortListNavGroup = nil
  end
  if self._normalSettingInputSnapshot then
    Module.CommonBar:ApplyBottomBarTempInputSummarySnapshot(self._normalSettingInputSnapshot, true)
    self._normalSettingInputSnapshot = nil
  end
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 420-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_CloseSortList]
SystemSettingHDGamePlayPanel.CloseSortList = function(self)
  local wtCheckBox = self._wtSortlistExpandable:Wnd("WBP_SetUpComponent_CheckOrder", UIWidgetBase):Wnd("DFCheckBox_101", UIWidgetBase)
  if wtCheckBox and self._OrderListOpened == true then
    wtCheckBox:NavigationClick()
  end
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 428-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_fOnGamepadMoveBegin]
SystemSettingHDGamePlayPanel.fOnGamepadMoveBegin = function(self, self)
  loginfo("_fOnGamepadMoveBegin")
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 432-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_fOnGamepadMoveFinish]
SystemSettingHDGamePlayPanel.fOnGamepadMoveFinish = function(self, self, lastIndex, newIndex)
  if self._OrderListOpened == false then
    return
  end
  if lastIndex ~= 0 and newIndex ~= 0 and lastIndex ~= newIndex then
    Server.InventoryServer:ShiftSwapSortOrder(lastIndex, newIndex)
    self:_MarkSettingChange()
  end
  self:_SetInputSummaryToOrederList()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 446-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_fOnGamepadMoveCancel]
SystemSettingHDGamePlayPanel.fOnGamepadMoveCancel = function(self, self)
  if self._OrderListOpened == false then
    return
  end
  self:_SetInputSummaryToOrederList()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 454-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_SetInputSummaryToOrederList]
SystemSettingHDGamePlayPanel.SetInputSummaryToOrederList = function(self)
  local summaryList = {}
  table.insert(summaryList, {
    actionName = "Select",
    func = nil,
    caller = self,
    bUIOnly = true,
    bHideIcon = false
  })
  table.insert(summaryList, {
    actionName = "Back",
    func = self._CloseSortList,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 464-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_OnSortPanelFocusLost]
SystemSettingHDGamePlayPanel.OnSortPanelFocusLost = function(self)
  self:_ResetSortList()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 472-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:ResetSecondLanguage]
SystemSettingHDGamePlayPanel.ResetSecondLanguage = function(self)
  local clientGameSettingHD = import("ClientGameSettingHD").Get()
  if clientGameSettingHD then
    clientGameSettingHD.SecondLanguage = ""
    clientGameSettingHD:SaveToSaved()
  end
  self:InitSecondLanguageTxt()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 481-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:ResetRouletteItems]
SystemSettingHDGamePlayPanel.ResetRouletteItems = function(self)
  SettingLogicHD.ResetRouletteItems()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 485-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:_ResetSortList]
SystemSettingHDGamePlayPanel.ResetSortList = function(self)
  for _, cell in pairs(self._mapClsID2OrderCell) do
    cell:ResetAll()
  end
  self._reorderableListComponent:ResetAll()
end

-- Original source @SystemSettingHDGamePlayPanel.lua, lines 493-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDGamePlayPanel][string:OnClose]
SystemSettingHDGamePlayPanel.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

return SystemSettingHDGamePlayPanel
