-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.MainV2.AssemblyMainPanel
-- Debug source: @AssemblyMainPanel.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/MainV2/AssemblyMainPanel.lua
-- Native chunk: module_bytecode/000233_AssemblyMainPanel.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local AssemblyMainPanel = ui("AssemblyMainPanel")
local ArmedForceConfig = Module.ArmedForce.Config
local heroDataTable = Module.ArmedForce.Config.heroDataTable
local ArmedForceViewLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceViewLogic")
local ArmedForcePresetLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForcePresetLogic")
local CheckEquipLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.CheckEquipLogic")
local HeroHelperTool = require("DFM.StandaloneLua.BusinessTool.HeroHelperTool")
local CurrencyHelperTool = require("DFM.StandaloneLua.BusinessTool.CurrencyHelperTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local QuickOperationLogic = require("DFM.Business.Module.ArmedForceModule.Logic.QuickOperation.QuickOperationLogic")
local ButtonName2ID = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.ButtonIdConfig")
local TextStyleBlueprintLib = import("TextStyleBlueprintLib")
local UAmmoDataManager = import("AmmoDataManager")
local ammoMgr = UAmmoDataManager.Get()
local COVER_THE_SKIN = "bCoverTheSkin"

function AssemblyMainPanel:Ctor()
  self._subType = nil
  self.curRentalReddotProxy = nil
  self._wtExpertMainNameText = self:Wnd("wtExpertMainNameText", UITextBlock)
  self._wtHeroTitleNameText = self:Wnd("wtHeroTitleNameText", UITextBlock)
  self._wtExpertIcon2 = self:Wnd("DFMImage_9", UIImage)
  self._wtAllEquipmentValue = self:Wnd("DFRichTextBlock_95", UITextBlock)
  self._wtTipsAnchorInstruction = self:Wnd("wtTipsAnchorInstruction", UILightWidget)
  self._wtCommonCheckInstruction = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  self._wtCommonCheckInstruction:Event("OnCheckStateChanged", self._OnInstructionCheckStateChanged, self)
  self._wtInventoryBtn = self:Wnd("wtInventoryBtn", UIWidgetBase):Wnd("DFButton_39", UIButton)
  self._wtInventoryBtn:Event("OnClicked", self._OnInventoryBtnClicked, self, 2)
  self._wtRentalBtn = self:Wnd("wtRentalBtn", UIWidgetBase):Wnd("DFButton_39", UIButton)
  self._wtRentalBtn:Event("OnClicked", self._OnEquipmentRentalBtnClicked, self)
  self._wtBtnProcess = self:Wnd("WBP_CommonButtonV1S1", DFCommonButtonOnly)
  self._wtBtnProcess:Event("OnClicked", self.OnBtnProcessClicked, self)
  self._wtBtnProcess:Event("OnDeClicked", self._OnBtnProcessDeClicked, self)
  self._wtPresetBtn = self:Wnd("wtPresetBtn", UIWidgetBase):Wnd("DFButton_39", UIButton)
  self._wtMedicineBox = self:Wnd("wtMedicineBox", UIWidgetBase)
  self._wtMedicineReminderImg = self._wtMedicineBox:Wnd("DFImage_112", UIImage)
  self._wtMedicineBtn = self._wtMedicineBox:Wnd("DFButton_39", UIButton)
  self._wtMedicineBtn:Event("OnClicked", self._OnQuickOperationBtnClicked, self, Module.ArmedForce.Config.ESubViewType.Medicine)
  self._wtBulletBox = self:Wnd("wtBulletBox", UIWidgetBase)
  self._wtBulletReminderImg = self._wtBulletBox:Wnd("DFImage_112", UIImage)
  self._wtBulletBtn = self._wtBulletBox:Wnd("DFButton_39", UIButton)
  self._wtBulletBtn:Event("OnClicked", self._OnQuickOperationBtnClicked, self, Module.ArmedForce.Config.ESubViewType.Bullet)
  self._wtExpertBtn = self:Wnd("WBP_CommonIconButton", DFCommonButtonOnly)
  self._wtExpertBtn:Event("OnClicked", self._OnExpertBtnClicked, self)
  self._wtRentalTips = self:Wnd("WBP_EquipmentOnLoan", UIWidgetBase)
  self._wtRentalTipsText = self._wtRentalTips:Wnd("DFTextBlock_127", UITextBlock)
  self._wtRentalTipsText:SetText(Module.ArmedForce.Config.Loc.EquipmentRentalStr)
  self._wtRentalCancelBtn = self._wtRentalTips:Wnd("DFButton_124", UIButton)
  self._wtRentalCancelBtn:Event("OnClicked", self.OnRentalCancelBtnClicked, self)
  self._wtPrepareRegionSlot = self:Wnd("NamedSlot_0", UIWidgetBase)
  self._wtPrepareRegionSlot:ClearChildren()
  self._wtValueTitle = self:Wnd("DFTextBlock_3", UITextBlock)
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Default)
  self._expiredSlots = {}
  self._currentEquipValue = 0
  self._currentPropValue = 0
  self.bMapNeedValueAbnormal = false
  self.bFullBodyValueAbnormal = false
  if REGION_OVERSEAS then
    self._wtDownloadPanel = self:Wnd("WBP_CommonDownload", LiteCommonDownload)
    self._wtDownloadPanel:Collapsed()
  end
