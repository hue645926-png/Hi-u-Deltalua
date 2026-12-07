-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlefieldEntryLogic = {}

-- Original source =?, lines 13-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:OpenModeSelector]
BattlefieldEntryLogic.OpenModeSelector = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1
  L4_1 = _ENV
  L5_1 = "BattlefieldEntryLogic.OpenModeSelector"
  L6_1 = A1_1
  L7_1 = A2_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE1_.REGION_OVERSEAS
  if L4_1 then
    L4_1 = _UPVALUE1_.IsHD
    L4_1 = L4_1()
    if not L4_1 then
      L4_1 = _UPVALUE1_.pcall
      L5_1 = _UPVALUE1_.require
      L6_1 = "DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS"
      L4_1, L5_1 = L4_1(L5_1, L6_1)
      if L4_1 and L5_1 then
        L6_1 = L5_1.ApplyMatchCardOnly
        if L6_1 then
          L6_1 = L5_1.ApplyMatchCardOnly
          L6_1()
        end
      end
    end
  end

  function L4_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L0_2 = _UPVALUE0_.Facade
    L0_2 = L0_2.UIManager
    L1_2 = L0_2
    L0_2 = L0_2.AsyncShowUI
    L2_2 = _UPVALUE0_.UIName2ID
    L2_2 = L2_2.BattlefieldModeSelector
    L3_2 = A0_1
    L4_2 = nil
    L5_2 = _UPVALUE2_
    L6_2 = _UPVALUE3_
    L7_2 = _UPVALUE4_
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end

  L5_1 = _UPVALUE1_.Server
  L5_1 = L5_1.GameModeServer
  L6_1 = L5_1
  L5_1 = L5_1.RequestTDMMapBoard
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 29-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:OpenMapViewWindow]
BattlefieldEntryLogic.OpenMapViewWindow = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = _ENV
  L4_1 = "BattlefieldEntryLogic.OpenMapViewWindow"
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)

  function L3_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L0_2 = _UPVALUE0_.Facade
    L0_2 = L0_2.UIManager
    L1_2 = L0_2
    L0_2 = L0_2.AsyncShowUI
    L2_2 = _UPVALUE0_.UIName2ID
    L2_2 = L2_2.BattlefieldMapViewWindow
    L3_2 = nil
    L4_2 = nil
    L5_2 = A0_1
    L6_2 = _UPVALUE2_
    L7_2 = _UPVALUE3_
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end

  L4_1 = _UPVALUE2_.OpenModeSelector
  L5_1 = L3_1
  L4_1(L5_1)
end

-- Original source =?, lines 40-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:Modes2String]
BattlefieldEntryLogic.Modes2String = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.Modes2String"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.logtable
  L2_1 = A0_1
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = A0_1[1]
  if not L1_1 then
    L1_1 = {}
  end
  L2_1 = _UPVALUE2_.GetMapDataByMatchId
  L3_1 = L1_1.match_mode_id
  if not L3_1 then
    L3_1 = L1_1.match_id
  end
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = {}
  end
  L3_1 = _UPVALUE1_.setdefault
  L4_1 = _UPVALUE1_.tostring
  L5_1 = L2_1.ModeName
  L4_1 = L4_1(L5_1)
  L5_1 = ""
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = #A0_1
  if L4_1 == 0 then
    L4_1 = _UPVALUE3_
    L5_1 = "BattlefieldEntryLogic.Modes2String modes list should not be empty"
    L4_1(L5_1)
    L4_1 = _UPVALUE1_.tostring
    L5_1 = _UPVALUE4_.Loc
    L5_1 = L5_1.NoMap
    L4_1 = L4_1(L5_1)
    L3_1 = L4_1
  end
  return L3_1
end

-- Original source =?, lines 61-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:CheckIsMPMap]
BattlefieldEntryLogic.CheckIsMPMap = function(A0_1)
  local L1_1
  L1_1 = MatchGameRule
  L1_1 = L1_1.TDMClassGameRule
  if A0_1 ~= L1_1 then
    L1_1 = MatchGameRule
    L1_1 = L1_1.TDMODGameRule
    if A0_1 ~= L1_1 then
      L1_1 = MatchGameRule
      L1_1 = L1_1.TDMConquestGameRule
      if A0_1 ~= L1_1 then
        L1_1 = false
        return L1_1
      end
    end
  end
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 70-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:ParseLocTextsStr]
BattlefieldEntryLogic.ParseLocTextsStr = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L2_1 = string
  L2_1 = L2_1.gmatch
  L3_1 = A0_1
  L4_1 = "\"([^\"]+)\""
  L2_1, L3_1, L4_1 = L2_1(L3_1, L4_1)
  for L5_1 in L2_1, L3_1, L4_1 do
    L6_1 = _UPVALUE1_.GetTransStr
    L7_1 = L5_1
    L6_1 = L6_1(L7_1)
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L1_1
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
  end
  return L1_1
end

-- Original source =?, lines 79-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetMapDataByMatchId]
BattlefieldEntryLogic.GetMapDataByMatchId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
  L2_1 = Server
  L2_1 = L2_1.GameModeServer
  L3_1 = L2_1
  L2_1 = L2_1.GetTDMMapInfo
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  if L2_1 then
    L3_1 = nil
    L4_1 = nil
    L5_1 = nil
    L6_1 = nil
    L7_1 = nil
    L8_1 = nil
    L9_1 = nil
    L10_1 = false
    L11_1 = false
    L12_1 = nil
    L13_1 = nil
    L14_1 = nil
    L15_1 = nil
    L16_1 = {}
    L17_1 = {}
    L18_1 = false
    L19_1 = nil
    L20_1 = _UPVALUE1_.GetTransStr
    L21_1 = L2_1.map_name
    L20_1 = L20_1(L21_1)
    L3_1 = L20_1
    L20_1 = _UPVALUE1_.GetTransStr
    L21_1 = L2_1.map_desc
    L20_1 = L20_1(L21_1)
    L4_1 = L20_1
    L20_1 = _UPVALUE1_.GetTransStr
    L21_1 = L2_1.mode_name
    L20_1 = L20_1(L21_1)
    L5_1 = L20_1
    L20_1 = _UPVALUE1_.GetTransStr
    L21_1 = L2_1.mode_desc
    L20_1 = L20_1(L21_1)
    L6_1 = L20_1
    L20_1 = _UPVALUE1_.GetTransStr
    L21_1 = L2_1.mode_rule_desc
    L20_1 = L20_1(L21_1)
    L7_1 = L20_1
    L20_1 = _UPVALUE1_.GetTransStr
    L21_1 = L2_1.category_name
    L20_1 = L20_1(L21_1)
    L15_1 = L20_1
    L20_1 = _UPVALUE2_.ParseLocTextsStr
    L21_1 = L2_1.mode_name_label
    L20_1 = L20_1(L21_1)
    L16_1 = L20_1
    L20_1 = _UPVALUE2_.ParseLocTextsStr
    L21_1 = L2_1.commander_condition_des
    L20_1 = L20_1(L21_1)
    L17_1 = L20_1
    L20_1 = Module
    L20_1 = L20_1.BattlefieldEntry
    L20_1 = L20_1.Field
    L21_1 = L20_1
    L20_1 = L20_1.GetTDMMatchIDGroupId2ConfigRowMap
    L20_1 = L20_1(L21_1)
    if not L20_1 then
      L20_1 = {}
    end
    L21_1 = Module
    L21_1 = L21_1.BattlefieldEntry
    L21_1 = L21_1.Field
    L22_1 = L21_1
    L21_1 = L21_1.GetTDMGroupId2ConfigRowsMap
    L21_1 = L21_1(L22_1)
    if not L21_1 then
      L21_1 = {}
    end
    L22_1 = string
    L22_1 = L22_1.format
    L23_1 = "%s_%s"
    L24_1 = tostring
    L25_1 = A0_1
    L24_1 = L24_1(L25_1)
    L25_1 = tostring
    L26_1 = A1_1
    L25_1, L26_1, L27_1, L28_1, L29_1 = L25_1(L26_1)
    L22_1 = L22_1(L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1)
    L23_1 = L20_1[L22_1]
    L9_1 = L23_1 or L9_1
    if L23_1 then
      L23_1 = L20_1[L22_1]
      L9_1 = L23_1.MapLabel
    end
    L23_1 = L20_1[L22_1]
    L10_1 = L23_1 or L10_1
    if L23_1 then
      L23_1 = L20_1[L22_1]
      L10_1 = L23_1.IfRemind
    end
    L23_1 = tostring
    L24_1 = A1_1
    L23_1 = L23_1(L24_1)
    L24_1 = pairs
    if L21_1 then
      L25_1 = L21_1[L23_1]
      if L25_1 then
        goto lbl_95
      end
    end
    L25_1 = {}
    ::lbl_95::
    L24_1, L25_1, L26_1 = L24_1(L25_1)
    for L27_1, L28_1 in L24_1, L25_1, L26_1 do
      L29_1 = L28_1.ModeLabel
      if L29_1 ~= "" and not L8_1 then
        L8_1 = L28_1.ModeLabel
      end
      L29_1 = L28_1.IfRemind
      if L29_1 and not L11_1 then
        L11_1 = L28_1.IfRemind
      end
    end
    L24_1 = Module
    L24_1 = L24_1.BattlefieldEntry
    L24_1 = L24_1.Config
    L24_1 = L24_1.TDMMapIconConfig
    if not L24_1 then
      L24_1 = {}
    end
    L25_1 = L2_1.map_thumbnail
    L25_1 = L24_1[L25_1]
    if not L25_1 then
      L25_1 = {}
    end
    L26_1 = L2_1.mode_thumbnail
    L26_1 = L24_1[L26_1]
    if not L26_1 then
      L26_1 = {}
    end
    L27_1 = L25_1.Value2
    if L27_1 then
      L27_1 = L25_1.Value2
      L27_1 = L27_1.AssetPathName
      if L27_1 ~= "" then
        L27_1 = L25_1.Value2
        L27_1 = L27_1.AssetPathName
        if L27_1 ~= "None" then
          L12_1 = L25_1.Value2
      end
    end
    else
      L12_1 = L25_1.Value
    end
    if L26_1 then
      L13_1 = L26_1.Value2
      L14_1 = L26_1.Value
    end
    L18_1 = L25_1.UseCDN
    L19_1 = L25_1.CDNUrl
    L27_1 = {}
    L28_1 = L3_1 or L28_1
    if not L3_1 then
      L28_1 = "?"
    end
    L27_1.MapName = L28_1
    L28_1 = L4_1 or L28_1
    if not L4_1 then
      L28_1 = ""
    end
    L27_1.MapDesc = L28_1
    L28_1 = L5_1 or L28_1
    if not L5_1 then
      L28_1 = "?"
    end
    L27_1.ModeName = L28_1
    L28_1 = L6_1 or L28_1
    if not L6_1 then
      L28_1 = ""
    end
    L27_1.ModeDesc = L28_1
    L28_1 = L7_1 or L28_1
    if not L7_1 then
      L28_1 = ""
    end
    L27_1.ModeRuleDesc = L28_1
    L28_1 = L8_1 or L28_1
    if not L8_1 then
      L28_1 = ""
    end
    L27_1.ModeLabel = L28_1
    L28_1 = L9_1 or L28_1
    if not L9_1 then
      L28_1 = ""
    end
    L27_1.MapLabel = L28_1
    L28_1 = L11_1 or L28_1
    if not L11_1 then
      L28_1 = false
    end
    L27_1.ModeLabelNeedReddot = L28_1
    L28_1 = L10_1 or L28_1
    if not L10_1 then
      L28_1 = false
    end
    L27_1.MapLabelNeedReddot = L28_1
    L28_1 = L12_1 or L28_1
    if not L12_1 then
      L28_1 = ""
    end
    L27_1.MapThumbnail = L28_1
    L28_1 = L13_1 or L28_1
    if not L13_1 then
      L28_1 = ""
    end
    L27_1.ModeThumbnail = L28_1
    L28_1 = L14_1 or L28_1
    if not L14_1 then
      L28_1 = ""
    end
    L27_1.ModeBGThumbnail = L28_1
    L28_1 = L15_1 or L28_1
    if not L15_1 then
      L28_1 = "?"
    end
    L27_1.CategoryName = L28_1
    L28_1 = L16_1 or L28_1
    if not L16_1 then
      L28_1 = {}
    end
    L27_1.ModeNameLabel = L28_1
    L28_1 = L17_1 or L28_1
    if not L17_1 then
      L28_1 = {}
    end
    L27_1.CommanderConditionDesc = L28_1
    L27_1.UseCDN = L18_1
    L27_1.CDNUrl = L19_1
    return L27_1
  end
