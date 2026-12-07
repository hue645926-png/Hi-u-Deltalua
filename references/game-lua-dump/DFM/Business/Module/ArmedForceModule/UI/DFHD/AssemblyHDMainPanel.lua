-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.DFHD.AssemblyHDMainPanel
-- Debug source: @AssemblyHDMainPanel.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/DFHD/AssemblyHDMainPanel.lua
-- Native chunk: module_bytecode/000220_AssemblyHDMainPanel.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local AssemblyEquipSlotView = require("DFM.Business.Module.ArmedForceModule.UI.MainV2.AssemblyEquipSlotView")
local GPUINavigationStrategy_Hittest = import("GPUINavigationStrategy_Hittest")
local AHallMainDisplayCtrl = import("HallMainDisplayCtrl")
local AssemblyHDMainPanel = ui("AssemblyHDMainPanel")
local ArmedForceConfig = Module.ArmedForce.Config
local heroDataTable = Module.ArmedForce.Config.heroDataTable
local ArmedForceViewLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceViewLogic")
local ArmedForcePresetLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForcePresetLogic")
local CheckEquipLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.CheckEquipLogic")
local AssemblyHDDrugsBtn = require("DFM.Business.Module.ArmedForceModule.UI.DFHD.AssemblyHDDrugsBtn")
local HeroHelperTool = require("DFM.StandaloneLua.BusinessTool.HeroHelperTool")
local CurrencyHelperTool = require("DFM.StandaloneLua.BusinessTool.CurrencyHelperTool")
local AssemblyEquipAmmoCase = require("DFM.Business.Module.ArmedForceModule.UI.DFHD.AssemblyEquipAmmoCase")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local QuickOperationLogic = require("DFM.Business.Module.ArmedForceModule.Logic.QuickOperation.QuickOperationLogic")
local ButtonName2ID = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.ButtonIdConfig")
local CommonBarHDTabGroupLogic = require("DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2")
local UGPInputDelegates = import("GPInputDelegates")
local ETipsTriggerReason = import("ETipsTriggerReason")
local TextStyleBlueprintLib = import("TextStyleBlueprintLib")
local UAmmoDataManager = import("AmmoDataManager")
local ammoMgr = UAmmoDataManager.Get()
local COVER_THE_SKIN = "bCoverTheSkin"

