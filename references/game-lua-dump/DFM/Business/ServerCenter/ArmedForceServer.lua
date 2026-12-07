-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ArmedForceServer
-- Debug sources: @ArmedForceServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceServer = {}

-- Original source @ArmedForceServer.lua, lines 21-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:Ctor].<upvalue:fOldFunc>.<upvalue:fOldFunc>.<upvalue:fOldFunc>
ArmedForceServer.Ctor = function(self)
  self.Events = {
    evtCurSlotGroupIdChanged = LuaEvent:NewIns("ArmedForceServer.evtCurSlotGroupIdChanged"),
    evtLastPlanChanged = LuaEvent:NewIns("ArmedForceServer.evtLastPlanChanged"),
    evtCustomFitCheckData = LuaEvent:NewIns("ArmedForceServer.evtCustomFitCheckData"),
    evtSOLHeroTmpChanged = LuaEvent:NewIns("ArmedForceServer.evtSOLHeroTmpChanged"),
    evtMPPresetFetchInited = LuaEvent:NewIns("ArmedForceServer.evtMPPresetFetchInited"),
    evtMPPresetPageItemChanged = LuaEvent:NewIns("ArmedForceServer.evtMPPresetPageItemChanged"),
    evtMPPresetPageNewAdded = LuaEvent:NewIns("ArmedForceServer.evtMPPresetPageNewAdded"),
    evtMPArmIdDefaultPageIdxChanged = LuaEvent:NewIns("ArmedForceServer.evtMPArmIdDefaultPageIdxChanged"),
    evtSOLUsedExpertIdChanged = LuaEvent:NewIns("ArmedForceServer.evtSOLUsedExpertIdChanged"),
    evtMPUsedExpertIdChanged = LuaEvent:NewIns("ArmedForceServer.evtMPUsedExpertIdChanged"),
    evtMPTempPageIdxChanged = LuaEvent:NewIns("ArmedForceServer.evtMPTempPageIdxChanged"),
    evtMPTempExpertIdChanged = LuaEvent:NewIns("ArmedForceServer.evtMPTempExpertIdChanged"),
    evtArmedForceGetRentalFinished = LuaEvent:NewIns("ArmedForceServer.evtArmedForceGetRentalFinished"),
    evtArmedForceRentalChanged = LuaEvent:NewIns("ArmedForceServer.evtArmedForceRentalChanged"),
    evtArmedForceRentalStatusChanged = LuaEvent:NewIns("ArmedForceServer.evtArmedForceRentalStatusChanged"),
    evtRentalApplyProcess = LuaEvent:NewIns("ArmedForceServer.evtRentalApplyProcess"),
    evtRentalApplySuccess = LuaEvent:NewIns("ArmedForceServer.evtRentalApplySuccess"),
    evtAssemblyCardDisplayOnShow = LuaEvent:NewIns("ArmedForceServer.evtAssemblyCardDisplayOnShow")
  }
  self.Tables = {
    meleeWeaponSkinTable = Facade.TableManager:GetTable("WeaponSkin/MeleeWeaponSkinDataTable"),
    heroDataTable = Facade.TableManager:GetTable("Hero/HeroData")
  }
  self._curSlotGroupId = ESlotGroup.Player
  self._mainWeaponSlotType1 = ESlotType.MainWeaponLeft
  self._mainWeaponSlotType2 = ESlotType.MainWeaponRight
end

-- Original source @ArmedForceServer.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:FetchServerData]
ArmedForceServer.FetchServerData = function(self)
  self:ReqGetHeroBlockConfig()
end

-- Original source @ArmedForceServer.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:OnLoadingLogin2Frontend]
ArmedForceServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:FetchServerData()
end

-- Original source @ArmedForceServer.lua, lines 78-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:OnLoadingFrontend2Game]
ArmedForceServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self._mapPos2EquipmentList = {}
  self._styleRecord = nil
  self._outfitCheckItems = nil
  self._mapSlotType2outfitValues = {}
  self._loadLastEquipment = {}
