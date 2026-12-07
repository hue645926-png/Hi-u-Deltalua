-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.BattleField.BattleFieldPresetPanel
-- Debug source: @BattleFieldPresetPanel.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/BattleField/BattleFieldPresetPanel.lua
-- Native chunk: module_bytecode/000210_BattleFieldPresetPanel.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local GPUINavigationStrategy_Hittest = import("GPUINavigationStrategy_Hittest")
local BattleFieldPresetPanel = ui("BattleFieldPresetPanel")
local HeroDataTable = Facade.TableManager:GetTable("Hero/HeroData")
local TabUIContentData = require("DFM.Business.DataStruct.UIDataStruct.TabUIContentData")
local BattleHeroSkillIcon = require("DFM.Business.Module.HeroModule.UI.HeroMain.BattleHeroSkillIcon")
local HeroPropItem = require("DFM.Business.Module.HeroModule.UI.HeroMain.HeroPropItem")
local BattleFieldItemView = require("DFM.Business.Module.ArmedForceModule.UI.BattleField.BattleFieldItemView")
local SkillHelperTool = require("DFM.StandaloneLua.BusinessTool.SkillHelperTool")
local HeroHelperTool = require("DFM.StandaloneLua.BusinessTool.HeroHelperTool")
local UDFMGameHudDelegates = import("DFMGameHudDelegates")
local BattleFieldSelectionDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataLogic")
local BattleFieldPresetLogic = require("DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldPresetLogic")
local EComp = Module.CommonWidget.Config.EIVWarehouseTempComponent
local heroDataTable = Module.ArmedForce.Config.heroDataTable
local Vec2D_Page_Item_Size = FVector2D(180, 78)
local Num_Page_Item_X_Delta = 185
local nameMaxLength = Module.ArmedForce.Config.MP_PRESET_NAME_MAX_LENGTH
local EShowTopType = {Skill = 1, Hero = 2}
local LogAnalysisTool = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.LogAnalysisTool")
local ButtonIdConfig = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.ButtonIdConfig")
local ButtonIdEnum = ButtonIdConfig.Enum

