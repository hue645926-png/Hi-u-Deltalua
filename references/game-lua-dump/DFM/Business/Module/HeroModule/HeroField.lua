-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.HeroField
-- Debug sources: @HeroField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroField = {}

-- Original source @HeroField.lua, lines 12-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:Ctor]
HeroField.Ctor = function(self)
  self._curSelectHeroId = nil
  self._curSelectHeroFashionSuitId = nil
  self._bIsOpenCard = false
  self._badgeTable = Facade.TableManager:GetTable("HZAchievement")
  self._titlleTable = Facade.TableManager:GetTable("TXAchievement")
  self._achievementTable = Facade.TableManager:GetTable("Achievement")
  self._heroCommercialPanelHandle = nil
  self._heroID2ExcutionDataMap = {}
  self._heroID2WatchDataMap = {}
  self._heroLineRewardsId2ItemMap = {}
  local finisherDataTable = HeroHelperTool.GetAllFinisherData()
  self.bDisableCloseHeroSkillPanel = false
  self._firstEnterUsedHeroId = nil
  self._curShowRecruitmentHeroId = nil
  self._firstEmptyBadgeSlot = nil
  self._curShowHeroPropsMysticalLotteryId = nil
  self._gmCommandLockCount = 0
  self._bTestForceActionUseLobby = false
end

-- Original source @HeroField.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:SetIsKeepTempShow]
HeroField.SetIsKeepTempShow = function(self, bKeepTempShow)
  self._bKeepTempShow = bKeepTempShow
end

-- Original source @HeroField.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetIsKeepTempShow]
HeroField.GetIsKeepTempShow = function(self)
  return self._bKeepTempShow
end

-- Original source @HeroField.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:Reset]
HeroField.Reset = function(self)
  self:ClearSelectedHero()
end

-- Original source @HeroField.lua, lines 60-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:ClearSelectedHero]
HeroField.ClearSelectedHero = function(self)
  local curUsedHeroId = Server.HeroServer:GetCurUsedHeroId()
  loginfo("[ TempHeroId ] HeroField:ResetShowHeroId() - Reset To CurUsed", curUsedHeroId)
  self:SetCurSelectHeroId(curUsedHeroId)
  if IsHD() then
    local UDFHDKeySettingManager = import("DFHDKeySettingManager")
    local DFHDKeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
    if isvalid(DFHDKeySettingMgr) then
      DFHDKeySettingMgr:OnCurUsingHeroChanged(tonumber(curUsedHeroId))
    end
  else
    Module.SystemSetting.Field:SetCurrentHero(curUsedHeroId)
  end
end

-- Original source @HeroField.lua, lines 77-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:SetCurSelectHeroId]
HeroField.SetCurSelectHeroId = function(self, curSelectHeroId)
  if curSelectHeroId then
    self._curSelectHeroId = tostring(curSelectHeroId)
  else
    self._curSelectHeroId = Server.HeroServer:GetCurUsedHeroId()
  end
  self._curSelectHeroFashionSuitId = Server.HeroServer:GetFashionSuitIdByHeroId(self._curSelectHeroId)
  Module.Hero.Config.Events.evtSelectHeroIdForShowChanged:Invoke(self._curSelectHeroId, self._curSelectHeroFashionSuitId)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local modeConfig = Module.Hero.Config.HeroModeConfig[armedForceMode]
  if modeConfig and modeConfig.postSelectedAction ~= nil then
    modeConfig.postSelectedAction(self._curSelectHeroId)
  end
  Server.HeroServer.Events.evtOnCommerceReadStateChanged:Invoke()
end

-- Original source @HeroField.lua, lines 99-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetCurSelectHeroId]
HeroField.GetCurSelectHeroId = function(self, bIncludeAllSolMode)
  if bIncludeAllSolMode == false then
    if self._curSelectHeroId then
      local bossType, _ = Server.HeroServer:CheckBossTypeByHeroId(self._curSelectHeroId)
      if bossType == MatchRebornBossType.RebornBossTypeNone then
        return self._curSelectHeroId
      end
    end
    return Server.HeroServer:GetCurUsedHeroId(false)
  end
  return self._curSelectHeroId or Server.HeroServer:GetCurUsedHeroId(bIncludeAllSolMode)
end

-- Original source @HeroField.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:SetCurSelectHeroFashionSuitId]
HeroField.SetCurSelectHeroFashionSuitId = function(self, inFashionId)
  self._curSelectHeroFashionSuitId = inFashionId
