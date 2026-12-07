-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlePassModule.BattlePassField
-- Debug sources: @BattlePassField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlePassField = {}

-- Original source @BattlePassField.lua, lines 12-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:Ctor]
BattlePassField.Ctor = function(self)
  self._StackPanel = nil
  self._iLevelRewardLastSelectPosition = 0
  self._iLevelRewardLastSelectIndex = 0
  self._tDisplayCtrl = nil
  self._tLastSelectRewardDisplayType = nil
  self._iCurrShowItem = nil
  self._iCurrShowWeaponSkinID = 0
  self._wtCurrShowUI = nil
  self._iCurrUINameID = nil
  self._iCurrStackUINameID = nil
  self._bCameraMoving = false
  self._bCameraLastMoveProcess = false
  self._tBranchLastClickArchiveTime = 0
  self._bStackFirstClickReward = false
  self._fSprayDissolve = 0
  self._TimeHandleTickSpray = nil
  self._eOriginType = nil
  self._iMainLastItemID = -1
  self._iRewardLastItemID = -1
  self._iMainPreCalcFirstInItemID = -1
  self._iRewardPreCalcFirstInItemID = -1
  self._bStackInBP = false
  self._bTriggerStackSameSubUIClickProcess = true
  self._iWillShowRewardID = nil
  self._iWillShowRewardUINameID = nil
  self._iWillShowRewardUI = nil
  self._tLastClickItemTime = 0
  self._bStackShowReward = false
  self._bEnableRewardShowOptmz = true
  self._tWillShowStruct = nil
  self._tCurrShowStruct = nil
  self._tLastShowStruct = nil
  self._bCameraMovingOptmz = false
  self.iSprayAnimDissolveGap = 0.02
  self.iSprayAnimDissolveSpeed = 0.02
  self.eBPType = {Base = 0, Advance = 1}
  self.eBPOriginType = {
    None = 0,
    SOL = 1,
    MP = 2
  }
end

-- Original source @BattlePassField.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetThemeLinkage]
BattlePassField.GetThemeLinkage = function(self)
  return EThemeIDType.NoTheme
end

-- Original source @BattlePassField.lua, lines 73-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetIsBattlePassVar]
BattlePassField.SetIsBattlePassVar = function(self, bBattlePassVar)
end

-- Original source @BattlePassField.lua, lines 98-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:OnDestroyField]
BattlePassField.OnDestroyField = function(self)
end

-- Original source @BattlePassField.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetStackPanel]
BattlePassField.SetStackPanel = function(self, mainPanel)
  self._StackPanel = mainPanel
end

-- Original source @BattlePassField.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetStackPanel]
BattlePassField.GetStackPanel = function(self)
  return self._StackPanel
end

-- Original source @BattlePassField.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetLevelRewardLastSelectPosition]
BattlePassField.SetLevelRewardLastSelectPosition = function(self, iLevel)
  self._iLevelRewardLastSelectPosition = iLevel
end

-- Original source @BattlePassField.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetLevelRewardLastSelectPosition]
BattlePassField.GetLevelRewardLastSelectPosition = function(self)
  return self._iLevelRewardLastSelectPosition
end

-- Original source @BattlePassField.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetLevelRewardLastSelectIndex]
BattlePassField.SetLevelRewardLastSelectIndex = function(self, iIndex)
  self._iLevelRewardLastSelectIndex = iIndex
end

-- Original source @BattlePassField.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetLevelRewardLastSelectIndex]
BattlePassField.GetLevelRewardLastSelectIndex = function(self)
  return self._iLevelRewardLastSelectIndex
end

-- Original source @BattlePassField.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetDisplayCtrl]
BattlePassField.SetDisplayCtrl = function(self, tCtrl)
  self._tDisplayCtrl = tCtrl
end

-- Original source @BattlePassField.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetDisplayCtrl]
BattlePassField.GetDisplayCtrl = function(self)
  return self._tDisplayCtrl
end