function AssemblyHDMainPanel:Ctor()
  self._subType = nil
  self.curRentalReddotProxy = nil
  self._waitInputSummaryList = nil
  self._wtHeroTitleNameText = self:Wnd("wtHeroTitleNameText", UITextBlock)
  self._wtExpertMainNameText = self:Wnd("wtExpertMainNameText", UITextBlock)
  self._wtExperIcon = self:Wnd("MI_UI_AssemblyMain", UIImage)
  self._wtSlotRoot = self:Wnd("CanvasPanel_3", UIWidgetBase)
  self._wtCurrencyClientTypeIcon = self:Wnd("DFImage_77", UIImage)
  self._wtAllEquipmentValue = self:Wnd("DFTypeWriterTextBlock_108", UITextBlock)
  self._wtCommonCheckInstruction = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  self._wtTipsAnchorInstruction = UIUtil.WndTipsAnchor(self, "wtTipsAnchorInstruction", self._OnShowInstruction, self._OnHideInstruction)
  self._wtReminderRoot = self:Wnd("wtReminderRoot", UIWidgetBase)
  self._wtAssemblyHDDrugsBtn = self:Wnd("wtAssemblyHDDrugsBtn", AssemblyHDDrugsBtn)
  self._wtAssemblyHDDrugsBtn:Event("OnClicked", self._OnQuickOperationBtnClicked, self, Module.ArmedForce.Config.ESubViewType.Medicine)
  self._wtAssemblyEquipAmmoCase = self:Wnd("wtAssemblyEquipAmmoCase", AssemblyEquipAmmoCase)
  self._wtAssemblyEquipAmmoCase:Event("OnClicked", self._OnQuickOperationBtnClicked, self, Module.ArmedForce.Config.ESubViewType.Bullet)
  self._wtBtnProcess = self:Wnd("wtCommonButtonV1S2", DFCommonButtonOnly)
  self._wtBtnProcess:Event("OnClicked", self.OnBtnProcessClicked, self)
  self._wtBtnProcess:Event("OnDeClicked", self._OnBtnProcessDeClicked, self)
  self._wtBtnProcess:SetMainTitle(Module.ArmedForce.Config.Loc.ConfirmAssemblyBtnText)
  self._wtRentalBtn = self:Wnd("wtRentalBtn", DFCommonButtonOnly)
  self._wtRentalBtn:Event("OnClicked", self._OnEquipmentRentalBtnClicked, self)
  self._wtRentalTips = self:Wnd("WBP_EquipmentOnLoan", UIWidgetBase)
  self._wtRentalTipsText = self._wtRentalTips:Wnd("DFTextBlock_127", UITextBlock)
  self._wtRentalTipsText:SetText(Module.ArmedForce.Config.Loc.EquipmentRentalStr)
  self._wtRentalCancelBtn = self._wtRentalTips:Wnd("DFButton_124", UIButton)
  self._wtRentalCancelBtn:Event("OnClicked", self.OnRentalCancelBtnClicked, self)
  self._wtRentalCancelBtn:Event("OnFocusReceivedEvent", self._InitRentalCancelBtnShortcut, self)
  self._wtRentalCancelBtn:Event("OnFocusLostEvent", self._RemoveRentalCancelBtnShortcut, self)
  self._wtValueTitle = self:Wnd("DFTextBlock_3", UITextBlock)
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultPrimary)
  self._NavWidgets = {}
  self._NavWidgets[#self._NavWidgets + 1] = self:Wnd("WBP_AssemblyEquipSlotView_2", AssemblyEquipSlotView)
  self._NavWidgets[#self._NavWidgets + 1] = self:Wnd("WBP_AssemblyEquipSlotView_3", AssemblyEquipSlotView)
  self._NavWidgets[#self._NavWidgets + 1] = self:Wnd("WBP_AssemblyEquipSlotView_4", AssemblyEquipSlotView)
  self._NavWidgets[#self._NavWidgets + 1] = self:Wnd("WBP_AssemblyEquipSlotView_5", AssemblyEquipSlotView)
  self._NavWidgets[#self._NavWidgets + 1] = self:Wnd("WBP_AssemblyEquipSlotView", AssemblyEquipSlotView)
  self._NavWidgets[#self._NavWidgets + 1] = self:Wnd("WBP_AssemblyEquipSlotView_1", AssemblyEquipSlotView)
  self._NavWidgets[#self._NavWidgets + 1] = self:Wnd("WBP_AssemblyEquipSlotView_9", AssemblyEquipSlotView)
  self._NavWidgets[#self._NavWidgets + 1] = self:Wnd("WBP_AssemblyEquipSlotView_6", AssemblyEquipSlotView)
  self._NavWidgets[#self._NavWidgets + 1] = self._wtAssemblyHDDrugsBtn
  self._NavWidgets[#self._NavWidgets + 1] = self._wtAssemblyEquipAmmoCase
  for i, Widget in ipairs(self._NavWidgets) do
    Widget:SetCppValue("bIsFocusable", true)
  end
  self._RotationVec = FVector2D(0, 0)
  self:InitHallMainDisplayCtrl()
  self._expiredSlots = {}
  self._currentEquipValue = 0
  self._currentPropValue = 0
  self.bMapNeedValueAbnormal = false
  self.bFullBodyValueAbnormal = false
end

function AssemblyHDMainPanel:OnInitExtraData(enterFromType)
  Server.ShopServer:TryCompareShopCdnVer()
  self._curEnterFromType = enterFromType
  self.bMapNeedValueAbnormal = false
  self._bShowAllEquipmentValueTips = false
  self._currentEquipValue = 0
  self._currentPropValue = 0
  self.bFullBodyValueAbnormal = false
end

function AssemblyHDMainPanel:OnOpen()
  Module.ArmedForce.Field:SetInAssembly(true)
  self:AddListeners()
  Server.TeamServer:DoSendEquipingStateNtf(true)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.ArmedForce.Config.Loc.Title)
end

function AssemblyHDMainPanel:OnShowBegin()
  Module.Hero:ResetShowHeroId()
  self:RegisterReddot()
  self:CheckStatus()
  Module.CommonBar:BindInfoHandler(nil)
  CheckEquipLogic.CheckEquipmentBeforEnterGameProcess()
  Server.CollectionServer:CSCollectionAutoDistributionReq()
  self:_RefreshHeroInfoByHeroId(Server.HeroServer:GetCurUsedHeroId())
  local lastUIID = Facade.UIManager:GetLastStackUIId()
  local subType = Module.ArmedForce.Config.ESubViewType.Main
  self:OnSubViewChanged(subType)
  Module.ArmedForce.Config.evtArmedForceMainShow:Invoke()
  Server.ArmedForceServer:TryCompareLocalMeleeWeaponVer()
  Server.ShopServer:FetchDynamicGuidePirce()
  Server.GameModeServer:SendPrepareMapBoard()
  Module.CommonBar:BindBackHandler(self.CloseMainPanel, self)
  Module.ArmedForce:SetIsOutfitting(true)
  self:_EnableNavigation(true)
  self:SetInputSummary()
  self:_InitShortCuts()
  Server.ArmedForceServer:ReqArmedForceGetCurRentalState()
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    self._wtValueTitle:SetText(Module.ArmedForce.Config.Loc.FullBodyValueTitle)
  else
    self._wtValueTitle:SetText(Module.ArmedForce.Config.Loc.EquipmentValueTitle)
  end
end

function AssemblyHDMainPanel:OnHideBegin()
  self:ReleaseTimer()
  self:_UninitShortCuts()
  self:UnRegisterReddot()
  Module.ArmedForce:RemoveAssembledTips(self, true)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  Module.Inventory:UnregisterCommonClickBehavior()
  Module.ArmedForce.Config.evtArmedForceMainHide:Invoke()
  Module.CommonWidget:CancelDragDrop()
  self:_OnHideInstruction()
  self:_EnableNavigation(false)
end

function AssemblyHDMainPanel:OnShow()
  Module.Inventory:RegisterCommonClickBehavior()
  Module.Inventory:CheckShowNotifyReissueWindow()
end

function AssemblyHDMainPanel:OnHide()
end

function AssemblyHDMainPanel:OnClose()
  Module.ArmedForce.Field:ResetEquipmentChangeReport()
  Server.TeamServer:DoSendEquipingStateNtf(false)
  self:RemoveAllLuaEvent()
end

function AssemblyHDMainPanel:OnActivate()
  Module.ArmedForce.Field:SetInAssembly(true)
  self:AddListeners()
  Server.TeamServer:DoSendEquipingStateNtf(true)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.ArmedForce.Config.Loc.Title)
end

function AssemblyHDMainPanel:OnDeactivate()
  Module.ArmedForce.Field:ResetEquipmentChangeReport()
  Server.TeamServer:DoSendEquipingStateNtf(false)
  self:RemoveAllLuaEvent()
end

function AssemblyHDMainPanel:AddListeners()
  self:AddLuaEvent(ArmedForceConfig.evtUIRootVisible, self.OnSetUIRootVisible, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtEquipAbnormalChanged, self.OnEquipAbnormalChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtAllEquipmentValueChanged, self.OnAllEquipmentValueChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtApplyOutfitFinished, self._PlayPresetApplyAnim, self)
  self:AddLuaEvent(Server.RoomServer.Events.evtKickedOutRoom, self.CloseRoom, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtSubViewChanged, self.OnSubViewChanged, self)
  self:AddLuaEvent(Module.IrisSafeHouse.Config.evtValueLack, self.OnValueLack, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtArmedForceRentalStatusChanged, self._OnArmedForceRentalStatusChanged, self)
  if IsHD() then
    self:AddLuaEvent(Module.Chat.Config.evtOnFrontChatMainPanelExiting, self.SetInputSummary, self)
  end
  self:AddLuaEvent(Module.ArmedForce.Config.evtInputSummaryListChanged, self.SetInputSummary, self)
  self:AddLuaEvent(Server.HeroServer.Events.evtSOLUsedHeroIdChanged, self._OnSOLUsedHeroIdChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnEquipItemExpiredChanged, self._HandleOnEquipItemExpiredChanged, self)
end

function AssemblyHDMainPanel:_MatchGatePunishFailed(ntf)
  if ntf then
    local playerName = ntf.punish_nick_name
    local punishInfo = ntf.punish_info
    loginfo("PreparationView:OnMatchGatePunishFailed", playerName)
    if playerName and punishInfo then
      do
        local punishMsg = Server.AccountServer:SerializePunishNtfMessage(punishInfo)
        if punishMsg then
          Module.CommonTips:ShowSimpleTip(punishMsg)
          return
        end
        local puishReasonStr = ""
        if punishInfo.reason then
          local accountPunishData = Facade.TableManager:GetTable("AccountPunishReason")
          local findedMsgData = table.find(accountPunishData, function(v, k)
            return k == tostring(punishInfo.reason)
          end)
          if findedMsgData then
            puishReasonStr = findedMsgData.Message
          else
            puishReasonStr = punishInfo.reason
          end
        end
        local limitTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(punishInfo.over_time)
        local tips = string.format(Module.Preparation.Config.Tips.MatchGatePunishFailed, playerName, puishReasonStr, limitTime)
        Module.CommonTips:ShowSimpleTip(tips)
      end
    end
  end
end

function AssemblyHDMainPanel:OnDrop(inGeometry, inDragDropEvent, operation)
  self:SelfHitTestInvisible()
end

function AssemblyHDMainPanel:GetEnterFromType()
  return self._curEnterFromType
end

function AssemblyHDMainPanel:CloseRoom()
  Module.ArmedForce:CloseMainPanel()
  Module.IrisSafeHouse:JumpToMainPanelHD()
end

function AssemblyHDMainPanel:CloseMainPanel()
  Module.ArmedForce:CloseMainPanel()
  self:CloseOrBackToMainPanel()
end

function AssemblyHDMainPanel:OnSetUIRootVisible(eSlateVisibility)
  loginfo("AssemblyHDMainPanel:OnSetUIRootVisible")
  local currentStackUI = Facade.UIManager:GetCurrentStackUI()
  if getfromweak(currentStackUI) == self then
    if eSlateVisibility == ESlateVisibility.SelfHitTestInvisible then
      self:SelfHitTestInvisible()
    elseif eSlateVisibility == ESlateVisibility.Visible then
      self:Visible()
    end
  end
end

function AssemblyHDMainPanel:OnAbnormalClicked(bShowButton)
  Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyWarningView, nil, self, bShowButton, CreateCallBack(self._DelayProcess, self))
end

function AssemblyHDMainPanel:_OnStartMatching()
  self:SetInputSummary()
end

function AssemblyHDMainPanel:_OnEndMatching()
  self:SetInputSummary()
end

function AssemblyHDMainPanel:OnRealGo()
end

function AssemblyHDMainPanel:OnValueLack()
  self:PlayAnimation(self.WBP_AssemblyMain_highlight, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

function AssemblyHDMainPanel:_OnArmedForceRentalStatusChanged()
  self:CheckStatus()
  if self._waitInputSummaryList then
    self:SetInputSummary(self._waitInputSummaryList)
  end
  CheckEquipLogic.CheckEquipmentBeforEnterGameProcess()
end

function AssemblyHDMainPanel:ReleaseTimer()
  self._wtReminderRoot:ClearChildren()
  if self._timerHandle then
    Timer.CancelDelay(self._timerHandle)
    self._timerHandle = nil
  end
end

local EHallMainDisplayType = import("EHallMainDisplayType")

function AssemblyHDMainPanel:OnSubViewChanged(subType)
  if subType == Module.ArmedForce.Config.ESubViewType.Main then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMain, "SetDisplayType", EHallMainDisplayType.Equip)
    self._subType = subType
  elseif subType == Module.ArmedForce.Config.ESubViewType.Equipment then
    self._subType = subType
  elseif subType == Module.ArmedForce.Config.ESubViewType.Medicine then
    local function fOnConfirm()
      QuickOperationLogic.BuyAndCarryQuickOperationDatas(subType)
    end
    
    self._subType = subType
    local itemHealthtab = Module.ArmedForce.Config.itemHealthtab
    local ids = table.keys(itemHealthtab)
    if not table.isempty(ids) and not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      Server.AuctionServer:DoBatchFetchSaleList(ids)
    end
    Module.ArmedForce.Config.evtArmedForceQuickOperationTryOpen:Invoke(subType)
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyHDQuickOperationMainView, nil, self, subType, fOnConfirm)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemQuickOperation)
  elseif subType == Module.ArmedForce.Config.ESubViewType.Bullet then
    local function fOnConfirm()
      QuickOperationLogic.BuyAndCarryQuickOperationDatas(subType)
    end
    
    self._subType = subType
    local matchIds = {}
    local typeInfo = Module.ArmedForce.Config.SlotType2Type[ESlotType.BulletLeft]
    if typeInfo then
      matchIds = Server.AuctionServer:GetSaleIdListFromType(typeInfo.mainType, typeInfo.subType)
    end
    if not table.isempty(matchIds) and not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      Server.AuctionServer:DoBatchFetchSaleList(matchIds)
    end
    Module.ArmedForce.Config.evtArmedForceQuickOperationTryOpen:Invoke(subType)
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyHDQuickOperationMainView, nil, self, subType, fOnConfirm)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemQuickOperation)
  elseif subType == Module.ArmedForce.Config.ESubViewType.Expert then
    self._subType = subType
    Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSystemHeroLobby, UIName2ID.HeroMainPanel)
  end
end

function AssemblyHDMainPanel:execCloseFlow()
  Module.ArmedForce.Field:MarkOutfitFlowFlag()
  if Server.ArmedForceServer:CheckIsRentalStatus() and Server.ArmedForceServer:GetCurSlotGroupId() ~= ESlotGroup.MainRental then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
  elseif Server.ArmedForceServer:GetCurSlotGroupId() ~= ESlotGroup.Player then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  end
  self:CloseMainPanel()
  self:CloseOrBackToMainPanel()
end

function AssemblyHDMainPanel:CloseOrBackToMainPanel()
  Module.ArmedForce:SetIsOutfitting(false)
  if self._curEnterFromType == ArmedForceConfig.EEnterFrom.RoomMain then
  else
    Module.IrisSafeHouse:JumpToMainPanelHD()
  end
end

function AssemblyHDMainPanel:OnPreGo(fRealGoCallback)
  self._fRealGoCallback = fRealGoCallback
  return self:OnBtnProcessClicked()
end

function AssemblyHDMainPanel:OnBtnProcessClicked()
  if Server.ArmedForceServer:CheckIsModeForbidEquipmentRental() and Server.ArmedForceServer:CheckIsRentalStatus() then
    Server.ArmedForceServer:ReqArmedForceCancelEquipmentRental(nil, 0.5)
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  end
  Module.ArmedForce.Config.evtArmedForceSureBtnClicked:Invoke()
  if not self.checkEquipAbnormalList then
    self.checkEquipAbnormalList = Module.ArmedForce.Field:GetCheckEquipAbnormalList()
  end
  if next(self.checkEquipAbnormalList) then
    self:OnAbnormalClicked(true)
    LogAnalysisTool.SetPresetTipValueByStr("IsTipShow", 1)
    for _, abnormaData in ipairs(self.checkEquipAbnormalList) do
      if abnormaData.abnormalType == Module.ArmedForce.Config.EAbnormalType.HasUnnecessaryItems then
        LogAnalysisTool.SetPresetTipValueByStr("TipSafeBoxNotClear", 1)
      elseif abnormaData.abnormalType == Module.ArmedForce.Config.EAbnormalType.LackMedicine then
        if abnormaData.lackMedicines then
          for _, medicineStr in ipairs(abnormaData.lackMedicines) do
            if medicineStr == tostring(Module.ArmedForce.Config.Loc.MedicineTypeString[EDispensingMedicineType.HP]) then
              LogAnalysisTool.SetPresetTipValueByStr("TipNoHealthMedicine", 1)
            elseif medicineStr == tostring(Module.ArmedForce.Config.Loc.MedicineTypeString[EDispensingMedicineType.BUFF]) then
              LogAnalysisTool.SetPresetTipValueByStr("TipNoStatusMedicine", 1)
            elseif medicineStr == tostring(Module.ArmedForce.Config.Loc.MedicineTypeString[EDispensingMedicineType.Armor]) then
              LogAnalysisTool.SetPresetTipValueByStr("TipNoArmorMedicine", 1)
            end
          end
        end
      elseif abnormaData.abnormalType == Module.ArmedForce.Config.EAbnormalType.StorageSpaceIsTight then
        LogAnalysisTool.SetPresetTipValueByStr("TipBagNoSpace", 1)
      elseif abnormaData.abnormalType == Module.ArmedForce.Config.EAbnormalType.LackBullet then
        LogAnalysisTool.SetPresetTipValueByStr("TipNoBullet", 1)
      elseif abnormaData.abnormalType == Module.ArmedForce.Config.EAbnormalType.InsufficientDurability and abnormaData.param and abnormaData.param.abnormalTypeList then
        for _, slotType in ipairs(abnormaData.param.abnormalTypeList) do
          if slotType == ESlotType.Helmet then
            LogAnalysisTool.SetPresetTipValueByStr("TipHelmetHealth", 1)
          elseif slotType == ESlotType.BreastPlate then
            LogAnalysisTool.SetPresetTipValueByStr("TipBreastPlateHealth", 1)
          end
        end
      end
    end
    return false
  end
  self:_DelayProcess()
  return true
end

function AssemblyHDMainPanel:_OnBtnProcessDeClicked()
  Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.ExistExpiredItem)
end

function AssemblyHDMainPanel:OnEquipAbnormalChanged()
  self.checkEquipAbnormalList = Module.ArmedForce.Field:GetCheckEquipAbnormalList()
end

local ListenAllEquipmentValueChangedSlotGroupMap = {
  [ESlotGroup.Player] = true,
  [ESlotGroup.MainRental] = true,
  [ESlotGroup.SOLChallenge] = true
}

function AssemblyHDMainPanel:OnAllEquipmentValueChanged(equipValue, currencyClientType, carryValue)
  self._currentEquipValue = equipValue
  self._currentPropValue = carryValue
  if not ListenAllEquipmentValueChangedSlotGroupMap[Server.ArmedForceServer:GetCurSlotGroupId()] then
    return
  end
  local iconPath = ECurrencyClientType2ImgPath[currencyClientType]
  self._wtCurrencyClientTypeIcon:AsyncSetImagePath(iconPath, false)
  local totalValue = equipValue
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    totalValue = totalValue + carryValue
  end
  if not Module.ArmedForce.Field:CheckRecordedValueEqual(totalValue) then
    self:PlayWidgetAnim(self.ValueChanges)
  end
  if self:IsInShowState() or self:IsInShowBeginState() then
    Module.ArmedForce.Field:SetRecordedValue(totalValue)
  end
  local totalValueStr = CurrencyHelperTool.GetCurrencyNumFormatStr(totalValue, CurrencyHelperTool.EKMThousandsType.None)
  local lowerLimitValue, upperLimitValue = Server.GameModeServer:GetMapNeedValue()
  local lowerLimitCheckData = Module.ArmedForce.Field:GetEquipmentCheckData(Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueNotEnough, 0)
  local lowerLimitCheckAbnormal = lowerLimitCheckData and lowerLimitCheckData.switch and equipValue < lowerLimitValue
  local upperLimitCheckData = Module.ArmedForce.Field:GetEquipmentCheckData(Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueExceeds, 0)
  local upperLimitCheckAbnormal = upperLimitCheckData and upperLimitCheckData.switch and upperLimitValue ~= 0 and equipValue > upperLimitValue
  if lowerLimitCheckAbnormal or upperLimitCheckAbnormal then
    self.bMapNeedValueAbnormal = true
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtAllEquipmentValue, "C004")
    self._wtAllEquipmentValue:SetText(totalValueStr)
  else
    self.bMapNeedValueAbnormal = false
  end
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    local upperLimitValueFullBody = Server.GameModeServer:GetPlayerTotalCarryInLimitValue()
    local upperLimitCheckAbnormalFullBody = upperLimitCheckData and upperLimitCheckData.switch and upperLimitValueFullBody ~= 0 and totalValue > upperLimitValueFullBody
    if upperLimitCheckAbnormalFullBody then
      self.bFullBodyValueAbnormal = true
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtAllEquipmentValue, "C004")
      self._wtAllEquipmentValue:SetText(totalValueStr)
    else
      self.bFullBodyValueAbnormal = false
    end
  end
  if not self.bMapNeedValueAbnormal and not self.bFullBodyValueAbnormal then
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtAllEquipmentValue, "C001")
    self._wtAllEquipmentValue:SetText(totalValueStr)
  end