function BattleFieldPresetPanel:Ctor()
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.HideInfo)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.ArmedForce.Config.Loc.Title)
  Module.CommonBar:RegStackUITopBarCurrencyTypeList(self, {})
  self._wtProcessBtn = self:Wnd("WBP_DFCommonButtonV1S1", DFCommonButtonOnly)
  self._wtProcessBtn:Event("OnClicked", self._OnProcessBtnClicked, self)
  self._wtProcessBtn:Event("OnDeClicked", self._OnProcessBtnDeClicked, self)
  self._wtUnlockMask = self:Wnd("DFBorder_unlockMask", UIWidgetBase)
  self._wtTbUnlockDes = self:Wnd("DFTextBlock_unlockDes", UITextBlock)
  self._wtItemListPanel = self:Wnd("CanvasPanel_2", UIWidgetBase)
  self._wtCommonItemMain = self:Wnd("wtCommonItemWeapon1", BattleFieldItemView)
  self._wtCommonItemSecondary = self:Wnd("wtCommonItemProp1", BattleFieldItemView)
  self._wtCommonItemMelee = self:Wnd("wtCommonItemProp2", BattleFieldItemView)
  self._wtCommonItemArmProp = self:Wnd("wtCommonItemProp3", BattleFieldItemView)
  self._wtCommonItemMain:InitSlotType(ESlotType.MP_MainWeapon)
  self._wtCommonItemSecondary:InitSlotType(ESlotType.MP_SecondaryWeapon)
  self._wtCommonItemMelee:InitSlotType(ESlotType.MP_MeleeWeapon)
  self._wtCommonItemArmProp:InitSlotType(ESlotType.MP_ArmedForceTDMProp)
  self._wtTbHeroName = self:Wnd("DFTextBlock_hName", UITextBlock)
  self._wtTbArmTitle = self:Wnd("DFTextBlock_armTitle", UITextBlock)
  self._wtImgHeroIcon = self:Wnd("wtDFImage_HeroIcon", UIImage)
  self._wtImgArmIcon = self:Wnd("DFMImage_armIcon", UIImage)
  self._wtButtonSwitchHero = self:Wnd("DFButton_switchHero", UIButton)
  self._wtButtonSwitchHero:Event("OnClicked", self.OnButtonSwitchHeroClicked, self)
  self._wtSkillIcon1 = self:Wnd("HeroSkill1", BattleHeroSkillIcon)
  self._wtSkillIcon2 = self:Wnd("HeroSkill2", BattleHeroSkillIcon)
  self._wtHeroPropItem1 = self:Wnd("WBP_Hero_PropsItem1", HeroPropItem)
  self._wtHeroPropItem2 = self:Wnd("WBP_Hero_PropsItem2", HeroPropItem)
  self._cachedHeroId = nil
  if DFHD_LUA == 0 then
    self._wtHeroSkillButton = self:Wnd("WBP_DFCommonButtonV3S1", DFCommonButtonOnly)
    self._wtHeroSkillButton:SetMainTitle(Module.Hero.Config.Loc.ViewSkills)
    self._wtHeroSkillButton:Event("OnClicked", self._OnShowSkillListPanel, self)
  end
  self.armTabIdList = {}
  self.heroIdList = {}
  self._mapIdx2ItemWidget = setmetatable({}, weakmeta_value)
  self._wtCanvasPanelItems = self:Wnd("DFCanvasPanel_Items", UIWidgetBase)
  self._wtCanvasPanelProcessBtn = self:Wnd("DFCanvasPanel_Button", UIWidgetBase)
  self._wtCommonItemMain:SetCppValue("bIsFocusable", true)
  self._wtCommonItemSecondary:SetCppValue("bIsFocusable", true)
  self._wtCommonItemMelee:SetCppValue("bIsFocusable", true)
  self._wtCommonItemArmProp:SetCppValue("bIsFocusable", true)
  self._wtProcessBtn:SetCppValue("bIsFocusable", true)
  if IsHD() then
    self._wtCommonItemMain:Event("OnFocusReceivedEvent", self._InitGamepadItemInputs_ItemFocus, self)
    self._wtCommonItemMain:Event("OnFocusLostEvent", self._DisableGamepadItemInputs_ItemFocus, self)
    self._wtCommonItemSecondary:Event("OnFocusReceivedEvent", self._InitGamepadItemInputs_ItemFocus, self)
    self._wtCommonItemSecondary:Event("OnFocusLostEvent", self._DisableGamepadItemInputs_ItemFocus, self)
    self._wtCommonItemMelee:Event("OnFocusReceivedEvent", self._InitGamepadItemInputs_ItemFocus, self)
    self._wtCommonItemMelee:Event("OnFocusLostEvent", self._DisableGamepadItemInputs_ItemFocus, self)
    self._wtCommonItemArmProp:Event("OnFocusReceivedEvent", self._InitGamepadItemInputs_ItemFocus, self)
    self._wtCommonItemArmProp:Event("OnFocusLostEvent", self._DisableGamepadItemInputs_ItemFocus, self)
  end
end

function BattleFieldPresetPanel:OnInitExtraData()
end

function BattleFieldPresetPanel:OnShowBegin()
  local curSlotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if curSlotGroupId ~= ESlotGroup.MPApply then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MPApply)
  end
  local curSelectedPageIdx = Server.ArmedForceServer:GetMPCurTempPageIdx()
  self:_FreshItemViews()
  self:_FreshHeroInfo()
  local armTabTxtList, armImgPathList, curSelectedArmIdx = self:_GenArmTabItemList()
  Module.CommonBar:RegStackUITopBarTabGroupRegInfo(self, {
    tabTxtList = armTabTxtList,
    imgPathList = armImgPathList,
    fCallbackIns = SafeCallBack(self._OnArmTabClicked, self),
    bTriggerCallback = false,
    bPostCallbackWhenPop = false,
    defalutIdx = curSelectedArmIdx
  })
  Server.ArmedForceServer:TryCompareLocalMeleeWeaponVer()
  if DFHD_LUA == 1 then
    self:_RegisterPresetPanelShortCuts()
  end
  self:RestoreTopAni()
  Module.ArmedForce.Config.evtOnMpPresetPanelShow:Invoke()
  if IsHD() then
    self:_EnableNavigation(true)
  end
end

function BattleFieldPresetPanel:OnOpen()
  self:InitPresetPage()
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtMPTempExpertIdChanged, self._OnMPTempExpertIdChanged, self, true)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtMPPresetPageItemChanged, self._OnMPPresetPageItemChanged, self, true)
  self:AddLuaEvent(Module.Room.Config.Events.evtbKickOutOfRoom, self.OnSwitchKickOutOfRoom, self, true)
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  self:AddLuaEvent(Module.Hero.Config.Events.evtSelectHeroIdForShowChanged, self._OnShowHeroSelectedChanged, self, false)
  self:AddLuaEvent(Server.HeroServer.Events.evtMPUsedHeroIdChanged, self._OnSelectedHeroIdChange, self, false)
  self:AddLuaEvent(Server.HeroServer.Events.evtSOLUsedHeroIdChanged, self._OnSelectedHeroIdChange, self, false)
  self:AddLuaEvent(Server.InventoryServer.Events.evtMPEquipedItemsChanged, self._OnMpEquipedItemsChanged, self, true)
  if not bNewSingleBagLogic then
    self:AddLuaEvent(Server.ArmedForceServer.Events.evtMPArmIdDefaultPageIdxChanged, self._OnMPArmIdDefaultPageIdxChanged, self, true)
    self:AddLuaEvent(Server.ArmedForceServer.Events.evtMPTempPageIdxChanged, self._OnMPCurTempPageIdxChanged, self, false)
    self:AddLuaEvent(Server.ArmedForceServer.Events.evtMPPresetPageNewAdded, self._OnMPPresetPageNewAdded, self, true)
  end
