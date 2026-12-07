-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapUtil
-- Debug sources: @SandBoxMapUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapUtil = {}

-- Original source @SandBoxMapUtil.lua, lines 9-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapUtil][string:IsTargetPointLocked]
SandBoxMapUtil.IsTargetPointLocked = function(worldEntCfg, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  if Module.SandBoxMap.Field.guideUnlockMapList ~= nil then
    for _, mapIdx in pairs(Module.SandBoxMap.Field.guideUnlockMapList) do
      if mapIdx == worldEntCfg.EntranceIdx then
        return false
      end
    end
    return true
  end
  if Server.GameModeServer:CheckWorldntranceValid(worldEntCfg.EntranceIdx, bIsNight, bIsFlood, bIsPoison, bIsBoss) and Server.GameModeServer:GetWorldntranceLockState(worldEntCfg.EntranceIdx, bIsNight, bIsFlood, bIsPoison, bIsBoss) == MapBoardLockReason.MapOpen or SandBoxMapUtil.IsTargetPointSafeHouse(worldEntCfg) then
    return false
  end
  return true
end

-- Original source @SandBoxMapUtil.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapUtil][string:IsTargetPointSafeHouse]
SandBoxMapUtil.IsTargetPointSafeHouse = function(worldEntCfg)
  return worldEntCfg.EntranceIdx == 0
end

-- Original source @SandBoxMapUtil.lua, lines 36-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapUtil][string:GetTargetPointUnlockLevel]
SandBoxMapUtil.GetTargetPointUnlockLevel = function(worldEntCfg, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if not subMode then
    local matchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
    if matchMode then
      subMode = matchMode.sub_mode
    end
  end
  return Server.GameModeServer:GetTargetPointUnlockLevel(worldEntCfg.EntranceIdx, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
end

-- Original source @SandBoxMapUtil.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapUtil][string:GetPointUnlockLevelWithoutSubmode]
SandBoxMapUtil.GetPointUnlockLevelWithoutSubmode = function(worldEntCfg, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  return Server.GameModeServer:GetTargetPointUnlockLevel(worldEntCfg.EntranceIdx, nil, nil, bIsNight, bIsFlood, bIsPoison, bIsBoss)
end

-- Original source @SandBoxMapUtil.lua, lines 51-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapUtil][string:CheckRaidModeIsLocked]
SandBoxMapUtil.CheckRaidModeIsLocked = function(worldEntCfg, subMode, multiType)
  if subMode == MatchSubMode.SOLPMC and Module.SandBoxMap.Field.guideUnlockMapList ~= nil then
    for _, mapIdx in pairs(Module.SandBoxMap.Field.guideUnlockMapList) do
      if mapIdx == worldEntCfg.EntranceIdx then
        return false
      end
    end
    return true
  end
  if not subMode then
    local matchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
    if matchMode then
      subMode = matchMode.sub_mode
    end
  end
  local lockReason = Server.GameModeServer:GetTargetPointLockReason(worldEntCfg.EntranceIdx, subMode, multiType)
  if lockReason == MapBoardLockReason.MapOpen then
    return false
  else
    return true
  end
end

-- Original source @SandBoxMapUtil.lua, lines 79-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapUtil][string:CheckTargetModeIsLocked]
SandBoxMapUtil.CheckTargetModeIsLocked = function(worldEntCfg, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if subMode == MatchSubMode.SOLPMC and Module.SandBoxMap.Field.guideUnlockMapList ~= nil then
    for _, mapIdx in pairs(Module.SandBoxMap.Field.guideUnlockMapList) do
      if mapIdx == worldEntCfg.EntranceIdx then
        return false
      end
    end
    return true
  end
  if not subMode then
    local matchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
    if matchMode then
      subMode = matchMode.sub_mode
    end
  end
  local lockReason = Server.GameModeServer:GetTargetPointLockReason(worldEntCfg.EntranceIdx, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if lockReason == MapBoardLockReason.MapOpen then
    return false
  else
    return true
  end
end

-- Original source @SandBoxMapUtil.lua, lines 104-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapUtil][string:GetTargetPointLockReason]
SandBoxMapUtil.GetTargetPointLockReason = function(worldEntCfg, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if not subMode then
    local matchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
    if matchMode then
      subMode = matchMode.sub_mode
    end
  end
  local lockReason = Server.GameModeServer:GetTargetPointLockReason(worldEntCfg.EntranceIdx, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  return lockReason
end

-- Original source @SandBoxMapUtil.lua, lines 115-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxMapUtil][string:GetTargetPointLockReasonWithoutSubmode]
SandBoxMapUtil.GetTargetPointLockReasonWithoutSubmode = function(worldEntCfg, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local lockReason = Server.GameModeServer:GetTargetPointLockReason(worldEntCfg.EntranceIdx, nil, nil, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  return lockReason
end

return SandBoxMapUtil