end

function AssemblyHDMainPanel:OnRefreshView()
end

function AssemblyHDMainPanel:OnRefreshViewAboutHero()
end

function AssemblyHDMainPanel:_OnQuitActionHD()
  local gameModeServer = Server.GameModeServer
  local TeamSvr = Server.TeamServer
  if TeamSvr:IsMatching() then
    TeamSvr:SendCancelMatching()
  end
  if TeamSvr:IsCaptial() then
    local targetMatchMode = {
      Server.GameModeServer:GetUnknownGameMode()
    }
    TeamSvr:AsyncChangeTeamMatchMode(TeamSvr:GetTeamID(), targetMatchMode, TeamSvr:GetAutoMatchTeamMates()):Then(SafeCallBack(function()
      Module.CommonBar:ChangeStackUITab(UIName2ID.SandBoxMapView, function()
        Module.SandBoxMap:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow)
      end)
    end, self))
    return
  elseif not TeamSvr:IsInTeam() then
    gameModeServer:ResetMatchMode()
  else
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.GamePlayNotOpen)
  end
  Module.CommonBar:ChangeStackUITab(UIName2ID.SandBoxMapView, function()
    Module.SandBoxMap:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow)
  end)
end

function AssemblyHDMainPanel:_CheckBulletSlotCarryNumProcess()
  local bulletNum = {}
  local mainWeaponLeftItem = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft):GetEquipItem()
  if mainWeaponLeftItem then
    declare_if_nil(bulletNum, ESlotType.MainWeaponLeft, 0)
    local currentBulletNum, capacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(mainWeaponLeftItem:GetRawPropInfo())
    bulletNum[ESlotType.MainWeaponLeft] = bulletNum[ESlotType.MainWeaponLeft] + currentBulletNum
  end
  local mainWeaponRightItem = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight):GetEquipItem()
  if mainWeaponRightItem then
    declare_if_nil(bulletNum, ESlotType.MainWeaponRight, 0)
    local currentBulletNum, capacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(mainWeaponRightItem:GetRawPropInfo())
    bulletNum[ESlotType.MainWeaponRight] = bulletNum[ESlotType.MainWeaponRight] + currentBulletNum
  end
  for _, slotType in ipairs(ArmedForcePresetLogic.ContainerTypeList) do
    local containerSlot = Server.InventoryServer:GetSlot(slotType)
    local itemList = containerSlot:GetItems()
    for _, item in pairs(itemList) do
      if item:IsBullet() then
        if mainWeaponLeftItem and ammoMgr:IsMatchWeapon(mainWeaponLeftItem.id, item.id) then
          declare_if_nil(bulletNum, ESlotType.MainWeaponLeft, 0)
          bulletNum[ESlotType.MainWeaponLeft] = bulletNum[ESlotType.MainWeaponLeft] + item.num
        end
        if mainWeaponRightItem and ammoMgr:IsMatchWeapon(mainWeaponRightItem.id, item.id) then
          declare_if_nil(bulletNum, ESlotType.MainWeaponRight, 0)
          bulletNum[ESlotType.MainWeaponRight] = bulletNum[ESlotType.MainWeaponRight] + item.num
        end
      end
    end
  end
  
  local function fCheckBulletSlot(slotType)
    local bulletStr = slotType == ESlotType.MainWeaponLeft and "BulletCarryNum1" or "BulletCarryNum2"
    local intervalType = 0
    local curBulletNum = bulletNum[slotType]
    if curBulletNum then
      if 0 <= curBulletNum and curBulletNum < 100 then
        intervalType = 1
      elseif 100 <= curBulletNum and curBulletNum < 200 then
        intervalType = 2
      elseif 200 <= curBulletNum and curBulletNum < 300 then
        intervalType = 3
      elseif 300 <= curBulletNum then
        intervalType = 9
      end
    end
    LogAnalysisTool.SetPresetModuleUseValueByStr(bulletStr, intervalType)
  end
  
  fCheckBulletSlot(ESlotType.MainWeaponLeft)
  fCheckBulletSlot(ESlotType.MainWeaponRight)
