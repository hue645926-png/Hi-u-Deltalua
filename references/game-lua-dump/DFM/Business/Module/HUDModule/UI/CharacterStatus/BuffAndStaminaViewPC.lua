-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC
-- Debug sources: @BuffAndStaminaViewPC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BuffAndStaminaViewPC = {}

-- Original source @BuffAndStaminaViewPC.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:OnHide].<upvalue:Log>
BuffAndStaminaViewPC.OnHide = function(LogInfo)
  loginfo("BuffAndStaminaView_PC " .. LogInfo)
end

-- Original source @BuffAndStaminaViewPC.lua, lines 31-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:Ctor]
BuffAndStaminaViewPC.Ctor = function(self)
  self.BFGameState = UGameplayStatics.GetGameState(GetWorld())
  self.bShowBuffList = false
  self._registerEvent = false
  self._visbleBuffArray = {}
  self._wtBuffLists = {}
  self._wtBuffItemClass = self.BuffItemClass
  self._wtBuffContent = self:Wnd("DFHorizontalBox_1", UIWidgetBase)
  self._wtViewDetailsContentCanvas = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  self._buffUpdateDirty = false
  local hudLayerController = Facade.UIManager:GetHUDLayerController()
  hudLayerController.evtOnHUDStateChanged:AddListener(self._OnHudStateChanged, self)
  self:_InitInVisibleGameHudState()
end

-- Original source @BuffAndStaminaViewPC.lua, lines 51-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:Destroy]
BuffAndStaminaViewPC.Destroy = function(self)
  local cppInst = self:GetCppInst()
  if cppInst then
    logerror("BuffAndStaminaView_PC:Destroy()")
    FLuaSimpleBind.DynamicUnbind(cppInst)
  end
  self:CloseBuffDetailTip()
end

-- Original source @BuffAndStaminaViewPC.lua, lines 61-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:_OnHudStateChanged]
BuffAndStaminaViewPC.OnHudStateChanged = function(self, self, state)
  local hudLayerController = Facade.UIManager:GetHUDLayerController()
  local hudState = hudLayerController and hudLayerController.state or nil
  if hudState and not hudState:HasState(EGameHUDState.GHS_RealOpenBag) and self._wtCharacterBuffDetailTipHandle then
    self:CloseBuffDetailTip()
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 78-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:_InitInVisibleGameHudState]
BuffAndStaminaViewPC.InitInVisibleGameHudState = function(self)
  local invisibleStates = {
    EGameHUDSate.GHS_Operating3DUI,
    EGameHUDSate.GHS_Settlement,
    EGameHUDSate.GHS_PrepareTime,
    EGameHUDSate.GHS_Dead,
    EGameHUDSate.GHS_Dying,
    EGameHUDSate.GHS_RescueSomeOne,
    EGameHUDSate.GHS_BeingRescue,
    EGameHUDSate.GHS_DriveVehicle,
    EGameHUDSate.GHS_CutScene,
    EGameHUDSate.GHS_UseHeavyMachineGun,
    EGameHUDSate.GHS_UseTelescope,
    EGameHUDSate.GHS_PVEQuestPanelOnly,
    EGameHUDSate.GHS_Monitor,
    EGameHUDSate.GHS_Redeploy,
    EGameHUDSate.GHS_Assassinate,
    EGameHUDSate.GHS_WeaponInspect,
    EGameHUDSate.GHS_OpenMap,
    EGameHUDSate.GHS_GuidedCruiseMissile,
    EGameHUDSate.GHS_LiveSpectate,
    EGameHUDSate.GHS_ObserverMode,
    EGameHUDSate.GHS_RaidRailRide,
    EGameHUDSate.GHS_GlobalHideAllHUD
  }
  for Key = 1, #invisibleStates do
    self:AddStateToInVisibleGameHudState(invisibleStates[Key])
  end
  self:RemoveStateFromInVisibleGameHudState(EGameHUDSate.GHS_RealOpenBag)
  self:RemoveStateFromInVisibleGameHudState(EGameHUDSate.GHS_RealOpenLoot)