end

function BattleFieldPresetPanel:OnHideBegin()
  if DFHD_LUA == 1 then
    self:_UnregisterPresetPanelShortCuts()
    Module.ArmedForce:RemoveAssembledTips(self, true)
    Module.ArmedForce.Config.evtOnMpPresetPanelHide:Invoke()
  end
  if IsHD() then
    self:_EnableNavigation(false)
  end
end

function BattleFieldPresetPanel:OnDeactivate()
  self._cachedHeroId = nil
  self:_ClearOpenedTopUI(EShowTopType.Skill)
  self:_ClearOpenedTopUI(EShowTopType.Hero)
  Module.Hero:ResetShowHeroId()
  LogAnalysisTool.MPExpertSkillInfoFlowTLog()
end

function BattleFieldPresetPanel:OnClose()
  self:_ClearOpenedTopUI(EShowTopType.Skill)
  self:_ClearOpenedTopUI(EShowTopType.Hero)
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Remove(self._OnHandleMouseButtonUpEvent, self)
  self:RemoveAllLuaEvent()
  Module.Hero:ResetShowHeroId()
  Module.ArmedForce:SetFromRoom(false)
  LogAnalysisTool.ResetMPExpertSkillInfoFlowTLog()
end

function BattleFieldPresetPanel:InitPresetPage()
end

function BattleFieldPresetPanel:_OnArmTabClicked(curIdx, lastIdx)
  local curTabArmId = self.armTabIdList[curIdx]
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  local heroData = heroDataTable[tostring(curShowHeroId)]
  if heroData then
    local curArmId = heroData.ArmedForceID
    if curTabArmId ~= curArmId then
      local curHeroId = Server.HeroServer:GetCurUsedHeroId()
      local usedHeroData = heroDataTable[tostring(curHeroId)]
      local heroIdStr
      if usedHeroData.ArmedForceID == curTabArmId then
        heroIdStr = tostring(curHeroId)
      else
        heroIdStr = tostring(Server.HeroServer:GetFirstHeroIdByArmedId(curTabArmId))
      end
      Module.Hero:ShowHeroById(heroIdStr)
    end
  end
end

function BattleFieldPresetPanel:_GenArmTabItemList()
  local ArmedForceConfig = Module.ArmedForce.Config
  self.armTabIdList = {}
  local armTabTxtList = {}
  local armImgPathList = {}
  local curSelectedArmIdx = 1
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  local heroData = heroDataTable[tostring(curShowHeroId)]
  local curArmId = heroData.ArmedForceID
  for _, armId in pairs(EArmedForceId) do
    table.insert(self.armTabIdList, armId)
  end
  table.sort(self.armTabIdList, function(a, b)
    return a < b
  end)
  for idx, armId in pairs(self.armTabIdList) do
    table.insert(armImgPathList, ArmedForceConfig.MapArmId2Icon[armId])
    table.insert(armTabTxtList, ArmedForceConfig.MapArmId2Name[armId])
    if armId == curArmId then
      curSelectedArmIdx = idx
    end
  end
  return armTabTxtList, armImgPathList, curSelectedArmIdx
end

function BattleFieldPresetPanel:_FreshHeroList()
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  local heroData = heroDataTable[tostring(curShowHeroId)]
  local curArmId = heroData.ArmedForceID
  self.heroIdList = {}
  for _, v in pairs(Server.HeroServer:GetHeroData()) do
    local listHeroData = heroDataTable[tostring(v.hero_id)]
    if listHeroData.ArmedForceID == curArmId then
      table.insert(self.heroIdList, v.hero_id)
    end
  end
  table.sort(self.heroIdList, function(a, b)
    local heroInfoA = HeroDataTable[tostring(a)]
    local heroInfoB = HeroDataTable[tostring(b)]
    return heroInfoA.ExpertID < heroInfoB.ExpertID
  end)
  local curShowIdx = 1
  for idx, v in ipairs(self.heroIdList) do
    if tostring(v) == tostring(curShowHeroId) then
      curShowIdx = idx
    end
  end
  self._wtScrollGridList:RefreshAllItems()
  self._wtScrollGridList:ScrollToItem(curShowIdx - 1, true, true, 15, 0, false)