end

function AssemblyHDMainPanel:_DelayProcess()
  self:_CheckBulletSlotCarryNumProcess()
  self._bIsProcessing = true
  Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.OutfitFinished)
  LogAnalysisTool.DoSendPresetTipLog()
  LogAnalysisTool.DoSendPresetModuleUseLog()
  self:execCloseFlow()
end

function AssemblyHDMainPanel:_RefreshHeroInfoByHeroId(heroId)
  heroId = setdefault(heroId, 0)
  local heroData = heroDataTable[tostring(heroId)]
  if heroData then
    local TitleName = string.format("%s - %s", HeroHelperTool.GetExpertTypeName(heroData.ArmedForceId), heroData.Title)
    self._wtExpertMainNameText:SetText(heroData.Name)
    self._wtHeroTitleNameText:SetText(TitleName)
    self._wtHeroTitleNameText:SetColorAndOpacity(Module.Hero.Config.ExpertNameColorMapping[heroData.ArmedForceId])
    self._wtExperIcon:AsyncSetImagePath(heroData.ExpertIcon, false)
    self._wtExperIcon:SetColorAndOpacity(Module.Hero.Config.ExpertIconColorMapping[heroData.ArmedForceId])
  end
end

function AssemblyHDMainPanel:_OnSOLUsedHeroIdChanged()
  self:_RefreshHeroInfoByHeroId(Server.HeroServer:GetCurUsedHeroId())