-- Original source @BattlePassField.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetLastSelectRewardDisplayType]
BattlePassField.SetLastSelectRewardDisplayType = function(self, sType)
  self._tLastSelectRewardDisplayType = sType
end

-- Original source @BattlePassField.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetLastSelectRewardDisplayType]
BattlePassField.GetLastSelectRewardDisplayType = function(self)
  return self._tLastSelectRewardDisplayType
end

-- Original source @BattlePassField.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetCurrShowItem]
BattlePassField.SetCurrShowItem = function(self, iItemID)
  self._iCurrShowItem = iItemID
end

-- Original source @BattlePassField.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetCurrShowItem]
BattlePassField.GetCurrShowItem = function(self)
  return self._iCurrShowItem
end

-- Original source @BattlePassField.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetCurrShowUI]
BattlePassField.SetCurrShowUI = function(self, wtUI)
  self._wtCurrShowUI = wtUI
end

-- Original source @BattlePassField.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetCurrShowUI]
BattlePassField.GetCurrShowUI = function(self)
  return self._wtCurrShowUI
end

-- Original source @BattlePassField.lua, lines 158-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetCurrUINameID]
BattlePassField.SetCurrUINameID = function(self, iUINameID)
  self._iCurrUINameID = iUINameID
end

-- Original source @BattlePassField.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetCurrUINameID]
BattlePassField.GetCurrUINameID = function(self)
  return self._iCurrUINameID
end

-- Original source @BattlePassField.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetCurrStackUINameID]
BattlePassField.SetCurrStackUINameID = function(self, iUINameID)
  self._iCurrStackUINameID = iUINameID
end

-- Original source @BattlePassField.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetCurrStackUINameID]
BattlePassField.GetCurrStackUINameID = function(self)
  return self._iCurrStackUINameID
end

-- Original source @BattlePassField.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetCameraMoving]
BattlePassField.SetCameraMoving = function(self, bArg)
  self._bCameraMoving = bArg
end

-- Original source @BattlePassField.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:IsCameraMoving]
BattlePassField.IsCameraMoving = function(self)
  return self._bCameraMoving
end

-- Original source @BattlePassField.lua, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetCameraLastMoveProcess]
BattlePassField.SetCameraLastMoveProcess = function(self, bArg)
  self._bCameraLastMoveProcess = bArg
end

-- Original source @BattlePassField.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:IsCameraLastMoveProcess]
BattlePassField.IsCameraLastMoveProcess = function(self)
  return self._bCameraLastMoveProcess
end

-- Original source @BattlePassField.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetBranchLastClickArchiveTime]
BattlePassField.SetBranchLastClickArchiveTime = function(self, tTime)
  self._tBranchLastClickArchiveTime = tTime
end

-- Original source @BattlePassField.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetBranchLastClickArchiveTime]
BattlePassField.GetBranchLastClickArchiveTime = function(self)
  return self._tBranchLastClickArchiveTime
end

-- Original source @BattlePassField.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetStackFirstClickReward]
BattlePassField.SetStackFirstClickReward = function(self, bArg)
  self._bStackFirstClickReward = bArg
end

-- Original source @BattlePassField.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:IsStackFirstClickReward]
BattlePassField.IsStackFirstClickReward = function(self)
  return self._bStackFirstClickReward
end

-- Original source @BattlePassField.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetCurrShowWeaponSkinID]
BattlePassField.SetCurrShowWeaponSkinID = function(self, iWeaponSkinID)
  self._iCurrShowWeaponSkinID = iWeaponSkinID
end

-- Original source @BattlePassField.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetCurrShowWeaponSkinID]
BattlePassField.GetCurrShowWeaponSkinID = function(self)
  return self._iCurrShowWeaponSkinID
end

-- Original source @BattlePassField.lua, lines 214-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetSprayDissolve]
BattlePassField.SetSprayDissolve = function(self, fSprayDissolve)
  self._fSprayDissolve = fSprayDissolve
  Facade.HallSceneManager:SetSceneBackgroudAssetBySwitchVectorParam(0, "BPSpray01", "Dissolve", FVector(fSprayDissolve, 0.14, 0.007))