end

-- Original source @HeroField.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetCurSelectHeroFashionSuitId]
HeroField.GetCurSelectHeroFashionSuitId = function(self)
  return self._curSelectHeroFashionSuitId or Server.HeroServer:GetCurUsedHeroFashionId()
end

-- Original source @HeroField.lua, lines 121-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetUnLockId]
HeroField.GetUnLockId = function(self, heroId)
  if heroId == nil then
    local id = self._heroId
    self._heroId = nil
    return id
  end
  self._heroId = heroId
end

-- Original source @HeroField.lua, lines 131-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetSelectId]
HeroField.GetSelectId = function(self, selectId)
  if selectId == nil then
    local id = self._selectId
    self._selectId = nil
    return id
  end
  self._selectId = selectId
end

-- Original source @HeroField.lua, lines 141-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetFashionId]
HeroField.GetFashionId = function(self, fashionId)
  if fashionId == nil then
    local id = self._fashionId
    self._fashionId = nil
    return id
  end
  self._fashionId = fashionId
end

-- Original source @HeroField.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:SetIsOpenCard]
HeroField.SetIsOpenCard = function(self, bIsOpenCard)
  self._bIsOpenCard = bIsOpenCard
end

-- Original source @HeroField.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetIsOpenCard]
HeroField.GetIsOpenCard = function(self)
  return self._bIsOpenCard
end

-- Original source @HeroField.lua, lines 160-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:HeroOrderView]
HeroField.HeroOrderView = function(self, id)
  if self._heroDataList == nil then
    self._heroDataList = {}
  end
  if id then
    table.insert(self._heroDataList, id)
  else
    return table.remove(self._heroDataList, 1)
  end
end

-- Original source @HeroField.lua, lines 171-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:IsItPossibleToObtain]
HeroField.IsItPossibleToObtain = function(self, isBool)
  if isBool ~= nil then
    self._isBool = isBool
  else
    return self._isBool
  end
end

-- Original source @HeroField.lua, lines 179-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetHeroCardId]
HeroField.GetHeroCardId = function(self, heroCardId)
  if self._heroCardId == nil then
    self._heroCardId = {}
  end
  if heroCardId then
    table.insert(self._heroCardId, heroCardId)
  else
    local cards = self._heroCardId
    self._heroCardId = {}
    return cards
  end
end

-- Original source @HeroField.lua, lines 192-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetHeroCommercialPanelHandle]
HeroField.GetHeroCommercialPanelHandle = function(self)
  return self._heroCommercialPanelHandle
end

-- Original source @HeroField.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:SetHeroCommercialPanelHandle]
HeroField.SetHeroCommercialPanelHandle = function(self, uiHandle)
  self._heroCommercialPanelHandle = uiHandle
end

-- Original source @HeroField.lua, lines 202-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetHeroDefaultExecutionData]
HeroField.GetHeroDefaultExecutionData = function(self, heroID)
  local heroID = tostring(heroID)
  if self._heroID2ExcutionDataMap[heroID] then
    return self._heroID2ExcutionDataMap[heroID]
  end
  local finisherDataTable = HeroHelperTool.GetAllFinisherData()
  for executionID, dataRow in pairs(finisherDataTable) do
    if dataRow.IsDefUnlock and dataRow.IsDefEquip then
      local len = #dataRow.BelongedHeroIDs
      if len == 0 then
        self._heroID2ExcutionDataMap[heroID] = dataRow
        break
      else
        for _, belongedHeroID in ipairs(dataRow.BelongedHeroIDs) do
          if belongedHeroID == "0" or belongedHeroID == heroID then
            self._heroID2ExcutionDataMap[heroID] = dataRow
            break
          end
        end
      end
    end
  end
  if not self._heroID2ExcutionDataMap[heroID] then
    logerror(string.format("[HeroField:GetHeroDefaultExecutionData] not found default execution of hero! heroID: %s", tostring(heroID)))
  end
  return self._heroID2ExcutionDataMap[heroID]
end