end

function AssemblyHDMainPanel:_OnAssemblyStorageBtnClicked(navTabIndex)
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    if readyState == 1 then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InMatching)
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
    end
    return
  end
  Module.ArmedForce.Config.evtArmedForceWarehouseBtnClicked:Invoke()
  Module.Inventory:ShowMainPanel(true, navTabIndex)
  LogAnalysisTool.SetPresetModuleUseValueByStr("Preset2Deposit", 1)
end

function AssemblyHDMainPanel:_OnPresetBtnClicked()
  LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SOLAssemblyOutfit)
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    if readyState == 1 then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InMatching)
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
    end
    return
  else
    local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleRecommendPreset)
    if moduleUnlockInfo and not moduleUnlockInfo.bIsUnlocked then
      Module.CommonTips:ShowSimpleTip(moduleUnlockInfo.unlocktips)
      return
    end
    if Server.ArmedForceServer:CheckIsRentalStatus() then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.EquipmentInRentalStatusCannotBeModifiedTips)
      return
    end
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.OutFit)
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyHDPresetMainPanel)
  end
end

function AssemblyHDMainPanel:_OnEquipmentRentalBtnClicked_Common()
  LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SOLAssemblyRental)
  if Server.ArmedForceServer:CheckIsModeForbidEquipmentRental() then
    logerror("AssemblyHDMainPanel:_OnEquipmentRentalBtnClicked: This mode does not support equipment rental")
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.RentalCannotUse)
    return false
  end
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    if readyState == 1 then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InMatching_Rental)
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying_Rental)
    end
    return false
  end
  Module.ArmedForce.Config.evtAssemblyMainPanelRentalBtnClicked:Invoke()
  return true
end

function AssemblyHDMainPanel:_OnEquipmentRentalBtnClicked()
  if not self:_OnEquipmentRentalBtnClicked_Common() then
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyHDRentalMainPanel, nil, self)
end

function AssemblyHDMainPanel:ExecuteEquipmentRentalBtnClicked(jumpIndex, consumableId, bUsed, slotIdx, weapon_group_id, equip_group_id)
  if not self:_OnEquipmentRentalBtnClicked_Common() then
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyHDRentalMainPanel, nil, self, jumpIndex, consumableId, bUsed, slotIdx, weapon_group_id, equip_group_id)
end

function AssemblyHDMainPanel:_OnChatBtnClicked()
  Module.CommonWidget:CancelDragDrop()
  Module.Mail:ShowChatPanel()
end

function AssemblyHDMainPanel:_OnMedicineBoxBtnClicked()
  self:_OnQuickOperationBtnClicked(Module.ArmedForce.Config.ESubViewType.Medicine)
end

function AssemblyHDMainPanel:_OnAmmunitionBoxBtnClicked()
  self:_OnQuickOperationBtnClicked(Module.ArmedForce.Config.ESubViewType.Bullet)
end

function AssemblyHDMainPanel:_OnGunsmithBtnClicked()
  local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
  local uiParam = GunsmithUIParam.SOLDefault()
  Module.Gunsmith:OpenInspectorMainUI(uiParam)
end

function AssemblyHDMainPanel:_OnExpertBtnClicked()
  Module.ArmedForce.Config.evtSubViewChanged:Invoke(Module.ArmedForce.Config.ESubViewType.Expert)
end