end

-- Original source =?, lines 88-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:ChangeTDMMapGroup]
BattlefieldEntryLogic.ChangeTDMMapGroup = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  if A0_1 then
    L2_1 = Module
    L2_1 = L2_1.BattlefieldEntry
    if L2_1 then
      L2_1 = Module
      L2_1 = L2_1.BattlefieldEntry
      L2_1 = L2_1.GetValidMapsByGroupId
      if L2_1 then
        L2_1 = Module
        L2_1 = L2_1.BattlefieldEntry
        L3_1 = L2_1
        L2_1 = L2_1.GetValidMapsByGroupId
        L4_1 = A0_1
        L2_1 = L2_1(L3_1, L4_1)
        if L2_1 then
          L3_1 = #L2_1
          if L3_1 ~= 0 then
            goto lbl_47
          end
        end
        L3_1 = _UPVALUE1_.ResolveMpHotBoardGroup
        L4_1 = nil
        L5_1 = A0_1
        L3_1 = L3_1(L4_1, L5_1)
        if L3_1 and L3_1 ~= A0_1 then
          L4_1 = Module
          L4_1 = L4_1.BattlefieldEntry
          L5_1 = L4_1
          L4_1 = L4_1.GetValidMapsByGroupId
          L6_1 = L3_1
          L4_1 = L4_1(L5_1, L6_1)
          if L4_1 then
            L5_1 = #L4_1
            if 0 < L5_1 then
              L5_1 = _UPVALUE2_
              L6_1 = "[IrisSafeHouseModule_OS] ChangeTDMMapGroup resolve aggregate"
              L7_1 = A0_1
              L8_1 = "->"
              L9_1 = L3_1
              L5_1(L6_1, L7_1, L8_1, L9_1)
              A0_1 = L3_1
            end
          end
        end
      end
    end
  end
  ::lbl_47::
  L2_1 = _UPVALUE3_
  L3_1 = A0_1
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 162-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetModeDataByGroupId]
BattlefieldEntryLogic.GetModeDataByGroupId = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
  L1_1 = Server
  L1_1 = L1_1.GameModeServer
  L2_1 = L1_1
  L1_1 = L1_1.GetTDMMapInGroup
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L2_1 = L1_1[1]
    if L2_1 then
      L2_1 = L1_1[1]
      L3_1 = nil
      L4_1 = nil
      L5_1 = nil
      L6_1 = nil
      L7_1 = false
      L8_1 = nil
      L9_1 = nil
      L10_1 = nil
      L11_1 = false
      L12_1 = nil
      L13_1 = {}
      L14_1 = {}
      L15_1 = _UPVALUE1_.GetTransStr
      L16_1 = L2_1.mode_name
      L15_1 = L15_1(L16_1)
      L3_1 = L15_1
      L15_1 = _UPVALUE1_.GetTransStr
      L16_1 = L2_1.mode_desc
      L15_1 = L15_1(L16_1)
      L4_1 = L15_1
      L15_1 = _UPVALUE1_.GetTransStr
      L16_1 = L2_1.mode_rule_desc
      L15_1 = L15_1(L16_1)
      L5_1 = L15_1
      L15_1 = _UPVALUE1_.GetTransStr
      L16_1 = L2_1.category_name
      L15_1 = L15_1(L16_1)
      L10_1 = L15_1
      L15_1 = _UPVALUE2_.ParseLocTextsStr
      L16_1 = L2_1.mode_name_label
      L15_1 = L15_1(L16_1)
      L13_1 = L15_1
      L15_1 = _UPVALUE2_.GenCommanderConditions
      L15_1 = L15_1()
      L14_1 = L15_1
      L15_1 = Module
      L15_1 = L15_1.BattlefieldEntry
      L15_1 = L15_1.Field
      L16_1 = L15_1
      L15_1 = L15_1.GetTDMGroupId2ConfigRowsMap
      L15_1 = L15_1(L16_1)
      if not L15_1 then
        L15_1 = {}
      end
      L16_1 = tostring
      L17_1 = A0_1
      L16_1 = L16_1(L17_1)
      L17_1 = pairs
      if L15_1 then
        L18_1 = L15_1[L16_1]
        if L18_1 then
          goto lbl_60
        end
      end
      L18_1 = {}
      ::lbl_60::
      L17_1, L18_1, L19_1 = L17_1(L18_1)
      for L20_1, L21_1 in L17_1, L18_1, L19_1 do
        L22_1 = L21_1.ModeLabel
        if L22_1 ~= "" and not L6_1 then
          L6_1 = L21_1.ModeLabel
        end
        L22_1 = L21_1.IfRemind
        if L22_1 and not L7_1 then
          L7_1 = L21_1.IfRemind
        end
      end
      L17_1 = Module
      L17_1 = L17_1.BattlefieldEntry
      L17_1 = L17_1.Config
      L17_1 = L17_1.TDMMapIconConfig
      if not L17_1 then
        L17_1 = {}
      end
      L18_1 = L2_1.mode_thumbnail
      L18_1 = L17_1[L18_1]
      if L18_1 then
        L18_1 = L2_1.mode_thumbnail
        L18_1 = L17_1[L18_1]
        L9_1 = L18_1.Value
        L18_1 = L2_1.mode_thumbnail
        L18_1 = L17_1[L18_1]
        L8_1 = L18_1.Value2
        L18_1 = L2_1.mode_thumbnail
        L18_1 = L17_1[L18_1]
        L11_1 = L18_1.UseCDN
        L18_1 = L2_1.mode_thumbnail
        L18_1 = L17_1[L18_1]
        L12_1 = L18_1.CDNUrl
      end
      L18_1 = {}
      L19_1 = L3_1 or L19_1
      if not L3_1 then
        L19_1 = "?"
      end
      L18_1.ModeName = L19_1
      L19_1 = L4_1 or L19_1
      if not L4_1 then
        L19_1 = ""
      end
      L18_1.ModeDesc = L19_1
      L19_1 = L5_1 or L19_1
      if not L5_1 then
        L19_1 = ""
      end
      L18_1.ModeRuleDesc = L19_1
      L19_1 = L6_1 or L19_1
      if not L6_1 then
        L19_1 = ""
      end
      L18_1.ModeLabel = L19_1
      L19_1 = L7_1 or L19_1
      if not L7_1 then
        L19_1 = false
      end
      L18_1.ModeLabelNeedReddot = L19_1
      L19_1 = L8_1 or L19_1
      if not L8_1 then
        L19_1 = ""
      end
      L18_1.ModeThumbnail = L19_1
      L19_1 = L9_1 or L19_1
      if not L9_1 then
        L19_1 = ""
      end
      L18_1.ModeBGThumbnail = L19_1
      L19_1 = L10_1 or L19_1
      if not L10_1 then
        L19_1 = "?"
      end
      L18_1.CategoryName = L19_1
      L19_1 = L13_1 or L19_1
      if not L13_1 then
        L19_1 = {}
      end
      L18_1.ModeNameLabel = L19_1
      L19_1 = L14_1 or L19_1
      if not L14_1 then
        L19_1 = {}
      end
      L18_1.CommanderConditionDesc = L19_1
      L18_1.UseCDN = L11_1
      L18_1.CDNUrl = L12_1
      return L18_1
    end
  end