end

function AssemblyMainPanel:OnInitExtraData(enterFromType)
  Server.ShopServer:TryCompareShopCdnVer()
  self._curEnterFromType = enterFromType
  self.bMapNeedValueAbnormal = false
  self._currentEquipValue = 0
  self._currentPropValue = 0
  self.bFullBodyValueAbnormal = false
end

function AssemblyMainPanel:OnOpen()
  Module.ArmedForce.Field:SetInAssembly(true)
  Module.ModuleUnlock:SetButtonModuleUnlock(self._wtPresetBtn, {
    moduleID = SwitchModuleID.ModuleRecommendPreset,
    fOnClickCallback = self._OnPresetBtnClicked,
    caller = self,
    bGrey = true,
    bIntercept = true,
    bShowUnlockTips = true
  })
  self:AddListeners()
  Server.TeamServer:DoSendEquipingStateNtf(true)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.ArmedForce.Config.Loc.Title)
end

function AssemblyMainPanel:OnShowBegin()
  Module.Hero:ResetShowHeroId()
  self:CheckStatus()
  self:RegisterReddot()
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
  Server.ArmedForceServer:ReqArmedForceGetCurRentalState()
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    self._wtValueTitle:SetText(Module.ArmedForce.Config.Loc.FullBodyValueTitle)
    self._wtTipsAnchorInstruction:Visible()
    self._wtCommonCheckInstruction:Visible()
  else
    self._wtValueTitle:SetText(Module.ArmedForce.Config.Loc.EquipmentValueTitle)
    self._wtTipsAnchorInstruction:Collapsed()
    self._wtCommonCheckInstruction:Collapsed()
  end
  if REGION_OVERSEAS then
    self:AddLuaEvent(Module.ArmedForce.Config.evtOutfitSelectionCellClicked, self.FreshItemUIDownloadMask, self)
    self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self._OnDownloadeFinishedCheck, self, false)
    self:_CheckAllItemsDownloadStatus()
  end
end

function AssemblyMainPanel:OnHideBegin()
  self:UnRegisterReddot()
  Module.Inventory:UnregisterCommonClickBehavior()
  Module.ArmedForce.Config.evtArmedForceMainHide:Invoke()
  Module.CommonWidget:CancelDragDrop()
  self:_OnHideInstruction()
  if REGION_OVERSEAS then
    self:RemoveLuaEvent(Module.ArmedForce.Config.evtOutfitSelectionCellClicked)
    self:RemoveLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult)
    self:_InternalSetDownloadPanel(false)
  end
end

function AssemblyMainPanel:OnShow()
  Module.CommonBar:BindBackHandler(self.CloseMainPanel, self)
  Module.Inventory:RegisterCommonClickBehavior()
  Module.Inventory:CheckShowNotifyReissueWindow()
end

function AssemblyMainPanel:OnHide()
end

function AssemblyMainPanel:OnClose()
  Module.ArmedForce.Field:ResetEquipmentChangeReport()
  Server.TeamServer:DoSendEquipingStateNtf(false)
  self:RemoveAllLuaEvent()
