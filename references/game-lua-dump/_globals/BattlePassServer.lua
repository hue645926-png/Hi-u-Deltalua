-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @BattlePassServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlePassServer = {}

-- Original source @BattlePassServer.lua, lines 1179-1185.
-- First live path: PRIMARY._G[string:min]
BattlePassServer.min = function(a, b)
  if a < b then
    return a
  else
    return b
  end
end

-- Original source @BattlePassServer.lua, lines 1190-1249.
-- First live path: PRIMARY._G[string:SummaryReward]
BattlePassServer.SummaryReward = function(tReward, iLevel)
  if tReward ~= nil then
    local bMeet = false
    if tPayType == nil then
      bMeet = true
    else
      for key, _ in pairs(tPayType) do
        if key == tReward.eType then
          bMeet = true
        end
      end
    end
    if bMeet then
      local tRewardSaved = tRewardSummary[tReward.iID]
      if tRewardSaved == nil then
        if bExtra then
          tRewardSummary[tReward.iID] = {
            iCount = tReward.iCount,
            iLevel = iLevel
          }
          if tReward.iCount > 1 then
            tRewardSummary[tReward.iID].iLevel = -1
          end
          if tReward.iIsExclusive == 1 then
            tRewardSummary[tReward.iID].bExclusive = true
          end
          if tReward.iReferenceValue and tReward.iReferenceValue > 0 and tRewardSummary[tReward.iID].iReferenceValue == nil then
            tRewardSummary[tReward.iID].iReferenceValue = tReward.iReferenceValue
          end
        else
          tRewardSummary[tReward.iID] = tReward.iCount
        end
      elseif bExtra then
        tRewardSummary[tReward.iID].iCount = tReward.iCount + tRewardSummary[tReward.iID].iCount
        tRewardSummary[tReward.iID].iLevel = -1
        if tReward.iIsExclusive == 1 then
          tRewardSummary[tReward.iID].bExclusive = true
        end
        if tReward.iReferenceValue and tReward.iReferenceValue > 0 and tRewardSummary[tReward.iID].iReferenceValue == nil then
          tRewardSummary[tReward.iID].iReferenceValue = tReward.iReferenceValue
        end
      else
        tRewardSummary[tReward.iID] = tReward.iCount + tRewardSummary[tReward.iID]
      end
    end
  end
end

return BattlePassServer