end

function BattleFieldPresetPanel:_OnGetItemCount()
  return #self.heroIdList or 0
end

function BattleFieldPresetPanel:_OnProcessItemWidget(position, itemWidget)
  local dataIdx = position + 1
  local heroId = self.heroIdList and self.heroIdList[dataIdx] or nil
  if not heroId then
    return
  end
  if DFHD_LUA == 1 then
    itemWidget:SetType(0)
  else
    itemWidget:SetType(1)
  end
  if Server.HeroServer:IsCanUseHero(heroId) then
    itemWidget:ToggleLockMask(false)
  else
    itemWidget:ToggleLockMask(true)
  end
  local curHeroId = Server.HeroServer:GetCurUsedHeroId()
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  if tostring(heroId) == tostring(curShowHeroId) then
    itemWidget:OnSelect()
    self._curSelectedIdx = dataIdx
  else
    itemWidget:OnUnSelect()
  end
  if tostring(heroId) == tostring(curHeroId) then
    itemWidget:OnOperated()
    self._curUsedIdx = dataIdx
  else
    itemWidget:OnUnOperated()
  end
  
  local function onClickCallback(uins)
    if DFHD_LUA == 1 then
      local curHeroId = Server.HeroServer:GetCurUsedHeroId()
      if tostring(curHeroId) == tostring(heroId) then
        return
      end
      Module.Hero:UseHeroById(heroId)
    else
      local curShowHeroId = Module.Hero:GetCurShowHeroId()
      if tostring(curShowHeroId) == tostring(heroId) then
        return
      end
      Module.Hero:ShowHeroById(heroId)
    end
  end
  
  local function onEnterCallback(uins)
    if DFHD_LUA == 1 then
      if Server.HeroServer:IsCanUseHero(heroId) then
        uins:ToggleLockMask(false)
      else
        uins:ToggleLockMask(true)
      end
      local curShowHeroId = Module.Hero:GetCurShowHeroId()
      if tostring(curShowHeroId) == tostring(heroId) then
        return
      end
      Module.Hero:ShowHeroById(heroId)
    end
  end
  
  local function onLeaveCallback(uins)
  end
  
  local function onRightButtonCallback()
  end
  
  local function onHoverCallback(uins)
  end
  
  if itemWidget.InitData then
    itemWidget:InitData({
      index = position,
      heroId = heroId,
      fCallback = onClickCallback,
      fHoverCallback = onHoverCallback,
      fEnterCallback = onEnterCallback,
      fLeaveCallback = onLeaveCallback,
      fRightButtonCallback = onRightButtonCallback
    })
  end
  self._mapIdx2ItemWidget[dataIdx] = itemWidget
end

function BattleFieldPresetPanel:_OnHandleMouseButtonUpEvent(mouseEvent)
end

function BattleFieldPresetPanel:_FreshHeroInfo()
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  self:_FreshHeroInfoByHID(curShowHeroId)
end

function BattleFieldPresetPanel:_FreshHeroInfoByHID(heroId)
  if self._cachedHeroId ~= heroId then
    local heroData = heroDataTable[tostring(heroId)]
    local cacheHeroData = self._cachedHeroId ~= nil and heroDataTable[tostring(self._cachedHeroId)] or nil
    if heroData then
      self._wtTbHeroName:SetText(heroData.Name)
      self._wtTbHeroName:SetColorAndOpacity(Facade.ColorManager:GetSlateColorByRowName("C001"))
      self._wtTbArmTitle:SetText(heroData.Title)
      self._wtImgArmIcon:AsyncSetImagePath(heroData.ExpertIcon)
      self._wtImgHeroIcon:AsyncSetImagePath(heroData.Icon)
      local heroConfig = Module.Hero.Config
      local armedImgColor = heroConfig.ExpertIconColorMapping[heroData.ArmedForceID]
      local armedTextColor = heroConfig.ExpertNameColorMapping[heroData.ArmedForceID]
      self._wtImgArmIcon:SetColorAndOpacity(armedImgColor)
      self._wtTbArmTitle:SetColorAndOpacity(armedTextColor)
    else
      local unkownHeroStr = string.format(Module.ArmedForce.Config.Loc.HeroDataFailed, heroId)
      Module.CommonTips:ShowSimpleTip(unkownHeroStr)
    end
    self:_RefreshSkillAndArmPropInfo(heroId)
  else
  end
  self:_FreshHeroProcessBtn()
  self._cachedHeroId = heroId