end

-- Original source =?, lines 225-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GenCommanderConditions]
BattlefieldEntryLogic.GenCommanderConditions = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = Module
  L0_1 = L0_1.Tournament
  L1_1 = L0_1
  L0_1 = L0_1.GetCommanderWordParamByKey
  L2_1 = "CurrentSeasonUnlockConditions"
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = Module
  L1_1 = L1_1.Tournament
  L2_1 = L1_1
  L1_1 = L1_1.GetCommanderWordParamByKey
  L3_1 = "PreviousSeasonUnlockConditions"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = Module
  L2_1 = L2_1.Tournament
  L3_1 = L2_1
  L2_1 = L2_1.GetCommanderWordParamByKey
  L4_1 = "HistoricalSeasonUnlockConditions"
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = {}
  if L0_1 then
    L4_1 = table
    L4_1 = L4_1.insert
    L5_1 = L3_1
    L6_1 = L0_1
    L4_1(L5_1, L6_1)
  end
  if L1_1 then
    L4_1 = table
    L4_1 = L4_1.insert
    L5_1 = L3_1
    L6_1 = L1_1
    L4_1(L5_1, L6_1)
  end
  if L2_1 then
    L4_1 = table
    L4_1 = L4_1.insert
    L5_1 = L3_1
    L6_1 = L2_1
    L4_1(L5_1, L6_1)
  end
  return L3_1
end

-- Original source =?, lines 242-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetMapResourceDataByMatchIdList]
BattlefieldEntryLogic.GetMapResourceDataByMatchIdList = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.GetMapResourceDataByMatchIdList"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.GameMode
  L2_1 = L1_1
  L1_1 = L1_1.GetMatchModeByMatchModeId
  L3_1 = A0_1 or L3_1
  if A0_1 then
    L3_1 = A0_1[1]
  end
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE2_.GetMapResourceDataByGameRuleAndMatchSubMode
  L3_1 = L1_1 or L3_1
  if L1_1 then
    L3_1 = L1_1.GameRule
  end
  L4_1 = L1_1 or L4_1
  if L1_1 then
    L4_1 = L1_1.MatchSubMode
  end
  L5_1 = A0_1
  return L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 248-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetMapResourceDataByGameRuleAndMatchSubMode]
BattlefieldEntryLogic.GetMapResourceDataByGameRuleAndMatchSubMode = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L3_1 = _ENV
  L4_1 = "BattlefieldEntryLogic.GetMapResourceDataByGameRuleAndMatchSubMode"
  L5_1 = A0_1
  L6_1 = A1_1
  L3_1(L4_1, L5_1, L6_1)
  if A2_1 then
    L3_1 = _UPVALUE1_.logtable
    L4_1 = A2_1
    L5_1 = true
    L3_1(L4_1, L5_1)
  end
  L3_1 = nil
  L4_1 = _UPVALUE1_.pairs
  L5_1 = _UPVALUE1_.Module
  L5_1 = L5_1.BattlefieldEntry
  L5_1 = L5_1.Config
  L5_1 = L5_1.TDMMapResourceConfig
  if not L5_1 then
    L5_1 = {}
  end
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.GameRule
    if L9_1 ~= A0_1 then
      L9_1 = L8_1.GameRule
      if L9_1 ~= 0 then
        goto lbl_70
      end
    end
    L9_1 = L8_1.MatchSubMode
    if L9_1 ~= A1_1 then
      L9_1 = L8_1.MatchSubMode
      if L9_1 ~= 0 then
        goto lbl_70
      end
    end
    L9_1 = L8_1.MatchModeID
    L9_1 = #L9_1
    if L9_1 == 0 then
      L3_1 = L8_1
    elseif not L3_1 then
      L3_1 = L8_1
    end
    if A2_1 then
      L9_1 = L8_1.MatchModeID
      L9_1 = #L9_1
      L10_1 = #A2_1
      if L9_1 == L10_1 then
        L9_1 = true
        L10_1 = _UPVALUE1_.pairs
        L11_1 = L8_1.MatchModeID
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L15_1 = _UPVALUE1_.table
          L15_1 = L15_1.contains
          L16_1 = A2_1
          L17_1 = L14_1
          L15_1 = L15_1(L16_1, L17_1)
          if not L15_1 then
            L9_1 = false
            break
          end
        end
        if L9_1 then
          return L8_1
        end
      end
    end
    ::lbl_70::
  end
  return L3_1
end

-- Original source =?, lines 278-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetMandelBrickPoolDataBySeasonId]
BattlefieldEntryLogic.GetMandelBrickPoolDataBySeasonId = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.GetMandelBrickPoolDataBySeasonId"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if not A0_1 then
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.BattlePassServer
    L2_1 = L1_1
    L1_1 = L1_1.GetSeasonID
    L1_1 = L1_1(L2_1)
    A0_1 = L1_1
  end
  L1_1 = _UPVALUE1_.pairs
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.MPMandelBrickPool
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = L5_1.SeasonId
    if L6_1 == A0_1 then
      L6_1 = L5_1.NewMandelBrick
      if L6_1 == true then
        L6_1 = L5_1.RuleId
        if L6_1 == 1 then
          return L5_1
        end
      end
    end
  end
end

-- Original source =?, lines 288-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetTDMMapConstantValueByKey]
BattlefieldEntryLogic.GetTDMMapConstantValueByKey = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.GetTDMMapConstantValueByKey"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.pairs
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.TDMMapConstant
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_.tostring
    L7_1 = L5_1.Wariable
    L6_1 = L6_1(L7_1)
    L7_1 = _UPVALUE1_.tostring
    L8_1 = A0_1
    L7_1 = L7_1(L8_1)
    if L6_1 == L7_1 then
      L6_1 = L5_1.Value
      return L6_1
    end
  end
end

-- Original source =?, lines 297-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetTDMMapConstantStrValueByKey]
BattlefieldEntryLogic.GetTDMMapConstantStrValueByKey = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.GetTDMMapConstantStrValueByKey"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.pairs
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.TDMMapConstantStr
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_.tostring
    L7_1 = L5_1.Key
    L6_1 = L6_1(L7_1)
    L7_1 = _UPVALUE1_.tostring
    L8_1 = A0_1
    L7_1 = L7_1(L8_1)
    if L6_1 == L7_1 then
      L6_1 = L5_1.Value
      return L6_1
    end
  end
end