end

function AssemblyMainPanel:OnActivate()
  Module.ArmedForce.Field:SetInAssembly(true)
  Module.ModuleUnlock:SetButtonModuleUnlock(self._wtPresetBtn, {
    moduleID = SwitchModuleID.ModuleRecommendPreset,
    fOnClickCallback = self._OnPresetBtnClicked,
    caller = self,
    bGrey = true,
    bIntercept = true,
    bShowUnlockTips = true
  })
  self:AddListeners()
  Server.TeamServer:DoSendEquipingStateNtf(true)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.ArmedForce.Config.Loc.Title)
  if REGION_OVERSEAS then
    self:_CheckAllItemsDownloadStatus()
  end
end

function AssemblyMainPanel:OnDeactivate()
  Module.ArmedForce.Field:ResetEquipmentChangeReport()
  Server.TeamServer:DoSendEquipingStateNtf(false)
  self:RemoveAllLuaEvent()
end

function AssemblyMainPanel:AddListeners()
  self:AddLuaEvent(ArmedForceConfig.evtUIRootVisible, self.OnSetUIRootVisible, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtEquipAbnormalChanged, self.OnEquipAbnormalChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtAllEquipmentValueChanged, self.OnAllEquipmentValueChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtApplyOutfitFinished, self._PlayPresetApplyAnim, self)
  self:AddLuaEvent(Server.RoomServer.Events.evtKickedOutRoom, self.CloseRoom, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtSubViewChanged, self.OnSubViewChanged, self)
  self:AddLuaEvent(Module.Room.Config.Events.evtbKickOutOfRoom, self.OnbKickOutOfRoom, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtArmedForceRentalStatusChanged, self._OnArmedForceRentalStatusChanged, self)
  self:AddLuaEvent(Server.HeroServer.Events.evtSOLUsedHeroIdChanged, self._OnSOLUsedHeroIdChanged, self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtBossModeChanged, self._OnBossModeChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnEquipItemExpiredChanged, self._HandleOnEquipItemExpiredChanged, self)
end

function AssemblyMainPanel:OnDrop(inGeometry, inDragDropEvent, operation)
  self:SelfHitTestInvisible()
end

function AssemblyMainPanel:GetEnterFromType()
  return self._curEnterFromType
end

function AssemblyMainPanel:CloseRoom()
  Module.ArmedForce:CloseMainPanel()
  Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.BackActionToLobby)
end

function AssemblyMainPanel:CloseMainPanel()
  Module.ArmedForce:CloseMainPanel()
end

function AssemblyMainPanel:OnSetUIRootVisible(eSlateVisibility)
  loginfo("AssemblyMainPanel:OnSetUIRootVisible")
  local currentStackUI = Facade.UIManager:GetCurrentStackUI()
  if getfromweak(currentStackUI) == self then
    if eSlateVisibility == ESlateVisibility.SelfHitTestInvisible then
      self:SelfHitTestInvisible()
    elseif eSlateVisibility == ESlateVisibility.Visible then
      self:Visible()
    end
  end
end

function AssemblyMainPanel:OnAbnormalClicked(bShowButton)
  Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyWarningView, nil, self, bShowButton, CreateCallBack(self._DelayProcess, self))
end

local EHallMainDisplayType = import("EHallMainDisplayType")

function AssemblyMainPanel:OnSubViewChanged(subType)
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
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyQuickOperationMainView, nil, self, subType, fOnConfirm)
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
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyQuickOperationMainView, nil, self, subType, fOnConfirm)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemQuickOperation)
  elseif subType == Module.ArmedForce.Config.ESubViewType.Expert then
    self._subType = subType
    Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSystemHeroLobby, UIName2ID.HeroMainPanel)
  end
end

function AssemblyMainPanel:execCloseFlow()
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

function AssemblyMainPanel:CloseOrBackToMainPanel()
  if Server.IrisSafeHouseServer.bInSafeHouse3D then
    Facade.UIManager:PopAllUI(true, false, MapPopAllUIReason2Str.BackActionToSafeHouseHUD)
    Module.IrisSafeHouse:Leave3DSafeHouse(true)
  elseif self._curEnterFromType == ArmedForceConfig.EEnterFrom.RoomMain then
  else
    Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.BackActionToLobby)
  end