end

-- Original source @ArmedForceServer.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:OnInitServer]
ArmedForceServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSArmedForceClearStateNtf", self._OnCSArmedForceClearStateNtf, self)
  Facade.ProtoManager:AddNtfListener("CSHeroSelectHeroChangeNtf", self._OnCSHeroSelectHeroChangeNtf, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostMPDataChange, self._OnPostMPDataChange, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostMPDataInit, self.FetchMPArmedForcePreset, self)
end

-- Original source @ArmedForceServer.lua, lines 103-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetCurArmedForceMode]
ArmedForceServer.GetCurArmedForceMode = function(self)
  local armedForceMode = EArmedForceMode.SOL
  if self._curSlotGroupId == ESlotGroup.MPApply then
    armedForceMode = EArmedForceMode.MP
  elseif self._curSlotGroupId == ESlotGroup.BHD then
    armedForceMode = EArmedForceMode.BHD
  end
  return armedForceMode
end

-- Original source @ArmedForceServer.lua, lines 115-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetCurSubArmedForceMode]
ArmedForceServer.GetCurSubArmedForceMode = function(self)
  local curArmedForceMode = self:GetCurArmedForceMode()
  if curArmedForceMode ~= EArmedForceMode.SOL then
    return ESubArmedForceMode.Invalid
  end
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow(), EMainFlowStageType.SOLChallenge) then
    return ESubArmedForceMode.SOLChallenge
  end
  return ESubArmedForceMode.SOLMain
end

-- Original source @ArmedForceServer.lua, lines 133-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:SetCurSlotGroupId]
ArmedForceServer.SetCurSlotGroupId = function(self, newSlotGroupId)
  loginfo("ArmedForceServer:SetCurSlotGroupId", newSlotGroupId)
  self._curSlotGroupId = newSlotGroupId
  if self._curSlotGroupId == ESlotGroup.MPApply then
    self._mainWeaponSlotType1 = ESlotType.MP_MainWeapon
    self._mainWeaponSlotType2 = ESlotType.MP_SecondaryWeapon
  else
    self._mainWeaponSlotType1 = ESlotType.MainWeaponLeft
    self._mainWeaponSlotType2 = ESlotType.MainWeaponRight
  end
  if not IsInEditor() then
    local GPInputHelper = UGPInputHelper.Get(GetWorld())
    if GPInputHelper then
      GPInputHelper:SetGamepadInputGamePlayModeEnable(true)
    end
  end
  self._cachedMpBagId = nil
  self.Events.evtCurSlotGroupIdChanged:Invoke(newSlotGroupId)
end

-- Original source @ArmedForceServer.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetCurSlotGroupId]
ArmedForceServer.GetCurSlotGroupId = function(self)
  return self._curSlotGroupId
end

-- Original source @ArmedForceServer.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetCurModeMainWeaponSlotType]
ArmedForceServer.GetCurModeMainWeaponSlotType = function(self)
  return self._mainWeaponSlotType1, self._mainWeaponSlotType2
end

-- Original source @ArmedForceServer.lua, lines 173-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetCurModeFirstMainWeaponItem]
ArmedForceServer.GetCurModeFirstMainWeaponItem = function(self)
  for slotType = self._mainWeaponSlotType1, self._mainWeaponSlotType2 do
    local slot = Server.InventoryServer:GetSlot(slotType, self._curSlotGroupId)
    local weaponItem = slot and slot:GetEquipItem()
    if weaponItem then
      return weaponItem
    end
  end
end

-- Original source @ArmedForceServer.lua, lines 185-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer][string:GetCurUsedArmedForceId]
ArmedForceServer.GetCurUsedArmedForceId = function(self)
  local armedForceMode = self:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    return self:GetMPArmedForceId()
  else
    return self:GetSOLArmedForceId()
  end
end

return ArmedForceServer