end

function BattleFieldPresetPanel:_OnMpEquipedItemsChanged()
  self:_FreshItemViews()
end

function BattleFieldPresetPanel:_FreshHeroUsedOnly()
  local curHeroId = Server.HeroServer:GetCurUsedHeroId()
  local curUsedIdx = 0
  for idx, v in ipairs(self.heroIdList) do
    if tostring(v) == tostring(curHeroId) then
      curUsedIdx = idx
    end
  end
  if curUsedIdx ~= 0 then
    local itemWidget = self._mapIdx2ItemWidget[curUsedIdx]
    local preItemWidget = self._mapIdx2ItemWidget[self._curUsedIdx]
    if itemWidget then
      itemWidget:OnOperated()
    end
    if preItemWidget and curUsedIdx ~= self._curUsedIdx then
      preItemWidget:OnUnOperated()
    end
    self._curUsedIdx = curUsedIdx
  else
    local preItemWidget = self._mapIdx2ItemWidget[self._curUsedIdx]
    if preItemWidget then
      preItemWidget:OnUnOperated()
    end
  end
end

function BattleFieldPresetPanel:_FreshHeroListWithoutArmChanged(heroId)
  local curShowIdx = 0
  for idx, v in ipairs(self.heroIdList) do
    if tostring(v) == tostring(heroId) then
      curShowIdx = idx
    end
  end
  if curShowIdx ~= 0 then
    local itemWidget = self._mapIdx2ItemWidget[curShowIdx]
    local preItemWidget = self._mapIdx2ItemWidget[self._curSelectedIdx]
    if itemWidget then
      itemWidget:OnSelect()
    end
    if preItemWidget and curShowIdx ~= self._curSelectedIdx then
      preItemWidget:OnUnSelect()
    end
    self._curSelectedIdx = curShowIdx
  else
    local preItemWidget = self._mapIdx2ItemWidget[self._curSelectedIdx]
    if preItemWidget then
      preItemWidget:OnUnSelect()
    end
  end
end

function BattleFieldPresetPanel:_RefreshSkillAndArmPropInfo(heroId)
  local rawData = Server.HeroServer:GetCurModeExpertDataByHeroId(heroId)
  if rawData then
    if SkillHelperTool.CheckIsSkillDataValid(heroId) then
      local function fSkillIconClickCallback(SkillId, Idx)
      end
      
      local PassiveSkillId = SkillHelperTool.GetMPPassiveSkillID(heroId)
      self._wtSkillIcon1:SetExtraData(PassiveSkillId, function()
        fSkillIconClickCallback(PassiveSkillId, 1)
      end)
      self._wtSkillIcon1:SetSkillText(SkillHelperTool.GetSkillNameById(PassiveSkillId), SkillHelperTool.GetSkillBuffNameById(PassiveSkillId))
      local armId = HeroHelperTool.GetHeroCategoryId(heroId)
      self._wtSkillIcon2:SetIconColor(Module.Hero.Config.ExpertIconColorMapping[armId])
      self._wtSkillIcon2:SetTextColor(Module.Hero.Config.ExpertNameColorMapping[armId])
      local UltimateSkillId = SkillHelperTool.GetMPUltimateSkillID(heroId)
      self._wtSkillIcon2:SetExtraData(UltimateSkillId, function()
        fSkillIconClickCallback(UltimateSkillId, 2)
      end)
      self._wtSkillIcon2:SetSkillText(SkillHelperTool.GetSkillNameById(UltimateSkillId), SkillHelperTool.GetSkillBuffNameById(UltimateSkillId))
      
      local function fHeroPropIconClickCallback(SkillId, Idx)
      end
      
      local SkillId = SkillHelperTool.GetMPSupportSkillID(heroId)
      self._wtHeroPropItem1:SetExtraData(SkillId, function()
        fHeroPropIconClickCallback(SkillId, 3)
      end)
      self._wtHeroPropItem1:SetSkillText(SkillHelperTool.GetSkillNameById(SkillId), SkillHelperTool.GetSkillBuffNameById(SkillId))
      local SkillId2 = SkillHelperTool.GetMPActiveSkillID(heroId)
      self._wtHeroPropItem2:SetExtraData(SkillId2, function()
        fHeroPropIconClickCallback(SkillId2, 4)
      end)
      self._wtHeroPropItem2:SetSkillText(SkillHelperTool.GetSkillNameById(SkillId2), SkillHelperTool.GetSkillBuffNameById(SkillId2))
    else
      logerror("BattleFieldPresetPanel:_RefreshSkillAndArmPropInfo(heroId) - invalid heroId")
    end
  end