-- Original source =?, lines 306-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:ChangeTDMMapGroup].<upvalue:(*no name)>
BattlefieldEntryLogic.ChangeTDMMapGroup__L306_314 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "BattlefieldEntryLogic.ChangeTDMMapGroup"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.evtBattlefieldEntryMapChanged
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.BattlefieldEntry
  L5_1 = L4_1
  L4_1 = L4_1.GetValidMapsByGroupId
  L6_1 = A0_1
  L4_1, L5_1, L6_1, L7_1, L8_1 = L4_1(L5_1, L6_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  if A1_1 then
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.GameModeServer
    L3_1 = L2_1
    L2_1 = L2_1.GetOpenedMapInGroup
    L4_1 = A0_1
    L2_1 = L2_1(L3_1, L4_1)
    if not L2_1 then
      L2_1 = {}
    end
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.BattlefieldEntry
    L4_1 = L3_1
    L3_1 = L3_1.GetMapDataByMatchId
    L5_1 = L2_1[1]
    if L5_1 then
      L5_1 = L2_1[1]
      L5_1 = L5_1.match_id
    end
    L6_1 = A0_1
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.CommonTips
    L5_1 = L4_1
    L4_1 = L4_1.ShowSimpleTip
    L6_1 = _UPVALUE1_.string
    L6_1 = L6_1.format
    L7_1 = _UPVALUE1_.Module
    L7_1 = L7_1.BattlefieldEntry
    L7_1 = L7_1.Config
    L7_1 = L7_1.Loc
    L7_1 = L7_1.ModeSelected
    if L3_1 then
      L8_1 = L3_1.ModeName
      if L8_1 then
        goto lbl_53
      end
    end
    L8_1 = "?"
    ::lbl_53::
    L6_1, L7_1, L8_1 = L6_1(L7_1, L8_1)
    L4_1(L5_1, L6_1, L7_1, L8_1)
  end
end

-- Original source =?, lines 317-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GenType4BannedMatchIdListByGivenList]
BattlefieldEntryLogic.GenType4BannedMatchIdListByGivenList = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = {}
  if A0_1 then
    L3_1 = #A0_1
    if L3_1 ~= 0 then
      L3_1 = Server
      L3_1 = L3_1.TeamServer
      L4_1 = L3_1
      L3_1 = L3_1.IsMember
      L3_1 = L3_1(L4_1)
      L4_1 = pairs
      L5_1 = Server
      L5_1 = L5_1.GameModeServer
      L6_1 = L5_1
      L5_1 = L5_1.GetOpenedMapInGroup
      L7_1 = A1_1
      L5_1 = L5_1(L6_1, L7_1)
      if not L5_1 then
        L5_1 = {}
      end
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        L9_1 = Module
        L9_1 = L9_1.ExpansionPackCoordinator
        L10_1 = L9_1
        L9_1 = L9_1.GetModuleNameByMapId
        L11_1 = mapInfo
        if L11_1 then
          L11_1 = mapInfo
          L11_1 = L11_1.mode
          if L11_1 then
            L11_1 = mapInfo
            L11_1 = L11_1.mode
            L11_1 = L11_1.map_id
          end
        end
        L9_1 = L9_1(L10_1, L11_1)
        L10_1 = Module
        L10_1 = L10_1.ExpansionPackCoordinator
        L11_1 = L10_1
        L10_1 = L10_1.IsDownloadedByModuleName
        L12_1 = L9_1
        L10_1 = L10_1(L11_1, L12_1)
        L11_1 = table
        L11_1 = L11_1.contains
        L12_1 = A0_1
        L13_1 = L8_1.match_id
        L11_1 = L11_1(L12_1, L13_1)
        if not L11_1 and (L10_1 or L3_1) then
          L11_1 = table
          L11_1 = L11_1.insert
          L12_1 = L2_1
          L13_1 = L8_1.match_id
          L11_1(L12_1, L13_1)
        end
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 334-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetValidMapsByGroupId]
BattlefieldEntryLogic.GetValidMapsByGroupId = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = Server
  L1_1 = L1_1.GameModeServer
  L2_1 = L1_1
  L1_1 = L1_1.GetTDMGroupMapSelectType
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = Server
  L2_1 = L2_1.GameModeServer
  L3_1 = L2_1
  L2_1 = L2_1.GetOpenedMapInGroup
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = {}
  L4_1 = Server
  L4_1 = L4_1.GameModeServer
  L5_1 = L4_1
  L4_1 = L4_1.IsGroupEnableHalfJoin
  L6_1 = A0_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L4_1 = Server
    L4_1 = L4_1.GameModeServer
    L5_1 = L4_1
    L4_1 = L4_1.GetTDMMapInGroup
    L6_1 = A0_1
    L4_1 = L4_1(L5_1, L6_1)
    L3_1 = L4_1
  elseif L1_1 == 1 then
    L3_1 = L2_1
  else
    if L1_1 == 4 then
      L4_1 = Module
      L4_1 = L4_1.BattlefieldEntry
      L4_1 = L4_1.Field
      L5_1 = L4_1
      L4_1 = L4_1.GetCatchedMatchIdListByGroupId
      L6_1 = A0_1
      L4_1 = L4_1(L5_1, L6_1)
      L5_1 = Server
      L5_1 = L5_1.TeamServer
      L6_1 = L5_1
      L5_1 = L5_1.IsMember
      L5_1 = L5_1(L6_1)
      L6_1 = pairs
      L7_1 = L2_1 or L7_1
      if not L2_1 then
        L7_1 = {}
      end
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      for L9_1, L10_1 in L6_1, L7_1, L8_1 do
        L11_1 = Module
        L11_1 = L11_1.ExpansionPackCoordinator
        L12_1 = L11_1
        L11_1 = L11_1.GetModuleNameByMapId
        L13_1 = L10_1.mode
        if L13_1 then
          L13_1 = L10_1.mode
          L13_1 = L13_1.map_id
        end
        L11_1 = L11_1(L12_1, L13_1)
        L12_1 = Module
        L12_1 = L12_1.ExpansionPackCoordinator
        L13_1 = L12_1
        L12_1 = L12_1.IsDownloadedByModuleName
        L14_1 = L11_1
        L12_1 = L12_1(L13_1, L14_1)
        if L12_1 or L5_1 then
          L13_1 = table
          L13_1 = L13_1.contains
          L14_1 = L4_1 or L14_1
          if not L4_1 then
            L14_1 = {}
          end
          L15_1 = L10_1.match_id
          L13_1 = L13_1(L14_1, L15_1)
          if L13_1 then
            goto lbl_80
          end
        end
        L13_1 = table
        L13_1 = L13_1.insert
        L14_1 = L3_1
        L15_1 = L10_1
        L13_1(L14_1, L15_1)
        ::lbl_80::
      end
    else
      L4_1 = pairs
      L5_1 = Module
      L5_1 = L5_1.BattlefieldEntry
      L5_1 = L5_1.Field
      L6_1 = L5_1
      L5_1 = L5_1.GetCatchedMatchIdListByGroupId
      L7_1 = A0_1
      L5_1 = L5_1(L6_1, L7_1)
      if not L5_1 then
        L5_1 = {}
      end
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        L9_1 = Server
        L9_1 = L9_1.GameModeServer
        L10_1 = L9_1
        L9_1 = L9_1.GetTDMMapInfo
        L11_1 = L8_1
        L12_1 = A0_1
        L9_1 = L9_1(L10_1, L11_1, L12_1)
        if L9_1 then
          L10_1 = Server
          L10_1 = L10_1.GameModeServer
          L11_1 = L10_1
          L10_1 = L10_1.GetIsMapOpenByMapInfo
          L12_1 = L9_1
          L10_1 = L10_1(L11_1, L12_1)
          if L10_1 then
            L10_1 = table
            L10_1 = L10_1.insert
            L11_1 = L3_1
            L12_1 = L9_1
            L10_1(L11_1, L12_1)
          end
        end
      end
    end
    L4_1 = #L3_1
    if L4_1 == 0 then
      if L1_1 == 2 or L1_1 == 4 then
        L3_1 = L2_1
      else
        L4_1 = L2_1 or L4_1
        if L2_1 then
          L4_1 = L2_1[1]
        end
        L5_1 = {}
        L6_1 = L4_1
        L5_1[1] = L6_1
        L3_1 = L5_1
      end
    elseif L1_1 == 3 then
      L4_1 = #L3_1
      if 1 < L4_1 then
        L4_1 = {}
        L5_1 = L3_1[1]
        L4_1[1] = L5_1
        L3_1 = L4_1
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 381-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:PrintTables]
BattlefieldEntryLogic.PrintTables = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1

  function L0_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
    L1_2 = ""
    L2_2 = 1
    L3_2 = pairs
    L4_2 = A0_2 or L4_2
    if not A0_2 then
      L4_2 = {}
    end
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      if L2_2 ~= 1 then
        L8_2 = ","
        if L8_2 then
          goto lbl_15
        end
      end
      L8_2 = ""
      ::lbl_15::
      L9_2 = string
      L9_2 = L9_2.format
      L10_2 = "%s%s%s"
      L11_2 = L1_2
      L12_2 = L8_2
      L13_2 = L7_2
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L1_2 = L9_2
      L2_2 = L2_2 + 1
    end
    return L1_2
  end

  L1_1 = _UPVALUE1_
  L2_1 = "BattlefieldEntryLogic.PrintTables, TDMMapBoardConfig"
  L1_1(L2_1)
  L1_1 = pairs
  L2_1 = Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.TDMMapBoardConfig
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = L0_1
    L7_1 = L5_1.ModeNameLabel
    L6_1 = L6_1(L7_1)
    L7_1 = _UPVALUE1_
    L8_1 = L5_1.GroupID
    L9_1 = L5_1.MatchModeID
    L10_1 = L5_1.ID
    L11_1 = L5_1.CategoryName
    L12_1 = L5_1.ModeName
    L13_1 = L5_1.MapName
    L14_1 = L5_1.ModeLabel
    L15_1 = L5_1.MapLabel
    L16_1 = L5_1.IfRemind
    L17_1 = L6_1
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  end
  L1_1 = _UPVALUE1_
  L2_1 = "BattlefieldEntryLogic.PrintTables, LitePackageDownloadTable"
  L1_1(L2_1)
  L1_1 = pairs
  L2_1 = Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.LitePackageDownloadTable
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_
    L7_1 = L5_1.QuestID
    L8_1 = L5_1.ModuleKey
    L9_1 = L5_1.QuestName
    L10_1 = L5_1.TriggerStyle
    L11_1 = L5_1.MapOrModeDownload
    L12_1 = L5_1.MapOrModeParams
    L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  end
  L1_1 = _UPVALUE1_
  L2_1 = "BattlefieldEntryLogic.PrintTables, TDMMapResourceConfig"
  L1_1(L2_1)
  L1_1 = pairs
  L2_1 = Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.TDMMapResourceConfig
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = L0_1
    L7_1 = L5_1.HeroBan
    L6_1 = L6_1(L7_1)
    L7_1 = L0_1
    L8_1 = L5_1.HeroOnly
    L7_1 = L7_1(L8_1)
    L8_1 = L0_1
    L9_1 = L5_1.MatchModeID
    L8_1 = L8_1(L9_1)
    L9_1 = _UPVALUE1_
    L10_1 = L5_1.GameRule
    L11_1 = L5_1.MatchSubMode
    L12_1 = L8_1
    L13_1 = L5_1.Desc
    L14_1 = L5_1.ButtonThumbnailHD
    L14_1 = L14_1.AssetPathName
    L15_1 = L5_1.ButtonThumbnail
    L15_1 = L15_1.AssetPathName
    L16_1 = L6_1
    L17_1 = L7_1
    L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  end
  L1_1 = _UPVALUE1_
  L2_1 = "BattlefieldEntryLogic.PrintTables, TDMMapTextConfig"
  L1_1(L2_1)
  L1_1 = pairs
  L2_1 = Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.TDMMapTextConfig
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_
    L7_1 = L5_1.ID
    L8_1 = L5_1.Value
    L9_1 = L5_1.IfRemind
    L6_1(L7_1, L8_1, L9_1)
  end
  L1_1 = _UPVALUE1_
  L2_1 = "BattlefieldEntryLogic.PrintTables, TDMMapIconConfig"
  L1_1(L2_1)
  L1_1 = pairs
  L2_1 = Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.TDMMapIconConfig
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_
    L7_1 = L5_1.ID
    L8_1 = L5_1.Value
    L8_1 = L8_1.AssetPathName
    L9_1 = L5_1.Value2
    L9_1 = L9_1.AssetPathName
    L6_1(L7_1, L8_1, L9_1)
  end
  L1_1 = _UPVALUE1_
  L2_1 = "BattlefieldEntryLogic.PrintTables, MPMandelBrickPool"
  L1_1(L2_1)
  L1_1 = pairs
  L2_1 = Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.MPMandelBrickPool
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_
    L7_1 = L5_1.Index
    L8_1 = L5_1.SeasonId
    L9_1 = L5_1.MPMandelBrickID
    L10_1 = L5_1.NewMandelBrick
    L11_1 = L5_1.RuleId
    L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
  end
  L1_1 = _UPVALUE1_
  L2_1 = "BattlefieldEntryLogic.PrintTables, TDMMapConstant"
  L1_1(L2_1)
  L1_1 = pairs
  L2_1 = Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.TDMMapConstant
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_
    L7_1 = L5_1.Wariable
    L8_1 = L5_1.Value
    L6_1(L7_1, L8_1)
  end
  L1_1 = _UPVALUE1_
  L2_1 = "BattlefieldEntryLogic.PrintTables, TDMMapConstantStr"
  L1_1(L2_1)
  L1_1 = pairs
  L2_1 = Module
  L2_1 = L2_1.BattlefieldEntry
  L2_1 = L2_1.Config
  L2_1 = L2_1.TDMMapConstantStr
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_
    L7_1 = L5_1.Key
    L8_1 = L5_1.Value
    L6_1(L7_1, L8_1)
  end