function AssemblyHDMainPanel:_OnQuickOperationBtnClicked(subViewType)
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.EquipmentInRentalStatusCannotBeModifiedTips)
    return
  end
  if subViewType == Module.ArmedForce.Config.ESubViewType.Bullet then
    local mainWeaponLeftItem = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft):GetEquipItem()
    local mainWeaponRightItem = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight):GetEquipItem()
    local pistrolItem = Server.InventoryServer:GetSlot(ESlotType.Pistrol):GetEquipItem()
    if not mainWeaponLeftItem and not mainWeaponRightItem and not pistrolItem then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.NeedToEquipAWeaponFirst)
      return
    end
  end
  Module.ArmedForce.Config.evtSubViewChanged:Invoke(subViewType)
end

function AssemblyHDMainPanel:_PlayPresetApplyAnim()
  Timer.DelayCall(0.5, function()
    self:PlayAnimationForward(self.WBP_AssemblyMain_saoguang, 1.0, true)
  end, self)
end

function AssemblyHDMainPanel:OnAnimFinished(anim)
  if anim == self.WBP_AssemblyMain_in or anim == self.WBP_AssemblyStorageDefault_to_WBP_AssemblyMain or anim == self.WBP_AssemblyFirearmsMain_to_WBP_AssemblyMain or anim == self.WBP_Hero_MainPanel_to_WBP_AssemblyMain then
    Module.ArmedForce.Config.evtArmedForceMainOpenFinish:Invoke()
  end
end

function AssemblyHDMainPanel:_InitRentalCancelBtnShortcut()
  local actionName = "Common_ButtonBottom_Gamepad"
  self._hRentalCancel = self:AddInputActionBinding(actionName, EInputEvent.IE_Pressed, self.OnRentalCancelBtnClicked, self, EDisplayInputActionPriority.UI_Tip)
end

function AssemblyHDMainPanel:_RemoveRentalCancelBtnShortcut()
  if self._hRentalCancel then
    self:RemoveInputActionBinding(self._hRentalCancel)
    self._hRentalCancel = nil
  end
end

function AssemblyHDMainPanel:_InitShortCuts()
  local actionName = "Assembly_MedicineBox"
  self._hMedicineBoxBtnClicked = self:AddInputActionBinding(actionName, EInputEvent.IE_Pressed, self._OnMedicineBoxBtnClicked, self, EDisplayInputActionPriority.UI_Tip)
  actionName = "Assembly_AmmunitionBox"
  self._hAmmunitionBoxBtnClicked = self:AddInputActionBinding(actionName, EInputEvent.IE_Pressed, self._OnAmmunitionBoxBtnClicked, self, EDisplayInputActionPriority.UI_Tip)
  if not self._ProcessBtnClicked then
    actionName = "Assembly_LongPress_A_Gamepad"
    self._ProcessBtnClicked = self:AddInputActionBinding(actionName, EInputEvent.IE_Pressed, self._ShortcutEventOnBtnProcessClicked, self, EDisplayInputActionPriority.UI_Stack)
    self._wtBtnProcess:SetDisplayInputActionWithLongPress(self._ProcessBtnClicked, self, actionName, true, nil, true)
  end
  if not self._RentalBtnClicked and self._wtRentalBtn:IsVisible() then
    actionName = "Assembly_EquipmentRental"
    self._RentalBtnClicked = self:AddInputActionBinding(actionName, EInputEvent.IE_Pressed, self._ShortcutEventOnRentalBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
    self._wtRentalBtn:SetDisplayInputActionWithLongPress(self._RentalBtnClicked, self, actionName, true, nil, true)
  end
  if not self._WeaponRotation_X then
    self._WeaponRotation_X = self:AddAxisInputActionBinding("Common_Right_X", self._HandleCameraRotation_X, self, EDisplayInputActionPriority.UI_Stack)
  end
  if not self._WeaponRotation_Y then
    self._WeaponRotation_Y = self:AddAxisInputActionBinding("Common_Right_Y", self._HandleCameraRotation_Y, self, EDisplayInputActionPriority.UI_Stack)
  end
end

function AssemblyHDMainPanel:_UninitShortCuts()
  if self._hMedicineBoxBtnClicked then
    self:RemoveInputActionBinding(self._hMedicineBoxBtnClicked)
    self._hMedicineBoxBtnClicked = nil
  end
  if self._hAmmunitionBoxBtnClicked then
    self:RemoveInputActionBinding(self._hAmmunitionBoxBtnClicked)
    self._hAmmunitionBoxBtnClicked = nil
  end
  if self._ProcessBtnClicked then
    self:RemoveInputActionBinding(self._ProcessBtnClicked)
    self._ProcessBtnClicked = nil
  end
  if self._RentalBtnClicked then
    self:RemoveInputActionBinding(self._RentalBtnClicked)
    self._RentalBtnClicked = nil
  end
  if self._WeaponRotation_X then
    self:RemoveInputActionBinding(self._WeaponRotation_X)
    self._WeaponRotation_X = nil
  end
  if self._WeaponRotation_Y then
    self:RemoveInputActionBinding(self._WeaponRotation_Y)
    self._WeaponRotation_Y = nil
  end
end

function AssemblyHDMainPanel:_OnInputSummaryListChanged()
  self:SetInputSummary()
end

function AssemblyHDMainPanel:SetInputSummary(inputSummaryList)
  if self:IsInHideBeginState() or self:IsInHideState() then
    return
  end
  local bInSOLChallengeMode = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  if self._is_enable_ then
    local summaryList = {}
    self._waitInputSummaryList = inputSummaryList
    if WidgetUtil.IsGamepad() then
      table.insert(summaryList, {
        actionName = "Assembly_AllEquipmentValueTips",
        func = self._OnAllEquipmentValueTipsClicked,
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      })
      table.insert(summaryList, {
        actionName = "Assembly_Loadouts",
        func = self._OnPresetBtnClicked,
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      })
    else
      table.insert(summaryList, {
        actionName = "Assembly_Loadouts",
        func = self._OnPresetBtnClicked,
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      })
    end
    if inputSummaryList then
      for _, summary in pairs(inputSummaryList) do
        table.insert(summaryList, summary)
      end
    end
    local gameModeServer = Server.GameModeServer
    local TeamSvr = Server.TeamServer
    local bShowQuitSummary = false
    if not TeamSvr:IsInTeam() and not gameModeServer:CheckUnknowMode(gameModeServer:GetMatchMode()) then
      bShowQuitSummary = true
    end
    if TeamSvr:IsCaptial() then
      local matchMode = TeamSvr:GetTeamMatchMode()
      if matchMode and matchMode.map_id ~= 0 then
        bShowQuitSummary = true
      end
    end
    if CommonBarHDTabGroupLogic.IsShowingPrimaryStackUI() and Facade.UIManager:GetStackUICount() == 1 then
      Module.CommonBar:AddDefaultStackBackSummary(nil, nil, false)
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, false)
  end
end

function AssemblyHDMainPanel:_OnAllEquipmentValueTipsClicked()
  if not self._bShowAllEquipmentValueTips then
    self:_OnShowInstruction()
  else
    self:_OnHideInstruction()
  end