end

function BattleFieldPresetPanel:_OnShowHeroSelectedChanged(curShowHeroId)
  self:_OnHeroIdMapArmIdChanged(curShowHeroId)
  self:_FreshHeroInfo()
end

function BattleFieldPresetPanel:_OnSelectedHeroIdChange(curUsedHeroId)
  self:_OnHeroIdMapArmIdChanged(curUsedHeroId)
  self:_FreshHeroInfo()
end

function BattleFieldPresetPanel:_OnHeroIdMapArmIdChanged(targetHeroId)
  if targetHeroId then
    local needSelectedArmIdx = 1
    local showHeroData = heroDataTable[tostring(targetHeroId)]
    if showHeroData then
      local needSelectedArmId = showHeroData.ArmedForceID
      for idx, armId in pairs(self.armTabIdList) do
        if armId == needSelectedArmId then
          needSelectedArmIdx = idx
        end
      end
      if Module.CommonBar:GetCurrentTopTabIndex(2) ~= needSelectedArmIdx then
        Module.CommonBar:CheckTopTabGroup(needSelectedArmIdx, false, 2)
      end
    else
      logerror("BattleFieldPresetPanel:_OnHeroIdMapArmIdChanged(targetHeroId) - heroDataTable invalid heroId", targetHeroId)
    end
  end
end

function BattleFieldPresetPanel:_OnHeroUnlockNtf(heroIds)
end

function BattleFieldPresetPanel:_FreshItemViews()
  local weaponItem = BattleFieldSelectionDataLogic.GetItemBySlotTypeProcess(ESlotType.MP_MainWeapon)
  local secondaryWeaponItem = BattleFieldSelectionDataLogic.GetItemBySlotTypeProcess(ESlotType.MP_SecondaryWeapon)
  local meleeWeaponItem = BattleFieldSelectionDataLogic.GetItemBySlotTypeProcess(ESlotType.MP_MeleeWeapon)
  local armPropItem = BattleFieldSelectionDataLogic.GetItemBySlotTypeProcess(ESlotType.MP_ArmedForceTDMProp)
  self._wtCommonItemMain:SetCommonItem(weaponItem)
  self._wtCommonItemSecondary:SetCommonItem(secondaryWeaponItem)
  self._wtCommonItemMelee:SetCommonItem(meleeWeaponItem)
  self._wtCommonItemArmProp:SetCommonItem(armPropItem)
end

function BattleFieldPresetPanel:_OnMPPresetPageItemChanged(curChangedExpertBagId, armId)
  local armId, pageIdx, expertId = Server.ArmedForceServer:DecMPBagId(curChangedExpertBagId)
  local curSelectedPageIdx = Server.ArmedForceServer:GetMPCurTempPageIdx()
  if pageIdx == curSelectedPageIdx then
    self:_FreshItemViews()
    self:_FreshHeroInfo()
  end
end

function BattleFieldPresetPanel:_FreshHeroProcessBtn()
  local heroId = Server.HeroServer:GetCurUsedHeroId()
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  if heroId ~= curShowHeroId then
    if Server.HeroServer:IsCanUseHero(curShowHeroId) then
      self._wtProcessBtn:SetIsEnabledStyle(true)
      self._wtProcessBtn:SetMainTitle(Module.ArmedForce.Config.Loc.ToSetDefaultPageTitle)
      self._wtUnlockMask:Collapsed()
      self._wtTbUnlockDes:SetText("")
    else
      self._wtProcessBtn:SetIsEnabledStyle(false)
      self._wtProcessBtn:SetMainTitle("")
      self._wtUnlockMask:SelfHitTestInvisible()
      self._wtTbUnlockDes:SetText(Module.ArmedForce.Config.Loc.NotUnlockHeroTitle)
    end
  else
    self._wtProcessBtn:SetIsEnabledStyle(false)
    self._wtProcessBtn:SetMainTitle(Module.ArmedForce.Config.Loc.CurrentDefaultPageTitle)
    self._wtUnlockMask:Collapsed()
    self._wtTbUnlockDes:SetText("")
  end
end

function BattleFieldPresetPanel:_OnProcessBtnClicked()
  LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPUseHeroAsBattle)
  local heroId = Server.HeroServer:GetCurUsedHeroId()
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  if heroId ~= curShowHeroId and Server.HeroServer:IsCanUseHero(curShowHeroId) then
    Module.Hero:UseHeroById(curShowHeroId)
  else
  end
  goto lbl_28
  ::lbl_28::