end

function AssemblyMainPanel:OnBtnProcessClicked()
  if Server.ArmedForceServer:CheckIsModeForbidEquipmentRental() and Server.ArmedForceServer:CheckIsRentalStatus() then
    Server.ArmedForceServer:ReqArmedForceCancelEquipmentRental(nil, 0.5)
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  end
  Module.ArmedForce.Config.evtArmedForceSureBtnClicked:Invoke()
  if not self.checkEquipAbnormalList then
    self.checkEquipAbnormalList = Module.ArmedForce.Field:GetCheckEquipAbnormalList()
  end
  if Module.Guide:IsSolMainGuiding() then
  elseif next(self.checkEquipAbnormalList) then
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

function AssemblyMainPanel:_OnBtnProcessDeClicked()
  Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.ExistExpiredItem)
end

function AssemblyMainPanel:OnEquipAbnormalChanged()
  self.checkEquipAbnormalList = Module.ArmedForce.Field:GetCheckEquipAbnormalList()
  self._wtMedicineReminderImg:Collapsed()
  self._wtBulletReminderImg:Collapsed()
  if next(self.checkEquipAbnormalList) then
    for _, abnormaData in ipairs(self.checkEquipAbnormalList) do
      if abnormaData.abnormalType == Module.ArmedForce.Config.EAbnormalType.LackBullet then
        self._wtBulletReminderImg:SelfHitTestInvisible()
      elseif abnormaData.abnormalType == Module.ArmedForce.Config.EAbnormalType.LackMedicine then
        self._wtMedicineReminderImg:SelfHitTestInvisible()
      end
    end
  end
end

function AssemblyMainPanel:OnAllEquipmentValueChanged(equipValue, currencyClientType, carryValue)
  self._currentEquipValue = equipValue
  self._currentPropValue = carryValue
  local totalValue = equipValue
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    totalValue = totalValue + carryValue
  end
  Module.ArmedForce.Field:SetRecordedValue(totalValue)
  local lowerLimitValue, upperLimitValue = Server.GameModeServer:GetMapNeedValue()
  local totalValueStr = CurrencyHelperTool.GetCurrencyNumFormatStr(totalValue, CurrencyHelperTool.EKMThousandsType.None)
  local currencyIconTxt = string.format(ECurrencyClientType2RichIconTxtV3[currencyClientType], 42, 42)
  self._wtAllEquipmentValue:SetText(currencyIconTxt .. totalValueStr)
  local lowerLimitCheckData = Module.ArmedForce.Field:GetEquipmentCheckData(Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueNotEnough, 0)
  local lowerLimitCheckAbnormal = lowerLimitCheckData and lowerLimitCheckData.switch and equipValue < lowerLimitValue
  local upperLimitCheckData = Module.ArmedForce.Field:GetEquipmentCheckData(Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueExceeds, 0)
  local upperLimitCheckAbnormal = upperLimitCheckData and upperLimitCheckData.switch and upperLimitValue ~= 0 and equipValue > upperLimitValue
  if lowerLimitCheckAbnormal or upperLimitCheckAbnormal then
    self.bMapNeedValueAbnormal = true
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtAllEquipmentValue, "C004")
  else
    self.bMapNeedValueAbnormal = false
  end
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    local upperLimitValueFullBody = Server.GameModeServer:GetPlayerTotalCarryInLimitValue()
    local upperLimitCheckAbnormalFullBody = upperLimitCheckData and upperLimitCheckData.switch and upperLimitValueFullBody ~= 0 and totalValue > upperLimitValueFullBody
    if upperLimitCheckAbnormalFullBody then
      self.bFullBodyValueAbnormal = true
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtAllEquipmentValue, "C004")
    else
      self.bFullBodyValueAbnormal = false
    end
  end
  if not self.bMapNeedValueAbnormal and not self.bFullBodyValueAbnormal then
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtAllEquipmentValue, "C001")
  end
end

function AssemblyMainPanel:OnRefreshView()
end

function AssemblyMainPanel:OnRefreshViewAboutHero()
end

function AssemblyMainPanel:_OnQuitActionHD()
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