end

-- Original source =?, lines 431-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:IsInMp]
BattlefieldEntryLogic.IsInMp = function()
  local L0_1, L1_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentGameFlow
  L0_1 = L0_1(L1_1)
  L1_1 = EGameFlowStageType
  L1_1 = L1_1.Lobby
  L0_1 = L0_1 == L1_1
  return L0_1
end

-- Original source =?, lines 435-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:CheckIsFlagBattleMode]
BattlefieldEntryLogic.CheckIsFlagBattleMode = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.CheckIsFlagBattleMode"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if not A0_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.BattlefieldEntry
    L2_1 = L1_1
    L1_1 = L1_1.GetGroupId
    L1_1 = L1_1(L2_1)
    A0_1 = L1_1
  end
  L1_1 = _UPVALUE1_.pairs
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.GameModeServer
  L3_1 = L2_1
  L2_1 = L2_1.GetTDMMapInGroup
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_.Module
    L6_1 = L6_1.GameMode
    L7_1 = L6_1
    L6_1 = L6_1.GetSubModeByMatchModeId
    L8_1 = L5_1.match_id
    L6_1 = L6_1(L7_1, L8_1)
    L7_1 = _UPVALUE1_.MatchSubMode
    L7_1 = L7_1.TDMFlagBattle
    if L6_1 == L7_1 then
      L6_1 = true
      return L6_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 446-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:CheckIsNightFightingMode]
BattlefieldEntryLogic.CheckIsNightFightingMode = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.CheckIsNightFightingMode"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if not A0_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.BattlefieldEntry
    L2_1 = L1_1
    L1_1 = L1_1.GetGroupId
    L1_1 = L1_1(L2_1)
    A0_1 = L1_1
  end
  L1_1 = _UPVALUE1_.pairs
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.GameModeServer
  L3_1 = L2_1
  L2_1 = L2_1.GetTDMMapInGroup
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_.Module
    L6_1 = L6_1.GameMode
    L7_1 = L6_1
    L6_1 = L6_1.GetSubModeByMatchModeId
    L8_1 = L5_1.match_id
    L6_1 = L6_1(L7_1, L8_1)
    L7_1 = _UPVALUE1_.MatchSubMode
    L7_1 = L7_1.TDMReserve6
    if L6_1 == L7_1 then
      L6_1 = true
      return L6_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 457-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:CheckIsCommanderMode]
BattlefieldEntryLogic.CheckIsCommanderMode = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.CheckIsCommanderMode"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if not A0_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.BattlefieldEntry
    L2_1 = L1_1
    L1_1 = L1_1.GetGroupId
    L1_1 = L1_1(L2_1)
    A0_1 = L1_1
  end
  L1_1 = _UPVALUE1_.pairs
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.GameModeServer
  L3_1 = L2_1
  L2_1 = L2_1.GetTDMMapInGroup
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_.Module
    L6_1 = L6_1.GameMode
    L7_1 = L6_1
    L6_1 = L6_1.GetGameRuleByMatchModeId
    L8_1 = L5_1.match_id
    L6_1 = L6_1(L7_1, L8_1)
    L7_1 = _UPVALUE1_.MatchGameRule
    L7_1 = L7_1.TDMCommanderGameRule
    if L6_1 == L7_1 then
      L6_1 = true
      return L6_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 468-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:CheckIsCommanderUnlock]
BattlefieldEntryLogic.CheckIsCommanderUnlock = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = _ENV
  L3_1 = "BattlefieldEntryLogic.CheckIsCommanderUnlock"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.rawget
  L3_1 = _UPVALUE1_.Server
  L4_1 = "GameModeServer"
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.rawget
    L3_1 = _UPVALUE1_.Server
    L4_1 = "RoleInfoServer"
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L2_1 = _UPVALUE1_.rawget
      L3_1 = _UPVALUE1_.Server
      L4_1 = "TournamentServer"
      L2_1 = L2_1(L3_1, L4_1)
      if L2_1 then
        L2_1 = _UPVALUE1_.Facade
        L2_1 = L2_1.ModuleManager
        L3_1 = L2_1
        L2_1 = L2_1.IsModuleValid
        L4_1 = "Tournament"
        L2_1 = L2_1(L3_1, L4_1)
        if L2_1 then
          goto lbl_37
        end
      end
    end
  end
  L2_1 = _UPVALUE2_
  L3_1 = "BattlefieldEntryLogic.CheckIsCommanderUnlock, server or module not init!!!"
  L2_1(L3_1)
  L2_1 = false
  L3_1 = "?"
  do return L2_1, L3_1 end
  ::lbl_37::
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.GameModeServer
  L3_1 = L2_1
  L2_1 = L2_1.GetTDMCommanderConditionInfo
  L2_1 = L2_1(L3_1)
  L3_1 = ""
  L4_1 = A0_1 or L4_1
  if not A0_1 then
    L4_1 = _UPVALUE3_.GetCommanderGroupIds
    L4_1 = L4_1()
    L4_1 = L4_1[1]
  end
  L5_1 = _UPVALUE1_.Server
  L5_1 = L5_1.GameModeServer
  L6_1 = L5_1
  L5_1 = L5_1.GetModeOpenLevel
  L7_1 = L4_1
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = _UPVALUE1_.Server
  L6_1 = L6_1.GameModeServer
  L7_1 = L6_1
  L6_1 = L6_1.GetModeOpenScore
  L8_1 = L4_1
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.RoleInfoServer
  L7_1 = L7_1.accountLevel
  if L5_1 > L7_1 then
    L7_1 = _UPVALUE1_.string
    L7_1 = L7_1.format
    L8_1 = _UPVALUE1_.Module
    L8_1 = L8_1.BattlefieldEntry
    L8_1 = L8_1.Config
    L8_1 = L8_1.Loc
    L8_1 = L8_1.OpenLevelTips
    L9_1 = L5_1
    L7_1 = L7_1(L8_1, L9_1)
    L3_1 = L7_1
    L7_1 = false
    L8_1 = L3_1
    return L7_1, L8_1
  end
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.TournamentServer
  L8_1 = L7_1
  L7_1 = L7_1.GetMaxRankScore
  L7_1 = L7_1(L8_1)
  if L6_1 > L7_1 then
    L7_1 = _UPVALUE1_.Module
    L7_1 = L7_1.Tournament
    L8_1 = L7_1
    L7_1 = L7_1.GetRankDataByScore
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    L8_1 = _UPVALUE1_.string
    L8_1 = L8_1.format
    L9_1 = _UPVALUE1_.Module
    L9_1 = L9_1.BattlefieldEntry
    L9_1 = L9_1.Config
    L9_1 = L9_1.Loc
    L9_1 = L9_1.OpenRankLevelTips
    if L7_1 then
      L10_1 = L7_1.Name
      if L10_1 then
        goto lbl_99
      end
    end
    L10_1 = "?"
    ::lbl_99::
    L8_1 = L8_1(L9_1, L10_1)
    L3_1 = L8_1
    L8_1 = false
    L9_1 = L3_1
    return L8_1, L9_1
  end
  if L2_1 then
    L7_1 = #L2_1
    if L7_1 ~= 0 then
      goto lbl_111
    end
  end
  L7_1 = true
  do return L7_1 end
  ::lbl_111::
  L7_1 = _UPVALUE1_.pairs
  L8_1 = L2_1 or L8_1
  if not L2_1 then
    L8_1 = {}
  end
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = _UPVALUE1_.Server
    L12_1 = L12_1.GameModeServer
    L13_1 = L12_1
    L12_1 = L12_1.CheckCommanderCondition
    L14_1 = L11_1.condition
    L15_1 = L11_1.value
    L12_1 = L12_1(L13_1, L14_1, L15_1)
    if L12_1 then
      L12_1 = true
      return L12_1
    end
  end
  L7_1 = false
  L8_1 = _UPVALUE3_.GetCommanderUnlockStr
  L9_1 = A1_1
  L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L8_1(L9_1)
  return L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