end

function BattleFieldPresetPanel:_OnProcessBtnDeClicked()
  local heroId = Server.HeroServer:GetCurUsedHeroId()
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  if heroId == curShowHeroId or Server.HeroServer:IsCanUseHero(curShowHeroId) then
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.NotUnlockHeroTitle)
    goto lbl_29
  end
  ::lbl_29::
end

function BattleFieldPresetPanel:_RegisterPresetPanelShortCuts()
  Module.CommonBar:RegStackUIInputSummary(self, {
    {
      actionName = "ViewHeroes",
      func = self._OnShowHeroListPanel,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    },
    {
      actionName = "ViewSkills",
      func = self._OnShowSkillListPanel,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    },
    {
      actionName = "EnterMPRange",
      func = self._OnEnterMPRange,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    }
  })
  Module.CommonBar:RegStackUIDefaultEsc(self, true)
  if IsHD() and not self._EquipHero then
    self._EquipHero = self:AddInputActionBinding("Assembly_ConfirmMP", EInputEvent.IE_Pressed, self._SetBattleHeroWithGamepad, self, EDisplayInputActionPriority.UI_Stack)
    self._wtProcessBtn:SetDisplayInputAction("Assembly_ConfirmMP", true, nil, true)
  end
end

function BattleFieldPresetPanel:_UnregisterPresetPanelShortCuts()
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  if IsHD() and self._EquipHero then
    self:RemoveInputActionBinding(self._EquipHero)
    self._EquipHero = nil
  end
end

function BattleFieldPresetPanel:_InitGamepadItemInputs_ItemFocus(currentItemView)
  if not self:IsVisible() then
    return
  end
  if not self._wtNavGroup then
    return
  end
  Module.CommonBar:SetBottomBarTempInputSummaryList({
    {
      actionName = "Assembly_ChangeWeapon_Gamepad",
      func = self._OnShowHeroListPanel,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    }
  }, false, false)
end

function BattleFieldPresetPanel:_DisableGamepadItemInputs_ItemFocus()
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

function BattleFieldPresetPanel:_EnterOpenedTopUI(eShowTopType)
  if eShowTopType == EShowTopType.Skill then
    self:PlayWidgetAnim(self.EnterTopAni_Skill)
  else
    self:PlayWidgetAnim(self.EnterTopAni_Hero)
  end
  Module.CommonBar:SetTopRenderOpacity(0.3)
  WidgetUtil.SetUserFocusToGameViewport()
end

function BattleFieldPresetPanel:_OnTopUIHideBegin(eShowTopType, bShowVideoPanel)
  self._topUIHandle = nil
  if eShowTopType == EShowTopType.Skill then
    if not bShowVideoPanel then
      self:_RecoverPresetPanelShortCutsFromTop()
    end
    self:PlayWidgetAnim(self.ExitTopAni_Skill)
  else
    self:_RecoverPresetPanelShortCutsFromTop()
    self:PlayWidgetAnim(self.ExitTopAni_Hero)
  end
  Module.CommonBar:SetTopRenderOpacity(1)
end

function BattleFieldPresetPanel:_RecoverPresetPanelShortCutsFromTop()
end

function BattleFieldPresetPanel:_ClearOpenedTopUI(eShowTopType)
  if self._topUIHandle then
    Facade.UIManager:CloseUIByHandle(self._topUIHandle)
  end
  self._topUIHandle = nil
  Module.CommonBar:SetTopRenderOpacity(1)
end

function BattleFieldPresetPanel:OnButtonSwitchHeroClicked()
  self:_OnShowHeroListPanel()
end

function BattleFieldPresetPanel:_OnShowSkillListPanel()
  self:_ClearOpenedTopUI(EShowTopType.Skill)
  self:_EnterOpenedTopUI(EShowTopType.Skill)
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  
  local function fOnSkillPanelCreateCallback(uins)
    LogAnalysisTool.MPExpertSkillInfoFlowTLog_SignClickTime()
  end
  
  self._topUIHandle = Module.Hero:ShowHeroSkillPanel(fOnSkillPanelCreateCallback, curShowHeroId, CreateCallBack(self._OnTopUIHideBegin, self, EShowTopType.Skill), false)
end