function AssemblyMainPanel:_CheckBulletSlotCarryNumProcess()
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

function AssemblyMainPanel:_DelayProcess()
  self:_CheckBulletSlotCarryNumProcess()
  Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.OutfitFinished)
  LogAnalysisTool.DoSendPresetTipLog()
  LogAnalysisTool.DoSendPresetModuleUseLog()
  self:execCloseFlow()
end

function AssemblyMainPanel:_RefreshHeroInfoByHeroId(heroId)
  heroId = setdefault(heroId, 0)
  local heroData = heroDataTable[tostring(heroId)]
  if heroData then
    local TitleName = string.format("%s - %s", HeroHelperTool.GetExpertTypeName(heroData.ArmedForceId), heroData.Title)
    self._wtHeroTitleNameText:SetText(TitleName)
    self._wtHeroTitleNameText:SetColorAndOpacity(Module.Hero.Config.ExpertNameColorMapping[heroData.ArmedForceId])
    self._wtExpertMainNameText:SetText(heroData.Name)
    if heroData.ExpertIcon then
      self._wtExpertIcon2:AsyncSetImagePath(heroData.ExpertIcon, false)
      self._wtExpertIcon2:SetColorAndOpacity(Module.Hero.Config.ExpertIconColorMapping[heroData.ArmedForceId])
    end
  end
end

function AssemblyMainPanel:_OnBossModeChanged(isNewBossMode, bossType)
  if isNewBossMode then
    self._wtExpertBtn:Collapsed()
  else
    self._wtExpertBtn:Visible()
  end
end

function AssemblyMainPanel:_OnSOLUsedHeroIdChanged()
  self:_RefreshHeroInfoByHeroId(Server.HeroServer:GetCurUsedHeroId())
end

function AssemblyMainPanel:_OnInventoryBtnClicked(navTabIndex)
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

function AssemblyMainPanel:_OnPresetBtnClicked()
  LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SOLAssemblyOutfit)
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    if readyState == 1 then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InMatching)
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
    end
    return
  end
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.EquipmentInRentalStatusCannotBeModifiedTips)
    return
  end
  Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.OutFit)
  Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyPresetMainPanel)
end

function AssemblyMainPanel:_OnExpertBtnClicked()
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    if readyState == 1 then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InMatching)
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
    end
    return
  end
  Module.ArmedForce.Config.evtSubViewChanged:Invoke(Module.ArmedForce.Config.ESubViewType.Expert)
end

function AssemblyMainPanel:_OnQuickOperationBtnClicked(subViewType)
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

function AssemblyMainPanel:_PlayPresetApplyAnim()
  Timer.DelayCall(0.5, function()
    self:PlayAnimationForward(self.WBP_AssemblyMain_saoguang, 1.0, true)
  end, self)
end

function AssemblyMainPanel:OnAnimFinished(anim)
  if anim == self.WBP_AssemblyMain_in or anim == self.WBP_AssemblyStorageDefault_to_WBP_AssemblyMain or anim == self.WBP_AssemblyFirearmsMain_to_WBP_AssemblyMain or anim == self.WBP_Hero_MainPanel_to_WBP_AssemblyMain then
    Module.ArmedForce.Config.evtArmedForceMainOpenFinish:Invoke()
  end
end

function AssemblyMainPanel:OnbKickOutOfRoom()
  logwarning("AssemblyMainPanel:OnbKickOutOfRoom")
  Facade.UIManager:CloseUI(self)
end

function AssemblyMainPanel:_OnArmedForceRentalStatusChanged()
  self:CheckStatus()
  CheckEquipLogic.CheckEquipmentBeforEnterGameProcess()
end

