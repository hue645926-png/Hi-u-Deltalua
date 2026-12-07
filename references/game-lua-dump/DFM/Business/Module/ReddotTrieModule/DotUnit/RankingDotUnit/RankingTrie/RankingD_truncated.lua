-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.RankingDotUnit.RankingTrie.RankingD<truncated>
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingD_truncated = {}

-- Original source =?, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingDotUnit.RankingTrie.RankingD<truncated>][string:InitTrie]
RankingD_truncated.InitTrie = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.GenerateSubTrie
  L3_1 = _ENV
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 17-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingDotUnit.RankingTrie.RankingD<truncated>][string:CheckRewardNo]
RankingD_truncated.CheckRewardNo = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = rawget
  L2_1 = Server
  L3_1 = "ModuleUnlockServer"
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.ModuleUnlockServer
    L2_1 = L1_1
    L1_1 = L1_1.IsModuleUnlock
    L3_1 = SwitchModuleID
    L3_1 = L3_1.ModuleRankSOL
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L1_1 = Server
      L1_1 = L1_1.RankingServer
      L2_1 = L1_1
      L1_1 = L1_1.GetNotReceivedLevels
      L1_1 = L1_1(L2_1)
      L2_1 = L1_1 or L2_1
      if L1_1 then
        L2_1 = #L1_1
        L2_1 = 0 < L2_1
      end
      return L2_1
    else
      L1_1 = false
      return L1_1
    end
  else
    L1_1 = _UPVALUE1_
    L2_1 = "RankingDataTrie.CheckRewardNo, ModuleUnlockServer not init!!!"
    L1_1(L2_1)
    L1_1 = false
    return L1_1
  end
end

-- Original source =?, lines 33-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingDotUnit.RankingTrie.RankingD<truncated>][string:CheckNewUnlockNo]
RankingD_truncated.CheckNewUnlockNo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = rawget
  L2_1 = Server
  L3_1 = "TipsRecordServer"
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = rawget
    L2_1 = Server
    L3_1 = "ModuleUnlockServer"
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L1_1 = Server
      L1_1 = L1_1.ModuleUnlockServer
      L2_1 = L1_1
      L1_1 = L1_1.IsModuleUnlock
      L3_1 = SwitchModuleID
      L3_1 = L3_1.ModuleRankSOL
      L1_1 = L1_1(L2_1, L3_1)
      L2_1 = Server
      L2_1 = L2_1.TipsRecordServer
      L3_1 = L2_1
      L2_1 = L2_1.GetBoolean
      L4_1 = Server
      L4_1 = L4_1.TipsRecordServer
      L4_1 = L4_1.keys
      L4_1 = L4_1.isRankingPanelOpenedOnce
      L2_1 = L2_1(L3_1, L4_1)
      L3_1 = L1_1 or L3_1
      if L1_1 then
        L3_1 = not L2_1
      end
      return L3_1
  end
  else
    L1_1 = _UPVALUE1_
    L2_1 = "RankingDataTrie.CheckNewUnlockNo, depend server not init!!!"
    L1_1(L2_1)
    L1_1 = false
    return L1_1
  end
end

-- Original source =?, lines 45-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingDotUnit.RankingTrie.RankingD<truncated>][string:CheckMallPropAvailableNo]
RankingD_truncated.CheckMallPropAvailableNo = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L0_1 = Server
  L0_1 = L0_1.RankingServer
  L1_1 = L0_1
  L0_1 = L0_1.GetMallPropList
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1 or L1_1
  if L0_1 then
    L1_1 = L0_1.SeasonList
  end
  L2_1 = L0_1 or L2_1
  if L0_1 then
    L2_1 = L0_1.WeekList
  end
  L3_1 = L0_1 or L3_1
  if L0_1 then
    L3_1 = L0_1.DayList
  end
  L4_1 = {}
  L5_1 = table
  L5_1 = L5_1.append
  L6_1 = L4_1
  L7_1 = L1_1 or L7_1
  if not L1_1 then
    L7_1 = {}
  end
  L5_1(L6_1, L7_1)
  L5_1 = table
  L5_1 = L5_1.append
  L6_1 = L4_1
  L7_1 = L2_1 or L7_1
  if not L2_1 then
    L7_1 = {}
  end
  L5_1(L6_1, L7_1)
  L5_1 = table
  L5_1 = L5_1.append
  L6_1 = L4_1
  L7_1 = L3_1 or L7_1
  if not L3_1 then
    L7_1 = {}
  end
  L5_1(L6_1, L7_1)
  L5_1 = pairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L9_1.need_reddot
    if L10_1 then
      L10_1 = Server
      L10_1 = L10_1.RankingServer
      L11_1 = L10_1
      L10_1 = L10_1.GetMinorLevel
      L10_1 = L10_1(L11_1)
      L11_1 = L9_1.sol_unlock_minorid
      if L10_1 >= L11_1 then
        L10_1 = L9_1.bought_num
        L11_1 = L9_1.limit
        if L10_1 ~= L11_1 then
          L10_1 = Server
          L10_1 = L10_1.RankingServer
          L11_1 = L10_1
          L10_1 = L10_1.GetMallPropCoins
          L10_1 = L10_1(L11_1)
          L11_1 = L9_1.price
          if L10_1 >= L11_1 then
          end
        end
      end
    end
  end
  L5_1 = false
  return L5_1