end

-- Original source @BattlePassField.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetSprayDissolve]
BattlePassField.GetSprayDissolve = function(self)
  return self._fSprayDissolve
end

-- Original source @BattlePassField.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetOriginType]
BattlePassField.SetOriginType = function(self, eType)
  self._eOriginType = eType
end

-- Original source @BattlePassField.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetOriginType]
BattlePassField.GetOriginType = function(self)
  return self._eOriginType
end

-- Original source @BattlePassField.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetMainLastItemID]
BattlePassField.SetMainLastItemID = function(self, iItemID)
  self._iMainLastItemID = iItemID
end

-- Original source @BattlePassField.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetMainLastItemID]
BattlePassField.GetMainLastItemID = function(self)
  return self._iMainLastItemID
end

-- Original source @BattlePassField.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetRewardLastItemID]
BattlePassField.SetRewardLastItemID = function(self, iItemID)
  self._iRewardLastItemID = iItemID
end

-- Original source @BattlePassField.lua, lines 243-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetRewardLastItemID]
BattlePassField.GetRewardLastItemID = function(self)
  return self._iRewardLastItemID
end

-- Original source @BattlePassField.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetMainPreCalcFirstInItemID]
BattlePassField.SetMainPreCalcFirstInItemID = function(self, iItemID)
  self._iMainPreCalcFirstInItemID = iItemID
end

-- Original source @BattlePassField.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetMainPreCalcFirstInItemID]
BattlePassField.GetMainPreCalcFirstInItemID = function(self)
  return self._iMainPreCalcFirstInItemID
end

-- Original source @BattlePassField.lua, lines 255-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetRewardPreCalcFirstInItemID]
BattlePassField.SetRewardPreCalcFirstInItemID = function(self, iItemID)
  self._iRewardPreCalcFirstInItemID = iItemID
end

-- Original source @BattlePassField.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetRewardPreCalcFirstInItemID]
BattlePassField.GetRewardPreCalcFirstInItemID = function(self)
  return self._iRewardPreCalcFirstInItemID
end

-- Original source @BattlePassField.lua, lines 263-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetStackInBP]
BattlePassField.SetStackInBP = function(self, bCond)
  self._bStackInBP = bCond
end

-- Original source @BattlePassField.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetStackInBP]
BattlePassField.GetStackInBP = function(self)
  return self._bStackInBP
end

-- Original source @BattlePassField.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetStackShowReward]
BattlePassField.SetStackShowReward = function(self, bCond)
  self._bStackShowReward = bCond
end

-- Original source @BattlePassField.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetStackShowReward]
BattlePassField.GetStackShowReward = function(self)
  return self._bStackShowReward
end

-- Original source @BattlePassField.lua, lines 279-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetTriggerStackSameSubUIClickProcess]
BattlePassField.SetTriggerStackSameSubUIClickProcess = function(self, bCond)
  self._bTriggerStackSameSubUIClickProcess = bCond
end

-- Original source @BattlePassField.lua, lines 283-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetTriggerStackSameSubUIClickProcess]
BattlePassField.GetTriggerStackSameSubUIClickProcess = function(self)
  return self._bTriggerStackSameSubUIClickProcess
end

-- Original source @BattlePassField.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetWillShowRewardID]
BattlePassField.SetWillShowRewardID = function(self, arg)
  self._iWillShowRewardID = arg
end

-- Original source @BattlePassField.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetWillShowRewardID]
BattlePassField.GetWillShowRewardID = function(self)
  return self._iWillShowRewardID
end

-- Original source @BattlePassField.lua, lines 294-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetWillShowRewardUINameID]
BattlePassField.SetWillShowRewardUINameID = function(self, arg)
  self._iWillShowRewardUINameID = arg
end

-- Original source @BattlePassField.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetWillShowRewardUINameID]
BattlePassField.GetWillShowRewardUINameID = function(self)
  return self._iWillShowRewardUINameID