function AssemblyMainPanel:_CreateReminderImage()
  local UDFImage = import("DFImage")
  local FAnchors = import("Anchors")
  local reminderImgPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_PlayerState_Icon_0309.Common_PlayerState_Icon_0309'"
  local commonAnchor = FAnchors()
  local pos = FVector2D(-50, 5)
  commonAnchor.Minimum = LuaGlobalConst.TOP_RIGHT_VECTOR
  commonAnchor.Maximum = LuaGlobalConst.TOP_RIGHT_VECTOR
  self._wtMedicineReminderImg = UDFImage()
  self._wtMedicineReminderImg:AsyncSetImagePath(reminderImgPath, true)
  self._wtMedicineReminderImg:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("LightNegative"))
  self._wtMedicineBtnCanvas = self._wtCommonButtonV3S1Btn1:Wnd("wtDFCanvasPanel", UIWidgetBase)
  self._wtMedicineBtnCanvas:AddChild(self._wtMedicineReminderImg)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtMedicineReminderImg)
  canvasSlot:SetAnchors(commonAnchor)
  canvasSlot:SetPosition(pos)
  canvasSlot:SetAlignment(FVector2D(0, 0))
  canvasSlot:SetSize(FVector2D(40, 40))
  self._wtMedicineReminderImg:Collapsed()
  self._wtBulletReminderImg = UDFImage()
  self._wtBulletReminderImg:AsyncSetImagePath(reminderImgPath, true)
  self._wtBulletReminderImg:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("LightNegative"))
  self._wtBulletBtnCanvas = self._wtCommonButtonV3S1Btn2:Wnd("wtDFCanvasPanel", UIWidgetBase)
  self._wtBulletBtnCanvas:AddChild(self._wtBulletReminderImg)
  canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtBulletReminderImg)
  canvasSlot:SetAnchors(commonAnchor)
  canvasSlot:SetPosition(pos)
  canvasSlot:SetAlignment(FVector2D(0, 0))
  canvasSlot:SetSize(FVector2D(40, 40))
  self._wtBulletReminderImg:Collapsed()
end

function AssemblyMainPanel:CheckStatus()
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    self._wtRentalBtn:SetRenderOpacity(0.5)
    self._bRentalBtnDisabledInChallengeMode = true
    self._wtRentalTips:Collapsed()
    if Server.ArmedForceServer:CheckIsModeForbidEquipmentRental() and Server.ArmedForceServer:CheckIsRentalStatus() then
      Server.ArmedForceServer:ReqArmedForceCancelEquipmentRental(nil, 0.5)
    end
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
    return
  end
  self._wtRentalBtn:SetRenderOpacity(1)
  self._bRentalBtnDisabledInChallengeMode = false
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    self._wtRentalTips:SelfHitTestInvisible()
    self._wtRentalTips:PlayAnimation(self._wtRentalTips.Anim_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    self._wtRentalBtn:SetRenderOpacity(0.5)
    self._bRentalBtnDisabledInChallengeMode = true
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
  else
    self._wtRentalTips:Collapsed()
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  end
  if Server.GameModeServer:CheckMatchModeIsBossMode() then
    self._wtExpertBtn:Collapsed()
  else
    self._wtExpertBtn:Visible()
  end
end

function AssemblyMainPanel:OnRentalCancelBtnClicked()
  Module.ArmedForce:CancelRental()
end

function AssemblyMainPanel:_OnEquipmentRentalBtnClicked_Common()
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
  return true
end

function AssemblyMainPanel:_OnEquipmentRentalBtnClicked()
  if not self:_OnEquipmentRentalBtnClicked_Common() then
    return
  end
  Facade.UIManager:CommitTransition(true, 1000)
  Facade.UIManager:DisableInput(EInputChangeReason.BusinessPending)
  
  local function delayOpen()
    local function _afterOpen()
      Facade.UIManager:CommitTransition(false, 1000)
      
      Facade.UIManager:EnableInput(EInputChangeReason.BusinessPending)
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyRentalMainPanel, _afterOpen, self)
  end
  
  Timer.DelayCall(0.05, delayOpen)
  Module.ArmedForce.Config.evtAssemblyMainPanelRentalBtnClicked:Invoke()
end

function AssemblyMainPanel:ExecuteEquipmentRentalBtnClicked(jumpIndex, consumableId, bUsed, slotIdx, weapon_group_id, equip_group_id)
  if not self:_OnEquipmentRentalBtnClicked_Common() then
    return
  end
  Facade.UIManager:CommitTransition(true, 1000)
  Facade.UIManager:DisableInput(EInputChangeReason.BusinessPending)
  
  local function delayOpen()
    local function _afterOpen()
      Facade.UIManager:CommitTransition(false, 1000)
      
      Facade.UIManager:EnableInput(EInputChangeReason.BusinessPending)
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyRentalMainPanel, _afterOpen, self, jumpIndex, consumableId, bUsed, slotIdx, weapon_group_id, equip_group_id)
  end
  
  Timer.DelayCall(0.05, delayOpen)
  Module.ArmedForce.Config.evtAssemblyMainPanelRentalBtnClicked:Invoke()