end

-- Original source =?, lines 64-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingDotUnit.RankingTrie.RankingD<truncated>][string:CheckNewRewardPeakNo]
RankingD_truncated.CheckNewRewardPeakNo = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = rawget
  L2_1 = Server
  L3_1 = "ModuleUnlockServer"
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.ModuleUnlockServer
    L2_1 = L1_1
    L1_1 = L1_1.IsModuleUnlock
    L3_1 = SwitchModuleID
    L3_1 = L3_1.ModuleRankSOL
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L1_1 = Server
      L1_1 = L1_1.RankingServer
      L2_1 = L1_1
      L1_1 = L1_1.GetPeakNotReceivedLevels
      L1_1 = L1_1(L2_1)
      L2_1 = L1_1 or L2_1
      if L1_1 then
        L2_1 = #L1_1
        L2_1 = 0 < L2_1
      end
      return L2_1
    else
      L1_1 = false
      return L1_1
    end
  else
    L1_1 = _UPVALUE1_
    L2_1 = "RankingDataTrie.CheckNewRewardPeakNo, ModuleUnlockServer not init!!!"
    L1_1(L2_1)
    L1_1 = false
    return L1_1
  end
end

-- Original source =?, lines 78-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingDotUnit.RankingTrie.RankingD<truncated>][string:CheckNewUnlockPeakNo]
RankingD_truncated.CheckNewUnlockPeakNo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = rawget
  L2_1 = Server
  L3_1 = "TipsRecordServer"
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = rawget
    L2_1 = Server
    L3_1 = "ModuleUnlockServer"
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L1_1 = Facade
      L1_1 = L1_1.ModuleManager
      L2_1 = L1_1
      L1_1 = L1_1.IsModuleValid
      L3_1 = "Ranking"
      L1_1 = L1_1(L2_1, L3_1)
      if L1_1 then
        L1_1 = Server
        L1_1 = L1_1.ModuleUnlockServer
        L2_1 = L1_1
        L1_1 = L1_1.IsModuleUnlock
        L3_1 = SwitchModuleID
        L3_1 = L3_1.ModuleRankSOL
        L1_1 = L1_1(L2_1, L3_1)
        if not L1_1 then
          L2_1 = false
          return L2_1
        end
        L2_1 = Module
        L2_1 = L2_1.Ranking
        L3_1 = L2_1
        L2_1 = L2_1.IsPeakUnlocked
        L2_1 = L2_1(L3_1)
        L3_1 = Server
        L3_1 = L3_1.TipsRecordServer
        L4_1 = L3_1
        L3_1 = L3_1.GetBoolean
        L5_1 = Server
        L5_1 = L5_1.TipsRecordServer
        L5_1 = L5_1.keys
        L5_1 = L5_1.isPeakPanelOpenedOnce
        L3_1 = L3_1(L4_1, L5_1)
        L4_1 = Server
        L4_1 = L4_1.RankingServer
        L5_1 = L4_1
        L4_1 = L4_1.IsPeakSwitcherUnlock
        L4_1 = L4_1(L5_1)
        L5_1 = _UPVALUE1_
        L6_1 = "RankingDataTrie.CheckNewUnlockPeakNo"
        L7_1 = L4_1
        L8_1 = L2_1
        L9_1 = L3_1
        L5_1(L6_1, L7_1, L8_1, L9_1)
        L5_1 = L4_1 or L5_1
        L5_1 = L2_1 or L5_1
        if L4_1 and L2_1 then
          L5_1 = not L3_1
        end
        return L5_1
    end
  end
  else
    L1_1 = _UPVALUE1_
    L2_1 = "RankingDataTrie.CheckNewUnlockPeakNo, depend server not init!!!"
    L1_1(L2_1)
    L1_1 = false
    return L1_1
  end
end

return RankingD_truncated