-- Original source @HeroField.lua, lines 235-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetWatchDatasByHeroId]
HeroField.GetWatchDatasByHeroId = function(self, inHeroID)
  if not inHeroID then
    return
  end
  inHeroID = tostring(inHeroID)
  if self._heroID2WatchDataMap[inHeroID] then
    return self._heroID2WatchDataMap[inHeroID]
  end
  self._heroID2WatchDataMap[inHeroID] = {}
  local watchDataTable = HeroHelperTool.GetAllWatchData()
  for k, watchDataRow in pairs(watchDataTable) do
    for _, heroID in ipairs(watchDataRow.BelongedHeroIDs) do
      if heroID == inHeroID then
        self._heroID2WatchDataMap[inHeroID][k] = watchDataRow
      end
    end
  end
  return self._heroID2WatchDataMap[inHeroID]
end

-- Original source @HeroField.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:SetFirstEnterUsedHeroId]
HeroField.SetFirstEnterUsedHeroId = function(self, firstHeroId)
  self._firstEnterUsedHeroId = firstHeroId
end

-- Original source @HeroField.lua, lines 261-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetFirstEnterUsedHeroId]
HeroField.GetFirstEnterUsedHeroId = function(self)
  return self._firstEnterUsedHeroId
end

-- Original source @HeroField.lua, lines 265-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetHeroLineRewardById]
HeroField.GetHeroLineRewardById = function(self, rewardId)
  if not self._heroLineRewardsId2ItemMap[rewardId] then
    self._heroLineRewardsId2ItemMap[rewardId] = ItemBase:New(rewardId)
  end
  return self._heroLineRewardsId2ItemMap[rewardId]
end

-- Original source @HeroField.lua, lines 273-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:SetCurShowRecruitmentHeroId]
HeroField.SetCurShowRecruitmentHeroId = function(self, inHeroId)
  inHeroId = tonumber(inHeroId)
  if not HeroHelperTool.IsRecruitableHero(inHeroId) then
    logerror("no recruitable hero. heroId:%s", tostring(inHeroId))
    return
  end
  self._curShowRecruitmentHeroId = inHeroId
  HeroConfig.Events.evtOnChangedShowRecruitmentHero:Invoke(self._curShowRecruitmentHeroId)
end

-- Original source @HeroField.lua, lines 283-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetCurShowRecruitmentHeroId]
HeroField.GetCurShowRecruitmentHeroId = function(self)
  return self._curShowRecruitmentHeroId
end

-- Original source @HeroField.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetFirstEmptyBadgeSlot]
HeroField.GetFirstEmptyBadgeSlot = function(self)
  return self._firstEmptyBadgeSlot
end

-- Original source @HeroField.lua, lines 292-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:SetFirstEmptyBadgeSlot]
HeroField.SetFirstEmptyBadgeSlot = function(self, emptyBadge)
  self._firstEmptyBadgeSlot = emptyBadge
end

-- Original source @HeroField.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:GetCurShowHeroPropsMysticalLotteryId]
HeroField.GetCurShowHeroPropsMysticalLotteryId = function(self)
  return self._curShowHeroPropsMysticalLotteryId
end

-- Original source @HeroField.lua, lines 303-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:SetCurShowHeroPropsMysticalLotteryId]
HeroField.SetCurShowHeroPropsMysticalLotteryId = function(self, inLotteryId)
  self._curShowHeroPropsMysticalLotteryId = tonumber(inLotteryId)
end

-- Original source @HeroField.lua, lines 307-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:LockGMCommand]
HeroField.LockGMCommand = function(self)
  self._gmCommandLockCount = self._gmCommandLockCount < 0 and 1 or self._gmCommandLockCount + 1
end

-- Original source @HeroField.lua, lines 311-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:UnlockGMCommand]
HeroField.UnlockGMCommand = function(self)
  self._gmCommandLockCount = self._gmCommandLockCount > 0 and self._gmCommandLockCount - 1 or 0
end

-- Original source @HeroField.lua, lines 315-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:ResetGMCommandLockCount]
HeroField.ResetGMCommandLockCount = function(self)
  self._gmCommandLockCount = 0
end

-- Original source @HeroField.lua, lines 319-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:IsGMCommandLocked]
HeroField.IsGMCommandLocked = function(self)
  return self._gmCommandLockCount > 0
end

-- Original source @HeroField.lua, lines 323-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:SetForceActionUseLobby]
HeroField.SetForceActionUseLobby = function(self, bEnable)
  loginfo("HeroField:SetForceActionUseLobby ", bEnable)
  self._bTestForceActionUseLobby = bEnable
end

-- Original source @HeroField.lua, lines 328-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroField][string:IsForceActionUseLobby]
HeroField.IsForceActionUseLobby = function(self)
  return self._bTestForceActionUseLobby
end

return HeroField