end

-- Original source =?, lines 502-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetCommanderGroupIds]
BattlefieldEntryLogic.GetCommanderGroupIds = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = {}
  L1_1 = pairs
  L2_1 = Server
  L2_1 = L2_1.GameModeServer
  L3_1 = L2_1
  L2_1 = L2_1.GetAvailableTDMGroup
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = {}
  end
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_.CheckIsCommanderMode
    L7_1 = L5_1
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L6_1 = table
      L6_1 = L6_1.insert
      L7_1 = L0_1
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
    end
  end
  return L0_1
end

-- Original source =?, lines 512-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetCommanderUnlockStr]
BattlefieldEntryLogic.GetCommanderUnlockStr = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.GetCommanderUnlockStr"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.GenCommanderConditions
  L1_1 = L1_1()
  if A0_1 then
    return L1_1
  else
    L2_1 = ""
    L3_1 = _UPVALUE2_.Module
    L3_1 = L3_1.BattlefieldEntry
    L3_1 = L3_1.Config
    L3_1 = L3_1.CommanderConditionStrTexts
    L4_1 = #L1_1
    L3_1 = L3_1[L4_1]
    if L3_1 then
      L4_1 = {}
      L5_1 = _UPVALUE2_.pairs
      L6_1 = L1_1
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L10_1 = "condition"
        L11_1 = L8_1
        L10_1 = L10_1 .. L11_1
        L4_1[L10_1] = L9_1
      end
      L5_1 = _UPVALUE2_.StringUtil
      L5_1 = L5_1.Key2StrFormat
      L6_1 = _UPVALUE2_.Module
      L6_1 = L6_1.BattlefieldEntry
      L6_1 = L6_1.Config
      L6_1 = L6_1.Loc
      L6_1 = L6_1[L3_1]
      L7_1 = L4_1
      L5_1 = L5_1(L6_1, L7_1)
      L2_1 = L5_1
    end
    return L2_1
  end
end

-- Original source =?, lines 531-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:CheckIsCommanderExtendDownloaded]
BattlefieldEntryLogic.CheckIsCommanderExtendDownloaded = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = true
    return L0_1
  end
  L0_1 = Facade
  L0_1 = L0_1.ConfigManager
  L1_1 = L0_1
  L0_1 = L0_1.GetBoolean
  L2_1 = "AutoBeginDownloadHD"
  L3_1 = false
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L1_1 = "MPModeExtend"
  if L0_1 then
    L2_1 = L1_1
    L3_1 = "HD"
    L2_1 = L2_1 .. L3_1
    if L2_1 then
      goto lbl_22
    end
  end
  L2_1 = L1_1
  ::lbl_22::
  L3_1 = _UPVALUE1_
  L4_1 = "BattlefieldEntryLogic.CheckIsCommanderExtendDownloaded"
  L5_1 = Module
  L5_1 = L5_1.ExpansionPackCoordinator
  L6_1 = L5_1
  L5_1 = L5_1.IsDownloadedByModuleName
  L7_1 = L2_1
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = Module
  L3_1 = L3_1.ExpansionPackCoordinator
  L4_1 = L3_1
  L3_1 = L3_1.IsDownloadedByModuleName
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  if not L3_1 then
    L3_1 = Module
    L3_1 = L3_1.ExpansionPackCoordinator
    L4_1 = L3_1
    L3_1 = L3_1.GetRemainderSizeByModuleName
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    if not L3_1 then
      L3_1 = 0
    end
    L4_1 = string
    L4_1 = L4_1.format
    L5_1 = Module
    L5_1 = L5_1.BattlefieldEntry
    L5_1 = L5_1.Config
    L5_1 = L5_1.Loc
    L5_1 = L5_1.CommanderExtendNotDownloaded
    L6_1 = L3_1 / 1024
    L6_1 = L6_1 / 1024
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = Module
    L5_1 = L5_1.CommonTips
    L6_1 = L5_1
    L5_1 = L5_1.ShowConfirmWindow
    L7_1 = L4_1
    
    function L8_1()
      local L0_2, L1_2, L2_2, L3_2
      L0_2 = Module
      L0_2 = L0_2.LitePackage
      L1_2 = L0_2
      L0_2 = L0_2.ShowMainPanel
      L2_2 = nil
      L3_2 = _UPVALUE1_
      L0_2(L1_2, L2_2, L3_2)
    end
    
    L5_1(L6_1, L7_1, L8_1)
    L5_1 = false
    return L5_1
  end
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 548-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:CheckIsType4MapBannedExceededAndReset]
BattlefieldEntryLogic.CheckIsType4MapBannedExceededAndReset = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.CheckIsType4MapBannedExceededAndReset"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if not A0_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.BattlefieldEntry
    L2_1 = L1_1
    L1_1 = L1_1.GetGroupId
    L1_1 = L1_1(L2_1)
    A0_1 = L1_1
  end
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.GameModeServer
  L2_1 = L1_1
  L1_1 = L1_1.GetTDMGroupMapSelectType
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 ~= 4 then
    L1_1 = false
    return L1_1
  end
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.GameModeServer
  L2_1 = L1_1
  L1_1 = L1_1.GetOpenedMapInGroup
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = {}
  L3_1 = {}
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.BattlefieldEntry
  L5_1 = L4_1
  L4_1 = L4_1.GetGroupId
  L4_1 = L4_1(L5_1)
  if A0_1 == L4_1 then
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.BattlefieldEntry
    L5_1 = L4_1
    L4_1 = L4_1.GetSelectedMapList
    L4_1 = L4_1(L5_1)
    L2_1 = L4_1
  else
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.BattlefieldEntry
    L5_1 = L4_1
    L4_1 = L4_1.GetValidMapsByGroupId
    L6_1 = A0_1
    L4_1 = L4_1(L5_1, L6_1)
    L2_1 = L4_1
  end
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.GameModeServer
  L5_1 = L4_1
  L4_1 = L4_1.GetTDMGroupMapSelectParam
  L6_1 = A0_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = {}
  L6_1 = _UPVALUE1_.pairs
  L7_1 = L2_1 or L7_1
  if not L2_1 then
    L7_1 = {}
  end
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = _UPVALUE1_.table
    L11_1 = L11_1.insert
    L12_1 = L5_1
    L13_1 = L10_1.match_id
    L11_1(L12_1, L13_1)
  end
  L6_1 = 0
  L7_1 = 0
  L8_1 = {}
  L9_1 = _UPVALUE1_.pairs
  L10_1 = L1_1 or L10_1
  if not L1_1 then
    L10_1 = {}
  end
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L14_1 = _UPVALUE1_.Module
    L14_1 = L14_1.ExpansionPackCoordinator
    L15_1 = L14_1
    L14_1 = L14_1.GetModuleNameByMapId
    L16_1 = L13_1.mode
    if L16_1 then
      L16_1 = L13_1.mode
      L16_1 = L16_1.map_id
    end
    L14_1 = L14_1(L15_1, L16_1)
    L15_1 = _UPVALUE1_.Module
    L15_1 = L15_1.ExpansionPackCoordinator
    L16_1 = L15_1
    L15_1 = L15_1.IsDownloadedByModuleName
    L17_1 = L14_1
    L15_1 = L15_1(L16_1, L17_1)
    if not L15_1 then
      L6_1 = L6_1 + 1
    else
      L15_1 = _UPVALUE1_.table
      L15_1 = L15_1.contains
      L16_1 = L5_1
      L17_1 = L13_1.match_id
      L15_1 = L15_1(L16_1, L17_1)
      if not L15_1 then
        L7_1 = L7_1 + 1
      end
      L15_1 = _UPVALUE1_.table
      L15_1 = L15_1.insert
      L16_1 = L8_1
      L17_1 = L13_1.match_id
      L15_1(L16_1, L17_1)
    end
    L15_1 = _UPVALUE1_.table
    L15_1 = L15_1.insert
    L16_1 = L3_1
    L17_1 = L13_1.match_id
    L15_1(L16_1, L17_1)
  end
  L9_1 = _UPVALUE1_.math
  L9_1 = L9_1.max
  L10_1 = L4_1 - L6_1
  L11_1 = 0
  L9_1 = L9_1(L10_1, L11_1)
  L10_1 = _UPVALUE2_
  L11_1 = "BattlefieldEntryLogic.CheckIsType4MapBannedExceededAndReset"
  L12_1 = L7_1
  L13_1 = L9_1
  L14_1 = L4_1
  L15_1 = L6_1
  L10_1(L11_1, L12_1, L13_1, L14_1, L15_1)
  L10_1 = ""
  if L7_1 > L9_1 then
    L11_1 = _UPVALUE1_.Server
    L11_1 = L11_1.TeamServer
    L12_1 = L11_1
    L11_1 = L11_1.IsMember
    L11_1 = L11_1(L12_1)
    if not L11_1 then
      L11_1 = _UPVALUE1_.Module
      L11_1 = L11_1.BattlefieldEntry
      L12_1 = L11_1
      L11_1 = L11_1.SetCatchedMatchIdListAndGroupId
      L13_1 = L3_1
      L14_1 = A0_1
      L11_1(L12_1, L13_1, L14_1)
      L11_1 = _UPVALUE1_.Module
      L11_1 = L11_1.BattlefieldEntry
      L12_1 = L11_1
      L11_1 = L11_1.GetGroupId
      L11_1 = L11_1(L12_1)
      if A0_1 == L11_1 then
        L11_1 = _UPVALUE1_.Module
        L11_1 = L11_1.BattlefieldEntry
        L11_1 = L11_1.Field
        L12_1 = L11_1
        L11_1 = L11_1.ResetToDefaultMaps
        L11_1(L12_1)
      end
      L11_1 = #L3_1
      L11_1 = L11_1 - L4_1
      L12_1 = _UPVALUE1_.StringUtil
      L12_1 = L12_1.Key2StrFormat
      L13_1 = _UPVALUE1_.Module
      L13_1 = L13_1.BattlefieldEntry
      L13_1 = L13_1.Config
      L13_1 = L13_1.Loc
      L13_1 = L13_1.MapRequiredNum
      L14_1 = {}
      L14_1.num = L11_1
      L12_1 = L12_1(L13_1, L14_1)
      L10_1 = L12_1
    else
      function L11_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
        
        L1_2 = ""
        L2_2 = _UPVALUE0_.pairs
        L3_2 = A0_2 or L3_2
        if not A0_2 then
          L3_2 = {}
        end
        L2_2, L3_2, L4_2 = L2_2(L3_2)
        for L5_2, L6_2 in L2_2, L3_2, L4_2 do
          if L1_2 == "" then
            L7_2 = ""
            if L7_2 then
              goto lbl_18
            end
          end
          L7_2 = _UPVALUE0_.Module
          L7_2 = L7_2.BattlefieldEntry
          L7_2 = L7_2.Config
          L7_2 = L7_2.Loc
          L7_2 = L7_2.SymbolComma
          ::lbl_18::
          L8_2 = _UPVALUE0_.Module
          L8_2 = L8_2.BattlefieldEntry
          L9_2 = L8_2
          L8_2 = L8_2.GetMapDataByMatchId
          L10_2 = L6_2
          L11_2 = A0_1
          L8_2 = L8_2(L9_2, L10_2, L11_2)
          L9_2 = _UPVALUE0_.string
          L9_2 = L9_2.format
          L10_2 = "%s%s%s"
          L11_2 = L1_2
          L12_2 = L7_2
          if L8_2 then
            L13_2 = L8_2.MapName
            if L13_2 then
              goto lbl_35
            end
          end
          L13_2 = "?"
          ::lbl_35::
          L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
          L1_2 = L9_2
        end
        return L1_2
      end
      
      L12_1 = L11_1
      L13_1 = L8_1
      L12_1 = L12_1(L13_1)
      L13_1 = #L8_1
      if 1 < L13_1 then
        L13_1 = _UPVALUE1_.StringUtil
        L13_1 = L13_1.Key2StrFormat
        L14_1 = _UPVALUE1_.Module
        L14_1 = L14_1.BattlefieldEntry
        L14_1 = L14_1.Config
        L14_1 = L14_1.Loc
        L14_1 = L14_1.MapRequiredNumForMemberMultiMap
        L15_1 = {}
        L15_1.mapName = L12_1
        L16_1 = #L8_1
        L15_1.mapNum = L16_1
        L13_1 = L13_1(L14_1, L15_1)
        L10_1 = L13_1
      else
        L13_1 = _UPVALUE1_.StringUtil
        L13_1 = L13_1.Key2StrFormat
        L14_1 = _UPVALUE1_.Module
        L14_1 = L14_1.BattlefieldEntry
        L14_1 = L14_1.Config
        L14_1 = L14_1.Loc
        L14_1 = L14_1.MapRequiredNumForMember
        L15_1 = {}
        L15_1.mapName = L12_1
        L13_1 = L13_1(L14_1, L15_1)
        L10_1 = L13_1
      end
    end
  end
  L11_1 = L7_1 > L9_1
  L12_1 = L10_1
  return L11_1, L12_1