end

-- Original source @BuffAndStaminaViewPC.lua, lines 101-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:OnOpen]
BuffAndStaminaViewPC.OnOpen = function(self)
  Log("[killydu] BuffAndStaminaView_PC OnOpen")
  if not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
  self:_OnInputTypeChanged(UGPInputHelper.GetCurrentInputType(GetGameInstance()))
end

-- Original source @BuffAndStaminaViewPC.lua, lines 117-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:_OnInputTypeChanged]
BuffAndStaminaViewPC.OnInputTypeChanged = function(self, InputType)
  if not self._wtViewDetailsContentCanvas then
    return
  end
  if InputType == EGPInputType.Gamepad then
    self._wtViewDetailsContentCanvas:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtViewDetailsContentCanvas:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 131-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:GetInjectionList]
BuffAndStaminaViewPC.GetInjectionList = function(self)
  local list = LuaUIHUDBaseView.GetInjectionList(self)
  table.append(list, {
    "OnStartLocalFocus"
  })
  return list
end

-- Original source @BuffAndStaminaViewPC.lua, lines 139-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:OnClose]
BuffAndStaminaViewPC.OnClose = function(self)
  self:OnUnHoverBuffItem()
  self:RemoveDelegate(self.cahceChar)
  self:CloseBuffDetailTip()
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 160-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:OnShow]
BuffAndStaminaViewPC.OnShow = function(self)
  Log("BuffAndStaminaView_PC OnShow")
  self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @BuffAndStaminaViewPC.lua, lines 164-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:OnHide]
BuffAndStaminaViewPC.OnHide__L164_168 = function(self)
  Log("BuffAndStaminaView_PC OnHide")
  self:PlayLowStaminaAnim(false)
  self:OnUnHoverBuffItem(nil)
end

-- Original source @BuffAndStaminaViewPC.lua, lines 171-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:Imp_OnStartLocalFocus]
BuffAndStaminaViewPC.Imp_OnStartLocalFocus = function(self, character)
  Log("BuffAndStaminaView_PC Imp_OnStartLocalFocus", character)
  if not isvalid(character) then
    return
  end
  if not ULAI.IsSubClassOf(character, ADFMCharacter) then
    return
  end
  Log("BuffAndStaminaView_PC Imp_OnStartLocalFocus isvalid(character)")
  local targetActor = character
  self.cahceChar = targetActor
  self:RemoveDelegate(self.cahceChar, self.cacheEquipCom, self.cacheHealthCom)
  self:RegisterDelegate(targetActor)
  self:UpdateBuffList()
  self:RemoveStateFromInVisibleGameHudState(EGameHUDSate.GHS_RealOpenBag)
  self:RemoveStateFromInVisibleGameHudState(EGameHUDSate.GHS_RealOpenLoot)
end

-- Original source @BuffAndStaminaViewPC.lua, lines 193-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:RegisterDelegate]
BuffAndStaminaViewPC.RegisterDelegate = function(self, character)
  if self._registerEvent then
    return
  end
  self._registerEvent = true
  if isvalid(character) then
    Log("BuffAndStaminaView_PC RegisterDelegate")
    if character.OnClientNotifyAddBuff then
      self._OnClientNotifyAddBuffHandle = character.OnClientNotifyAddBuff:Add(CreateCPlusCallBack(self.OnCharacterBuffAdd, self))
    end
    if character.OnClientBuffRefresh then
      self._OnClientBuffRefreshHandle = character.OnClientBuffRefresh:Add(CreateCPlusCallBack(self.OnCharacterBuffRefresh, self))
    end
    if character.OnClientNotifyRemoveBuff then
      self._OnClientNotifyRemoveBuffHandle = character.OnClientNotifyRemoveBuff:Add(CreateCPlusCallBack(self.OnCharacterBuffRemove, self))
    end
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 215-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:RemoveDelegate]
BuffAndStaminaViewPC.RemoveDelegate = function(self, character)
  if not self._registerEvent then
    return
  end
  self._registerEvent = false
  if isvalid(character) then
    if self._OnClientNotifyAddBuffHandle then
      character.OnClientNotifyAddBuff:Remove(self._OnClientNotifyAddBuffHandle)
      self._OnClientNotifyAddBuffHandle = nil
    end
    if self._OnClientBuffRefreshHandle then
      character.OnClientBuffRefresh:Remove(self._OnClientBuffRefreshHandle)
      self._OnClientBuffRefreshHandle = nil
    end
    if self._OnClientNotifyRemoveBuffHandle then
      character.OnClientNotifyRemoveBuff:Remove(self._OnClientNotifyRemoveBuffHandle)
      self._OnClientNotifyRemoveBuffHandle = nil
    end
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:Imp_OnStopLocalFocus]
BuffAndStaminaViewPC.Imp_OnStopLocalFocus = function(self)
  self:RemoveDelegate(self.cahceChar, self.cacheEquipCom, self.cacheHealthCom)
