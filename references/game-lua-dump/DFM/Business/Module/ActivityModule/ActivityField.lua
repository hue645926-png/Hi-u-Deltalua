-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.ActivityField
-- Debug source: =?
-- Virtual source path: C:/Delta Force/Delta Force/DeltaForce/Saved/LuaSource/»¹²ñ½ª¬¶±º¬¬ñ²°»ª³ºñ¾¼«¶©¶«¦²°»ª³ºñ¾¼«¶©¶«¦¹¶º³»ñ³ª¾
-- Native chunk: module_bytecode/000153__.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = GenLocalLogFunc
L1_1 = ELuaLogCategory
L1_1 = L1_1.LuaMActivity
L0_1, L1_1, L2_1 = L0_1(L1_1)
L3_1 = class
L4_1 = "ActivityField"
L5_1 = require
L6_1 = "DFM.YxFramework.Managers.Module.FieldBase"
L5_1, L6_1 = L5_1(L6_1)
L3_1 = L3_1(L4_1, L5_1, L6_1)

function L4_1(A0_2)
  local L1_2
  A0_2._lastSelectedActvGroupID = 0
  A0_2._secondaryTabId = 0
  A0_2._mp = 0
  A0_2._selectTabId = 0
  A0_2._clickTime = 0
  A0_2._activityTracknum = 0
  A0_2._pageDelaytime = 0
  A0_2._special = 0
  A0_2._bFilterByModeOn = true
  A0_2._bIsShowingActivityUI = false
  A0_2._bActivityPanelOpened = false
  A0_2._restoreGroupIDWhenBackFromStackUIActivity = nil
  A0_2._bReddotAnimIn = true
  L1_2 = {}
  A0_2._skipChangeAwardIds = L1_2
end

L3_1.Ctor = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1._InitLuaEvents = L4_1

function L4_1(A0_2, A1_2)
  A0_2._bIsShowingActivityUI = A1_2
end

L3_1.SetIsShowingActivityUI = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._bIsShowingActivityUI
  L1_2 = L1_2 == true
  return L1_2
end

L3_1.IsShowingActivityUI = L4_1

function L4_1(A0_2, A1_2)
  A0_2._bActivityPanelOpened = A1_2
end

L3_1.SetActivityPanelOpened = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._bActivityPanelOpened
  L1_2 = L1_2 == true
  return L1_2
end

L3_1.IsActivityPanelOpened = L4_1

function L4_1(A0_2, A1_2)
  A0_2._bFilterByModeOn = A1_2
end

L3_1.SetIsFilterByModeOn = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._bFilterByModeOn
  L1_2 = L1_2 == true
  return L1_2
end

L3_1.IsFilterByModeOn = L4_1

function L4_1(A0_2, A1_2)
  A0_2._lastSelectedActvGroupID = A1_2
end

L3_1.SetLasSelectedActivityGroupID = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._lastSelectedActvGroupID
  return L1_2
end

L3_1.GetLasSelectedActivityGroupID = L4_1

function L4_1(A0_2, A1_2)
  A0_2._secondaryTabId = A1_2
end

L3_1.SetLastEnteredActivityID = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._secondaryTabId
  return L1_2
end

L3_1.GetLastEnteredActivityID = L4_1

function L4_1(A0_2, A1_2)
  A0_2._selectTabId = A1_2
end

L3_1.SetTabId = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._selectTabId
  return L1_2
end

L3_1.GetTabId = L4_1

function L4_1(A0_2, A1_2)
  A0_2._mp = A1_2
end

L3_1.SetMode = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._mp
  return L1_2
end

L3_1.GetMode = L4_1

function L4_1(A0_2, A1_2)
  A0_2._clickTime = A1_2
end

L3_1.SetClickTime = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._clickTime
  return L1_2
end

L3_1.GetClickTime = L4_1

function L4_1(A0_2, A1_2)
  A0_2._pageDelaytime = A1_2
end

L3_1.SetFrontPageTime = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._pageDelaytime
  return L1_2
end

L3_1.GetFrontPageTime = L4_1

function L4_1(A0_2, A1_2)
  A0_2._activityTracknum = A1_2
end

L3_1.SetActivityTracknum = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._activityTracknum
  return L1_2
end

L3_1.GetActivityTracknum = L4_1

function L4_1(A0_2, A1_2)
  A0_2._mainPanel = A1_2
end

L3_1.SetMainPanel = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._mainPanel
  return L1_2
end

L3_1.GetMainPanel = L4_1

function L4_1(A0_2, A1_2)
  A0_2._bReddotAnimIn = A1_2
end

L3_1.SetReddotAnimIn = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._bReddotAnimIn
  return L1_2
end

L3_1.GetReddotAnimIn = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = false
  L2_2 = false
  L3_2 = 1
  L4_2 = 5
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = Server
    L7_2 = L7_2.ActivityServer
    L8_2 = L7_2
    L7_2 = L7_2.GetActivityIDsByGroupID
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = false
      L14_2 = false
      L15_2 = Server
      L15_2 = L15_2.ActivityServer
      L16_2 = L15_2
      L15_2 = L15_2.GetReddotState
      L17_2 = L12_2
      L15_2, L16_2 = L15_2(L16_2, L17_2)
      L14_2 = L16_2
      L13_2 = L15_2
      if L13_2 then
        L1_2 = true
      elseif L14_2 then
        L2_2 = true
      end
    end
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L3_1.ReddotRefresh = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.JumpTo = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.OnDeclareField = L4_1

function L4_1(A0_2)
  local L1_2
  A0_2._tempHavvkDataChange = nil
end

L3_1.OnClearField = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.OnDestroyField = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = setdefault
  L4_2 = A2_2
  L5_2 = false
  L3_2 = L3_2(L4_2, L5_2)
  A2_2 = L3_2
  if A2_2 then
    L3_2 = ipairs
    L4_2 = A1_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = table
      L8_2 = L8_2.contains
      L9_2 = A0_2._skipChangeAwardIds
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = A0_2._skipChangeAwardIds
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
      end
    end
  else
    L3_2 = ipairs
    L4_2 = A1_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = table
      L8_2 = L8_2.removebyvalue
      L9_2 = A0_2._skipChangeAwardIds
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
end

L3_1.SetSkipChangeAwardIds = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.contains
  L3_2 = A0_2._skipChangeAwardIds
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L3_1.CheckSkipChangeAwardIds = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    A0_2._tempHavvkDataChange = nil
    return
  end
  L2_2 = {}
  A0_2._tempHavvkDataChange = L2_2
  L2_2 = deepcopy
  L3_2 = A0_2._tempHavvkDataChange
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L0_1
  L3_2 = "ActivityField:SetHavvkTempDataChange"
  L2_2(L3_2)
  L2_2 = L0_1
  L3_2 = "ActivityField:SetHavvkTempDataChange data_change:"
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.SetHavvkTempDataChange = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1
  L2_2 = "ActivityField:GetHavvkTempDataChange"
  L3_2 = A0_2._tempHavvkDataChange
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._tempHavvkDataChange
  return L1_2
end

L3_1.GetHavvkTempDataChange = L4_1
return L3_1