function BattleFieldPresetPanel:_OnShowHeroListPanel()
  LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPEquipSwitchHero)
  self:_ClearOpenedTopUI(EShowTopType.Hero)
  self:_EnterOpenedTopUI(EShowTopType.Hero)
  local heroId = Server.HeroServer:GetCurUsedHeroId()
  
  local function fOnHeroPanelCreateCallback(uins)
  end
  
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  local showHeroData = heroDataTable[tostring(curShowHeroId)]
  local needFlitArmId = showHeroData.ArmedForceID
  self._topUIHandle = Module.Hero:ShowHeroListPanel(fOnHeroPanelCreateCallback, CreateCallBack(self._OnTopUIHideBegin, self, EShowTopType.Hero), needFlitArmId)
end

function BattleFieldPresetPanel:_OnEnterMPRange()
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  local curHeroId = Server.HeroServer:GetCurUsedHeroId()
  if curShowHeroId ~= curHeroId then
    Module.Hero:UseHeroById(curShowHeroId)
  end
  Module.Range:EnterRange(true, nil, curShowHeroId)
end

function BattleFieldPresetPanel:RestoreTopAni()
  self:StopWidgetAnim(self.ExitTopAni_Skill)
  self:StopWidgetAnim(self.EnterTopAni_Skill)
  self:StopWidgetAnim(self.ExitTopAni_Hero)
  self:StopWidgetAnim(self.EnterTopAni_Hero)
  self:PlayWidgetAnimAt(self.ExitTopAni_Skill, self.ExitTopAni_Skill:GetEndTime())
end

function BattleFieldPresetPanel:OnAssemblyBtnClicked()
end

function BattleFieldPresetPanel:OnSwitchKickOutOfRoom()
  Facade.UIManager:CloseUI(self)
end

function BattleFieldPresetPanel:_GenPageItemList()
end

function BattleFieldPresetPanel:OnGetTopTabItemCount()
end

function BattleFieldPresetPanel:OnProcessTopTabItemWidget(position, topTabItem)
end

function BattleFieldPresetPanel:OnCheckedTopTabIndexChanged(curIndex, lastIndex)
end

function BattleFieldPresetPanel:_FreshDefaultCheckBox(curSelectedPageIdx)
end

function BattleFieldPresetPanel:_FreshPresetTitle(curSelectedPageIdx)
end

function BattleFieldPresetPanel:_OnMPCurTempPageIdxChanged(curSelectedPageIdx)
  if curSelectedPageIdx then
    local needSelectIdx = curSelectedPageIdx - 1
  end
end

function BattleFieldPresetPanel:_OnMPArmIdDefaultPageIdxChanged(armId, curDefaultPageIdx)
end

function BattleFieldPresetPanel:_OnMPPresetPageNewAdded(expertId, pageIdx)
  local curSelectedPageIdx = Server.ArmedForceServer:GetMPCurTempPageIdx()
  if pageIdx == curSelectedPageIdx then
    self:_FreshItemViews()
  end
end

function BattleFieldPresetPanel:_OnMPTempExpertIdChanged(expertId)
  self:_FreshItemViews()
end

function BattleFieldPresetPanel:_EnableNavigation(bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    self._wtNavGroupHero = WidgetUtil.RegisterNavigationGroup(self._wtButtonSwitchHero, self, "Hittest")
    if self._wtNavGroupHero then
      self._wtNavGroupHero:AddNavWidgetToArray(self._wtButtonSwitchHero)
      local LitterNavStrategy = self._wtNavGroupHero:GetOwnerNavStrategy()
      if LitterNavStrategy then
        LitterNavStrategy:SetHitPadding(10.0)
      end
    end
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtCanvasPanelItems, self, "Hittest")
    if self._wtNavGroup then
      self._wtNavGroup:AddNavWidgetToArray(self._wtCanvasPanelItems)
      local LitterNavStrategy = self._wtNavGroup:GetOwnerNavStrategy()
      if LitterNavStrategy then
        LitterNavStrategy:SetHitPadding(10.0)
      end
    end
    self._wtNavBtnGroup = WidgetUtil.RegisterNavigationGroup(self._wtCanvasPanelProcessBtn, self, "Hittest")
    if self._wtNavBtnGroup then
      self._wtNavBtnGroup:AddNavWidgetToArray(self._wtCanvasPanelProcessBtn)
      local LitterNavStrategy = self._wtNavBtnGroup:GetOwnerNavStrategy()
      if LitterNavStrategy then
        LitterNavStrategy:SetHitPadding(2.0)
      end
    end
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
  else
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtNavGroupHero = nil
    self._wtNavGroup = nil
    self._wtNavBtnGroup = nil
  end
end

function BattleFieldPresetPanel:_SetBattleHeroWithGamepad()
  if self._wtProcessBtn:GetActivatedState() then
    self:_OnProcessBtnClicked()
  else
    self:_OnProcessBtnDeClicked()
  end
end

return BattleFieldPresetPanel