end

function AssemblyMainPanel:RegisterReddot()
  if self.curRentalReddotProxy == nil then
    self._wtRentalBtnCanvasPanel = self:Wnd("wtRentalBtn", UIWidgetBase):Wnd("CanvasPanel_0", UIWidgetBase)
    local key = "RentalNumber"
    local data = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.ArmedForce, key)
    self.curRentalReddotProxy = Module.ReddotTrie:RegisterStaticReddotDot(self._wtRentalBtnCanvasPanel, {
      {
        reddotData = data,
        reddotStyle = {
          reddotType = EReddotType.Number
        }
      }
    })
  end
end

function AssemblyMainPanel:UnRegisterReddot()
  if self.curRentalReddotProxy ~= nil then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self.curRentalReddotProxy)
    self.curRentalReddotProxy = nil
  end
end

function AssemblyMainPanel:_HandleOnEquipItemExpiredChanged(slotType, bExpired)
  local bNeedRefresh = self._expiredSlots[slotType] or false
  self._expiredSlots[slotType] = bExpired
  if bNeedRefresh ~= bExpired then
    self:_RefreshByItemExpired()
  end
end

function AssemblyMainPanel:_RefreshByItemExpired()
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

function AssemblyMainPanel:_OnInstructionCheckStateChanged(bChecked)
  if bChecked then
    self:_OnShowInstruction()
  else
    self:_OnHideInstruction()
  end
end

function AssemblyMainPanel:_OnShowInstruction()
  if not Server.GameModeServer:CheckMatchModeIsPeakRank() then
    return
  end
  local solMapName = Module.GameMode:GetSOLMapNameByMatchMode()
  local currencyClientType = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ECurrencyClientType.SOLChallengeCoin or ECurrencyClientType.OnlyUnBind
  local currencyIconTxt = string.format(ECurrencyClientType2RichIconTxtV3[currencyClientType], 42, 42)
  local contents = {}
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
  self:_AddInstructionMouseListener()
end

function AssemblyMainPanel:_OnHideInstruction()
  self:_RemoveInstructionMouseListener()
  if self._childHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._childHandle, self._wtTipsAnchorInstruction)
    self._childHandle = nil
  end
  if self._wtCommonCheckInstruction then
    self._wtCommonCheckInstruction:SetSelectState(false)
  end
end

function AssemblyMainPanel:_AddInstructionMouseListener()
  if self._instructionBtnUpHandle then
    return
  end
  local gameInst = GetGameInstance()
  if not gameInst then
    return
  end
  self._instructionBtnUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnInstructionMouseButtonUp, self)
end

function AssemblyMainPanel:_RemoveInstructionMouseListener()
  if self._instructionBtnUpHandle then
    local gameInst = GetGameInstance()
    if gameInst then
      UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._instructionBtnUpHandle)
    end
    self._instructionBtnUpHandle = nil
  end
end

function AssemblyMainPanel:_OnInstructionMouseButtonUp(mouseEvent)
  if not self._childHandle then
    return
  end
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  local tipsWidget = self._childHandle and self._childHandle.GetUIIns and self._childHandle:GetUIIns() or nil
  if isvalid(tipsWidget) and UIUtil.CheckAbsolutePointInsideWidget(tipsWidget, absolutePoint) then
    return
  end
  if isvalid(self._wtCommonCheckInstruction) and UIUtil.CheckAbsolutePointInsideWidget(self._wtCommonCheckInstruction, absolutePoint) then
    return
  end
  self:_OnHideInstruction()
end