end

-- Original source =?, lines 614-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:CheckHasValidHero]
BattlefieldEntryLogic.CheckHasValidHero = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.CheckHasValidHero"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if not A0_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.BattlefieldEntry
    L2_1 = L1_1
    L1_1 = L1_1.GetGroupId
    L1_1 = L1_1(L2_1)
    A0_1 = L1_1
  end
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.BattlefieldEntry
  L2_1 = L1_1
  L1_1 = L1_1.GetValidMapsByGroupId
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = {}
  L3_1 = _UPVALUE1_.pairs
  L4_1 = L1_1 or L4_1
  if not L1_1 then
    L4_1 = {}
  end
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _UPVALUE1_.table
    L8_1 = L8_1.insert
    L9_1 = L2_1
    L10_1 = L7_1.match_id
    L8_1(L9_1, L10_1)
  end
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.BattlefieldEntry
  L4_1 = L3_1
  L3_1 = L3_1.GetMapResourceDataByMatchIdList
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L4_1 = _UPVALUE1_.Server
    L4_1 = L4_1.HeroServer
    L5_1 = L4_1
    L4_1 = L4_1.GetHeroData
    L4_1 = L4_1(L5_1)
    L5_1 = {}
    L6_1 = _UPVALUE1_.pairs
    L7_1 = L4_1 or L7_1
    if not L4_1 then
      L7_1 = {}
    end
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    for L9_1, L10_1 in L6_1, L7_1, L8_1 do
      L11_1 = _UPVALUE1_.Server
      L11_1 = L11_1.HeroServer
      L12_1 = L11_1
      L11_1 = L11_1.IsOwningHero
      L13_1 = L10_1.hero_id
      L11_1 = L11_1(L12_1, L13_1)
      if L11_1 then
        L11_1 = _UPVALUE1_.table
        L11_1 = L11_1.insert
        L12_1 = L5_1
        L13_1 = L10_1.hero_id
        L11_1(L12_1, L13_1)
      end
    end
    L6_1 = L3_1.HeroOnly
    if L6_1 then
      L6_1 = L3_1.HeroOnly
      L6_1 = #L6_1
      if 0 < L6_1 then
        L6_1 = false
        L7_1 = 1
        L8_1 = ""
        L9_1 = _UPVALUE1_.require
        L10_1 = "DFM.StandaloneLua.BusinessTool.HeroHelperTool"
        L9_1 = L9_1(L10_1)
        L10_1 = _UPVALUE1_.pairs
        L11_1 = L3_1.HeroOnly
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          if L7_1 == 1 then
            L15_1 = ""
            if L15_1 then
              goto lbl_90
            end
          end
          L15_1 = _UPVALUE1_.Module
          L15_1 = L15_1.BattlefieldEntry
          L15_1 = L15_1.Config
          L15_1 = L15_1.Loc
          L15_1 = L15_1.SymbolCaesura
          ::lbl_90::
          L16_1 = L9_1.GetHeroName
          L17_1 = _UPVALUE1_.tonumber
          L18_1 = L14_1
          L17_1, L18_1, L19_1, L20_1, L21_1 = L17_1(L18_1)
          L16_1 = L16_1(L17_1, L18_1, L19_1, L20_1, L21_1)
          L17_1 = _UPVALUE1_.string
          L17_1 = L17_1.format
          L18_1 = "%s%s%s"
          L19_1 = L8_1
          L20_1 = L15_1
          L21_1 = L16_1
          L17_1 = L17_1(L18_1, L19_1, L20_1, L21_1)
          L8_1 = L17_1
          L17_1 = _UPVALUE1_.table
          L17_1 = L17_1.contains
          L18_1 = L5_1
          L19_1 = _UPVALUE1_.tonumber
          L20_1 = L14_1
          L19_1, L20_1, L21_1 = L19_1(L20_1)
          L17_1 = L17_1(L18_1, L19_1, L20_1, L21_1)
          if L17_1 then
            L6_1 = true
            break
          end
          L7_1 = L7_1 + 1
        end
        L10_1 = L6_1
        L11_1 = L8_1
        return L10_1, L11_1
      end
    end
  end
  L4_1 = true
  return L4_1