end

function AssemblyHDMainPanel:OnbKickOutOfRoom()
  logwarning("AssemblyHDMainPanel:OnbKickOutOfRoom")
  Facade.UIManager:CloseUI(self)
end

function AssemblyHDMainPanel:_OnShowInstruction()
  self._bShowAllEquipmentValueTips = true
  local modeDifficulty = Server.GameModeServer:GetSelectedModeDifficulty()
  local solMapName = Module.GameMode:GetSOLMapNameByMatchMode()
  local currencyClientType = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ECurrencyClientType.SOLChallengeCoin or ECurrencyClientType.OnlyUnBind
  local currencyIconTxt = string.format(ECurrencyClientType2RichIconTxtV2[currencyClientType])
  local contents = {}
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    table.insert(contents, {
      id = UIName2ID.Assembled_CommonMessageTips_V14,
      background = 1,
      data = {
        styleRowId = "C000",
        currentEquipValue = self._currentEquipValue,
        currentPropValue = self._currentPropValue
      }
    })
    local description = Module.ArmedForce.Config.Loc.FullBodyValueExplained
    table.insert(contents, {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {textContent = description, styleRowId = "C002"}
    })
    if self.bFullBodyValueAbnormal then
      local upperLimitValueFullBody = Server.GameModeServer:GetPlayerTotalCarryInLimitValue()
      local upperLimitValueStrFullBody = CurrencyHelperTool.GetCurrencyNumFormatStr(upperLimitValueFullBody, CurrencyHelperTool.EKMThousandsType.None)
      table.insert(contents, {
        id = UIName2ID.Assembled_CommonMessageTips_V2,
        data = {
          textContent = string.format(Module.ArmedForce.Config.Loc.FullBodyValueUpperLimitAbnormal, solMapName, currencyIconTxt, upperLimitValueStrFullBody),
          styleRowId = "C004"
        }
      })
    end
    if self.bMapNeedValueAbnormal then
      local lowerLimitValue, upperLimitValue = Server.GameModeServer:GetMapNeedValue()
      local lowerLimitCheckData = Module.ArmedForce.Field:GetEquipmentCheckData(Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueNotEnough, 0)
      local bLowerLimitCheck = lowerLimitCheckData and lowerLimitCheckData.switch and 0 < lowerLimitValue
      local upperLimitCheckData = Module.ArmedForce.Field:GetEquipmentCheckData(Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueExceeds, 0)
      local bUpperLimitCheck = upperLimitCheckData and upperLimitCheckData.switch and 0 < upperLimitValue
      local txt = ""
      if bLowerLimitCheck and bUpperLimitCheck then
        local lowerLimitValueStr = CurrencyHelperTool.GetCurrencyNumFormatStr(lowerLimitValue, CurrencyHelperTool.EKMThousandsType.None)
        local upperLimitValueStr = CurrencyHelperTool.GetCurrencyNumFormatStr(upperLimitValue, CurrencyHelperTool.EKMThousandsType.None)
        txt = string.format(Module.ArmedForce.Config.Loc.EquipmentValueExplainedAbnormal, solMapName, currencyIconTxt, lowerLimitValueStr, upperLimitValueStr)
      elseif bLowerLimitCheck and not bUpperLimitCheck then
        local lowerLimitValueStr = CurrencyHelperTool.GetCurrencyNumFormatStr(lowerLimitValue, CurrencyHelperTool.EKMThousandsType.None)
        txt = string.format(Module.ArmedForce.Config.Loc.EquipmentValueExplainedLowerLimitAbnormal, solMapName, currencyIconTxt, lowerLimitValueStr)
      elseif not bLowerLimitCheck and bUpperLimitCheck then
        local upperLimitValueStr = CurrencyHelperTool.GetCurrencyNumFormatStr(upperLimitValue, CurrencyHelperTool.EKMThousandsType.None)
        txt = string.format(Module.ArmedForce.Config.Loc.EquipmentValueExplainedUpperLimitAbnormal, solMapName, currencyIconTxt, upperLimitValueStr)
      end
      table.insert(contents, {
        id = UIName2ID.Assembled_CommonMessageTips_V2,
        data = {textContent = txt, styleRowId = "C004"}
      })
    end
    self._childHandle = Module.CommonTips:ShowAssembledTips(contents, self._wtTipsAnchorInstruction)
  else
    table.insert(contents, {
      textContent = Module.ArmedForce.Config.Loc.EquipmentValueExplained,
      styleRowId = "C002"
    })
    if self.bMapNeedValueAbnormal then
      local lowerLimitValue, upperLimitValue = Server.GameModeServer:GetMapNeedValue()
      local lowerLimitCheckData = Module.ArmedForce.Field:GetEquipmentCheckData(Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueNotEnough, 0)
      local bLowerLimitCheck = lowerLimitCheckData and lowerLimitCheckData.switch and 0 < lowerLimitValue
      local upperLimitCheckData = Module.ArmedForce.Field:GetEquipmentCheckData(Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueExceeds, 0)
      local bUpperLimitCheck = upperLimitCheckData and upperLimitCheckData.switch and 0 < upperLimitValue
      local txt = ""
      if bLowerLimitCheck and bUpperLimitCheck then
        local lowerLimitValueStr = CurrencyHelperTool.GetCurrencyNumFormatStr(lowerLimitValue, CurrencyHelperTool.EKMThousandsType.None)
        local upperLimitValueStr = CurrencyHelperTool.GetCurrencyNumFormatStr(upperLimitValue, CurrencyHelperTool.EKMThousandsType.None)
        txt = string.format(Module.ArmedForce.Config.Loc.EquipmentValueExplainedAbnormal, solMapName, currencyIconTxt, lowerLimitValueStr, upperLimitValueStr)
      elseif bLowerLimitCheck and not bUpperLimitCheck then
        local lowerLimitValueStr = CurrencyHelperTool.GetCurrencyNumFormatStr(lowerLimitValue, CurrencyHelperTool.EKMThousandsType.None)
        txt = string.format(Module.ArmedForce.Config.Loc.EquipmentValueExplainedLowerLimitAbnormal, solMapName, currencyIconTxt, lowerLimitValueStr)
      elseif not bLowerLimitCheck and upperLimitCheckData then
        local upperLimitValueStr = CurrencyHelperTool.GetCurrencyNumFormatStr(upperLimitValue, CurrencyHelperTool.EKMThousandsType.None)
        txt = string.format(Module.ArmedForce.Config.Loc.EquipmentValueExplainedUpperLimitAbnormal, solMapName, currencyIconTxt, upperLimitValueStr)
      end
      table.insert(contents, {textContent = txt, styleRowId = "C004"})
    end
    self._childHandle = Module.CommonTips:ShowCommonMessagesWithAnchor(contents, self._wtTipsAnchorInstruction)
  end