end

-- Original source @BuffAndStaminaViewPC.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:_OnCharacterBuffArrayChanged]
BuffAndStaminaViewPC.OnCharacterBuffArrayChanged = function(self, buffArray)
  self:UpdateBuffList()
end

-- Original source @BuffAndStaminaViewPC.lua, lines 246-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:MarkBuffDirty]
BuffAndStaminaViewPC.MarkBuffDirty = function(self)
  if not self._buffUpdateDirty then
    self._buffUpdateDirty = true
    Timer.FastAddObjTimer(self, 0, 1, self._DelayUpdateBuff)
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 253-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:_DelayUpdateBuff]
BuffAndStaminaViewPC.DelayUpdateBuff = function(self)
  self._buffUpdateDirty = false
  self:UpdateBuffList()
  Timer.FastRemoveObjTimer(self)
end

-- Original source @BuffAndStaminaViewPC.lua, lines 259-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:GetVisableBuffArray]
BuffAndStaminaViewPC.GetVisableBuffArray = function(self)
  if not isvalid(self.cahceChar) then
    return {}
  end
  local buffArray = self.cahceChar:GetCharacterBuffArray()
  local visableBuffArray = {}
  local buffIndex = buffArray:Num() - 1
  while 0 <= buffIndex do
    local buffData = buffArray:Get(buffIndex)
    local buffRow = ItemConfigTool.GetBuffById(buffData.BuffID)
    
    local function func(inData, k)
      if inData.buff.BuffId == buffData.BuffId then
        return true
      end
      return false
    end
    
    local existBuffData = table.find(visableBuffArray, func)
    if existBuffData then
      existBuffData.num = existBuffData.num + 1
    elseif buffRow and buffRow.IsDisplay then
      table.insert(visableBuffArray, {buff = buffData, num = 1})
    end
    buffIndex = buffIndex - 1
  end
  return visableBuffArray
end