end

-- Original source =?, lines 652-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetIsModeSelectable]
BattlefieldEntryLogic.GetIsModeSelectable = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L2_1 = "BattlefieldEntryLogic.GetIsModeSelectable"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.TeamServer
  L2_1 = L1_1
  L1_1 = L1_1.IsMember
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = false
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.BattlefieldEntry
    L2_1 = L2_1.Config
    L2_1 = L2_1.Loc
    L2_1 = L2_1.OnlyCaptainCanSelectMap
    return L1_1, L2_1
  else
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.GameModeServer
    L2_1 = L1_1
    L1_1 = L1_1.GetIsModeOpen
    L3_1 = A0_1
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L1_1 = _UPVALUE1_.Module
      L1_1 = L1_1.BattlefieldEntry
      L2_1 = L1_1
      L1_1 = L1_1.CheckHasValidHero
      L3_1 = A0_1
      L1_1, L2_1 = L1_1(L2_1, L3_1)
      if L1_1 then
        L3_1 = true
        return L3_1
      else
        L3_1 = false
        L4_1 = _UPVALUE1_.StringUtil
        L4_1 = L4_1.Key2StrFormat
        L5_1 = _UPVALUE1_.Module
        L5_1 = L5_1.BattlefieldEntry
        L5_1 = L5_1.Config
        L5_1 = L5_1.Loc
        L5_1 = L5_1.NoAvailableHero
        L6_1 = {}
        L6_1.heroNames = L2_1
        L4_1, L5_1, L6_1, L7_1 = L4_1(L5_1, L6_1)
        return L3_1, L4_1, L5_1, L6_1, L7_1
      end
    else
      L1_1 = _UPVALUE1_.Server
      L1_1 = L1_1.GameModeServer
      L2_1 = L1_1
      L1_1 = L1_1.GetNearestMapsInCloseGroup
      L3_1 = A0_1
      L1_1 = L1_1(L2_1, L3_1)
      if L1_1 then
        L2_1 = L1_1[1]
        if L2_1 then
          L2_1 = L1_1[1]
          L3_1 = L2_1.lock_reason
          L4_1 = _UPVALUE1_.MapBoardLockReason
          L4_1 = L4_1.MapLockByOpenTime
          if L3_1 == L4_1 then
            L3_1 = false
            L4_1 = _UPVALUE1_.Module
            L4_1 = L4_1.BattlefieldEntry
            L4_1 = L4_1.Config
            L4_1 = L4_1.Loc
            L4_1 = L4_1.NotInOpenTime
            return L3_1, L4_1
          else
            L3_1 = _UPVALUE1_.Server
            L3_1 = L3_1.RoleInfoServer
            L3_1 = L3_1.accountLevel
            L4_1 = L2_1.mode_player_lv
            if L3_1 < L4_1 then
              L3_1 = false
              L4_1 = _UPVALUE1_.string
              L4_1 = L4_1.format
              L5_1 = _UPVALUE1_.Module
              L5_1 = L5_1.BattlefieldEntry
              L5_1 = L5_1.Config
              L5_1 = L5_1.Loc
              L5_1 = L5_1.OpenLevelTips
              L6_1 = L2_1.mode_player_lv
              L4_1, L5_1, L6_1, L7_1 = L4_1(L5_1, L6_1)
              return L3_1, L4_1, L5_1, L6_1, L7_1
            else
              L3_1 = _UPVALUE1_.Server
              L3_1 = L3_1.TournamentServer
              L4_1 = L3_1
              L3_1 = L3_1.GetMaxRankScore
              L3_1 = L3_1(L4_1)
              L4_1 = L2_1.mode_player_rank
              if L3_1 < L4_1 then
                L3_1 = _UPVALUE1_.Module
                L3_1 = L3_1.Tournament
                L4_1 = L3_1
                L3_1 = L3_1.GetRankDataByScore
                L5_1 = L2_1.mode_player_rank
                L3_1 = L3_1(L4_1, L5_1)
                L4_1 = false
                L5_1 = _UPVALUE1_.string
                L5_1 = L5_1.format
                L6_1 = _UPVALUE1_.Module
                L6_1 = L6_1.BattlefieldEntry
                L6_1 = L6_1.Config
                L6_1 = L6_1.Loc
                L6_1 = L6_1.OpenRankLevelTips
                if L3_1 then
                  L7_1 = L3_1.Name
                  if L7_1 then
                    goto lbl_117
                  end
                end
                L7_1 = "?"
                ::lbl_117::
                L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
                return L4_1, L5_1, L6_1, L7_1
              else
                L3_1 = _UPVALUE1_.Module
                L3_1 = L3_1.BattlefieldEntry
                L4_1 = L3_1
                L3_1 = L3_1.CheckIsCommanderMode
                L5_1 = L2_1.group_id
                L3_1 = L3_1(L4_1, L5_1)
                if L3_1 then
                  L3_1 = _UPVALUE1_.Module
                  L3_1 = L3_1.BattlefieldEntry
                  L4_1 = L3_1
                  L3_1 = L3_1.CheckIsCommanderUnlock
                  L5_1 = L2_1.group_id
                  L3_1, L4_1 = L3_1(L4_1, L5_1)
                  L5_1 = false
                  L6_1 = L4_1 or L6_1
                  if not L4_1 then
                    L6_1 = _UPVALUE1_.Module
                    L6_1 = L6_1.BattlefieldEntry
                    L6_1 = L6_1.Config
                    L6_1 = L6_1.Loc
                    L6_1 = L6_1.NotOpen
                  end
                  return L5_1, L6_1
                else
                  L3_1 = false
                  L4_1 = _UPVALUE1_.Module
                  L4_1 = L4_1.BattlefieldEntry
                  L4_1 = L4_1.Config
                  L4_1 = L4_1.Loc
                  L4_1 = L4_1.NotOpen
                  return L3_1, L4_1
                end
              end
            end
          end
      end
      else
        L2_1 = _UPVALUE2_
        L3_1 = "BattlefieldEntryLogic.GetIsModeSelectable, no available map!!!"
        L2_1(L3_1)
        L2_1 = false
        L3_1 = _UPVALUE1_.Module
        L3_1 = L3_1.BattlefieldEntry
        L3_1 = L3_1.Config
        L3_1 = L3_1.Loc
        L3_1 = L3_1.NotOpen
        return L2_1, L3_1
      end
    end
  end
end

-- Original source =?, lines 689-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:GetAllModeList]
BattlefieldEntryLogic.GetAllModeList = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  if not A0_1 then
    L1_1 = Module
    L1_1 = L1_1.BattlefieldEntry
    L2_1 = L1_1
    L1_1 = L1_1.GetGroupId
    L1_1 = L1_1(L2_1)
    A0_1 = L1_1
  end
  L1_1 = {}
  L2_1 = pairs
  L3_1 = Server
  L3_1 = L3_1.GameModeServer
  L4_1 = L3_1
  L3_1 = L3_1.GetTDMMapInGroup
  L5_1 = A0_1
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L3_1(L4_1, L5_1)
  L2_1, L3_1, L4_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = table
    L7_1 = L7_1.insert
    L8_1 = L1_1
    L9_1 = L6_1.mode
    L7_1(L8_1, L9_1)
  end
  return L1_1
end

-- Original source =?, lines 698-709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:ParseStrByChar]
BattlefieldEntryLogic.ParseStrByChar = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  if A0_1 == "" then
    L3_1 = {}
    return L3_1
  end
  L3_1 = string
  L3_1 = L3_1.split
  L4_1 = A0_1 or L4_1
  if not A0_1 then
    L4_1 = ""
  end
  L5_1 = A1_1 or L5_1
  if not A1_1 then
    L5_1 = ","
  end
  L3_1 = L3_1(L4_1, L5_1)
  if A2_1 then
    L4_1 = {}
    L5_1 = pairs
    L6_1 = L3_1 or L6_1
    if not L3_1 then
      L6_1 = {}
    end
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = table
      L10_1 = L10_1.insert
      L11_1 = L4_1
      L12_1 = tonumber
      L13_1 = L9_1
      L12_1, L13_1 = L12_1(L13_1)
      L10_1(L11_1, L12_1, L13_1)
    end
    return L4_1
  end
  return L3_1
end

-- Original source =?, lines 711-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryLogic][string:CombStrByChar]
BattlefieldEntryLogic.CombStrByChar = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  if not A1_1 then
    A1_1 = ","
  end
  L2_1 = ""
  L3_1 = pairs
  L4_1 = A0_1 or L4_1
  if not A0_1 then
    L4_1 = {}
  end
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    if L6_1 == 1 then
      L8_1 = ""
      if L8_1 then
        goto lbl_17
      end
    end
    L8_1 = A1_1
    ::lbl_17::
    L9_1 = string
    L9_1 = L9_1.format
    L10_1 = "%s%s%s"
    L11_1 = L2_1
    L12_1 = L8_1
    L13_1 = tostring
    L14_1 = L7_1
    L13_1, L14_1 = L13_1(L14_1)
    L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1)
    L2_1 = L9_1
  end
  return L2_1
end

return BattlefieldEntryLogic