end

function AssemblyHDMainPanel:_OnHideInstruction(reason)
  self._bShowAllEquipmentValueTips = false
  if self._childHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._childHandle, self._wtTipsAnchorInstruction)
    self._childHandle = nil
    if reason ~= ETipsTriggerReason.Click then
      self._wtCommonCheckInstruction:SetSelectState(false)
    end
  end
end

function AssemblyHDMainPanel:CheckStatus()
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    self._wtRentalBtn:Collapsed()
    self._wtRentalTips:Collapsed()
    if Server.ArmedForceServer:CheckIsModeForbidEquipmentRental() and Server.ArmedForceServer:CheckIsRentalStatus() then
      Server.ArmedForceServer:ReqArmedForceCancelEquipmentRental(nil, 0.5)
    end
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
    return
  end
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    self._wtRentalBtn:Visible()
    self._wtRentalTips:SelfHitTestInvisible()
    self._wtRentalTips:PlayAnimation(self._wtRentalTips.Anim_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    self._wtRentalBtn:Collapsed()
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
  else
    self._wtRentalBtn:Visible()
    self._wtRentalTips:Collapsed()
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  end
end

function AssemblyHDMainPanel:OnRentalCancelBtnClicked()
  Module.ArmedForce:CancelRental()
end

function AssemblyHDMainPanel:RegisterReddot()
  if self.curRentalReddotProxy == nil then
    self._wtRentalBtnCanvasPanel = self._wtRentalBtn:Wnd("DFCanvasPanel_2", UIWidgetBase)
    local key = "RentalNumber"
    local data = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.ArmedForce, key)
    self.curRentalReddotProxy = Module.ReddotTrie:RegisterStaticReddotDot(self._wtRentalBtnCanvasPanel, {
      {
        reddotData = data,
        reddotStyle = {
          reddotType = EReddotType.Number,
          placeMode = EReddotPlaceMode.Custom,
          placeOffset = FVector2D(1, 8)
        }
      }
    })
  end
end

function AssemblyHDMainPanel:UnRegisterReddot()
  if self.curRentalReddotProxy ~= nil then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self.curRentalReddotProxy)
    self.curRentalReddotProxy = nil
  end
end

function AssemblyHDMainPanel:_HandleOnEquipItemExpiredChanged(slotType, bExpired)
  local bNeedRefresh = self._expiredSlots[slotType] or false
  self._expiredSlots[slotType] = bExpired
  if bNeedRefresh ~= bExpired then
    self:_RefreshByItemExpired()
  end
end

function AssemblyHDMainPanel:_RefreshByItemExpired()
  local bExistExpired = false
  for _, v in pairs(self._expiredSlots) do
    if v then
      bExistExpired = true
      break
    end
  end
  if bExistExpired then
    self._wtBtnProcess:SetIsEnabledStyle(false)
  else
    self._wtBtnProcess:SetIsEnabledStyle(true)
  end
end

function AssemblyHDMainPanel:_EnableNavigation(bEnable)
  if bEnable then
    if not self._OnNotifyInputTypeChangedHandle then
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
    end
    if not self._wtNavGroup then
      self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtSlotRoot, self, "Hittest")
      if self._wtNavGroup then
        for i, Widget in ipairs(self._NavWidgets) do
          self._wtNavGroup:AddNavWidgetToArray(Widget)
        end
        self._wtNavGroup:AddNavWidgetToArray(self._wtRentalCancelBtn)
        local LitterNavStrategy = self._wtNavGroup:GetOwnerNavStrategy()
        if LitterNavStrategy then
          LitterNavStrategy:SetHitPadding(10.0)
        end
        self._wtNavGroup:SetAutoUseRootGeometrySize(false)
      end
      if not WidgetUtil.TryFocusLastGroupByOwner(self) then
        WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
      end
    end
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  else
    if self._OnNotifyInputTypeChangedHandle then
      UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
      self._OnNotifyInputTypeChangedHandle = nil
    end
    WidgetUtil.RemoveNavigationGroup(self)
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    self._wtNavGroup = nil
    self._waitInputSummaryList = nil
  end
end

function AssemblyHDMainPanel:_HandleInputTypeChanged(inputType)
  if not IsHD() then
    return
  end
  Module.ArmedForce:RemoveAssembledTips(self, true)
  self:_OnInputSummaryListChanged()
end

function AssemblyHDMainPanel:_ShortcutEventOnBtnProcessClicked()
  if self._wtBtnProcess and self._wtBtnProcess.ButtonClick then
    self._wtBtnProcess:ButtonClick()
  end
end

function AssemblyHDMainPanel:_ShortcutEventOnRentalBtnClicked()
  if self._wtRentalBtn and self._wtRentalBtn.ButtonClick then
    self._wtRentalBtn:ButtonClick()
  end
end

function AssemblyHDMainPanel:InitHallMainDisplayCtrl()
  if not self.HallMainDisplayCtrl then
    self.HallMainDisplayCtrl = AHallMainDisplayCtrl.Get(GetGameInstance())
  end
end

function AssemblyHDMainPanel:_EnableRotationbyGamepad(bEnable)
  if not isvalid(self.HallMainDisplayCtrl) or not isvalid(self.HallMainDisplayCtrl.CameraCtrlComponent) then
    logerror("[HallMainDisplayCtrl][_EnableRotationbyGamepad]", "HallMainDisplayCtrl Init Failed!")
    return
  end
  if bEnable then
    self.HallMainDisplayCtrl.CameraCtrlComponent:OnLeftMouseButtonDown()
    self._bCameraStartRotation = true
  else
    self.HallMainDisplayCtrl.CameraCtrlComponent:OnLeftMouseButtonUp()
    self._bCameraStartRotation = false
  end
end

function AssemblyHDMainPanel:_HandleCameraRotation_X(value)
  self._RotationVec.X = value
  self:_HandleCameraRotation()
end

function AssemblyHDMainPanel:_HandleCameraRotation_Y(value)
  self._RotationVec.Y = value
  self:_HandleCameraRotation()
end

function AssemblyHDMainPanel:_HandleCameraRotation()
  if not WidgetUtil.IsGamepad() or WidgetUtil.IsEquipZero(self._RotationVec.X) and WidgetUtil.IsEquipZero(self._RotationVec.Y) then
    if self._bCameraStartRotation then
      self:_EnableRotationbyGamepad(false)
    end
    return
  end
  if not self._bCameraStartRotation then
    self:_EnableRotationbyGamepad(true)
  end
  if isvalid(self.HallMainDisplayCtrl) and isvalid(self.HallMainDisplayCtrl.CameraCtrlComponent) then
    local RotateZoom = 5
    self.HallMainDisplayCtrl.CameraCtrlComponent:OnRotationByGamepad(self._RotationVec.X * RotateZoom, self._RotationVec.Y * RotateZoom)
  end
end

return AssemblyHDMainPanel