end

-- Original source @BattlePassField.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetWillShowRewardUI]
BattlePassField.SetWillShowRewardUI = function(self, arg)
  self._iWillShowRewardUI = arg
end

-- Original source @BattlePassField.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetWillShowRewardUI]
BattlePassField.GetWillShowRewardUI = function(self)
  return self._iWillShowRewardUI
end

-- Original source @BattlePassField.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetLastClickItemTime]
BattlePassField.SetLastClickItemTime = function(self, arg)
  self._tLastClickItemTime = arg
end

-- Original source @BattlePassField.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetLastClickItemTime]
BattlePassField.GetLastClickItemTime = function(self)
  return self._tLastClickItemTime
end

-- Original source @BattlePassField.lua, lines 319-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetCircularRewardPosition]
BattlePassField.GetCircularRewardPosition = function(self)
  local iMaxLevel = Server.BattlePassServer:GetCurrMaxRewardLevel()
  local iMaxPosition = Server.BattlePassServer:GetPositionByRewardLevel(iMaxLevel)
  return iMaxPosition + 1
end

-- Original source @BattlePassField.lua, lines 327-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:StartSprayTick]
BattlePassField.StartSprayTick = function(self)
  self:StopSprayTick()
  self:SetSprayDissolve(0)
  self._TimeHandleTickSpray = Timer:NewIns(self.iSprayAnimDissolveGap, 0)
  self._TimeHandleTickSpray:AddListener(self.PlaySprayAnm, self)
  self._TimeHandleTickSpray:Start()
end

-- Original source @BattlePassField.lua, lines 339-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:StopSprayTick]
BattlePassField.StopSprayTick = function(self)
  if self._TimeHandleTickSpray then
    self._TimeHandleTickSpray:Release()
    self._TimeHandleTickSpray = nil
  end
end

-- Original source @BattlePassField.lua, lines 347-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:PlaySprayAnm]
BattlePassField.PlaySprayAnm = function(self)
  self:SetSprayDissolve(self:GetSprayDissolve() + self.iSprayAnimDissolveSpeed)
  if self:GetSprayDissolve() >= 1 then
    self:StopSprayTick()
  end
end

-- Original source @BattlePassField.lua, lines 354-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetWillShowStruct]
BattlePassField.SetWillShowStruct = function(self, tStruct)
  self._tWillShowStruct = tStruct
end

-- Original source @BattlePassField.lua, lines 358-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetWillShowStruct]
BattlePassField.GetWillShowStruct = function(self)
  return self._tWillShowStruct
end

-- Original source @BattlePassField.lua, lines 362-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetCurrShowStruct]
BattlePassField.SetCurrShowStruct = function(self, tStruct)
  self._tCurrShowStruct = tStruct
end

-- Original source @BattlePassField.lua, lines 366-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetCurrShowStruct]
BattlePassField.GetCurrShowStruct = function(self)
  return self._tCurrShowStruct
end

-- Original source @BattlePassField.lua, lines 370-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetLastShowStruct]
BattlePassField.SetLastShowStruct = function(self, tStruct)
  self._tLastShowStruct = tStruct
end

-- Original source @BattlePassField.lua, lines 374-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetLastShowStruct]
BattlePassField.GetLastShowStruct = function(self)
  return self._tLastShowStruct
end

-- Original source @BattlePassField.lua, lines 378-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:GetIsEnableRewardShowOptmz]
BattlePassField.GetIsEnableRewardShowOptmz = function(self)
  return self._bEnableRewardShowOptmz
end

-- Original source @BattlePassField.lua, lines 382-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:SetCameraMovingOptmz]
BattlePassField.SetCameraMovingOptmz = function(self, bMoving)
  self._bCameraMovingOptmz = bMoving
end

-- Original source @BattlePassField.lua, lines 386-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.BattlePassField][string:IsCameraMovingOptmz]
BattlePassField.IsCameraMovingOptmz = function(self)
  return self._bCameraMovingOptmz
end

return BattlePassField