function AssemblyMainPanel:_OnDownloadeFinishedCheck(moduleName, bDownloaded, errorCode)
  loginfo(string.format("[AssemblyMainPanel] _OnDownloadeFinishedCheck enter moduleName=%s bDownloaded=%s errorCode=%s", tostring(moduleName), tostring(bDownloaded), tostring(errorCode)))
  if bDownloaded ~= true then
    loginfo(string.format("[AssemblyMainPanel] _OnDownloadeFinishedCheck early return: bDownloaded ~= true, moduleName=%s", tostring(moduleName)))
    return
  end
  local allNeeded = self:_CollectAllNeedDownloadCategories()
  if 0 < #allNeeded then
    loginfo(string.format("[AssemblyMainPanel] _OnDownloadeFinishedCheck still has %d paks pending, skip re-init", #allNeeded))
    return
  end
  loginfo("[AssemblyMainPanel] _OnDownloadeFinishedCheck all paks done, hide panel and refresh model")
  self:_InternalSetDownloadPanel(false)
  self:_RefreshHallMainModel()
end

function AssemblyMainPanel:_RefreshHallMainModel()
  local curSubStage = Facade.HallSceneManager and Facade.HallSceneManager._hallDisplaySubStage or nil
  loginfo(string.format("[AssemblyMainPanel] _RefreshHallMainModel enter expectSubStage=%s curSubStage=%s", tostring(ESubStage.HallMain), tostring(curSubStage)))
  Module.ArmedForce.Config.evtOutfitLayerUpdated:Invoke()
end

function AssemblyMainPanel:FreshItemUIDownloadMask(item)
  local allNeeded = self:_CollectAllNeedDownloadCategories()
  if isvalid(self._wtDownloadPanel) then
    self._wtDownloadPanel:InitModuleKeys(allNeeded)
  end
  local bIsVisible = 0 < #allNeeded
  self:_InternalSetDownloadPanel(bIsVisible)
end

function AssemblyMainPanel:_CollectAllNeedDownloadCategories()
  local result = {}
  local seen = {}
  local allSlots = Server.InventoryServer:GetAllSlots(ESlotGroup.Player) or {}
  for _, slot in pairs(allSlots) do
    if slot and slot.IsEquipableSlot and slot:IsEquipableSlot() then
      local item = slot.GetEquipItem and slot:GetEquipItem() or nil
      local itemFeature = item and item.GetFeature and item:GetFeature() or nil
      local isWeapon = item and item.IsWeapon and item:IsWeapon() or false
      local isPlayerEquipment = itemFeature and itemFeature.IsPlayerEquipment and itemFeature:IsPlayerEquipment() or false
      local isContainerEquipment = item and (item.itemSubType == EEquipmentType.SafeBox or item.itemSubType == EEquipmentType.KeyChain)
      if item and (isWeapon or isPlayerEquipment) and not isContainerEquipment then
        local pakCategory = Module.LitePackage:GetDownloadCategary(item.id)
        if pakCategory and not seen[pakCategory] then
          local bIsDownload
          if IsMobile() then
            bIsDownload = LiteDownloadManager:GetModuleStateByModuleName(pakCategory) == 1
          else
            bIsDownload = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(pakCategory)
          end
          if not bIsDownload then
            seen[pakCategory] = true
            table.insert(result, pakCategory)
          end
        end
      end
    end
  end
  return result
end

function AssemblyMainPanel:_CheckAllItemsDownloadStatus()
  local allNeeded = self:_CollectAllNeedDownloadCategories()
  if 0 < #allNeeded then
    loginfo(string.format("[AssemblyMainPanel] _CheckAllItemsDownloadStatus found %d paks to download", #allNeeded))
    if isvalid(self._wtDownloadPanel) and self._wtDownloadPanel.InitModuleKeys then
      self._wtDownloadPanel:InitModuleKeys(allNeeded)
    elseif isvalid(self._wtDownloadPanel) and self._wtDownloadPanel.InitModuleKey then
      self._wtDownloadPanel:InitModuleKey(allNeeded[1])
    end
    self:_InternalSetDownloadPanel(true)
    return allNeeded[1]
  end
  self:_InternalSetDownloadPanel(false)
  return nil
end

function AssemblyMainPanel:_InternalSetDownloadPanel(bIsVisible)
  if not isvalid(self._wtDownloadPanel) then
    return
  end
  if bIsVisible then
    self._wtDownloadPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtDownloadPanel:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return AssemblyMainPanel