-- Original source @BuffAndStaminaViewPC.lua, lines 291-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:UpdateBuffList]
BuffAndStaminaViewPC.UpdateBuffList = function(self)
  Log("UpdateBuffList")
  if isvalid(self.cahceChar) then
    self._visbleBuffArray = self:GetVisableBuffArray()
    local showNum = 0
    local arrayNum = #self._visbleBuffArray
    
    local function AddNewWidget()
      if self._wtBuffItemClass == nil then
        logerror("[killydu] self._wtBuffItemClass == nil ")
      end
      local widget = UWidgetBlueprintLibrary.Create(self, self._wtBuffItemClass, nil)
      if widget == nil then
        logerror("[killydu] widget == nil ")
      end
      self._wtBuffContent:AddChild(widget)
      local luaWidget = CharacterBuffItem:NewIns(widget)
      luaWidget:GetUWidget().OnPressEvent:Add(CreateCPlusCallBack(self.OnPressBuffItem, self))
      luaWidget:GetUWidget().HoverdEvent:Add(CreateCPlusCallBack(self.OnHoverBuffItem, self))
      luaWidget:GetUWidget().UnHoverdEvent:Add(CreateCPlusCallBack(self.OnUnHoverBuffItem, self))
      table.insert(self._wtBuffLists, luaWidget)
      return luaWidget
    end
    
    for index = 1, arrayNum do
      showNum = showNum + 1
      local visbleBuffTable = self._visbleBuffArray[index]
      local buffData = visbleBuffTable.buff
      local num = visbleBuffTable.num
      local widget
      if index > #self._wtBuffLists then
        widget = AddNewWidget()
      else
        widget = self._wtBuffLists[index]
      end
      widget:BindBuffData(buffData, num)
    end
    for i = showNum + 1, #self._wtBuffLists do
      self._wtBuffLists[i]:Hide()
    end
    if 0 < showNum then
      self.bShowBuffList = true
    else
      self.bShowBuffList = false
    end
    if self._wtCharacterBuffDetailTip then
      self._wtCharacterBuffDetailTip:UpdateBuffTip(self._visbleBuffArray)
    end
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 347-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:OnCharacterBuffAdd]
BuffAndStaminaViewPC.OnCharacterBuffAdd = function(self, clientBuff)
  local buffRow = ItemConfigTool.GetBuffById(clientBuff.BuffID)
  if buffRow and buffRow.IsDisplay then
    self:MarkBuffDirty()
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 363-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:OnCharacterBuffRemove]
BuffAndStaminaViewPC.OnCharacterBuffRemove = function(self, buffId, bPause, characterPart)
  local buffRow = ItemConfigTool.GetBuffById(buffId)
  if buffRow and buffRow.IsDisplay then
    self:MarkBuffDirty()
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 371-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:OnPressBuff]
BuffAndStaminaViewPC.OnPressBuff = function(self, bPress, widget)
  Log("OnPressBuff,", bPress)
  if bPress then
    self._wtCharacterBuffDetailTip:Show(widget)
    self._wtCharacterBuffDetailTip:UpdateBuffTip(self._visbleBuffArray)
  else
    self._wtCharacterBuffDetailTip:Hide()
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 381-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:OnHoverBuffItem]
BuffAndStaminaViewPC.OnHoverBuffItem = function(self, CppBuffItemView)
  local function onTipsLoaded(uiIns)
    if uiIns.InitData then
      uiIns:InitData()
      
      uiIns:UpdateBuffTip(self:GetVisableBuffArray())
      self._wtCharacterBuffDetailTip = uiIns
    end
    UIUtil.AttachWidgetToMouse2(uiIns, nil, FVector2D(10, 10))
  end

  local hudLayerController = Facade.UIManager:GetHUDLayerController()
  local hudState = hudLayerController and hudLayerController.state or nil
  if hudState and hudState:HasState(EGameHUDState.GHS_RealOpenBag) and not self._wtCharacterBuffDetailTipHandle then
    self._wtCharacterBuffDetailTipHandle = Facade.UIManager:AsyncShowUI(UIName2ID.BuffDetailTipWindow, onTipsLoaded, nil)
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 402-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:OnUnHoverBuffItem]
BuffAndStaminaViewPC.OnUnHoverBuffItem = function(self, buffItemView)
  self:CloseBuffDetailTip()
end

-- Original source @BuffAndStaminaViewPC.lua, lines 406-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:CloseBuffDetailTip]
BuffAndStaminaViewPC.CloseBuffDetailTip = function(self)
  if self._wtCharacterBuffDetailTipHandle then
    self._wtCharacterBuffDetailTip = nil
    Facade.UIManager:CloseUIByHandle(self._wtCharacterBuffDetailTipHandle)
    self._wtCharacterBuffDetailTipHandle = nil
  end
end

-- Original source @BuffAndStaminaViewPC.lua, lines 414-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffAndStaminaViewPC][string:OnPressBuffItem]
BuffAndStaminaViewPC.OnPressBuffItem = function(self, bPress, buffItemView)
end

return BuffAndStaminaViewPC
