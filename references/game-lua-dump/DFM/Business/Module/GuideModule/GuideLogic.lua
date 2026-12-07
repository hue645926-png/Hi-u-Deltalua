-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideLogic
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideLogic = {}

-- Original source =?, lines 47-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsTargetWidgetValidToClick].<upvalue:(*no name)>
GuideLogic.IsTargetWidgetValidToClick = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[GuideLogic]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>
GuideLogic.CheckMeetGuideStageStartCondition = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.IsInNewPlayerMap
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    L0_1 = Module
    L0_1 = L0_1.Guide
    L1_1 = L0_1
    L0_1 = L0_1.IsInNewPlayerMatch
    L0_1 = L0_1(L1_1)
  end
  return L0_1
end

-- Original source =?, lines 66-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:switch]
GuideLogic.switch = function(A0_1)
  local L1_1, L2_1
  L1_1 = {}
  L1_1._input = A0_1
  L1_1.defaultFunction = nil
  L2_1 = {}
  L1_1.functions = L2_1

  function L2_1(A0_2, A1_2)
    local L2_2
    L2_2 = _UPVALUE0_.functions
    L2_2[A0_2] = A1_2
    L2_2 = _UPVALUE0_
    return L2_2
  end

  L1_1.case = L2_1

  function L2_1(A0_2)
    local L1_2
    _UPVALUE0_.defaultFunction = A0_2
    L1_2 = _UPVALUE0_
    return L1_2
  end

  L1_1.default = L2_1

  function L2_1(A0_2, ...)
    local L1_2, L2_2, L3_2
    _UPVALUE0_._input = A0_2
    L1_2 = _UPVALUE0_.functions
    L1_2 = L1_2[A0_2]
    if L1_2 then
      L2_2 = L1_2
      L3_2 = ...
      return L2_2(L3_2)
    else
      L2_2 = _UPVALUE0_.defaultFunction
      if L2_2 then
        L2_2 = _UPVALUE0_.defaultFunction
        L3_2 = ...
        return L2_2(L3_2)
      end
    end
  end

  L1_1.process = L2_1

  function L2_1(A0_2)
    local L1_2
    L1_2 = _UPVALUE0_.functions
    L1_2 = L1_2[A0_2]
    return L1_2
  end

  L1_1.getCallBack = L2_1

  function L2_1(...)
    local L0_2, L1_2, L2_2
    L0_2 = _UPVALUE0_.functions
    L1_2 = _UPVALUE0_._input
    L0_2 = L0_2[L1_2]
    if L0_2 then
      L1_2 = L0_2
      L2_2 = ...
      return L1_2(L2_2)
    else
      L1_2 = _UPVALUE0_.defaultFunction
      if L1_2 then
        L1_2 = _UPVALUE0_.defaultFunction
        L2_2 = ...
        return L1_2(L2_2)
      end
    end
  end

  L1_1.match = L2_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = pairs
    L2_2 = _UPVALUE1_.functions
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = assert
      L7_2 = type
      L8_2 = L5_2
      L7_2 = L7_2(L8_2)
      L7_2 = L7_2 == "function"
      L8_2 = "GuideLogic.switch: case must be a function"
      L6_2(L7_2, L8_2)
    end
  end

  L1_1._check = L2_1
  return L1_1
end

-- Original source =?, lines 73-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:case]
GuideLogic.CheckMeetGuideStageStartCondition_case = function(A0_1, A1_1)
  local L2_1
  L2_1 = functions
  L2_1[A0_1] = A1_1
  L2_1 = _ENV
  return L2_1
end

-- Original source =?, lines 78-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:default]
GuideLogic.CheckMeetGuideStageStartCondition_default = function(A0_1)
  local L1_1
  defaultFunction = A0_1
  L1_1 = _ENV
  return L1_1
end

-- Original source =?, lines 83-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:process]
GuideLogic.CheckMeetGuideStageStartCondition_process = function(A0_1, ...)
  local L1_1, L2_1, L3_1
  _input = A0_1
  L1_1 = functions
  L1_1 = L1_1[A0_1]
  if L1_1 then
    L2_1 = L1_1
    L3_1 = ...
    return L2_1(L3_1)
  else
    L2_1 = defaultFunction
    if L2_1 then
      L2_1 = defaultFunction
      L3_1 = ...
      return L2_1(L3_1)
    end
  end
end

-- Original source =?, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:getCallBack]
GuideLogic.CheckMeetGuideStageStartCondition_getCallBack = function(A0_1)
  local L1_1
  L1_1 = functions
  L1_1 = L1_1[A0_1]
  return L1_1
end

-- Original source =?, lines 96-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:match]
GuideLogic.CheckMeetGuideStageStartCondition_match = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = functions
  L1_1 = _input
  L0_1 = L0_1[L1_1]
  if L0_1 then
    L1_1 = L0_1
    L2_1 = ...
    return L1_1(L2_1)
  else
    L1_1 = defaultFunction
    if L1_1 then
      L1_1 = defaultFunction
      L2_1 = ...
      return L1_1(L2_1)
    end
  end
end

-- Original source =?, lines 105-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:_check]
GuideLogic.CheckMeetGuideStageStartCondition_check = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = pairs
  L2_1 = _UPVALUE1_.functions
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = assert
    L7_1 = type
    L8_1 = L5_1
    L7_1 = L7_1(L8_1)
    L7_1 = L7_1 == "function"
    L8_1 = "GuideLogic.switch: case must be a function"
    L6_1(L7_1, L8_1)
  end
end

-- Original source =?, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:matchbit]
GuideLogic.matchbit = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1 & A1_1
  L2_1 = L2_1 ~= 0
  return L2_1
end

-- Original source =?, lines 118-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetValueByPath]
GuideLogic.GetValueByPath = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _G
  L2_1 = string
  L2_1 = L2_1.gmatch
  L3_1 = A0_1
  L4_1 = "[^.]+"
  L2_1, L3_1, L4_1 = L2_1(L3_1, L4_1)
  for L5_1 in L2_1, L3_1, L4_1 do
    L1_1 = L1_1[L5_1]
    if not L1_1 then
      L6_1 = nil
      return L6_1
    end
  end
  return L1_1
end

-- Original source =?, lines 140-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsVariablePath]
GuideLogic.IsVariablePath = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = string
  L1_1 = L1_1.find
  L2_1 = A0_1
  L3_1 = "."
  L4_1 = "0"
  L5_1 = true
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  if L1_1 == nil then
    L2_1 = false
    return L2_1
  end
  L2_1 = string
  L2_1 = L2_1.match
  L3_1 = A0_1
  L4_1 = "^%d+%.?%d*$"
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 154-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_DoStartStageGuideInternal]
GuideLogic.DoStartStageGuideInternal = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = _ENV
  L2_1 = "_DoStartStageGuideInternal"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetGuideStageCfg
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE1_.VersionUtil
  L2_1 = L2_1.IsShipping
  L2_1 = L2_1()
  if not L2_1 then
    L2_1 = _UPVALUE2_.AssertConstexprStartCondition
    L3_1 = A0_1
    L4_1 = "GuideLogic.DoStartStageGuide: invalid stage should be filter before"
    L5_1 = A0_1 or L5_1
    if not A0_1 then
      L5_1 = "nil"
    end
    L4_1 = L4_1 .. L5_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = _UPVALUE2_.IsBuildRegionExperience
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE3_.EGuideStage
    L3_1 = false
    L4_1 = _UPVALUE1_.IsHD
    L4_1 = L4_1()
    if L4_1 then
      L4_1 = _UPVALUE1_.table
      L4_1 = L4_1.contains
      L5_1 = {}
      L6_1 = L2_1.armedForceTwoGun
      L7_1 = L2_1.armedForceTakeItem
      L8_1 = L2_1.armedForceAuctionUnlock
      L9_1 = L2_1.armedForceMedicineOpen
      L10_1 = L2_1.armedForceBulletOpen
      L11_1 = L2_1.solArmedForceArmorLowDurability
      L12_1 = L2_1.solStrategySecretOperation
      L13_1 = L2_1.sandBox
      L5_1[1] = L6_1
      L5_1[2] = L7_1
      L5_1[3] = L8_1
      L5_1[4] = L9_1
      L5_1[5] = L10_1
      L5_1[6] = L11_1
      L5_1[7] = L12_1
      L5_1[8] = L13_1
      L6_1 = A0_1
      L4_1 = L4_1(L5_1, L6_1)
      if L4_1 then
        L3_1 = true
      end
    else
      L4_1 = _UPVALUE1_.table
      L4_1 = L4_1.contains
      L5_1 = {}
      L6_1 = L2_1.newPlayerGuideStage2
      L5_1[1] = L6_1
      L6_1 = A0_1
      L4_1 = L4_1(L5_1, L6_1)
      if L4_1 then
        L3_1 = true
      end
    end
    if not L3_1 then
      L4_1 = _UPVALUE1_.table
      L4_1 = L4_1.contains
      L5_1 = {}
      L6_1 = L2_1.solBlackSiteUpgrade_CollectionRoom
      L7_1 = L2_1.solBlackSiteGameplay_CollectionRoom
      L8_1 = L2_1.solBlackSiteGameplay_CollectionBook
      L5_1[1] = L6_1
      L5_1[2] = L7_1
      L5_1[3] = L8_1
      L6_1 = A0_1
      L4_1 = L4_1(L5_1, L6_1)
      if L4_1 then
        L3_1 = true
      end
    end
    if L3_1 then
      L4_1 = _UPVALUE4_
      L5_1 = "<dexzhou> [Expr] CheckMeetGuideStageStartCondition: skip guide stage, guide stage id:"
      L6_1 = A0_1
      L4_1(L5_1, L6_1)
      L4_1 = _UPVALUE2_.DoForceEndGuideStage
      L5_1 = A0_1
      L4_1(L5_1)
      L4_1 = false
      return L4_1
    end
  end
  L2_1 = _UPVALUE2_.IsInSpectating
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE5_
    L3_1 = "DoStartStageGuide fail not player self by IsInSpectating"
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE2_.IsGuiding
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.GetGuideCfg
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.Guide
    L4_1 = L4_1.Field
    L5_1 = L4_1
    L4_1 = L4_1.GetCurGuideId
    L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L4_1(L5_1)
    L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
    L2_1 = L2_1.GuideStageId
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.Guide
    L3_1 = L3_1.Field
    L4_1 = L3_1
    L3_1 = L3_1.GetGuideStageCfg
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    L4_1 = L1_1.Priority
    L5_1 = L3_1.Priority
    if L4_1 <= L5_1 then
      L4_1 = _UPVALUE4_
      L5_1 = "DoStartStageGuide fail, cur in guiding, want start stage:"
      L6_1 = A0_1
      L7_1 = "cur guiding:"
      L8_1 = _UPVALUE1_.Module
      L8_1 = L8_1.Guide
      L8_1 = L8_1.Field
      L9_1 = L8_1
      L8_1 = L8_1.GetCurGuideId
      L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L8_1(L9_1)
      L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
      L4_1 = false
      return L4_1
    end
  end
  L2_1 = _UPVALUE1_.IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE6_.IsGamepad
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = _UPVALUE1_.table
      L2_1 = L2_1.contains
      L3_1 = L1_1.DisableInputType
      L4_1 = _UPVALUE7_.Gamepad
      L2_1 = L2_1(L3_1, L4_1)
      if L2_1 then
        L2_1 = _UPVALUE2_.DoForceEndGuideStage
        L3_1 = A0_1
        L2_1(L3_1)
        L2_1 = _UPVALUE5_
        L3_1 = "DoStartStageGuide fail, cur is disable on gamepad inputtype:"
        L4_1 = A0_1
        L2_1(L3_1, L4_1)
        L2_1 = false
        return L2_1
      end
    end
  end
  L2_1 = nil
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.TipsRecordServer
  L4_1 = L3_1
  L3_1 = L3_1.GetMap
  L5_1 = _UPVALUE2_._GetStageStepKey
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L5_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  L4_1 = _UPVALUE1_.tostring
  L5_1 = A0_1
  L4_1 = L4_1(L5_1)
  L4_1 = L3_1[L4_1]
  if L4_1 == nil then
    L2_1 = L1_1.FirstStepGuideId
  else
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.Guide
    L4_1 = L4_1.Field
    L5_1 = L4_1
    L4_1 = L4_1.GetGuideCfg
    L6_1 = _UPVALUE1_.tostring
    L7_1 = A0_1
    L6_1 = L6_1(L7_1)
    L6_1 = L3_1[L6_1]
    L7_1 = A0_1 * 1000
    L6_1 = L6_1 + L7_1
    L4_1 = L4_1(L5_1, L6_1)
    if L4_1 then
      L2_1 = L4_1.RollBackGuideId
    else
      L2_1 = L1_1.FirstStepGuideId
    end
  end
  L4_1 = _UPVALUE2_.IsEndGuideId
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = _UPVALUE2_._OnGuideStageEnd
    L5_1 = L1_1
    L4_1(L5_1)
    L4_1 = false
    return L4_1
  end
  L4_1 = _UPVALUE2_._RecordGuideStageInfo
  L5_1 = A0_1
  L6_1 = true
  L4_1(L5_1, L6_1)
  L4_1 = L1_1.IsNewPlayerGuide
  if L4_1 then
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.Guide
    L4_1 = L4_1.Config
    L4_1 = L4_1.EGuideStage
    L4_1 = L4_1.newPlayerGuideStage1
    if A0_1 == L4_1 then
      L4_1 = _UPVALUE1_.Module
      L4_1 = L4_1.Guide
      L4_1 = L4_1.Field
      L4_1.bLoadingGuideRes = true
      L4_1 = _UPVALUE8_
      L5_1 = "DoStartStageGuide, set waitPlayGuide"
      L6_1 = A0_1
      L4_1(L5_1, L6_1)
      L4_1 = _UPVALUE2_.SetOnlyShowGuideState
      L5_1 = true
      L6_1 = _UPVALUE3_.EGuideShowUIFlag
      L6_1 = L6_1.WaitMaskLoading
      L4_1(L5_1, L6_1)
    end
  end
  L4_1 = _UPVALUE2_.SetAndroidInputEnable
  L5_1 = false
  L4_1(L5_1)
  L4_1 = _UPVALUE2_._RealStartGuide
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L5_1 = _UPVALUE3_.EGuideEvent
    L5_1 = L5_1.evtGuideStart
    L6_1 = L5_1
    L5_1 = L5_1.Invoke
    L7_1 = L2_1
    L5_1(L6_1, L7_1)
  end
  return L4_1
end

-- Original source =?, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsBuildRegionExperience]
GuideLogic.IsBuildRegionExperience = function()
  local L0_1, L1_1
  L0_1 = BUILD_REGION_CN_EXPER
  if not L0_1 then
    L0_1 = BUILD_REGION_GLOBAL_EXPER
    if not L0_1 then
      L0_1 = BUILD_REGION_GA_EXPER
    end
  end
  return L0_1
end

-- Original source =?, lines 281-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DoStartStageGuide]
GuideLogic.DoStartStageGuide = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "DoStartStageGuide"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.CheckConstexprStartCondition
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_._DoStartStageGuideInternal
    L2_1 = A0_1
    return L1_1(L2_1)
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 289-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckConstexprStartCondition]
GuideLogic.CheckConstexprStartCondition = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L1_1 = L1_1.guideControlCfg
  L1_1 = L1_1[A0_1]
  if L1_1 then
    L2_1 = L1_1.bDisable
    if L2_1 then
      L2_1 = _UPVALUE1_
      L3_1 = "CheckConstexprStartCondition: guide stage config is disable by GuideControlConfig, guide stage id:"
      L4_1 = A0_1
      L2_1(L3_1, L4_1)
      L2_1 = false
      return L2_1
    end
  end
  L2_1 = _UPVALUE2_.TableGuideStageConfig
  L2_1 = L2_1[A0_1]
  if L2_1 then
    L3_1 = L2_1.IsUse
    if L3_1 then
      goto lbl_30
    end
  end
  L3_1 = _UPVALUE1_
  L4_1 = "CheckConstexprStartCondition: guide stage config is nil or not use, guide stage id:"
  L5_1 = A0_1
  L3_1(L4_1, L5_1)
  L3_1 = false
  do return L3_1 end
  ::lbl_30::
  L3_1 = Server
  L3_1 = L3_1.GuideServer
  L4_1 = L3_1
  L3_1 = L3_1.IsNeedSkipGuide
  L5_1 = A0_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "CheckConstexprStartCondition: server set skip this guide, guide stage id:"
    L5_1 = A0_1
    L3_1(L4_1, L5_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE3_.IsGuideBatchMatch
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = Module
    L3_1 = L3_1.Guide
    L3_1 = L3_1.Field
    L3_1 = L3_1.InvalidBatchGuideStageIdss
    L4_1 = L3_1
    L3_1 = L3_1.Get
    L3_1 = L3_1(L4_1)
    L4_1 = table
    L4_1 = L4_1.insert
    L5_1 = L3_1
    L6_1 = A0_1
    L4_1(L5_1, L6_1)
    L4_1 = false
    return L4_1
  end
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 320-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:AssertConstexprStartCondition]
GuideLogic.AssertConstexprStartCondition = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = TableGuideStageConfig
  L2_1 = L2_1[A0_1]
  L3_1 = _UPVALUE1_.assert
  L4_1 = L2_1 ~= nil
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.assert
  L4_1 = L2_1.IsUse
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.assert
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.GuideServer
  L5_1 = L4_1
  L4_1 = L4_1.IsNeedSkipGuide
  L6_1 = A0_1
  L4_1 = L4_1(L5_1, L6_1)
  L4_1 = not L4_1
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.assert
  L4_1 = _UPVALUE2_.IsGuideBatchMatch
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 331-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsCurrentModeValid]
GuideLogic.IsCurrentModeValid = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  if not A0_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = A0_1.ModeType
  L3_1 = _UPVALUE1_
  L4_1 = L3_1
  L3_1 = L3_1.Get
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.GetGamePlayerMode
  L4_1 = L4_1(L5_1)
  L6_1 = L3_1
  L5_1 = L3_1.GetGamePlayerSubMode
  L5_1 = L5_1(L6_1)
  L6_1 = _UPVALUE2_
  L7_1 = "IsCurrentModeValid modeType:"
  L8_1 = L2_1
  L9_1 = "cur gf:"
  L10_1 = L1_1
  L11_1 = "cur mode:"
  L12_1 = L4_1
  L13_1 = "cur sub mode:"
  L14_1 = L5_1
  L15_1 = "curGuideStage"
  L16_1 = A0_1.GuideStageId
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  L6_1 = EGameFlowStageType
  L6_1 = L6_1.LobbySOLChallenge
  L6_1 = L1_1 == L6_1
  if L6_1 then
    L7_1 = _UPVALUE3_.EGuideStageClientMode
    L7_1 = L7_1.SOLChallenge
    L7_1 = L2_1 & L7_1
    if L7_1 == 0 then
      L7_1 = false
      return L7_1
    end
  end
  L7_1 = _UPVALUE3_.EGuideStageClientMode
  L7_1 = L7_1.Arena
  L7_1 = L2_1 & L7_1
  if L7_1 == 0 then
    L8_1 = L3_1
    L7_1 = L3_1.IsArena
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L7_1 = false
      return L7_1
    end
  end
  if L2_1 ~= 0 then
    L7_1 = _UPVALUE3_.EGuideStageClientMode
    L7_1 = L7_1.None
    L7_1 = L2_1 & L7_1
    if L7_1 == 0 then
      goto lbl_76
    end
  end
  L7_1 = true
  do return L7_1 end
  ::lbl_76::
  if not (L1_1 and L4_1) or not L5_1 then
    L7_1 = _UPVALUE4_
    L8_1 = "gf or curMode or curSubMode is nil"
    L7_1(L8_1)
    L7_1 = false
    return L7_1
  end
  L7_1 = _UPVALUE3_.EGuideStageClientMode
  L7_1 = L7_1.StructTutorial
  L7_1 = L2_1 & L7_1
  if L7_1 ~= 0 then
    L7_1 = _UPVALUE5_.GamePlayMode_SafeHouse
    if L4_1 ~= L7_1 then
      L7_1 = _UPVALUE5_.GamePlayMode_SOL
      if L4_1 ~= L7_1 then
        goto lbl_100
      end
    end
    L7_1 = true
    return L7_1
  end
  ::lbl_100::
  L7_1 = _UPVALUE3_.EGuideStageClientMode
  L7_1 = L7_1.SOL
  L7_1 = L2_1 & L7_1
  if L7_1 ~= 0 then
    L7_1 = _UPVALUE5_.GamePlayMode_SafeHouse
    if L4_1 ~= L7_1 then
      L7_1 = _UPVALUE5_.GamePlayMode_SOL
      if L4_1 ~= L7_1 then
        goto lbl_113
      end
    end
    L7_1 = true
    return L7_1
  end
  ::lbl_113::
  L7_1 = _UPVALUE3_.EGuideStageClientMode
  L7_1 = L7_1.MP
  L7_1 = L2_1 & L7_1
  if L7_1 ~= 0 then
    L8_1 = L3_1
    L7_1 = L3_1.IsMPMode
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L7_1 = true
      return L7_1
    end
  end
  L7_1 = _UPVALUE3_.EGuideStageClientMode
  L7_1 = L7_1.Raid
  L7_1 = L2_1 & L7_1
  if L7_1 ~= 0 then
    L8_1 = L3_1
    L7_1 = L3_1.IsRaid
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L7_1 = true
      return L7_1
    end
  end
  L7_1 = _UPVALUE3_.EGuideStageClientMode
  L7_1 = L7_1.Arena
  L7_1 = L2_1 & L7_1
  if L7_1 ~= 0 then
    L8_1 = L3_1
    L7_1 = L3_1.IsArena
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L7_1 = true
      return L7_1
    end
  end
  L7_1 = _UPVALUE3_.EGuideStageClientMode
  L7_1 = L7_1.SOLChallenge
  L7_1 = L2_1 & L7_1
  if L7_1 ~= 0 and L6_1 then
    L7_1 = true
    return L7_1
  end
  L7_1 = false
  return L7_1
end

-- Original source =?, lines 421-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_OnGuideStageEnd]
GuideLogic.OnGuideStageEnd = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1.GuideStageId
  L3_1 = A0_1.IsNewPlayerGuide
  if L3_1 then
    L3_1 = Module
    L3_1 = L3_1.Guide
    L3_1 = L3_1.Field
    L3_1 = L3_1.waitPlayGuide
    if L2_1 == L3_1 then
      L3_1 = Module
      L3_1 = L3_1.Guide
      L3_1 = L3_1.Field
      L3_1.waitPlayGuide = nil
    end
    L3_1 = _UPVALUE1_._SendServerPassedGuide
    L4_1 = L2_1
    L3_1(L4_1)
    L3_1 = _UPVALUE1_.IsSolFailGuide
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = Server
      L3_1 = L3_1.GuideServer
      L4_1 = L3_1
      L3_1 = L3_1.SetGuideNotForceGuideEnd
      L5_1 = L2_1
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = _UPVALUE1_.DoStopAllGuide
  L3_1()
  L3_1 = _UPVALUE1_._RecordGuideStageInfo
  L4_1 = L2_1
  L5_1 = false
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE2_.EGuideEvent
  L3_1 = L3_1.evtGuideEnd
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = L2_1
  L6_1 = A1_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 443-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DoForceStartGuide]
GuideLogic.DoForceStartGuide = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "DoForceStartGuide"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_._RealStartGuide
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = _UPVALUE2_.EGuideEvent
    L2_1 = L2_1.evtGuideStart
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 465-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:TryStartNewPlayerGuideInFrontEnd]
GuideLogic.TryStartNewPlayerGuideInFrontEnd = function()
  local L0_1, L1_1
  L0_1 = GetNextNewPlayerGuideStage
  L0_1 = L0_1()
  if not L0_1 then
    return
  end
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L0_1 = L0_1.bSkipGuidePopWindowShow
  if L0_1 then
    return
  end
  L0_1 = _StartNewPlayerGuideInFrontEnd
  L0_1()
end

-- Original source =?, lines 507-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_StartNewPlayerGuideInFrontEnd]
GuideLogic.StartNewPlayerGuideInFrontEnd = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = IsGuiding
  L0_1 = L0_1()
  if L0_1 then
    return
  end
  L0_1 = IsNewPlayerGuideFinished
  L0_1 = L0_1()
  if L0_1 then
    return
  end
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.AccountServer
  L1_1 = L0_1
  L0_1 = L0_1.IsPlayerInGame
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = _UPVALUE1_.Facade
    L0_1 = L0_1.GameFlowManager
    L1_1 = L0_1
    L0_1 = L0_1.GetCurrentGameFlow
    L0_1 = L0_1(L1_1)
    L1_1 = _UPVALUE1_.EGameFlowStageType
    L1_1 = L1_1.Game
    if L0_1 ~= L1_1 then
      L0_1 = GetCurNewPlayerGuideStage
      L0_1 = L0_1()
      L1_1 = _UPVALUE2_.EGuideStage
      L1_1 = L1_1.newPlayerGuideStage1
      if L0_1 == L1_1 then
    end
    else
      function L0_1()
        local L0_2, L1_2
        
        L0_2 = _UPVALUE0_.Server
        L0_2 = L0_2.AccountServer
        L1_2 = L0_2
        L0_2 = L0_2.IsPlayerInGame
        L0_2 = L0_2(L1_2)
        if not L0_2 then
          L0_2 = TryStartNewPlayerGuideInFrontEnd
          L0_2()
        else
          L0_2 = _UPVALUE2_
          L1_2 = "AccountServer:IsPlayerInGame after refresh"
          L0_2(L1_2)
        end
      end
      
      L1_1 = _UPVALUE3_
      L2_1 = "AccountServer:IsPlayerInGame, refresh player state"
      L1_1(L2_1)
      L1_1 = _UPVALUE1_.Server
      L1_1 = L1_1.AccountServer
      L2_1 = L1_1
      L1_1 = L1_1.GetStateInfo
      L3_1 = L0_1
      L1_1(L2_1, L3_1)
      return
    end
  end
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.CheckMainFlowSOL
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentGameFlow
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L2_1(L3_1)
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  if not L0_1 then
    return
  end
  L0_1 = _UPVALUE1_.IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE1_.Server
    L0_1 = L0_1.GuideServer
    L0_1 = L0_1.FlagPCEnableGuideIn3dSafeHouse
    if L0_1 then
  end
  else
    L0_1 = IsInSubStage3dSafehouse
    L0_1 = L0_1()
    if not L0_1 then
      L0_1 = IsInSubStageRange
      L0_1 = L0_1()
      if not L0_1 then
        goto lbl_75
      end
    end
    L0_1 = _UPVALUE4_
    L1_1 = "_StartNewPlayerGuideInFrontEnd, sub stage cant begin guide"
    L0_1(L1_1)
    return
  end
  ::lbl_75::
  L0_1 = _UPVALUE1_.IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE1_.Server
    L0_1 = L0_1.GuideServer
    L0_1 = L0_1.FlagPCEnableGuideIn3dSafeHouse
    if L0_1 then
    else
      L0_1 = IsTopbarEnable
      L0_1 = L0_1()
      if not L0_1 then
        L0_1 = _UPVALUE3_
        L1_1 = "IsTopbarEnable, false"
        L0_1(L1_1)
        return
      end
    end
  else
    L0_1 = CheckSafeHouseIsTop
    L0_1 = L0_1()
    if not L0_1 then
      L0_1 = _UPVALUE3_
      L1_1 = "CheckSafeHouseIsTop, false"
      L0_1(L1_1)
      return
    end
  end
  L0_1 = {}
  L1_1 = GetCurReadyNewPlayerGuideStageList
  L1_1 = L1_1()
  L2_1 = #L1_1
  if L2_1 == 0 then
    return
  end
  L2_1 = _UPVALUE1_.ipairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = TryInsertIfMeetGuideStageStartCondition
    L8_1 = L0_1
    L9_1 = L6_1.GuideStageId
    L7_1(L8_1, L9_1)
  end
  L1_1 = -1
  L2_1 = nil
  L3_1 = _UPVALUE1_.ipairs
  L4_1 = L0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.Priority
    if L1_1 < L8_1 then
      L1_1 = L7_1.Priority
      L2_1 = L7_1
    end
  end
  L3_1 = _UPVALUE1_.IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = _UPVALUE1_.Server
    L3_1 = L3_1.GuideServer
    L3_1 = L3_1.FlagPCEnableGuideIn3dSafeHouse
    if L3_1 and L2_1 then
      L3_1 = L2_1.GuideStageId
      L4_1 = _UPVALUE2_.EGuideStage
      L4_1 = L4_1.newPlayerGuideStage3
      if L3_1 == L4_1 then
        L3_1 = _UPVALUE1_.Facade
        L3_1 = L3_1.GameFlowManager
        L4_1 = L3_1
        L3_1 = L3_1.GetCurrentSubStage
        L3_1 = L3_1(L4_1)
        L4_1 = _UPVALUE3_
        L5_1 = " newPlayerGuideStage3 precheck curSubStageId: "
        L6_1 = L3_1
        L4_1(L5_1, L6_1)
        L4_1 = _UPVALUE1_.ESubStage
        L4_1 = L4_1.None
        if L3_1 == L4_1 then
          return
        end
        L4_1 = IsInSubStage3dSafehouse
        L4_1 = L4_1()
        if not L4_1 then
          L4_1 = IsInSubStageRange
          L4_1 = L4_1()
          if not L4_1 then
            goto lbl_174
          end
        end
        L4_1 = _UPVALUE4_
        L5_1 = "_StartNewPlayerGuideInFrontEnd, sub stage cant begin guide, guide stage is:"
        L6_1 = L2_1.GuideStageId
        L4_1(L5_1, L6_1)
        do return end
        ::lbl_174::
        L4_1 = IsTopbarEnable
        L4_1 = L4_1()
        if not L4_1 then
          L4_1 = _UPVALUE3_
          L5_1 = "IsTopbarEnable, false"
          L4_1(L5_1)
          return
        end
      end
    end
  end
  L3_1 = _UPVALUE1_.hasdestroy
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE3_
    L4_1 = "no wait stage cfg, return"
    L3_1(L4_1)
    return
  end
  L3_1 = DoStartStageGuide
  L4_1 = L2_1.GuideStageId
  L3_1(L4_1)
end

-- Original source =?, lines 612-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsGuiding]
GuideLogic.IsGuiding = function()
  local L0_1, L1_1, L2_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L2_1 = L0_1
  L1_1 = L0_1.IsGuiding
  return L1_1(L2_1)
end

-- Original source =?, lines 617-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetMatchCount]
GuideLogic.GetMatchCount = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Server
  L1_1 = L1_1.GuideServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMatchCount
  L3_1 = A0_1
  return L1_1(L2_1, L3_1)
end

-- Original source =?, lines 621-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_RealStartGuide].<upvalue:origRealStart>
GuideLogic.RealStartGuide = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetGuideCfg
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "guide cfg is nil. error guide id:"
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE2_.DoStopAllGuide
    L3_1 = true
    L2_1(L3_1)
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE2_.IsGuiding
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE3_
    L3_1 = "_RealStartGuide is guiding:"
    L4_1 = Module
    L4_1 = L4_1.Guide
    L4_1 = L4_1.Field
    L5_1 = L4_1
    L4_1 = L4_1.GetCurGuideId
    L4_1 = L4_1(L5_1)
    L5_1 = " break it"
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE2_.DoStopAllGuide
    L3_1 = true
    L2_1(L3_1)
  end
  L2_1 = L1_1.GuideType
  L3_1 = require
  L4_1 = string
  L4_1 = L4_1.format
  L5_1 = "DFM.Business.Module.GuideModule.Data.GuideData%s"
  L6_1 = L2_1
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L4_1(L5_1, L6_1)
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  if not L3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "guideDataClass nil. error guide id:"
    L6_1 = A0_1
    L7_1 = "error guide Type:"
    L8_1 = L2_1
    L4_1(L5_1, L6_1, L7_1, L8_1)
    L4_1 = _UPVALUE2_.DoStopAllGuide
    L5_1 = true
    L4_1(L5_1)
    L4_1 = false
    return L4_1
  end
  L5_1 = L3_1
  L4_1 = L3_1.NewIns
  L6_1 = A0_1
  L7_1 = L1_1
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = Module
  L5_1 = L5_1.Guide
  L5_1 = L5_1.Field
  L6_1 = L5_1
  L5_1 = L5_1.SetCurGuideInfo
  L7_1 = A0_1
  L8_1 = L1_1
  L9_1 = L4_1
  L5_1(L6_1, L7_1, L8_1, L9_1)
  L5_1 = L1_1.GuideStageId
  L6_1 = Module
  L6_1 = L6_1.Guide
  L6_1 = L6_1.Field
  L6_1 = L6_1.waitPlayGuide
  if L5_1 == L6_1 then
    L5_1 = Module
    L5_1 = L5_1.Guide
    L5_1 = L5_1.Field
    L5_1.waitPlayGuide = nil
  end
  L5_1 = Facade
  L5_1 = L5_1.UIManager
  L6_1 = L5_1
  L5_1 = L5_1.DisableInput
  L7_1 = EInputChangeReason
  L7_1 = L7_1.BusinessPending
  L5_1(L6_1, L7_1)
  L5_1 = Module
  L5_1 = L5_1.Guide
  L5_1 = L5_1.Field
  L6_1 = L5_1
  L5_1 = L5_1.GetMainUI
  L5_1 = L5_1(L6_1)

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = _UPVALUE0_
    L2_2 = "_RealStartGuide"
    L3_2 = A0_1
    L4_2 = _UPVALUE2_
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = Module
    L1_2 = L1_2.Guide
    L1_2 = L1_2.Field
    L1_2 = L1_2.bLoadingGuideRes
    if L1_2 then
      L1_2 = _UPVALUE4_.SetOnlyShowGuideState
      L2_2 = false
      L3_2 = _UPVALUE5_.EGuideShowUIFlag
      L3_2 = L3_2.WaitMaskLoading
      L1_2(L2_2, L3_2)
      L1_2 = Module
      L1_2 = L1_2.Guide
      L1_2 = L1_2.Field
      L1_2.bLoadingGuideRes = false
    end
    L1_2 = hasdestroy
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = _UPVALUE6_
      L2_2 = "_RealStartGuide, main ui is nil after load"
      L3_2 = A0_1
      L4_2 = _UPVALUE2_
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = _UPVALUE4_.DoStopAllGuide
      L2_2 = true
      L1_2(L2_2)
      return
    end
    L2_2 = A0_2
    L1_2 = A0_2.SetVisibility
    L3_2 = ESlateVisibility
    L3_2 = L3_2.SelfHitTestInvisible
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2.Show
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.SetSwallowTouchState
    L3_2 = _UPVALUE7_.IsSwallowTouch
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE4_.IsGuideGMShow
    L1_2 = L1_2()
    if L1_2 then
      L1_2 = Module
      L1_2 = L1_2.Guide
      L1_2 = L1_2.Field
      L2_2 = L1_2
      L1_2 = L1_2.GetGmUIHandle
      L1_2 = L1_2(L2_2)
      L2_2 = hasdestroy
      L3_2 = L1_2
      L2_2 = L2_2(L3_2)
      if not L2_2 then
        L3_2 = L1_2
        L2_2 = L1_2.GetUIIns
        L2_2 = L2_2(L3_2)
        if L2_2 then
          L4_2 = L2_2
          L3_2 = L2_2.Show
          L3_2(L4_2)
          L4_2 = L2_2
          L3_2 = L2_2.UpdateGuideCfg
          L5_2 = _UPVALUE7_
          L3_2(L4_2, L5_2)
        end
        L3_2 = _UPVALUE8_
        L4_2 = "use old gm ui"
        L3_2(L4_2)
      else
        function L2_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3
          
          L1_3 = Facade
          L1_3 = L1_3.UIManager
          L2_3 = L1_3
          L1_3 = L1_3.SetZOrderInFrameRoot
          L3_3 = A0_3
          L4_3 = UILayer2ZOrder
          L5_3 = EUILayer
          L5_3 = L5_3.Mask
          L4_3 = L4_3[L5_3]
          L4_3 = L4_3 + 40
          L1_3(L2_3, L3_3, L4_3)
          L1_3 = _UPVALUE1_.IsGuiding
          L1_3 = L1_3()
          if not L1_3 then
            L2_3 = A0_3
            L1_3 = A0_3.Hide
            L1_3(L2_3)
          end
        end
        
        L3_2 = Facade
        L3_2 = L3_2.UIManager
        L4_2 = L3_2
        L3_2 = L3_2.AsyncShowUI
        L5_2 = UIName2ID
        L5_2 = L5_2.GuideGMUI
        L6_2 = L2_2
        L7_2 = nil
        L8_2 = _UPVALUE7_
        L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
        L4_2 = Module
        L4_2 = L4_2.Guide
        L4_2 = L4_2.Field
        L5_2 = L4_2
        L4_2 = L4_2.SetGmUIHandle
        L6_2 = L3_2
        L4_2(L5_2, L6_2)
        L4_2 = _UPVALUE8_
        L5_2 = "use new gm ui"
        L4_2(L5_2)
      end
    end
    L1_2 = _UPVALUE7_
    if L1_2 then
      L1_2 = _UPVALUE7_.IsLogStep
      if L1_2 then
        L1_2 = LogAnalysisTool
        L1_2 = L1_2.DoSendClientCommonEventLog
        L2_2 = _UPVALUE4_._GetStepStartLogId
        L3_2 = _UPVALUE7_.GuideId
        L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2)
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
      end
    end
    L1_2 = _UPVALUE9_
    L2_2 = L1_2
    L1_2 = L1_2.StartGuide
    L1_2(L2_2)
    L1_2 = _UPVALUE4_.UpdateHDInputState
    L1_2()
    L1_2 = Facade
    L1_2 = L1_2.UIManager
    L2_2 = L1_2
    L1_2 = L1_2.EnableInput
    L3_2 = EInputChangeReason
    L3_2 = L3_2.BusinessPending
    L1_2(L2_2, L3_2)
  end

  L7_1 = hasdestroy
  L8_1 = L5_1
  L7_1 = L7_1(L8_1)
  if L7_1 then
    L7_1 = _UPVALUE6_
    L8_1 = "wait load main ui"
    L9_1 = A0_1
    L10_1 = L2_1
    L7_1(L8_1, L9_1, L10_1)
    L7_1 = Module
    L7_1 = L7_1.Guide
    L7_1 = L7_1.Field
    L7_1.onMainUILoadFinishCallback = L6_1
    L7_1 = _UPVALUE2_._AddGuideMainUI
    L7_1()
  else
    L7_1 = L6_1
    L8_1 = L5_1
    L7_1(L8_1)
  end
  L7_1 = true
  return L7_1
end

-- Original source =?, lines 719-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DoEndGuide].<upvalue:origDoEndGuide>.<upvalue:origDoEndGuide>
GuideLogic.DoEndGuide = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetCurGuideId
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.GetStageIdByGuideId
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L4_1 = Module
  L4_1 = L4_1.Guide
  L4_1 = L4_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.GetGuideStageCfg
  L6_1 = L3_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = Module
  L5_1 = L5_1.Guide
  L5_1 = L5_1.Field
  L6_1 = L5_1
  L5_1 = L5_1.GetGuideCfg
  L7_1 = L2_1
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = _UPVALUE2_
  L7_1 = "DoEndGuide"
  L8_1 = L2_1
  L9_1 = A0_1
  L10_1 = A1_1
  L11_1 = L5_1 or L11_1
  if L5_1 then
    L11_1 = VersionUtil
    L11_1 = L11_1.IsShipping
    L11_1 = L11_1()
    L11_1 = not L11_1 and L11_1
  end
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
  if L5_1 then
    L6_1 = L5_1.IsLogStep
    if L6_1 then
      L6_1 = LogAnalysisTool
      L6_1 = L6_1.DoSendClientCommonEventLog
      L7_1 = _UPVALUE1_._GetStepEndLogId
      L8_1 = L5_1.GuideId
      L7_1, L8_1, L9_1, L10_1, L11_1 = L7_1(L8_1)
      L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
    end
  end
  L6_1 = _UPVALUE1_._HideGmUI
  L6_1()
  if not L5_1 then
    L6_1 = _UPVALUE3_
    L7_1 = "DoEndGuide, guide cfg is nil"
    L8_1 = L2_1
    L9_1 = L5_1
    L6_1(L7_1, L8_1, L9_1)
    return
  end
  L6_1 = _UPVALUE1_._RecordGuideInfo
  L7_1 = L2_1
  L8_1 = A0_1
  L6_1(L7_1, L8_1)
  L6_1 = _UPVALUE1_.IsEndGuideId
  L7_1 = A0_1
  L6_1 = L6_1(L7_1)
  if L6_1 then
    L6_1 = _UPVALUE1_._OnGuideStageEnd
    L7_1 = L4_1
    L6_1(L7_1)
    return
  else
    L6_1 = _UPVALUE1_.IsTempSkipGuideId
    L7_1 = A0_1
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L6_1 = _UPVALUE1_.DoStopAllGuide
      L6_1()
      L6_1 = table
      L6_1 = L6_1.contains
      L7_1 = _UPVALUE4_.NewPlayerGuideStageList
      L8_1 = L3_1
      L6_1 = L6_1(L7_1, L8_1)
      if L6_1 then
        L6_1 = Module
        L6_1 = L6_1.Guide
        L6_1 = L6_1.Field
        L7_1 = L6_1
        L6_1 = L6_1.ResetNewPlayerGuidePassed
        L6_1(L7_1)
      end
      return
    else
      L6_1 = _UPVALUE1_.IsEndGuideAndRemoveAutoPlayId
      L7_1 = A0_1
      L6_1 = L6_1(L7_1)
      if L6_1 then
        L6_1 = _UPVALUE1_.DoStopAllGuide
        L6_1()
        L6_1 = Module
        L6_1 = L6_1.Guide
        L6_1 = L6_1.Field
        L7_1 = L6_1
        L6_1 = L6_1.GetAutoPlayGuideInfoByStageId
        L8_1 = L3_1
        L9_1 = true
        L6_1 = L6_1(L7_1, L8_1, L9_1)
        L7_1 = _UPVALUE2_
        L8_1 = "on end guide and remove auto play"
        L9_1 = L3_1
        L10_1 = L6_1
        L7_1(L8_1, L9_1, L10_1)
        L7_1 = _UPVALUE1_._RefreshAutoPlayTimer
        L7_1()
        return
      else
        L6_1 = _UPVALUE1_.IsNextStageId
        L7_1 = A0_1
        L6_1 = L6_1(L7_1)
        if L6_1 then
          L6_1 = A0_1
          L7_1 = _UPVALUE1_._OnGuideStageEnd
          L8_1 = L4_1
          L9_1 = L6_1
          L7_1(L8_1, L9_1)
          return
        end
      end
    end
  end
  L6_1 = Module
  L6_1 = L6_1.Guide
  L6_1 = L6_1.Field
  L7_1 = L6_1
  L6_1 = L6_1.GetCurGuideData
  L6_1 = L6_1(L7_1)
  if L6_1 then
    L8_1 = L6_1
    L7_1 = L6_1.Release
    L7_1(L8_1)
  end
  L7_1 = Module
  L7_1 = L7_1.Guide
  L7_1 = L7_1.Field
  L8_1 = L7_1
  L7_1 = L7_1.SetCurGuideInfo
  L9_1 = nil
  L10_1 = nil
  L11_1 = nil
  L7_1(L8_1, L9_1, L10_1, L11_1)
  L7_1 = _UPVALUE1_.SetSwallowMainUIState
  L8_1 = false
  L7_1(L8_1)
  L7_1 = _UPVALUE1_._RealStartGuide
  L8_1 = A0_1
  L7_1(L8_1)
end

-- Original source =?, lines 785-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DoStopAllGuide].<upvalue:origDoStopAllGuide>.<upvalue:origDoStopAllGuide>
GuideLogic.DoStopAllGuide = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _ENV
  L2_1 = "DoStopAllGuide"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.SetAndroidInputEnable
  L2_1 = true
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurGuideData
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.Release
    L2_1(L3_1)
  end
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetMainUI
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.SetVisibility
    L5_1 = _UPVALUE2_.ESlateVisibility
    L5_1 = L5_1.Collapsed
    L3_1(L4_1, L5_1)
    L3_1 = _UPVALUE1_.SetSwallowMainUIState
    L4_1 = false
    L3_1(L4_1)
  end
  L3_1 = _UPVALUE2_.Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Field
  L5_1 = L3_1
  L4_1 = L3_1.ResetModifyVisibilityWidgets
  L6_1 = A0_1
  L4_1(L5_1, L6_1)
  L5_1 = L3_1
  L4_1 = L3_1.SetCurGuideInfo
  L6_1 = nil
  L7_1 = nil
  L8_1 = nil
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = _UPVALUE1_._HideGmUI
  L4_1()
  L5_1 = L3_1
  L4_1 = L3_1.SetInMovieTypeState
  L6_1 = false
  L4_1(L5_1, L6_1)
  L5_1 = L3_1
  L4_1 = L3_1.ResetFlagForOtherModule
  L4_1(L5_1)
  L4_1 = _UPVALUE1_.CloseGuideCutSceneUI
  L4_1()
  L4_1 = _UPVALUE1_.SetCameraNpcTalkEnable
  L5_1 = false
  L4_1(L5_1)
  L4_1 = _UPVALUE1_.UpdateHDInputState
  L4_1()
end

-- Original source =?, lines 816-824.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DoForceEndGuideStage]
GuideLogic.DoForceEndGuideStage = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "DoForceEndGuideStage"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_._HideGmUI
  L1_1()
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetGuideStageCfg
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE1_._OnGuideStageEnd
  L3_1 = L1_1
  L2_1(L3_1)
end

-- Original source =?, lines 826-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:StopReflowNewPlayerLoadingViewControl].<upvalue:(*no name)>
GuideLogic.StopReflowNewPlayerLoadingViewControl = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = GetGameLoadingManager
  L1_1 = _UPVALUE1_.GetGameInstance
  L1_1, L2_1, L3_1, L4_1, L5_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.SetCloseLoadingViewAfterLoading
    L3_1 = true
    L1_1(L2_1, L3_1)
    L2_1 = L0_1
    L1_1 = L0_1.ShutDownLoadingView
    L1_1(L2_1)
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.RemoveHUDState
    L3_1 = "GHS_LoadingHideAllHUD"
    L4_1 = false
    L5_1 = true
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.StopFakeLoadingTimer
    L1_1(L2_1)
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L1_1.bControlLoadingView = false
  else
    L1_1 = _UPVALUE2_
    L2_1 = "StopLoadingViewControl iReset fail, DFMGameLoadingManager is nil !!!"
    L1_1(L2_1)
  end
end

-- Original source =?, lines 840-847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:StopLoadingViewControl]
GuideLogic.StopLoadingViewControl = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L3_1 = L1_1
  L2_1 = L1_1.HasAnyGuideLoadingViewControl
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_
  L4_1 = "StopLoadingViewControl"
  L5_1 = A0_1
  L6_1 = "hasAny"
  L7_1 = L2_1
  L8_1 = "newPlayer"
  L9_1 = L1_1.bControlNewPlayerLoadingView
  L10_1 = "reflow"
  L11_1 = L1_1.bControlReflowLoadingView
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  if L2_1 then
    L3_1 = _UPVALUE2_
    L3_1()
  end
end

-- Original source =?, lines 849-858.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:StopNewPlayerLoadingViewControl]
GuideLogic.StopNewPlayerLoadingViewControl = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1.bControlNewPlayerLoadingView
  L2_1 = L2_1 == true
  L3_1 = L1_1.bControlReflowLoadingView
  L3_1 = L3_1 == true
  L4_1 = _UPVALUE1_
  L5_1 = "StopNewPlayerLoadingViewControl"
  L6_1 = A0_1
  L7_1 = "newPlayer"
  L8_1 = L2_1
  L9_1 = "reflow"
  L10_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  if L2_1 then
    L5_1 = L1_1
    L4_1 = L1_1.ClearNewPlayerLoadingViewControl
    L6_1 = "StopNewPlayerLoadingViewControl"
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE2_
    L4_1()
  end
end

-- Original source =?, lines 860-869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:StopReflowNewPlayerLoadingViewControl]
GuideLogic.StopReflowNewPlayerLoadingViewControl__L860_869 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1.bControlNewPlayerLoadingView
  L2_1 = L2_1 == true
  L3_1 = L1_1.bControlReflowLoadingView
  L3_1 = L3_1 == true
  L4_1 = _UPVALUE1_
  L5_1 = "StopReflowNewPlayerLoadingViewControl"
  L6_1 = A0_1
  L7_1 = "newPlayer:"
  L8_1 = L2_1
  L9_1 = "reflow:"
  L10_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  if L3_1 then
    L5_1 = L1_1
    L4_1 = L1_1.ClearReflowNewPlayerLoadingViewControl
    L6_1 = "StopReflowNewPlayerLoadingViewControl"
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE2_
    L4_1()
  end
end

-- Original source =?, lines 871-873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetAndroidInputEnable]
GuideLogic.SetAndroidInputEnable = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Module
  L1_1 = L1_1.CommonBar
  L2_1 = L1_1
  L1_1 = L1_1.SetAndroidInputEnable
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 880-882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_GetStepStartLogId]
GuideLogic.GetStepStartLogId = function(A0_1)
  local L1_1
  if A0_1 then
    L1_1 = 11000000 + A0_1
    if L1_1 then
      goto lbl_7
    end
  end
  L1_1 = 0
  ::lbl_7::
  return L1_1
end

-- Original source =?, lines 884-886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_GetStepEndLogId]
GuideLogic.GetStepEndLogId = function(A0_1)
  local L1_1
  if A0_1 then
    L1_1 = 12000000 + A0_1
    if L1_1 then
      goto lbl_7
    end
  end
  L1_1 = 0
  ::lbl_7::
  return L1_1
end

-- Original source =?, lines 890-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetStepExLogId]
GuideLogic.GetStepExLogId = function(A0_1, A1_1)
  local L2_1
  if A0_1 then
    L2_1 = 10 + A1_1
    L2_1 = L2_1 * 1000000.0
    L2_1 = L2_1 + A0_1
    if L2_1 then
      goto lbl_9
    end
  end
  L2_1 = 0
  ::lbl_9::
  return L2_1
end

-- Original source =?, lines 894-912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_AddGuideMainUI]
GuideLogic.AddGuideMainUI = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetMainUI
  L0_1 = L0_1(L1_1)
  L1_1 = hasdestroy
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_
  L3_1 = "_AddGuideMainUI"
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
  if not L1_1 then
    return
  end

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = Module
    L1_2 = L1_2.Guide
    L1_2 = L1_2.Field
    L2_2 = L1_2
    L1_2 = L1_2.SetMainUI
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2.SetVisibility
    L3_2 = ESlateVisibility
    L3_2 = L3_2.Collapsed
    L1_2(L2_2, L3_2)
    L1_2 = Module
    L1_2 = L1_2.Guide
    L1_2 = L1_2.Field
    L1_2 = L1_2.onMainUILoadFinishCallback
    if L1_2 then
      L1_2 = Module
      L1_2 = L1_2.Guide
      L1_2 = L1_2.Field
      L1_2 = L1_2.onMainUILoadFinishCallback
      L2_2 = A0_2
      L1_2(L2_2)
      L1_2 = Module
      L1_2 = L1_2.Guide
      L1_2 = L1_2.Field
      L1_2.onMainUILoadFinishCallback = nil
    end
  end

  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = UIName2ID
  L5_1 = L5_1.GuideMainUI
  L6_1 = L2_1
  L7_1 = nil
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  L4_1 = Module
  L4_1 = L4_1.Guide
  L4_1 = L4_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.SetMainUIHandle
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 914-935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_RecordGuideInfo]
GuideLogic.RecordGuideInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if A0_1 == nil then
    L2_1 = Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.GetCurGuideId
    L2_1 = L2_1(L3_1)
    A0_1 = L2_1
  end
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetGuideCfg
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "_RecordGuideInfo, guide cfg is nil"
    L5_1 = A0_1
    L6_1 = L2_1
    L3_1(L4_1, L5_1, L6_1)
    return
  end
  L3_1 = L2_1.GuideStageId
  L4_1 = tostring
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  L5_1 = L2_1.IsKeyStep
  if L5_1 then
    L5_1 = _UPVALUE2_._GetStageStepKey
    L5_1 = L5_1()
    L6_1 = Server
    L6_1 = L6_1.TipsRecordServer
    L7_1 = L6_1
    L6_1 = L6_1.GetMap
    L8_1 = L5_1
    L6_1 = L6_1(L7_1, L8_1)
    L7_1 = A0_1 % 1000
    L6_1[L4_1] = L7_1
    L7_1 = Server
    L7_1 = L7_1.TipsRecordServer
    L8_1 = L7_1
    L7_1 = L7_1.SetMap
    L9_1 = L5_1
    L10_1 = L6_1
    L7_1(L8_1, L9_1, L10_1)
  end
end

-- Original source =?, lines 938-1003.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_RecordGuideStageInfo]
GuideLogic.RecordGuideStageInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = assert
  L3_1 = A1_1 ~= nil
  L2_1(L3_1)
  if A0_1 == nil then
    L2_1 = _UPVALUE1_
    L3_1 = "RecordGuideStageInfo: stageId is nil"
    L2_1(L3_1)
    return
  end
  L2_1 = _UPVALUE2_.TableGuideStageConfig
  L2_1 = L2_1[A0_1]
  L3_1 = tostring
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  if not A1_1 then
    L4_1 = Server
    L4_1 = L4_1.TipsRecordServer
    L5_1 = L4_1
    L4_1 = L4_1.GetMap
    L6_1 = Server
    L6_1 = L6_1.TipsRecordServer
    L6_1 = L6_1.keys
    L6_1 = L6_1.GuideStageFinished
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = L4_1[L3_1]
    if L5_1 == nil then
      L4_1[L3_1] = 1
    else
      L5_1 = L4_1[L3_1]
      L5_1 = L5_1 + 1
      L4_1[L3_1] = L5_1
    end
    L5_1 = Server
    L5_1 = L5_1.TipsRecordServer
    L6_1 = L5_1
    L5_1 = L5_1.SetMap
    L7_1 = Server
    L7_1 = L7_1.TipsRecordServer
    L7_1 = L7_1.keys
    L7_1 = L7_1.GuideStageFinished
    L8_1 = L4_1
    L5_1(L6_1, L7_1, L8_1)
  end
  L4_1 = math
  L4_1 = L4_1.floor
  L5_1 = _UPVALUE3_.Get
  L6_1 = GetWorld
  L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L6_1()
  L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  L6_1 = L5_1
  L5_1 = L5_1.GetElapsedTime
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L5_1(L6_1)
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  L5_1 = Facade
  L5_1 = L5_1.ClockManager
  L6_1 = L5_1
  L5_1 = L5_1.GetLocalTimestamp
  L5_1 = L5_1(L6_1)
  L6_1 = L2_1.AutoPlayAgainCD
  if 0 < L6_1 then
    L6_1 = Module
    L6_1 = L6_1.Guide
    L6_1 = L6_1.Field
    L7_1 = L6_1
    L6_1 = L6_1.PushAutoPlayGuideInfo
    L8_1 = A0_1
    L9_1 = L4_1
    L10_1 = L2_1.AutoPlayAgainCD
    L10_1 = L4_1 + L10_1
    L6_1(L7_1, L8_1, L9_1, L10_1)
    L6_1 = _UPVALUE4_._RefreshAutoPlayTimer
    L6_1()
  end
  L6_1 = Server
  L6_1 = L6_1.TipsRecordServer
  L7_1 = L6_1
  L6_1 = L6_1.GetMap
  L8_1 = Server
  L8_1 = L8_1.TipsRecordServer
  L8_1 = L8_1.keys
  L8_1 = L8_1.GuideStageInGameInfo
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = L6_1[L3_1]
  L8_1 = Server
  L8_1 = L8_1.GuideServer
  L9_1 = L8_1
  L8_1 = L8_1.GetMatchCount
  L10_1 = MatchGameRule
  L10_1 = L10_1.SOLGameRule
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = 0
  if not L7_1 then
    if not A1_1 then
      L9_1 = 1
    end
  else
    L10_1 = StringUtil
    L10_1 = L10_1.Split
    L11_1 = L7_1
    L12_1 = "|"
    L10_1 = L10_1(L11_1, L12_1)
    L11_1 = tonumber
    L12_1 = L10_1[1]
    L11_1 = L11_1(L12_1)
    if not L11_1 then
      L11_1 = 0
    end
    L12_1 = tonumber
    L13_1 = L10_1[3]
    L12_1 = L12_1(L13_1)
    if not L12_1 then
      L12_1 = 0
    end
    if L8_1 == L11_1 then
      L9_1 = L12_1 or L9_1
      if not A1_1 or not L12_1 then
        L9_1 = L12_1 + 1
      end
    elseif not A1_1 then
      L9_1 = 1
    end
  end
  L10_1 = string
  L10_1 = L10_1.format
  L11_1 = "%s|%s|%s|%s"
  L12_1 = L8_1
  L13_1 = L4_1
  L14_1 = L9_1
  L15_1 = L5_1
  L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1)
  L6_1[L3_1] = L10_1
  L10_1 = Server
  L10_1 = L10_1.TipsRecordServer
  L11_1 = L10_1
  L10_1 = L10_1.SetMap
  L12_1 = Server
  L12_1 = L12_1.TipsRecordServer
  L12_1 = L12_1.keys
  L12_1 = L12_1.GuideStageInGameInfo
  L13_1 = L6_1
  L10_1(L11_1, L12_1, L13_1)
end

-- Original source =?, lines 1005-1007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_GetStageStepKey]
GuideLogic.GetStageStepKey = function()
  local L0_1, L1_1
  L0_1 = IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = Server
    L0_1 = L0_1.TipsRecordServer
    L0_1 = L0_1.keys
    L0_1 = L0_1.GuideStageStepHD
    if L0_1 then
      goto lbl_15
    end
  end
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L0_1 = L0_1.keys
  L0_1 = L0_1.GuideStageStep
  ::lbl_15::
  return L0_1
end

-- Original source =?, lines 1010-1040.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetStageRecordInfo]
GuideLogic.GetStageRecordInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L1_1.bInSameMatch = false
  L1_1.lastGameCount = 0
  L1_1.lastElapsedTime = 0
  L1_1.stageEndCount = 0
  L1_1.timeStamp = 0
  L2_1 = tostring
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L4_1 = L3_1
  L3_1 = L3_1.GetMap
  L5_1 = Server
  L5_1 = L5_1.TipsRecordServer
  L5_1 = L5_1.keys
  L5_1 = L5_1.GuideStageInGameInfo
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = L3_1[L2_1]
  L5_1 = _UPVALUE1_
  L6_1 = "_GetStageLastTimeInGame:"
  L7_1 = L2_1
  L8_1 = L4_1
  L5_1(L6_1, L7_1, L8_1)
  if not L4_1 then
    return L1_1
  end
  L5_1 = StringUtil
  L5_1 = L5_1.StringSplit
  L6_1 = L4_1
  L7_1 = "|"
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = tonumber
  L7_1 = L5_1[1]
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    L6_1 = 0
  end
  L1_1.lastGameCount = L6_1
  L6_1 = L1_1.lastGameCount
  L7_1 = Server
  L7_1 = L7_1.GuideServer
  L8_1 = L7_1
  L7_1 = L7_1.GetMatchCount
  L9_1 = MatchGameRule
  L9_1 = L9_1.SOLGameRule
  L7_1 = L7_1(L8_1, L9_1)
  L6_1 = L6_1 == L7_1
  L1_1.bInSameMatch = L6_1
  L6_1 = L1_1.bInSameMatch
  if not L6_1 then
    L6_1 = tonumber
    L7_1 = L5_1[2]
    L6_1 = L6_1(L7_1)
    if not L6_1 then
      L6_1 = 0
    end
    L1_1.lastElapsedTime = L6_1
  end
  L6_1 = tonumber
  L7_1 = L5_1[3]
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    L6_1 = 0
  end
  L1_1.stageEndCount = L6_1
  L6_1 = tonumber
  L7_1 = L5_1[4]
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    L6_1 = 0
  end
  L1_1.timeStamp = L6_1
  return L1_1
end

-- Original source =?, lines 1050-1064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_GetStageLastElapsedTimeInGame]
GuideLogic.GetStageLastElapsedTimeInGame = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  if A0_1 == nil then
    L1_1 = _ENV
    L2_1 = "_GetStageLastTimeInGame: stageId is nil"
    L1_1(L2_1)
    return
  end
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMap
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.GuideStageInGameInfo
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE1_.tostring
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  L3_1 = L1_1[L2_1]
  L4_1 = _UPVALUE2_
  L5_1 = "_GetStageLastTimeInGame:"
  L6_1 = A0_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
  if not L3_1 then
    L4_1 = 0
    return L4_1
  end
  L4_1 = _UPVALUE1_.StringUtil
  L4_1 = L4_1.Split
  L5_1 = L3_1
  L6_1 = "|"
  L4_1, L5_1 = L4_1(L5_1, L6_1)
  L6_1 = _UPVALUE1_.tonumber
  L7_1 = L4_1
  L6_1 = L6_1(L7_1)
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.GuideServer
  L8_1 = L7_1
  L7_1 = L7_1.GetMatchCount
  L9_1 = _UPVALUE1_.MatchGameRule
  L9_1 = L9_1.SOLGameRule
  L7_1 = L7_1(L8_1, L9_1)
  if L6_1 ~= L7_1 then
    L6_1 = 0
    return L6_1
  end
  L6_1 = _UPVALUE1_.tonumber
  L7_1 = L5_1
  return L6_1(L7_1)
end

-- Original source =?, lines 1066-1083.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_GetAllStageRecordInfo]
GuideLogic.GetAllStageRecordInfo = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L1_1 = L0_1
  L0_1 = L0_1.GetMap
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.keys
  L2_1 = L2_1.GuideStageInGameInfo
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = {}
  L2_1 = pairs
  L3_1 = L0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = StringUtil
    L7_1 = L7_1.Split
    L8_1 = L6_1
    L9_1 = "|"
    L7_1, L8_1, L9_1 = L7_1(L8_1, L9_1)
    L10_1 = tonumber
    L11_1 = L7_1
    L10_1 = L10_1(L11_1)
    L11_1 = Server
    L11_1 = L11_1.GuideServer
    L12_1 = L11_1
    L11_1 = L11_1.GetMatchCount
    L13_1 = MatchGameRule
    L13_1 = L13_1.SOLGameRule
    L11_1 = L11_1(L12_1, L13_1)
    if L10_1 == L11_1 then
      L10_1 = table
      L10_1 = L10_1.insert
      L11_1 = L1_1
      L12_1 = {}
      L13_1 = tonumber
      L14_1 = L5_1
      L13_1 = L13_1(L14_1)
      L12_1.stageId = L13_1
      L13_1 = tonumber
      L14_1 = L8_1
      L13_1 = L13_1(L14_1)
      L12_1.lastTime = L13_1
      L13_1 = tonumber
      L14_1 = L9_1
      L13_1 = L13_1(L14_1)
      L12_1.lastStageEndCount = L13_1
      L10_1(L11_1, L12_1)
      L10_1 = _UPVALUE1_
      L11_1 = "GetAllStageAutoPlayInfoInGame:"
      L12_1 = L5_1
      L13_1 = L6_1
      L14_1 = L8_1
      L15_1 = L9_1
      L10_1(L11_1, L12_1, L13_1, L14_1, L15_1)
    end
  end
  return L1_1
end

-- Original source =?, lines 1086-1095.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:InitAutoPlayGuideInfo]
GuideLogic.InitAutoPlayGuideInfo = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L0_1 = _GetAllStageRecordInfo
  L0_1 = L0_1()
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = _UPVALUE1_.ipairs
  L3_1 = L0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE2_.TableGuideStageConfig
    L8_1 = L6_1.stageId
    L7_1 = L7_1[L8_1]
    L9_1 = L1_1
    L8_1 = L1_1.PushAutoPlayGuideInfo
    L10_1 = L6_1.stageId
    L11_1 = L6_1.lastTime
    L12_1 = L6_1.lastTime
    L13_1 = L7_1.AutoPlayAgainCD
    L12_1 = L12_1 + L13_1
    L8_1(L9_1, L10_1, L11_1, L12_1)
  end
  L2_1 = _RefreshAutoPlayTimer
  L2_1()
end

-- Original source =?, lines 1097-1100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:ClearAutoPlayGuideInfo]
GuideLogic.ClearAutoPlayGuideInfo = function()
  local L0_1, L1_1
  L0_1 = _ClearAutoPlayTimer
  L0_1()
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.CleanAutoPlayInfo
  L0_1(L1_1)
end

-- Original source =?, lines 1103-1113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_RefreshAutoPlayTimer]
GuideLogic.RefreshAutoPlayTimer = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = _ClearAutoPlayTimer
  L0_1()
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetFirstAutoPlayGuideInfo
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L1_1 = _UPVALUE2_.Get
    L2_1 = _UPVALUE1_.GetWorld
    L2_1, L3_1, L4_1, L5_1, L6_1, L7_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
    L3_1 = L1_1
    L2_1 = L1_1.GetElapsedTime
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE3_
    L4_1 = "_RefreshAutoPlayTimer, time"
    L5_1 = _UPVALUE1_.math
    L5_1 = L5_1.max
    L6_1 = L0_1.nextTime
    L6_1 = L6_1 - L2_1
    L7_1 = 1
    L5_1 = L5_1(L6_1, L7_1)
    L6_1 = L0_1.stageId
    L3_1(L4_1, L5_1, L6_1)
    L3_1 = _UPVALUE1_.Timer
    L3_1 = L3_1.DelayCall
    L4_1 = _UPVALUE1_.math
    L4_1 = L4_1.max
    L5_1 = L0_1.nextTime
    L5_1 = L5_1 - L2_1
    L6_1 = 1
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = _TryAutoPlayGuideAgain
    L3_1 = L3_1(L4_1, L5_1)
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.Guide
    L4_1 = L4_1.Field
    L4_1.guideAutoPlayTimer = L3_1
  end
end

-- Original source =?, lines 1115-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_ClearAutoPlayTimer]
GuideLogic.ClearAutoPlayTimer = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.CleanAutoPlayTimer
  L0_1(L1_1)
end

-- Original source =?, lines 1119-1145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_TryAutoPlayGuideAgain]
GuideLogic.TryAutoPlayGuideAgain = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetFirstAutoPlayGuideInfo
  L2_1 = true
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = false
  if L0_1 then
    L2_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
    L3_1 = L0_1.stageId
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = _UPVALUE1_.DoStartStageGuide
      L3_1 = L0_1.stageId
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L1_1 = true
      end
    end
  end
  if L0_1 and not L1_1 then
    L2_1 = Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L2_1 = L2_1.bInCombat
    if not L2_1 then
      L2_1 = _UPVALUE2_.Get
      L3_1 = GetWorld
      L3_1, L4_1, L5_1, L6_1, L7_1, L8_1 = L3_1()
      L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
      L4_1 = L2_1
      L3_1 = L2_1.GetElapsedTime
      L3_1 = L3_1(L4_1)
      L4_1 = L0_1.nextTime
      if L3_1 > L4_1 then
        L4_1 = _UPVALUE1_._GetStageLastElapsedTimeInGame
        L5_1 = L0_1.stageId
        L4_1 = L4_1(L5_1)
        L5_1 = L0_1.nextTime
        L6_1 = L0_1.lastTime
        L5_1 = L5_1 - L6_1
        L5_1 = L5_1 + L4_1
        L0_1.nextTime = L5_1
        L0_1.lastTime = L4_1
      end
      L4_1 = Module
      L4_1 = L4_1.Guide
      L4_1 = L4_1.Field
      L5_1 = L4_1
      L4_1 = L4_1.PushAutoPlayGuideInfo
      L6_1 = L0_1.stageId
      L7_1 = L0_1.lastTime
      L8_1 = L0_1.nextTime
      L4_1(L5_1, L6_1, L7_1, L8_1)
    end
  end
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1.guideAutoPlayTimer = nil
  L2_1 = _UPVALUE1_._RefreshAutoPlayTimer
  L2_1()
end

-- Original source =?, lines 1152-1196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:TryRestartGuide]
GuideLogic.TryRestartGuide = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _ENV
  L2_1 = "TryRestartGuide"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.CheckMainFlowSOL
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.GetCurrentGameFlow
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1 = L3_1(L4_1)
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  if not L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "TryRestartGuide fail, not in safehouse"
    L1_1(L2_1)
    return
  end
  L1_1 = nil
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L4_1 = L2_1
  L3_1 = L2_1.GetCurGuideId
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L5_1 = L2_1
    L4_1 = L2_1.GetGuideCfg
    L6_1 = L3_1
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = L4_1.GuideStageId
    L6_1 = _UPVALUE1_.table
    L6_1 = L6_1.contains
    L7_1 = _UPVALUE3_.NewPlayerGuideStageList
    L8_1 = L5_1
    L6_1 = L6_1(L7_1, L8_1)
    if L6_1 then
      L1_1 = L5_1
    else
    end
  end
  L4_1 = _ENV
  L5_1 = "TryRestartGuide try restart stage id:"
  L6_1 = L1_1
  L4_1(L5_1, L6_1)
  if L1_1 then
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.Guide
    L5_1 = L4_1
    L4_1 = L4_1.StopAllGuide
    L4_1(L5_1)
    L4_1 = _UPVALUE1_.Facade
    L4_1 = L4_1.GameFlowManager
    L5_1 = L4_1
    L4_1 = L4_1.CheckMainFlowSOL
    L6_1 = _UPVALUE1_.Facade
    L6_1 = L6_1.GameFlowManager
    L7_1 = L6_1
    L6_1 = L6_1.GetCurrentGameFlow
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
    if L4_1 then
      L4_1 = _UPVALUE1_.Facade
      L4_1 = L4_1.UIManager
      L5_1 = L4_1
      L4_1 = L4_1.GetStackUIByUINavId
      L6_1 = _UPVALUE1_.UIName2ID
      L6_1 = L6_1.StarLinkView
      L4_1 = L4_1(L5_1, L6_1)
      if L4_1 then
        L5_1 = _UPVALUE1_.Module
        L5_1 = L5_1.CommonBar
        L6_1 = L5_1
        L5_1 = L5_1.SetUseStarAppState
        L7_1 = false
        L8_1 = false
        L5_1(L6_1, L7_1, L8_1)
      end
    end
    L4_1 = _UPVALUE1_.Facade
    L4_1 = L4_1.UIManager
    L5_1 = L4_1
    L4_1 = L4_1.PopAllUI
    L6_1 = true
    L7_1 = false
    L8_1 = _UPVALUE1_.MapPopAllUIReason2Str
    L8_1 = L8_1.RestartGuideToLobby
    L4_1(L5_1, L6_1, L7_1, L8_1)
    L4_1 = _UPVALUE1_.Facade
    L4_1 = L4_1.UIManager
    L5_1 = L4_1
    L4_1 = L4_1.CloseAllPopUI
    L4_1(L5_1)
    L4_1 = _UPVALUE1_.Server
    L4_1 = L4_1.GameModeServer
    L6_1 = L4_1
    L5_1 = L4_1.SetMatchMode
    L8_1 = L4_1
    L7_1 = L4_1.GetUnknownGameMode
    L7_1, L8_1 = L7_1(L8_1)
    L5_1(L6_1, L7_1, L8_1)
    L6_1 = L4_1
    L5_1 = L4_1.SetMatchModes
    L7_1 = {}
    L5_1(L6_1, L7_1)
    L5_1 = _UPVALUE1_.Module
    L5_1 = L5_1.ArmedForce
    L6_1 = L5_1
    L5_1 = L5_1.HasOutfitFlowFlag
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = _UPVALUE1_.Module
      L5_1 = L5_1.ArmedForce
      L6_1 = L5_1
      L5_1 = L5_1.ClearOutfitFlowFlag
      L5_1(L6_1)
    end
    L5_1 = _UPVALUE1_.Module
    L5_1 = L5_1.Guide
    L6_1 = L5_1
    L5_1 = L5_1.StartStageGuide
    L7_1 = L1_1
    L5_1(L6_1, L7_1)
  end
end

-- Original source =?, lines 1198-1207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetSwallowMainUIState]
GuideLogic.SetSwallowMainUIState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetMainUI
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L2_1.SetSwallowTouchState
    if L3_1 then
      L4_1 = L2_1
      L3_1 = L2_1.SetSwallowTouchState
      L5_1 = A0_1
      L6_1 = A1_1
      L3_1(L4_1, L5_1, L6_1)
    else
      L3_1 = _UPVALUE1_
      L4_1 = "mainUI.SetSwallowTouchState is nill!"
      L3_1(L4_1)
    end
  end
end

-- Original source =?, lines 1210-1212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_SendServerPassedGuide]
GuideLogic.SendServerPassedGuide = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Server
  L1_1 = L1_1.GuideServer
  L2_1 = L1_1
  L1_1 = L1_1.SetGuidePassed
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1215-1217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetNextNewPlayerGuideStage]
GuideLogic.GetNextNewPlayerGuideStage = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L0_1 = L0_1.waitPlayGuide
  return L0_1
end

-- Original source =?, lines 1219-1221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetStageIdByGuideId]
GuideLogic.GetStageIdByGuideId = function(A0_1)
  local L1_1
  L1_1 = A0_1 // 1000
  return L1_1
end

-- Original source =?, lines 1224-1226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsEndGuideId]
GuideLogic.IsEndGuideId = function(A0_1)
  local L1_1
  L1_1 = A0_1 == -1 or A0_1 == 0
  return L1_1
end

-- Original source =?, lines 1229-1231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsTempSkipGuideId]
GuideLogic.IsTempSkipGuideId = function(A0_1)
  local L1_1
  L1_1 = A0_1 == -2
  return L1_1
end

-- Original source =?, lines 1234-1236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsEndGuideAndRemoveAutoPlayId]
GuideLogic.IsEndGuideAndRemoveAutoPlayId = function(A0_1)
  local L1_1
  L1_1 = A0_1 == -3
  return L1_1
end

-- Original source =?, lines 1239-1241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsEndGuideAndRepushAutoPlayId]
GuideLogic.IsEndGuideAndRepushAutoPlayId = function(A0_1)
  local L1_1
  L1_1 = A0_1 == -4
  return L1_1
end

-- Original source =?, lines 1244-1246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsNextStageId]
GuideLogic.IsNextStageId = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1 or nil
  if A0_1 then
    L1_1 = GetStageIdByGuideId
    L2_1 = A0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1 == 0
  end
  return L1_1
end

-- Original source =?, lines 1249-1251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsInPauseState]
GuideLogic.IsInPauseState = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.IsStatePause
  return L0_1(L1_1)
end

-- Original source =?, lines 1253-1256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetGuideStageFinishCount]
GuideLogic.GetGuideStageFinishCount = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMap
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.GuideStageFinished
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = tostring
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  L2_1 = L1_1[L2_1]
  if not L2_1 then
    L2_1 = 0
  end
  return L2_1
end

-- Original source =?, lines 1258-1260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:AddGuideWidgetProxy]
GuideLogic.AddGuideWidgetProxy = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.AddProxyWidget
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1262-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:RemoveGuideWidgetProxy]
GuideLogic.RemoveGuideWidgetProxy = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.RemoveProxyWidget
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1266-1271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_HideGmUI]
GuideLogic.HideGmUI = function()
  local L0_1, L1_1, L2_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetGmUIHandle
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.GetUIIns
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L2_1 = L0_1
      L1_1 = L0_1.GetUIIns
      L1_1 = L1_1(L2_1)
      L2_1 = L1_1
      L1_1 = L1_1.Hide
      L1_1(L2_1)
    end
  end
end

-- Original source =?, lines 1273-1283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CloseGmUI]
GuideLogic.CloseGmUI = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetGmUIHandle
  L0_1 = L0_1(L1_1)
  L1_1 = hasdestroy
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.CloseUIByHandle
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
    L1_1 = Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.SetGmUIHandle
    L3_1 = nil
    L1_1(L2_1, L3_1)
  else
    L1_1 = _UPVALUE1_
    L2_1 = "GuideLogic.CloseGmUI"
    L3_1 = "gmHandle is destroyed"
    L1_1(L2_1, L3_1)
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.CloseUIByHandle
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
    L1_1 = Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.SetGmUIHandle
    L3_1 = nil
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 1285-1294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:ShowGuideCutSceneUI]
GuideLogic.ShowGuideCutSceneUI = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.IsStatePause
  L0_1 = L0_1(L1_1)
  if L0_1 then
    return
  end
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetCutSceneUIHandle
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    L1_1 = _UPVALUE1_.SetOnlyShowGuideState
    L2_1 = true
    L3_1 = _UPVALUE2_.EGuideShowUIFlag
    L3_1 = L3_1.OnlyGuiding
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 1296-1303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CloseGuideCutSceneUI]
GuideLogic.CloseGuideCutSceneUI = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetCutSceneUIHandle
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.CloseUIByHandle
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
  end
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.SetCutSceneUIHandle
  L3_1 = nil
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.SetOnlyShowGuideState
  L2_1 = false
  L3_1 = _UPVALUE2_.EGuideShowUIFlag
  L3_1 = L3_1.OnlyGuiding
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1305-1309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetCameraNpcTalkEnable]
GuideLogic.SetCameraNpcTalkEnable = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = GetPlayerCharacter
  L2_1 = _UPVALUE1_.GetWorld
  L2_1 = L2_1()
  L3_1 = 0
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    return
  end
  L2_1 = L1_1.Blackboard
  L2_1 = L2_1.CameraMode
  L2_1 = L2_1.TPPSpringArmComponent
  L3_1 = L2_1
  L2_1 = L2_1.SetCameraModeToNpcTalk
  L4_1 = A0_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1313-1320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetOnlyShowGuideState]
GuideLogic.SetOnlyShowGuideState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = _UPVALUE1_.EGuideShowUIFlag
  L4_1 = L4_1.OnlyGuiding
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  if A0_1 then
    L2_1 = Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.AddFlagShowUI
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  else
    L2_1 = Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.RemoveFlagShowUI
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 1322-1334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetWaitSettlementState]
GuideLogic.SetWaitSettlementState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = true
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1.bWaitSettlementInFrontEnd = A0_1
  L2_1 = _UPVALUE1_.IsNewPlayerGuideFinished
  L2_1 = L2_1()
  if L2_1 then
    return
  end
  if L1_1 then
    return
  end
  if A0_1 then
    L2_1 = Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.AddFlagShowUI
    L4_1 = _UPVALUE2_.EGuideShowUIFlag
    L4_1 = L4_1.WaitSettlement
    L2_1(L3_1, L4_1)
  else
    L2_1 = Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.RemoveFlagShowUI
    L4_1 = _UPVALUE2_.EGuideShowUIFlag
    L4_1 = L4_1.WaitSettlement
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 1336-1339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsCurInMovieType]
GuideLogic.IsCurInMovieType = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetCutSceneUIHandle
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1 ~= nil
  return L1_1
end

-- Original source =?, lines 1341-1344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetCurTime]
GuideLogic.GetCurTime = function()
  local L0_1, L1_1, L2_1
  L0_1 = Get
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1)
  L2_1 = L0_1
  L1_1 = L0_1.GetElapsedTime
  return L1_1(L2_1)
end

-- Original source =?, lines 1348-1353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsMinimapExist]
GuideLogic.IsMinimapExist = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = 37
  L1_1 = TableGuideWidgetConfig
  L1_1 = L1_1[L0_1]
  L2_1 = _UPVALUE1_.GetWidgetByConfig
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_.hasdestroy
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L3_1 = not L3_1
  return L3_1
end

-- Original source =?, lines 1356-1365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetLeftTime]
GuideLogic.GetLeftTime = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = GetGameState
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  if not L0_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "GetLeftTime: gs is nil"
    L1_1(L2_1)
    L1_1 = nil
    return L1_1
  end
  L2_1 = L0_1
  L1_1 = L0_1.GetServerWorldTimeSeconds
  L1_1 = L1_1(L2_1)
  L2_1 = L0_1.MaxMatchDuration
  L3_1 = L0_1.MatchStartTime
  L3_1 = L1_1 - L3_1
  L2_1 = L2_1 - L3_1
  L3_1 = L0_1.ScavConnectJumpTime
  L2_1 = L2_1 - L3_1
  return L2_1
end

-- Original source =?, lines 1370-1439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:TryStartTimerForGuideInGame]
GuideLogic.TryStartTimerForGuideInGame = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L0_1 = StopTimerForGuideInGame
  L0_1()
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Config
  L0_1 = L0_1.EGuideStage
  L0_1 = L0_1.solScriptMatch_RemindEscape
  L1_1 = _UPVALUE2_.IsInTestMap
  L1_1 = L1_1()
  L2_1 = CheckMeetGuideStageStartCondition
  L3_1 = L0_1
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE3_
  L4_1 = "TryStartTimerForGuideInGame"
  L5_1 = L1_1
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
  if not L1_1 and not L2_1 then
    L3_1 = _UPVALUE3_
    L4_1 = "solScriptMatch_RemindEscape completed"
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE4_
  L4_1 = nil

  function L5_1()
    local L0_2, L1_2, L2_2
    L0_2 = _UPVALUE0_.Module
    L0_2 = L0_2.Guide
    L0_2 = L0_2.Field
    L0_2 = L0_2.timerForGuideInGameList
    L0_2 = L0_2["12mins"]
    if L0_2 ~= nil then
      L1_2 = _UPVALUE0_.Timer
      L1_2 = L1_2.CancelDelay
      L2_2 = L0_2
      L1_2(L2_2)
    end
  end

  function L6_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
    L0_2 = GetLeftTime
    L0_2 = L0_2()
    if not L0_2 or L0_2 <= 0 then
      return
    end
    L1_2 = _UPVALUE1_
    L1_2 = L0_2 - L1_2
    if 5 < L1_2 then
      return
    end
    if L1_2 < -5 then
      L2_2 = _UPVALUE2_
      L3_2 = "TryStartTimerForGuideInGame: missed 12-min window, stop timer "
      L4_2 = L0_2
      L5_2 = L1_2
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = _UPVALUE3_
      L2_2()
    end
    L2_2 = _UPVALUE2_
    L3_2 = "TryStartTimerForGuideInGame: hit 12-min reminder"
    L4_2 = L0_2
    L5_2 = L1_2
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = _UPVALUE5_.Timer
    L2_2 = L2_2.DelayCallSomeTimes
    L3_2 = 0.4
    L4_2 = 25
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L0_3 = GetLeftTime
      L0_3 = L0_3()
      if not L0_3 then
        L1_3 = _UPVALUE1_
        L2_3 = "highResolutionTimer: leftTime is nil"
        L1_3(L2_3)
        return
      end
      L1_3 = _UPVALUE2_
      L1_3 = L0_3 - L1_3
      if L1_3 < 1 then
        L2_3 = CheckMeetGuideStageStartCondition
        L3_3 = L0_1
        L2_3 = L2_3(L3_3)
        if L2_3 then
          L2_3 = IsMinimapExist
          L2_3 = L2_3()
          if L2_3 then
            L3_3 = TryStartGuideStage
            L4_3 = {}
            L5_3 = _UPVALUE4_.TableGuideStageConfig
            L6_3 = L0_1
            L5_3 = L5_3[L6_3]
            L4_3[1] = L5_3
            L3_3(L4_3)
          end
        end
      end
    end
    
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    _UPVALUE4_ = L2_2
    L2_2 = _UPVALUE3_
    L2_2()
  end

  L7_1 = _UPVALUE1_.Module
  L7_1 = L7_1.Guide
  L7_1 = L7_1.Field
  L8_1 = _UPVALUE1_.Module
  L8_1 = L8_1.Guide
  L8_1 = L8_1.Field
  L8_1 = L8_1.timerForGuideInGameList
  if not L8_1 then
    L8_1 = {}
  end
  L7_1.timerForGuideInGameList = L8_1
  L7_1 = L5_1
  L7_1()
  L7_1 = _UPVALUE1_.Timer
  L7_1 = L7_1.DelayCallSomeTimes
  L8_1 = _UPVALUE7_
  L9_1 = 0
  L10_1 = L6_1
  L7_1 = L7_1(L8_1, L9_1, L10_1)
  L8_1 = _UPVALUE1_.Module
  L8_1 = L8_1.Guide
  L8_1 = L8_1.Field
  L8_1 = L8_1.timerForGuideInGameList
  L8_1["12mins"] = L7_1
  L8_1 = _UPVALUE3_
  L9_1 = "TryStartTimerForGuideInGame: escape 12-min reminder timer started, interval="
  L10_1 = _UPVALUE7_
  L8_1(L9_1, L10_1)
end

-- Original source =?, lines 1441-1450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:StopTimerForGuideInGame]
GuideLogic.StopTimerForGuideInGame = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = _ENV
  L1_1 = "StopTimerForGuideInGame"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L0_1 = L0_1.timerForGuideInGameList
  if L0_1 then
    L0_1 = _UPVALUE1_.pairs
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L1_1 = L1_1.timerForGuideInGameList
    L0_1, L1_1, L2_1 = L0_1(L1_1)
    for L3_1, L4_1 in L0_1, L1_1, L2_1 do
      L5_1 = _UPVALUE1_.Timer
      L5_1 = L5_1.CancelDelay
      L6_1 = L4_1
      L5_1(L6_1)
      L5_1 = _ENV
      L6_1 = "StopTimerForGuideInGame: timerForGuideInGameList"
      L7_1 = L3_1
      L8_1 = L4_1
      L5_1(L6_1, L7_1, L8_1)
    end
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L0_1 = L0_1.Field
    L0_1.timerForGuideInGameList = nil
  end
end

-- Original source =?, lines 1453-1468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetCurReadyNewPlayerGuideStageList]
GuideLogic.GetCurReadyNewPlayerGuideStageList = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = {}
  L1_1 = ipairs
  L2_1 = _UPVALUE1_.TableGuideStageConfig
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = L5_1.IsNewPlayerGuide
    if L6_1 then
      L6_1 = L5_1.GuideStageId
      L7_1 = _UPVALUE2_.GetNextNewPlayerGuideStage
      L7_1 = L7_1()
      if L6_1 == L7_1 then
        L6_1 = table
        L6_1 = L6_1.insert
        L7_1 = L0_1
        L8_1 = L5_1
        L6_1(L7_1, L8_1)
      end
    end
  end
  return L0_1
end

-- Original source =?, lines 1474-1476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:defaultFunction]
GuideLogic.CheckMeetGuideStageStartCondition_defaultFunction = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = assert
  L3_1 = false
  L4_1 = "GuideLogic.CheckMeetGuideStageStartCondition: conditionId is not exist"
  L5_1 = A1_1.GuideStageId
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1477-1479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:105]
GuideLogic.CheckMeetGuideStageStartCondition_functions = function(A0_1)
  local L1_1
  L1_1 = IsNewPlayerGuideFinished
  return L1_1()
end

-- Original source =?, lines 1480-1487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:104]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1480_1487 = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = GetGuideStageFinishCount
  L3_1 = A1_1.GuideStageId
  L2_1 = L2_1(L3_1)
  L3_1 = A0_1[1]
  if L2_1 >= L3_1 then
    L3_1 = false
    return L3_1
  end
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 1488-1496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:103]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1488_1496 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = ipairs
  L2_1 = A0_1
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_.GetGuideStageFinishCount
    L7_1 = L5_1
    L6_1 = L6_1(L7_1)
    if L6_1 == 0 then
      L6_1 = false
      return L6_1
    end
  end
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 1497-1499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:101]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1497_1499 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Config
  L1_1 = L1_1.bMock
  if not L1_1 then
    L1_1 = Server
    L1_1 = L1_1.GuideServer
    L2_1 = L1_1
    L1_1 = L1_1.GetMatchCount
    L3_1 = A0_1[1]
    L1_1 = L1_1(L2_1, L3_1)
    L2_1 = A0_1[2]
    L1_1 = L1_1 >= L2_1
  end
  return L1_1
end

-- Original source =?, lines 1500-1502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:102]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1500_1502 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Config
  L1_1 = L1_1.bMock
  if not L1_1 then
    L1_1 = Server
    L1_1 = L1_1.GuideServer
    L2_1 = L1_1
    L1_1 = L1_1.GetMatchCount
    L3_1 = A0_1[1]
    L1_1 = L1_1(L2_1, L3_1)
    L2_1 = A0_1[2]
    L1_1 = L1_1 <= L2_1
  end
  return L1_1
end

-- Original source =?, lines 1503-1509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:106]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1503_1509 = function()
  local L0_1, L1_1, L2_1
  L0_1 = import
  L1_1 = "DFMHudHelper"
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.HasMapSignPlayerExit
  L2_1 = GetWorld
  L2_1 = L2_1()
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 1510-1519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:107]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1510_1519 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1[1]
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  if L1_1 == 0 then
    L3_1 = L2_1.bInCombat
    if L3_1 == true then
      L3_1 = false
      return L3_1
  end
  elseif L1_1 == 1 then
    L3_1 = L2_1.bInCombat
    if L3_1 == false then
      L3_1 = false
      return L3_1
    end
  end
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 1520-1523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:108]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1520_1523 = function(A0_1)
  local L1_1, L2_1
  L1_1 = Server
  L1_1 = L1_1.GuideServer
  L2_1 = L1_1
  L1_1 = L1_1.IsLastSolGameResultFail
  return L1_1(L2_1)
end

-- Original source =?, lines 1524-1526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:109]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1524_1526 = function(A0_1)
  local L1_1, L2_1
  L1_1 = Server
  L1_1 = L1_1.RoleInfoServer
  L1_1 = L1_1.seasonLevel
  L2_1 = A0_1[1]
  L1_1 = L1_1 >= L2_1
  return L1_1
end

-- Original source =?, lines 1527-1529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:110]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1527_1529 = function(A0_1)
  local L1_1, L2_1
  L1_1 = Server
  L1_1 = L1_1.RoleInfoServer
  L1_1 = L1_1.seasonLevel
  L2_1 = A0_1[1]
  L1_1 = L1_1 <= L2_1
  return L1_1
end

-- Original source =?, lines 1530-1532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:111]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1530_1532 = function()
  local L0_1, L1_1
  L0_1 = Server
  L0_1 = L0_1.MatchServer
  L1_1 = L0_1
  L0_1 = L0_1.GetIsReadytoGo
  L0_1 = L0_1(L1_1)
  L0_1 = not L0_1
  return L0_1
end

-- Original source =?, lines 1538-1590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:112]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1538_1590 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L3_1 = assert
  L4_1 = A2_1
  L5_1 = "GuideLogic.CheckMeetGuideStageStartCondition: stageInfo is nil, stageId:"
  L6_1 = A1_1.GuideStageId
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = A0_1[1]
  L4_1 = _UPVALUE1_.EPlayCDType
  L4_1 = L4_1.BySec
  if L3_1 == L4_1 then
    L4_1 = A0_1[1]
    L5_1 = Facade
    L5_1 = L5_1.ClockManager
    L6_1 = L5_1
    L5_1 = L5_1.GetLocalTimestamp
    L5_1 = L5_1(L6_1)
    L6_1 = A2_1.timeStamp
    L6_1 = L5_1 - L6_1
    if L4_1 > L6_1 then
      L6_1 = _UPVALUE2_
      L7_1 = "CheckMeetGuideStageStartCondition In CD"
      L8_1 = A1_1.GuideStageId
      L9_1 = L5_1
      L10_1 = A2_1.timeStamp
      L6_1(L7_1, L8_1, L9_1, L10_1)
      L6_1 = false
      return L6_1
    end
    L6_1 = true
    return L6_1
  else
    L4_1 = _UPVALUE1_.EPlayCDType
    L4_1 = L4_1.ByDay
    if L3_1 == L4_1 then
      L4_1 = A0_1[1]
      L4_1 = L4_1 * 24
      L4_1 = L4_1 * 60
      L4_1 = L4_1 * 60
      L5_1 = Facade
      L5_1 = L5_1.ClockManager
      L6_1 = L5_1
      L5_1 = L5_1.GetLocalTimestamp
      L5_1 = L5_1(L6_1)
      L6_1 = A2_1.timeStamp
      L6_1 = L5_1 - L6_1
      if L4_1 > L6_1 then
        L6_1 = _UPVALUE2_
        L7_1 = "CheckMeetGuideStageStartCondition In CD"
        L8_1 = A1_1.GuideStageId
        L9_1 = L5_1
        L10_1 = A2_1.timeStamp
        L6_1(L7_1, L8_1, L9_1, L10_1)
        L6_1 = false
        return L6_1
      end
      L6_1 = true
      return L6_1
    else
      L4_1 = _UPVALUE1_.EPlayCDType
      L4_1 = L4_1.ByMatch
      if L3_1 == L4_1 then
        L4_1 = A0_1[1]
        L5_1 = A2_1.lastGameCount
        L6_1 = Server
        L6_1 = L6_1.GuideServer
        L7_1 = L6_1
        L6_1 = L6_1.GetMatchCount
        L8_1 = MatchGameRule
        L8_1 = L8_1.SOLGameRule
        L6_1 = L6_1(L7_1, L8_1)
        L7_1 = L6_1 - L5_1
        if L4_1 > L7_1 then
          L7_1 = _UPVALUE2_
          L8_1 = "CheckMeetGuideStageStartCondition In CD, curGameCount < lastGameCount"
          L9_1 = A1_1.GuideStageId
          L10_1 = L5_1
          L11_1 = L6_1
          L7_1(L8_1, L9_1, L10_1, L11_1)
          L7_1 = false
          return L7_1
        end
        L7_1 = true
        return L7_1
      else
        L4_1 = _UPVALUE1_.EPlayCDType
        L4_1 = L4_1.EachMath
        if L3_1 == L4_1 then
          L4_1 = #A0_1
          if 2 <= L4_1 then
            L4_1 = A0_1[2]
            if L4_1 then
              goto lbl_95
            end
          end
          L4_1 = 0
          ::lbl_95::
          L5_1 = #A0_1
          if 3 <= L5_1 then
            L5_1 = A0_1[3]
            if L5_1 then
              goto lbl_102
            end
          end
          L5_1 = 0
          ::lbl_102::
          L6_1 = A2_1.bInSameMatch
          if not L6_1 then
            L6_1 = true
            return L6_1
          end
          L6_1 = A2_1.stageEndCount
          if L4_1 <= L6_1 then
            L6_1 = _UPVALUE2_
            L7_1 = "stage meet MaxTimesPerGame "
            L8_1 = A1_1.GuideStageId
            L9_1 = A2_1.stageEndCount
            L10_1 = L4_1
            L6_1(L7_1, L8_1, L9_1, L10_1)
            L6_1 = false
            return L6_1
          end
          if 0 < L5_1 then
            L6_1 = _UPVALUE3_.GetCurTime
            L6_1 = L6_1()
            L7_1 = A2_1.lastElapsedTime
            if 0 < L7_1 then
              L7_1 = A2_1.lastElapsedTime
              L7_1 = L6_1 - L7_1
              if L4_1 > L7_1 then
                L7_1 = _UPVALUE2_
                L8_1 = "In CD"
                L9_1 = A1_1.GuideStageId
                L10_1 = L6_1
                L11_1 = A2_1.lastElapsedTime
                L12_1 = A2_1.lastElapsedTime
                L12_1 = L6_1 - L12_1
                L7_1(L8_1, L9_1, L10_1, L11_1, L12_1)
                L7_1 = false
                return L7_1
              end
            end
          end
          L6_1 = true
          return L6_1
        end
      end
    end
  end
  L4_1 = assert
  L5_1 = false
  L6_1 = "unimplemented for"
  L7_1 = L3_1
  L8_1 = "in GuideLogic.CheckMeetGuideStageStartCondition"
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = false
  return L4_1
end

-- Original source =?, lines 1591-1593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition].<upvalue:(*no name)>[string:functions][number:113]
GuideLogic.CheckMeetGuideStageStartCondition_functions__L1591_1593 = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.IsInNewPlayerMap
  return L0_1(L1_1)
end

-- Original source =?, lines 1598-1605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:TryInsertIfMeetGuideStageStartCondition]
GuideLogic.TryInsertIfMeetGuideStageStartCondition = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = assert
  L3_1 = A0_1
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = table
    L2_1 = L2_1.insert
    L3_1 = A0_1
    L4_1 = _UPVALUE2_.TableGuideStageConfig
    L4_1 = L4_1[A1_1]
    L2_1(L3_1, L4_1)
    L2_1 = true
    return L2_1
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 1610-1660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckMeetGuideStageStartCondition]
GuideLogic.CheckMeetGuideStageStartCondition__L1610_1660 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = TableGuideStageConfig
  L1_1 = L1_1[A0_1]
  L2_1 = _UPVALUE1_.CheckConstexprStartCondition
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE2_.Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.bIsInitFinished
  if not L2_1 then
    L2_1 = _UPVALUE2_.Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Config
    L2_1 = L2_1.bMock
    if L2_1 then
      L2_1 = _UPVALUE3_
      L3_1 = "CheckMeetGuideStageStartCondition: TipsRecordServer not init finished in mock mode, guide stage id:"
      L4_1 = A0_1
      L2_1(L3_1, L4_1)
    else
      L2_1 = _UPVALUE4_
      L3_1 = "CheckMeetGuideStageStartCondition: TipsRecordServer not init finished, guide stage id:"
      L4_1 = A0_1
      L2_1(L3_1, L4_1)
      L2_1 = false
      return L2_1
    end
  end
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1 = L2_1.ClientSkipGuides
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 == true then
    L2_1 = _UPVALUE5_
    L3_1 = "CheckMeetGuideStageStartCondition: client set skip this guide, guide stage id:"
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1 = L2_1.InGameIsAliveState
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE6_.ECharacterLiveStatus_ImpendingDeath
  if L2_1 == L3_1 then
    L2_1 = _UPVALUE7_
    L3_1 = "DoStartStageGuide fail, cur is dead, guide stage id:"
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE1_.IsCurrentModeValid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE8_
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = NewPlayerLevelGuideStageWhiteList
    L2_1 = L2_1[A0_1]
    if not L2_1 then
      L2_1 = _UPVALUE9_
      L3_1 = "CheckMeetGuideStageStartCondition blocked by new player level whitelist"
      L4_1 = A0_1
      L2_1(L3_1, L4_1)
      L2_1 = false
      return L2_1
    end
  end
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.IsGuideStageNeedCD
  L4_1 = L1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.GetStageRecordInfo
    L3_1 = A0_1
    L2_1 = L2_1(L3_1)
  end
  L3_1 = _UPVALUE1_.GetRealStartCondition
  L4_1 = L1_1
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE2_.pairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = _UPVALUE10_.process
    L10_1 = L8_1.ConditionID
    L11_1 = L8_1.Params
    L12_1 = L1_1
    L13_1 = L2_1
    L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
    if not L9_1 then
      L9_1 = false
      return L9_1
    end
  end
  L4_1 = true
  return L4_1
end

-- Original source =?, lines 1663-1674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetRealStartCondition]
GuideLogic.GetRealStartCondition = function(A0_1)
  local L1_1
  L1_1 = IsConsole
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1.OverrideStartCondition
    L1_1 = L1_1.Gamepad
    if L1_1 then
      L1_1 = A0_1.OverrideStartCondition
      L1_1 = L1_1.Gamepad
      L1_1 = #L1_1
      if 0 < L1_1 then
        L1_1 = A0_1.OverrideStartCondition
        L1_1 = L1_1.Gamepad
        return L1_1
      end
    end
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1.OverrideStartCondition
    L1_1 = L1_1.HD
    if L1_1 then
      L1_1 = A0_1.OverrideStartCondition
      L1_1 = L1_1.HD
      L1_1 = #L1_1
      if 0 < L1_1 then
        L1_1 = A0_1.OverrideStartCondition
        L1_1 = L1_1.HD
        return L1_1
      end
    end
  end
  L1_1 = IsMobile
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1.OverrideStartCondition
    L1_1 = L1_1.Mobile
    if L1_1 then
      L1_1 = A0_1.OverrideStartCondition
      L1_1 = L1_1.Mobile
      L1_1 = #L1_1
      if 0 < L1_1 then
        L1_1 = A0_1.OverrideStartCondition
        L1_1 = L1_1.Mobile
        return L1_1
      end
    end
  end
  L1_1 = A0_1.StartCondition
  return L1_1
end

-- Original source =?, lines 1677-1690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckGuideNeedNotInCombat]
GuideLogic.CheckGuideNeedNotInCombat = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = TableGuideStageConfig
  L1_1 = L1_1[A0_1]
  L2_1 = _UPVALUE1_.GetRealStartCondition
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_.pairs
  L4_1 = L2_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.ConditionID
    L9_1 = L7_1.Params
    L10_1 = ECondition
    L10_1 = L10_1.InCombatState
    if L8_1 == L10_1 then
      L10_1 = L9_1[1]
      L11_1 = _UPVALUE2_.Module
      L11_1 = L11_1.Guide
      L11_1 = L11_1.Field
      L12_1 = L10_1 == 0
      return L12_1
    end
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 1695-1704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_GuideStageIds2GuideStageCfgs]
GuideLogic.GuideStageIds2GuideStageCfgs = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = {}
  L2_1 = ipairs
  L3_1 = A0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = Module
    L7_1 = L7_1.Guide
    L7_1 = L7_1.Field
    L8_1 = L7_1
    L7_1 = L7_1.GetGuideStageCfg
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 then
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = L1_1
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
    end
  end
  return L1_1
end

-- Original source =?, lines 1707-1719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_OnGuideSkipByAccountBatchNotMatch]
GuideLogic.OnGuideSkipByAccountBatchNotMatch = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = VersionUtil
  L1_1 = L1_1.IsShipping
  L1_1 = L1_1()
  if L1_1 then
    return
  end
  L1_1 = #A0_1
  if L1_1 == 0 then
    return
  end
  L1_1 = ""
  L2_1 = ipairs
  L3_1 = A0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L1_1
    L8_1 = " "
    L9_1 = tostring
    L10_1 = L6_1.GuideStageId
    L9_1 = L9_1(L10_1)
    if not L9_1 then
      L9_1 = "nil"
    end
    L10_1 = "-"
    L11_1 = L6_1.RowDescription
    L12_1 = ", "
    L1_1 = L7_1 .. L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1
  end
  L2_1 = _UPVALUE1_
  L3_1 = "OnGuideSkipByAccountBatchNotMatch"
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
  L2_1 = Module
  L2_1 = L2_1.CommonTips
  L3_1 = L2_1
  L2_1 = L2_1.ShowSimpleTip
  L4_1 = StringUtil
  L4_1 = L4_1.SequentialFormat
  L5_1 = Module
  L5_1 = L5_1.Guide
  L5_1 = L5_1.Config
  L5_1 = L5_1.Loc
  L5_1 = L5_1.guideTriggerFailedByAccountBatch
  L6_1 = Server
  L6_1 = L6_1.GuideServer
  L6_1 = L6_1.playerAccountBatch
  L7_1 = L1_1
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = 5
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1723-1740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_OnStructTutorialSkippedByNewPlyerGuide]
GuideLogic.OnStructTutorialSkippedByNewPlyerGuide = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = VersionUtil
  L2_1 = L2_1.IsShipping
  L2_1 = L2_1()
  if L2_1 then
    return
  end
  L2_1 = #A0_1
  if L2_1 == 0 then
    return
  end
  L2_1 = ""
  L3_1 = ipairs
  L4_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L2_1
    L9_1 = " "
    L10_1 = tostring
    L11_1 = L7_1.GuideStageId
    L10_1 = L10_1(L11_1)
    if not L10_1 then
      L10_1 = "nil"
    end
    L11_1 = "-"
    L12_1 = L7_1.RowDescription
    L13_1 = ", "
    L2_1 = L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1 .. L13_1
  end
  L3_1 = L2_1
  L4_1 = ". New Player Guide Stage Ids: "
  L2_1 = L3_1 .. L4_1
  L3_1 = ipairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L2_1
    L9_1 = " "
    L10_1 = tostring
    L11_1 = L7_1.GuideStageId
    L10_1 = L10_1(L11_1)
    if not L10_1 then
      L10_1 = "nil"
    end
    L11_1 = "-"
    L12_1 = L7_1.RowDescription
    L13_1 = ", "
    L2_1 = L8_1 .. L9_1 .. L10_1 .. L11_1 .. L12_1 .. L13_1
  end
  L3_1 = _UPVALUE1_
  L4_1 = "OnStructTutorialSkippedByNewPlyerGuide"
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L3_1 = Module
  L3_1 = L3_1.CommonTips
  L4_1 = L3_1
  L3_1 = L3_1.ShowSimpleTip
  L5_1 = StringUtil
  L5_1 = L5_1.SequentialFormat
  L6_1 = Module
  L6_1 = L6_1.Guide
  L6_1 = L6_1.Config
  L6_1 = L6_1.Loc
  L6_1 = L6_1.structGuideTriggerFailedByNewPlayerGuide
  L7_1 = L2_1
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = 5
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1744-1754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsGuideBatchMatch]
GuideLogic.IsGuideBatchMatch = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1.GuideBatch
  L2_1 = Server
  L2_1 = L2_1.GuideServer
  L2_1 = L2_1.playerAccountBatch
  if L1_1 > L2_1 then
    L1_1 = _UPVALUE1_
    L2_1 = string
    L2_1 = L2_1.format
    L3_1 = " guideBatch %d > playerAccountBatch %d, GuideStageId: %d"
    L4_1 = A0_1.GuideBatch
    L5_1 = Server
    L5_1 = L5_1.GuideServer
    L5_1 = L5_1.playerAccountBatch
    L6_1 = A0_1.GuideStageId
    L2_1, L3_1, L4_1, L5_1, L6_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
    L1_1 = false
    return L1_1
  end
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 1757-1777.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:TryStartGuideStage].<upvalue:(*no name)>
GuideLogic.TryStartGuideStage = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L0_1 = VersionUtil
  L0_1 = L0_1.IsShipping
  L0_1 = L0_1()
  if L0_1 then
    return
  end
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L0_1 = L0_1.InvalidBatchGuideStageIdss
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = #L0_1
  if 0 < L1_1 then
    L1_1 = {}
    L2_1 = Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L2_1 = L2_1.ShowedInvlaidBatchGuideStageIds
    L3_1 = ipairs
    L4_1 = L0_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L9_1 = L2_1
      L8_1 = L2_1.Get
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 ~= true then
        L9_1 = L2_1
        L8_1 = L2_1.Set
        L10_1 = L7_1
        L11_1 = true
        L8_1(L9_1, L10_1, L11_1)
        L8_1 = table
        L8_1 = L8_1.insert
        L9_1 = L1_1
        L10_1 = L7_1
        L8_1(L9_1, L10_1)
      end
    end
    L3_1 = #L1_1
    if 0 < L3_1 then
      L3_1 = _UPVALUE1_._OnGuideSkipByAccountBatchNotMatch
      L4_1 = _UPVALUE1_._GuideStageIds2GuideStageCfgs
      L5_1 = L0_1
      L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L4_1(L5_1)
      L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    end
  end
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L1_1 = L1_1.InvalidBatchGuideStageIdss
  L2_1 = L1_1
  L1_1 = L1_1.Reset
  L1_1(L2_1)
end

-- Original source =?, lines 1782-1882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:TryStartGuideStage]
GuideLogic.TryStartGuideStage__L1782_1882 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L1_1 = #A0_1
  if L1_1 == 0 then
    L1_1 = _ENV
    L1_1()
    return
  end
  L1_1 = ""
  L2_1 = {}
  L3_1 = {}
  L4_1 = _UPVALUE1_.ipairs
  L5_1 = A0_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L1_1
    L10_1 = L8_1.GuideStageId
    L11_1 = ","
    L1_1 = L9_1 .. L10_1 .. L11_1
    L9_1 = _UPVALUE2_.IsStructTutorial
    L10_1 = L8_1
    L9_1 = L9_1(L10_1)
    if L9_1 then
      L9_1 = _UPVALUE1_.table
      L9_1 = L9_1.insert
      L10_1 = L3_1
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
    else
      L9_1 = _UPVALUE1_.table
      L9_1 = L9_1.insert
      L10_1 = L2_1
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
    end
  end
  L4_1 = _UPVALUE3_
  L5_1 = "TryStartGuideStage, input guides: "
  L6_1 = L1_1
  L4_1(L5_1, L6_1)
  L4_1 = nil
  L5_1 = #L2_1
  if 0 < L5_1 then
    L4_1 = L2_1
    L5_1 = _UPVALUE2_._OnStructTutorialSkippedByNewPlyerGuide
    L6_1 = L3_1
    L7_1 = L2_1
    L5_1(L6_1, L7_1)
  else
    L4_1 = L3_1
  end
  L5_1 = nil
  L6_1 = -1
  L7_1 = _UPVALUE1_.ipairs
  L8_1 = L4_1
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = L11_1.Priority
    if L6_1 < L12_1 then
      L6_1 = L11_1.Priority
      L5_1 = L11_1
    end
  end
  if not L5_1 then
    return
  end
  L7_1 = _UPVALUE2_._DoStartStageGuideInternal
  L8_1 = L5_1.GuideStageId
  L7_1 = L7_1(L8_1)
  L8_1 = _UPVALUE4_
  L9_1 = "TryStart guide stage list, DoStartStageGuide result:"
  L10_1 = L7_1
  L8_1(L9_1, L10_1)
  L8_1 = {}
  L9_1 = _UPVALUE1_.Server
  L9_1 = L9_1.GuideServer
  L9_1 = L9_1.mapGuideStageId2StructTutorialId
  L10_1 = _UPVALUE1_.ipairs
  L11_1 = L3_1
  L10_1, L11_1, L12_1 = L10_1(L11_1)
  for L13_1, L14_1 in L10_1, L11_1, L12_1 do
    L15_1 = true
    L16_1 = L14_1.GuideStageId
    L17_1 = L5_1.GuideStageId
    if L16_1 == L17_1 then
      if L7_1 == true then
        L15_1 = false
      else
        L16_1 = _UPVALUE4_
        L17_1 = "this struct tutorial start failed, id"
        L18_1 = L14_1.GuideStageId
        L16_1(L17_1, L18_1)
      end
    end
    if L15_1 then
      L16_1 = L14_1.GuideStageId
      L16_1 = L9_1[L16_1]
      if nil ~= L16_1 then
        L17_1 = _UPVALUE1_.table
        L17_1 = L17_1.insert
        L18_1 = L8_1
        L19_1 = L16_1
        L17_1(L18_1, L19_1)
      end
    end
  end
  L10_1 = #L8_1
  if 0 < L10_1 then
    L10_1 = _UPVALUE4_
    L11_1 = "TryStart guide stage list, report struct tutorial skip"
    L10_1(L11_1)
    L10_1 = _UPVALUE1_.Server
    L10_1 = L10_1.GuideServer
    L11_1 = L10_1
    L10_1 = L10_1.ReportStructGuideSkip
    L12_1 = L8_1
    L10_1(L11_1, L12_1)
  end
  L8_1 = _UPVALUE1_.Module
  L8_1 = L8_1.Guide
  L8_1 = L8_1.Field
  L9_1 = _UPVALUE1_.ipairs
  L10_1 = L2_1
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    if L7_1 == true and L13_1 == L5_1 then
    else
      L14_1 = L13_1.IsNeedReplayOnOtherGuideEnd
      if L14_1 then
        L14_1 = _UPVALUE1_.table
        L14_1 = L14_1.contains
        L15_1 = L8_1.inGameWaitPlayQueue
        L16_1 = L13_1
        L14_1 = L14_1(L15_1, L16_1)
        if not L14_1 then
          L14_1 = _UPVALUE1_.table
          L14_1 = L14_1.insert
          L15_1 = L8_1.inGameWaitPlayQueue
          L16_1 = L13_1
          L14_1(L15_1, L16_1)
        end
      end
    end
  end
  L9_1 = _UPVALUE1_.ipairs
  L10_1 = L3_1
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    if L7_1 == true and L13_1 == L5_1 then
    else
      L14_1 = L13_1.IsNeedReplayOnOtherGuideEnd
      if L14_1 then
        L14_1 = _UPVALUE1_.table
        L14_1 = L14_1.contains
        L15_1 = L8_1.inGameWaitPlayQueue
        L16_1 = L13_1
        L14_1 = L14_1(L15_1, L16_1)
        if not L14_1 then
          L14_1 = _UPVALUE1_.table
          L14_1 = L14_1.insert
          L15_1 = L8_1.inGameWaitPlayQueue
          L16_1 = L13_1
          L14_1(L15_1, L16_1)
        end
      end
    end
  end
  L9_1 = _UPVALUE1_.ipairs
  L10_1 = L8_1.inGameWaitPlayQueue
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L14_1 = _UPVALUE4_
    L15_1 = "inGameWaitPlayQueue cur have"
    L16_1 = L13_1.GuideStageId
    L14_1(L15_1, L16_1)
  end
end

-- Original source =?, lines 1885-1902.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:TryStopGuideStep]
GuideLogic.TryStopGuideStep = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = IsGuiding
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L3_1 = L1_1
    L2_1 = L1_1.GetCurGuideId
    L2_1 = L2_1(L3_1)
    L4_1 = L1_1
    L3_1 = L1_1.GetGuideCfg
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    L4_1 = L3_1.StopStepEvent
    if L4_1 then
      L4_1 = _UPVALUE1_.pairs
      L5_1 = L3_1.StopStepEvent
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        if A0_1 == L8_1 then
          L9_1 = _UPVALUE2_
          L10_1 = "GuideLogic.TryStopGuideStep reason:"
          L11_1 = A0_1
          L12_1 = L3_1.GuideStageId
          L9_1(L10_1, L11_1, L12_1)
          L9_1 = DoStopAllGuide
          L9_1()
          L9_1 = _UPVALUE3_.EGuideEvent
          L9_1 = L9_1.evtGuideEnd
          L10_1 = L9_1
          L9_1 = L9_1.Invoke
          L11_1 = L3_1.GuideStageId
          L9_1(L10_1, L11_1)
          return
        end
      end
    end
  end
end

-- Original source =?, lines 1904-1907.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsNewPlayerGuideFinished]
GuideLogic.IsNewPlayerGuideFinished = function()
  local L0_1, L1_1
  L0_1 = GetCurNewPlayerGuideStage
  L0_1 = L0_1()
  L1_1 = L0_1 == nil or L0_1 < 1
  return L1_1
end

-- Original source =?, lines 1909-1917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsNewPlayerGuiding]
GuideLogic.IsNewPlayerGuiding = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = _UPVALUE1_.IsGuiding
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = L0_1
    L1_1 = L0_1.GetCurGuideId
    L1_1 = L1_1(L2_1)
    L3_1 = L0_1
    L2_1 = L0_1.GetGuideStageCfg
    L5_1 = L0_1
    L4_1 = L0_1.GetGuideCfg
    L6_1 = L1_1
    L4_1 = L4_1(L5_1, L6_1)
    L4_1 = L4_1.GuideStageId
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L3_1 = L2_1.IsNewPlayerGuide
      if L3_1 then
        goto lbl_22
      end
    end
    L3_1 = false
    ::lbl_22::
    return L3_1
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 1919-1926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsNewPlayerMatchGuiding]
GuideLogic.IsNewPlayerMatchGuiding = function()
  local L0_1, L1_1
  L0_1 = IsGuiding
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L0_1 = L0_1.Field
    L1_1 = L0_1
    L0_1 = L0_1.GetCurGuideStage
    L0_1 = L0_1(L1_1)
    L1_1 = _UPVALUE2_.EGuideStage
    L1_1 = L1_1.newPlayerGuideStage1
    L1_1 = L0_1 == L1_1
    return L1_1
  end
  L0_1 = false
  return L0_1
end

-- Original source =?, lines 1928-1931.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsNewPlayerMatchFinish]
GuideLogic.IsNewPlayerMatchFinish = function()
  local L0_1, L1_1
  L0_1 = GetCurNewPlayerGuideStage
  L0_1 = L0_1()
  L1_1 = L0_1 == nil or L0_1 ~= 1
  return L1_1
end

-- Original source =?, lines 1934-1954.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsIntroFinished]
GuideLogic.IsIntroFinished = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = true
  L1_1 = Server
  L1_1 = L1_1.GuideServer
  L2_1 = L1_1
  L1_1 = L1_1.IsInitFinish
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "IsIntroFinished? cur stage id"
    L3_1 = _UPVALUE2_.GetCurNewPlayerGuideStage
    L3_1, L4_1, L5_1, L6_1, L7_1 = L3_1()
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
    L1_1 = _UPVALUE2_.GetCurNewPlayerGuideStage
    L1_1 = L1_1()
    L2_1 = _UPVALUE3_.EGuideStage
    L2_1 = L2_1.newPlayerGuideStageIntro
    L0_1 = L1_1 ~= L2_1
  else
    L1_1 = Server
    L1_1 = L1_1.GuideServer
    L1_1 = L1_1.curGuideStageFromLogin
    if L1_1 then
      L2_1 = pairs
      L3_1 = L1_1
      L2_1, L3_1, L4_1 = L2_1(L3_1)
      for L5_1, L6_1 in L2_1, L3_1, L4_1 do
        L7_1 = _UPVALUE3_.EGuideStage
        L7_1 = L7_1.newPlayerGuideStageIntro
        if L6_1 == L7_1 then
          L0_1 = false
          break
        end
      end
    end
  end
  L1_1 = _UPVALUE1_
  L2_1 = "IsIntroFinished"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  return L0_1
end

-- Original source =?, lines 1956-1959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetIntroFinished]
GuideLogic.SetIntroFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "SetIntroFinished"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.GuideServer
  L2_1 = L1_1
  L1_1 = L1_1.SetGuidePassed
  L3_1 = _UPVALUE2_.EGuideStage
  L3_1 = L3_1.newPlayerGuideStageIntro
  L4_1 = A0_1
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 1961-1969.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetCurNewPlayerGuideStage]
GuideLogic.GetCurNewPlayerGuideStage = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = Server
  L0_1 = L0_1.GuideServer
  L0_1 = L0_1.newPlayerGuideStage
  if not L0_1 then
    return
  end
  L0_1 = Server
  L0_1 = L0_1.GuideServer
  L0_1 = L0_1.newPlayerGuideStage
  L1_1 = ipairs
  L2_1 = L0_1
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = table
    L6_1 = L6_1.contains
    L7_1 = _UPVALUE1_.NewPlayerGuideStageList
    L8_1 = L5_1
    L6_1 = L6_1(L7_1, L8_1)
    if L6_1 then
      return L5_1
    end
  end
end

-- Original source =?, lines 1971-1983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetCurNewPlayerGuideStageNotForce]
GuideLogic.GetCurNewPlayerGuideStageNotForce = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = Server
  L0_1 = L0_1.GuideServer
  L0_1 = L0_1.newPlayerGuideStage
  if not L0_1 then
    L0_1 = {}
    return L0_1
  end
  L0_1 = Server
  L0_1 = L0_1.GuideServer
  L0_1 = L0_1.newPlayerGuideStage
  L1_1 = {}
  L2_1 = ipairs
  L3_1 = L0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = table
    L7_1 = L7_1.contains
    L8_1 = _UPVALUE1_.NewPlayerGuideStageList
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if not L7_1 then
      L7_1 = table
      L7_1 = L7_1.insert
      L8_1 = L1_1
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
  end
  return L1_1
end

-- Original source =?, lines 1985-2002.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:ShowPopWindowGuide]
GuideLogic.ShowPopWindowGuide = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  if not A0_1 then
    return
  end
  L1_1 = TableGuideExplainConfig
  L1_1 = L1_1[A0_1]
  if not L1_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "guideExplainConfig is nil"
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
    return
  end
  L2_1 = {}
  L3_1 = _UPVALUE2_.ipairs
  L4_1 = L1_1.PopWindowConfigId
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = TableGuidePopWindowConfig
    L8_1 = L8_1[L7_1]
    L9_1 = {}
    L10_1 = _UPVALUE3_.GetRealPopWindowDesc
    L11_1 = L8_1
    L10_1 = L10_1(L11_1)
    L9_1.descInfoList = L10_1
    L10_1 = L8_1.Title
    L9_1.title = L10_1
    L10_1 = _UPVALUE2_.table
    L10_1 = L10_1.insert
    L11_1 = L2_1
    L12_1 = L9_1
    L10_1(L11_1, L12_1)
  end
  L3_1 = _UPVALUE2_.Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = _UPVALUE2_.UIName2ID
  L5_1 = L5_1.GuideExplainUI
  L6_1 = nil
  L7_1 = nil
  L8_1 = L2_1
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
end

-- Original source =?, lines 2004-2012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:OnNotifyResolutionResized]
GuideLogic.OnNotifyResolutionResized = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "Screen size: "
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.IsGuiding
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE2_.Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.GetCurGuideData
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L4_1 = L2_1
      L3_1 = L2_1.Resize
      L3_1(L4_1)
    end
  end
end

-- Original source =?, lines 2025-2264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_GetWidgetByPathInternal]
GuideLogic.GetWidgetByPathInternal = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
  L5_1 = string
  L5_1 = L5_1.find
  L6_1 = A1_1
  L7_1 = "guideProxy"
  L5_1 = L5_1(L6_1, L7_1)
  if L5_1 then
    L5_1 = string
    L5_1 = L5_1.find
    L6_1 = A1_1
    L7_1 = "."
    L8_1 = 1
    L9_1 = true
    L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
    if L5_1 then
      L5_1 = StringUtil
      L5_1 = L5_1.StringSplit
      L6_1 = A1_1
      L7_1 = "."
      L5_1 = L5_1(L6_1, L7_1)
      L6_1 = Module
      L6_1 = L6_1.Guide
      L6_1 = L6_1.Field
      L7_1 = L6_1
      L6_1 = L6_1.GetProxyWidget
      L8_1 = L5_1[1]
      L6_1 = L6_1(L7_1, L8_1)
      L7_1 = ipairs
      L8_1 = L5_1
      L7_1, L8_1, L9_1 = L7_1(L8_1)
      for L10_1, L11_1 in L7_1, L8_1, L9_1 do
        if L10_1 ~= 1 then
          if L6_1 == nil then
            break
          end
          L12_1 = hasdestroy
          L13_1 = L6_1
          L12_1 = L12_1(L13_1)
          if L12_1 then
            L12_1 = _UPVALUE1_
            L13_1 = "GetWidgetByPath root node destroyed"
            L14_1 = A2_1
            L15_1 = A1_1
            L16_1 = L11_1
            L12_1(L13_1, L14_1, L15_1, L16_1)
            L12_1 = nil
            return L12_1
          end
          L12_1 = string
          L12_1 = L12_1.isempty
          L13_1 = L11_1
          L12_1 = L12_1(L13_1)
          if not L12_1 then
            L13_1 = L6_1
            L12_1 = L6_1.Wnd
            L14_1 = L11_1
            L15_1 = UIWidgetBase
            L12_1 = L12_1(L13_1, L14_1, L15_1)
            L6_1 = L12_1
          end
        end
      end
      return L6_1
    else
      L5_1 = Module
      L5_1 = L5_1.Guide
      L5_1 = L5_1.Field
      L6_1 = L5_1
      L5_1 = L5_1.GetProxyWidget
      L7_1 = A1_1
      return L5_1(L6_1, L7_1)
    end
  end
  L5_1 = string
  L5_1 = L5_1.find
  L6_1 = A1_1
  L7_1 = "getWidgetFunc"
  L5_1 = L5_1(L6_1, L7_1)
  if L5_1 then
    function L5_1(A0_2)
      local L1_2, L2_2, L3_2, L4_2, L5_2
      
      L1_2 = _UPVALUE0_[A0_2]
      if L1_2 then
        L1_2 = _UPVALUE0_[A0_2]
        return L1_2
      else
        L1_2 = string
        L1_2 = L1_2.find
        L2_2 = A0_2
        L3_2 = "getWidgetFunc_"
        L4_2 = 1
        L5_2 = true
        L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
        if L1_2 then
          L1_2 = string
          L1_2 = L1_2.sub
          L2_2 = A0_2
          L3_2 = string
          L3_2 = L3_2.len
          L4_2 = "getWidgetFunc_"
          L3_2 = L3_2(L4_2)
          L3_2 = L3_2 + 1
          L1_2 = L1_2(L2_2, L3_2)
          A0_2 = L1_2
        end
        L1_2 = _UPVALUE2_[A0_2]
        return L1_2
      end
    end
    
    L6_1 = string
    L6_1 = L6_1.find
    L7_1 = A1_1
    L8_1 = "."
    L9_1 = 1
    L10_1 = true
    L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
    if L6_1 then
      L6_1 = StringUtil
      L6_1 = L6_1.StringSplit
      L7_1 = A1_1
      L8_1 = "."
      L6_1 = L6_1(L7_1, L8_1)
      L7_1 = L6_1[1]
      L8_1 = L5_1
      L9_1 = L7_1
      L8_1 = L8_1(L9_1)
      L8_1 = L8_1()
      L9_1 = ipairs
      L10_1 = L6_1
      L9_1, L10_1, L11_1 = L9_1(L10_1)
      for L12_1, L13_1 in L9_1, L10_1, L11_1 do
        if L12_1 ~= 1 then
          if L8_1 == nil then
            break
          end
          L14_1 = string
          L14_1 = L14_1.isempty
          L15_1 = L13_1
          L14_1 = L14_1(L15_1)
          if not L14_1 then
            L15_1 = L8_1
            L14_1 = L8_1.Wnd
            L16_1 = L13_1
            L17_1 = UIWidgetBase
            L14_1 = L14_1(L15_1, L16_1, L17_1)
            L8_1 = L14_1
          end
        end
      end
      return L8_1
    else
      L6_1 = L5_1
      L7_1 = A1_1
      L6_1 = L6_1(L7_1)
      return L6_1()
    end
  end
  L5_1 = setdefault
  L6_1 = A4_1
  L7_1 = true
  L5_1 = L5_1(L6_1, L7_1)
  A4_1 = L5_1
  if A3_1 then
    L5_1 = UE
    L5_1 = L5_1.BaseHUD
    L5_1 = L5_1.GetHUD
    L6_1 = GetWorld
    L6_1 = L6_1()
    L7_1 = 0
    L5_1 = L5_1(L6_1, L7_1)
    L6_1 = hasdestroy
    L7_1 = L5_1
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L6_1 = _UPVALUE1_
      L7_1 = "baseHud nil"
      L8_1 = A2_1
      L6_1(L7_1, L8_1)
      L6_1 = nil
      return L6_1
    end
    L7_1 = L5_1
    L6_1 = L5_1.IsUseNewHudFramework
    L6_1 = L6_1(L7_1)
    L7_1 = nil
    if L6_1 then
      L9_1 = L5_1
      L8_1 = L5_1.GetPanel_NewHudFrameWork
      L10_1 = A2_1
      L8_1 = L8_1(L9_1, L10_1)
      L7_1 = L8_1
    else
      L9_1 = L5_1
      L8_1 = L5_1.GetPanel
      L10_1 = A2_1
      L8_1 = L8_1(L9_1, L10_1)
      L7_1 = L8_1
    end
    if L7_1 then
      L8_1 = #L7_1
      if not (L8_1 < 1) then
        goto lbl_176
      end
    end
    L8_1 = _UPVALUE1_
    L9_1 = "GetWidgetByPath hud uiName invalid"
    L10_1 = A2_1
    L8_1(L9_1, L10_1)
    L8_1 = nil
    do return L8_1 end
    ::lbl_176::
    L8_1 = #L7_1
    L8_1 = L7_1[L8_1]
    L9_1 = nil
    L10_1 = string
    L10_1 = L10_1.find
    L11_1 = A1_1
    L12_1 = "."
    L13_1 = 1
    L14_1 = true
    L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1)
    if L10_1 then
      L10_1 = StringUtil
      L10_1 = L10_1.StringSplit
      L11_1 = A1_1
      L12_1 = "."
      L10_1 = L10_1(L11_1, L12_1)
      L11_1 = L8_1
      L12_1 = ipairs
      L13_1 = L10_1
      L12_1, L13_1, L14_1 = L12_1(L13_1)
      for L15_1, L16_1 in L12_1, L13_1, L14_1 do
        if L11_1 == nil then
          break
        end
        L17_1 = hasdestroy
        L18_1 = L11_1
        L17_1 = L17_1(L18_1)
        if L17_1 then
          L17_1 = _UPVALUE1_
          L18_1 = "GetWidgetByPath root node destroyed"
          L19_1 = A2_1
          L20_1 = A1_1
          L21_1 = L16_1
          L17_1(L18_1, L19_1, L20_1, L21_1)
          L17_1 = nil
          return L17_1
        end
        L17_1 = ULuautils
        L17_1 = L17_1.GetWidgetByName
        L18_1 = L11_1
        L19_1 = L16_1
        L17_1 = L17_1(L18_1, L19_1)
        if not L17_1 and A4_1 then
          L18_1 = pairs
          L19_1 = ULuautils
          L19_1 = L19_1.PyGetAllWidgets
          L20_1 = L11_1
          L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1 = L19_1(L20_1)
          L18_1, L19_1, L20_1 = L18_1(L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1)
          for L21_1, L22_1 in L18_1, L19_1, L20_1 do
            L23_1 = string
            L23_1 = L23_1.find
            L24_1 = ULuautils
            L24_1 = L24_1.GetName
            L25_1 = L22_1
            L24_1 = L24_1(L25_1)
            L25_1 = L16_1
            L23_1 = L23_1(L24_1, L25_1)
            if L23_1 then
              L17_1 = L22_1
              break
            end
          end
        end
        L11_1 = L17_1
      end
      L9_1 = L11_1
    else
      L10_1 = ULuautils
      L10_1 = L10_1.GetWidgetByName
      L11_1 = L8_1
      L12_1 = A1_1
      L10_1 = L10_1(L11_1, L12_1)
      L9_1 = L10_1
    end
    L10_1 = L9_1
    L11_1 = L8_1
    return L10_1, L11_1
  end
  L5_1 = nil
  if A2_1 and A2_1 ~= "None" then
    L6_1 = UIName2ID
    L5_1 = L6_1[A2_1]
  else
    L6_1 = UIBPPath2Cls
    L6_1 = L6_1[A0_1]
    L7_1 = UIBPCls2ID
    L5_1 = L7_1[L6_1]
    if not L5_1 then
      L7_1 = _UPVALUE1_
      L8_1 = "GetWidgetByPath uiPath invalid"
      L9_1 = A0_1
      L7_1(L8_1, L9_1)
      L7_1 = nil
      return L7_1
    end
  end
  L6_1 = UITable
  L6_1 = L6_1[L5_1]
  if L6_1 == nil then
    L7_1 = _UPVALUE1_
    L8_1 = "GetWidgetByPath uiPath invalid"
    L9_1 = A0_1
    L7_1(L8_1, L9_1)
    L7_1 = nil
    return L7_1
  end
  L7_1 = nil
  L8_1 = nil
  L9_1 = L6_1.UILayer
  L10_1 = EUILayer
  L10_1 = L10_1.Stack
  if L9_1 == L10_1 then
    L9_1 = Facade
    L9_1 = L9_1.UIManager
    L10_1 = L9_1
    L9_1 = L9_1.GetStackUIByUINavId
    L11_1 = L5_1
    L9_1 = L9_1(L10_1, L11_1)
    L8_1 = L9_1
    if L8_1 then
      L9_1 = getfromweak
      L10_1 = L8_1
      L9_1 = L9_1(L10_1)
      L8_1 = L9_1
    end
  else
    L9_1 = L6_1.UILayer
    L10_1 = EUILayer
    L10_1 = L10_1.HUD
    if L9_1 == L10_1 then
      L9_1 = Facade
      L9_1 = L9_1.UIManager
      L10_1 = L9_1
      L9_1 = L9_1.GetHUDLayerController
      L9_1 = L9_1(L10_1)
      L11_1 = L9_1
      L10_1 = L9_1.GetUIByID
      L12_1 = L5_1
      L10_1 = L10_1(L11_1, L12_1)
      L8_1 = L10_1
    else
      L9_1 = L6_1.UILayer
      L10_1 = EUILayer
      L10_1 = L10_1.Pop
      if L9_1 == L10_1 then
        L9_1 = Facade
        L9_1 = L9_1.UIManager
        L10_1 = L9_1
        L9_1 = L9_1.GetLayerControllerByType
        L11_1 = EUILayer
        L11_1 = L11_1.Pop
        L9_1 = L9_1(L10_1, L11_1)
        L11_1 = L9_1
        L10_1 = L9_1.TryGetLastPopUI
        L10_1 = L10_1(L11_1)
        L8_1 = L10_1
      else
        L9_1 = L6_1.UILayer
        L10_1 = EUILayer
        L10_1 = L10_1.Top
        if L9_1 == L10_1 then
          L9_1 = Facade
          L9_1 = L9_1.UIManager
          L10_1 = L9_1
          L9_1 = L9_1.GetLayerControllerByType
          L11_1 = EUILayer
          L11_1 = L11_1.Top
          L9_1 = L9_1(L10_1, L11_1)
          L11_1 = L9_1
          L10_1 = L9_1.GetLayerList
          L12_1 = EUILayer
          L12_1 = L12_1.Top
          L10_1 = L10_1(L11_1, L12_1)
          L11_1 = pairs
          L12_1 = L10_1
          L11_1, L12_1, L13_1 = L11_1(L12_1)
          for L14_1, L15_1 in L11_1, L12_1, L13_1 do
            L16_1 = L15_1.UINavID
            if L16_1 == L5_1 then
              L8_1 = L15_1
              break
            end
          end
        else
          L9_1 = L6_1.UILayer
          L10_1 = EUILayer
          L10_1 = L10_1.Root
          if L9_1 == L10_1 then
            L9_1 = Facade
            L9_1 = L9_1.UIManager
            L10_1 = L9_1
            L9_1 = L9_1.GetLayerControllerByType
            L11_1 = EUILayer
            L11_1 = L11_1.Root
            L9_1 = L9_1(L10_1, L11_1)
            L11_1 = L9_1
            L10_1 = L9_1.GetNewestUI
            L10_1 = L10_1(L11_1)
            L8_1 = L10_1
          else
            L9_1 = Facade
            L9_1 = L9_1.UIManager
            L10_1 = L9_1
            L9_1 = L9_1.GetLayerControllerByType
            L11_1 = L6_1.UILayer
            L9_1 = L9_1(L10_1, L11_1)
            L11_1 = L9_1
            L10_1 = L9_1.GetLayerList
            L12_1 = L6_1.UILayer
            L10_1 = L10_1(L11_1, L12_1)
            L11_1 = pairs
            L12_1 = L10_1
            L11_1, L12_1, L13_1 = L11_1(L12_1)
            for L14_1, L15_1 in L11_1, L12_1, L13_1 do
              L16_1 = L15_1.UINavID
              if L16_1 == L5_1 then
                L8_1 = L15_1
                break
              end
            end
          end
        end
      end
    end
  end
  if L8_1 then
    L9_1 = {}
    L10_1 = string
    L10_1 = L10_1.find
    L11_1 = A1_1
    L12_1 = "."
    L13_1 = 1
    L14_1 = true
    L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1)
    if L10_1 then
      L10_1 = StringUtil
      L10_1 = L10_1.StringSplit
      L11_1 = A1_1
      L12_1 = "."
      L10_1 = L10_1(L11_1, L12_1)
      L9_1 = L10_1
    else
      L10_1 = {}
      L11_1 = A1_1
      L10_1[1] = L11_1
      L9_1 = L10_1
    end
    L10_1 = L8_1
    L11_1 = ipairs
    L12_1 = L9_1
    L11_1, L12_1, L13_1 = L11_1(L12_1)
    for L14_1, L15_1 in L11_1, L12_1, L13_1 do
      if L10_1 == nil then
        break
      end
      L16_1 = string
      L16_1 = L16_1.isempty
      L17_1 = L15_1
      L16_1 = L16_1(L17_1)
      if L16_1 then
        break
      end
      L16_1 = nil
      L17_1 = string
      L17_1 = L17_1.sub
      L18_1 = L15_1
      L19_1 = #L15_1
      L17_1 = L17_1(L18_1, L19_1)
      if L17_1 == ")" then
        L17_1 = string
        L17_1 = L17_1.match
        L18_1 = L15_1
        L19_1 = "^([%w_]+)%((.*)%)$"
        L17_1, L18_1 = L17_1(L18_1, L19_1)
        if L17_1 then
          L19_1 = type
          L20_1 = L10_1[L17_1]
          L19_1 = L19_1(L20_1)
          if L19_1 == "function" then
            L19_1 = {}
            if L18_1 and L18_1 ~= "" then
              L20_1 = string
              L20_1 = L20_1.gmatch
              L21_1 = L18_1
              L22_1 = "[^,]+"
              L20_1, L21_1, L22_1 = L20_1(L21_1, L22_1)
              for L23_1 in L20_1, L21_1, L22_1 do
                L24_1 = string
                L24_1 = L24_1.trim
                L25_1 = L23_1
                L24_1 = L24_1(L25_1)
                L23_1 = L24_1
                L24_1 = string
                L24_1 = L24_1.match
                L25_1 = L23_1
                L26_1 = "^([%w]+):(.+)$"
                L24_1, L25_1 = L24_1(L25_1, L26_1)
                if L24_1 then
                  if L24_1 == "int" then
                    L26_1 = table
                    L26_1 = L26_1.insert
                    L27_1 = L19_1
                    L28_1 = tonumber
                    L29_1 = L25_1
                    L28_1, L29_1 = L28_1(L29_1)
                    L26_1(L27_1, L28_1, L29_1)
                  else
                    L26_1 = table
                    L26_1 = L26_1.insert
                    L27_1 = L19_1
                    L28_1 = L25_1
                    L26_1(L27_1, L28_1)
                  end
                else
                  L26_1 = table
                  L26_1 = L26_1.insert
                  L27_1 = L19_1
                  L28_1 = L23_1
                  L26_1(L27_1, L28_1)
                end
              end
            end
            L20_1 = L10_1[L17_1]
            L21_1 = L10_1
            L22_1 = unpack
            L23_1 = L19_1
            L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1 = L22_1(L23_1)
            L20_1 = L20_1(L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1)
            L16_1 = L20_1
          end
        end
      end
      if not L16_1 and L10_1 then
        L17_1 = L10_1.Wnd
        if L17_1 then
          L18_1 = L10_1
          L17_1 = L10_1.Wnd
          L19_1 = L15_1
          L20_1 = UIWidgetBase
          L17_1 = L17_1(L18_1, L19_1, L20_1)
          L16_1 = L17_1
        end
      end
      if not L16_1 then
        if A4_1 then
          L17_1 = pairs
          L18_1 = ULuautils
          L18_1 = L18_1.PyGetAllWidgets
          L19_1 = L10_1
          L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1 = L18_1(L19_1)
          L17_1, L18_1, L19_1 = L17_1(L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1)
          for L20_1, L21_1 in L17_1, L18_1, L19_1 do
            L22_1 = string
            L22_1 = L22_1.find
            L23_1 = ULuautils
            L23_1 = L23_1.GetName
            L24_1 = L21_1
            L23_1 = L23_1(L24_1)
            L24_1 = L15_1
            L22_1 = L22_1(L23_1, L24_1)
            if L22_1 then
              L16_1 = L21_1
              break
            end
          end
        else
          L17_1 = ULuautils
          L17_1 = L17_1.GetWidgetByName
          L18_1 = L10_1
          L19_1 = L15_1
          L17_1 = L17_1(L18_1, L19_1)
          L16_1 = L17_1
        end
      end
      L10_1 = L16_1
    end
    L7_1 = L10_1
  end
  if L7_1 == nil then
    L9_1 = _UPVALUE1_
    L10_1 = "GetWidgetByPath not find"
    L11_1 = A0_1
    L12_1 = L5_1
    L13_1 = A1_1
    L9_1(L10_1, L11_1, L12_1, L13_1)
  end
  L9_1 = L7_1
  L10_1 = L8_1
  return L9_1, L10_1
end

-- Original source =?, lines 2276-2288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetWidgetByPath]
GuideLogic.GetWidgetByPath = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L5_1 = _GetWidgetByPathInternal
  L6_1 = A0_1
  L7_1 = A1_1
  L8_1 = A2_1
  L9_1 = A3_1
  L10_1 = A4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  if not L5_1 and not L7_1 then
    L8_1 = _UPVALUE1_.GetHUD
    L9_1 = _UPVALUE2_.GetWorld
    L9_1 = L9_1()
    L10_1 = 0
    L8_1 = L8_1(L9_1, L10_1)
    L9_1 = _UPVALUE2_.hasdestroy
    L10_1 = L8_1
    L9_1 = L9_1(L10_1)
    if L9_1 then
      L9_1 = _UPVALUE3_
      L10_1 = "GetWidgetByPath fail, cannot get base hud "
      L11_1 = A0_1
      L12_1 = A1_1
      L13_1 = A2_1
      L14_1 = A3_1
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1)
      L9_1 = nil
      L10_1 = nil
      L11_1 = nil
      return L9_1, L10_1, L11_1
    end
    L10_1 = L8_1
    L9_1 = L8_1.IsUseNewHudFramework
    L9_1 = L9_1(L10_1)
    L10_1 = _UPVALUE4_
    L11_1 = "GetWidgetByPath fail"
    L12_1 = A0_1
    L13_1 = A1_1
    L14_1 = A2_1
    L15_1 = A3_1
    L16_1 = L9_1
    L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  end
  L8_1 = L5_1
  L9_1 = L6_1
  L10_1 = L7_1
  return L8_1, L9_1, L10_1
end

-- Original source =?, lines 2293-2313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetWidgetByConfig].<upvalue:origGetWidgetByConfig>
GuideLogic.GetWidgetByConfig = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  if not A0_1 then
    L1_1 = _ENV
    L2_1 = "GetWidgetByConfig nil cfg"
    L1_1(L2_1)
    L1_1 = nil
    L2_1 = nil
    L3_1 = nil
    return L1_1, L2_1, L3_1
  end
  L1_1 = A0_1.UIName
  L2_1 = A0_1.IsHudUI
  if L2_1 then
    L2_1 = A0_1.HudConfigName
    if L2_1 then
      L2_1 = A0_1.HudConfigName
      if L2_1 ~= "" then
        L2_1 = A0_1.HudConfigName
        if L2_1 ~= "None" then
          L2_1 = _UPVALUE1_.GetHUD
          L3_1 = _UPVALUE2_.GetWorld
          L3_1 = L3_1()
          L4_1 = 0
          L2_1 = L2_1(L3_1, L4_1)
          L3_1 = _UPVALUE2_.hasdestroy
          L4_1 = L2_1
          L3_1 = L3_1(L4_1)
          if not L3_1 then
            L4_1 = L2_1
            L3_1 = L2_1.IsUseNewHudFramework
            L3_1 = L3_1(L4_1)
            if L3_1 then
              L1_1 = A0_1.HudConfigName
            end
          else
            L3_1 = _ENV
            L4_1 = "GetWidgetByConfig, no baseHud"
            L3_1(L4_1)
          end
        end
      end
    end
  end
  L2_1 = _UPVALUE3_.GetWidgetByPath
  L3_1 = A0_1.BpPath
  L4_1 = A0_1.WidgetName
  L5_1 = L1_1
  L6_1 = A0_1.IsHudUI
  return L2_1(L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 2317-2333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsRootUIValid]
GuideLogic.IsRootUIValid = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = _ENV
  L2_1 = "IsRootUIValid "
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.TableGuideWidgetConfig
  L1_1 = L1_1[A0_1]
  L2_1 = _UPVALUE2_.GetWidgetByConfig
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  L5_1 = _UPVALUE3_.hasdestroy
  L6_1 = L3_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L5_1 = _UPVALUE4_
    L6_1 = "root ui destroyed"
    L5_1(L6_1)
    L5_1 = false
    return L5_1
  end
  L5_1 = _ENV
  L6_1 = "target ui, RenderOpacity:"
  L7_1 = L3_1.RenderOpacity
  L8_1 = "Visibility:"
  L9_1 = L3_1.Visibility
  L5_1(L6_1, L7_1, L8_1, L9_1)
  L5_1 = L3_1.RenderOpacity
  if not (L5_1 <= 0.1) then
    L5_1 = L3_1.Visibility
    L6_1 = _UPVALUE3_.ESlateVisibility
    L6_1 = L6_1.Hidden
    if L5_1 ~= L6_1 then
      L5_1 = L3_1.Visibility
      L6_1 = _UPVALUE3_.ESlateVisibility
      L6_1 = L6_1.Collapsed
      if L5_1 ~= L6_1 then
        goto lbl_41
      end
    end
  end
  L5_1 = false
  do return L5_1 end
  ::lbl_41::
  L5_1 = true
  return L5_1
end

-- Original source =?, lines 2336-2402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsTargetWidgetValidToClick]
GuideLogic.IsTargetWidgetValidToClick__L2336_2402 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = _ENV
  L2_1 = "IsTargetWidgetValid(ToClick) "
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.TableGuideWidgetConfig
  L1_1 = L1_1[A0_1]
  L2_1 = _UPVALUE2_.GetWidgetByConfig
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  L5_1 = _UPVALUE3_.hasdestroy
  L6_1 = L2_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    if L4_1 then
      L5_1 = #L4_1
      if L5_1 ~= 0 then
        goto lbl_25
      end
    end
    L5_1 = _UPVALUE4_
    L6_1 = "not any widget captured"
    L5_1(L6_1)
    L5_1 = false
    return L5_1
  end
  ::lbl_25::
  L5_1 = _UPVALUE3_.hasdestroy
  L6_1 = L2_1
  L5_1 = L5_1(L6_1)
  if not L5_1 then
    L5_1 = _UPVALUE3_.hasdestroy
    L6_1 = L3_1
    L5_1 = L5_1(L6_1)
    if not L5_1 then
      L5_1 = _ENV
      L6_1 = "target ui, RenderOpacity:"
      L7_1 = L3_1.RenderOpacity
      L8_1 = "Visibility:"
      L9_1 = L3_1.Visibility
      L5_1(L6_1, L7_1, L8_1, L9_1)
      L5_1 = L3_1.RenderOpacity
      if not (L5_1 <= 0.1) then
        L5_1 = L3_1.Visibility
        L6_1 = _UPVALUE3_.ESlateVisibility
        L6_1 = L6_1.Hidden
        if L5_1 ~= L6_1 then
          L5_1 = L3_1.Visibility
          L6_1 = _UPVALUE3_.ESlateVisibility
          L6_1 = L6_1.Collapsed
          if L5_1 ~= L6_1 then
            goto lbl_56
          end
        end
      end
      L5_1 = false
      return L5_1
    end
    ::lbl_56::
    L5_1 = _ENV
    L6_1 = "target widget, RenderOpacity:"
    L7_1 = L2_1.RenderOpacity
    L8_1 = "Visibility:"
    L9_1 = L2_1.Visibility
    L5_1(L6_1, L7_1, L8_1, L9_1)
    L5_1 = L2_1.RenderOpacity
    if not (L5_1 <= 0.1) then
      L5_1 = L2_1.Visibility
      L6_1 = _UPVALUE3_.ESlateVisibility
      L6_1 = L6_1.Hidden
      if L5_1 ~= L6_1 then
        L5_1 = L2_1.Visibility
        L6_1 = _UPVALUE3_.ESlateVisibility
        L6_1 = L6_1.Collapsed
        if L5_1 ~= L6_1 then
          goto lbl_77
        end
      end
    end
    L5_1 = false
    return L5_1
  end
  ::lbl_77::
  if L4_1 then
    L5_1 = #L4_1
    if 0 < L5_1 then
      L5_1 = _ENV
      L6_1 = "target widget list, count:"
      L7_1 = #L4_1
      L5_1(L6_1, L7_1)
      L5_1 = _UPVALUE3_.hasdestroy
      L6_1 = L3_1
      L5_1 = L5_1(L6_1)
      if not L5_1 then
        L5_1 = _ENV
        L6_1 = "target ui, RenderOpacity:"
        L7_1 = L3_1.RenderOpacity
        L8_1 = "Visibility:"
        L9_1 = L3_1.Visibility
        L5_1(L6_1, L7_1, L8_1, L9_1)
        L5_1 = L3_1.RenderOpacity
        if not (L5_1 <= 0.1) then
          L5_1 = L3_1.Visibility
          L6_1 = _UPVALUE3_.ESlateVisibility
          L6_1 = L6_1.Hidden
          if L5_1 ~= L6_1 then
            L5_1 = L3_1.Visibility
            L6_1 = _UPVALUE3_.ESlateVisibility
            L6_1 = L6_1.Collapsed
            if L5_1 ~= L6_1 then
              goto lbl_112
            end
          end
        end
        L5_1 = false
        return L5_1
      end
      ::lbl_112::
      L5_1 = 0
      L6_1 = _UPVALUE3_.ipairs
      L7_1 = L4_1
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      for L9_1, L10_1 in L6_1, L7_1, L8_1 do
        if L10_1 then
          L11_1 = _UPVALUE3_.hasdestroy
          L12_1 = L10_1
          L11_1 = L11_1(L12_1)
          if not L11_1 then
            L11_1 = L10_1.RenderOpacity
            if 0.1 < L11_1 then
              L11_1 = L10_1.Visibility
              L12_1 = _UPVALUE3_.ESlateVisibility
              L12_1 = L12_1.Hidden
              if L11_1 ~= L12_1 then
                L11_1 = L10_1.Visibility
                L12_1 = _UPVALUE3_.ESlateVisibility
                L12_1 = L12_1.Collapsed
                if L11_1 ~= L12_1 then
                  L5_1 = L5_1 + 1
                end
              end
            end
          end
        end
      end
      L6_1 = _ENV
      L7_1 = "valid widget count:"
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
      if L5_1 == 0 then
        L6_1 = false
        return L6_1
      end
    end
  end
  L5_1 = true
  return L5_1
end

-- Original source =?, lines 2405-2414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsValidWidget]
GuideLogic.IsValidWidget = function(A0_1)
  local L1_1, L2_1
  if A0_1 then
    L1_1 = isvalid
    L2_1 = A0_1
    L1_1 = L1_1(L2_1)
    if L1_1 then
      goto lbl_10
    end
  end
  L1_1 = false
  do return L1_1 end
  ::lbl_10::
  L1_1 = type
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 == "table" then
    L1_1 = A0_1.__cppinst
    if L1_1 then
      L1_1 = slua
      L1_1 = L1_1.isValid
      L2_1 = A0_1.__cppinst
      L1_1 = L1_1(L2_1)
      if not L1_1 then
        L1_1 = false
        return L1_1
      end
    end
  end
  L1_1 = hasdestroy
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 2418-2435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetGlobalPosAndSizeByWidget]
GuideLogic.GetGlobalPosAndSizeByWidget = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = IsValidWidget
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "GetGlobalPosAndSizeByWidget fail, nil widget"
    L3_1 = _UPVALUE2_.Module
    L3_1 = L3_1.Guide
    L3_1 = L3_1.Field
    L4_1 = L3_1
    L3_1 = L3_1.GetCurGuideId
    L3_1, L4_1, L5_1, L6_1, L7_1, L8_1 = L3_1(L4_1)
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
    L1_1 = _UPVALUE2_.FVector2D
    L2_1 = 0
    L3_1 = 0
    L1_1 = L1_1(L2_1, L3_1)
    L2_1 = _UPVALUE2_.FVector2D
    L3_1 = 0
    L4_1 = 0
    L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1 = L2_1(L3_1, L4_1)
    return L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  end
  L1_1 = A0_1.GetCachedGeometry
  if not L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "widget.GetCachedGeometry fail, nil func"
    L3_1 = A0_1
    L4_1 = _UPVALUE2_.Module
    L4_1 = L4_1.Guide
    L4_1 = L4_1.Field
    L5_1 = L4_1
    L4_1 = L4_1.GetCurGuideId
    L4_1, L5_1, L6_1, L7_1, L8_1 = L4_1(L5_1)
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
    L1_1 = _UPVALUE2_.FVector2D
    L2_1 = 0
    L3_1 = 0
    L1_1 = L1_1(L2_1, L3_1)
    L2_1 = _UPVALUE2_.FVector2D
    L3_1 = 0
    L4_1 = 0
    L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1 = L2_1(L3_1, L4_1)
    return L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  end
  L2_1 = A0_1
  L1_1 = A0_1.GetCachedGeometry
  L1_1 = L1_1(L2_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetAbsolutePositionAtCoordinates
  L4_1 = _UPVALUE2_.FVector2D
  L5_1 = 0
  L6_1 = 0
  L4_1, L5_1, L6_1, L7_1, L8_1 = L4_1(L5_1, L6_1)
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L4_1 = L1_1
  L3_1 = L1_1.GetAbsolutePositionAtCoordinates
  L5_1 = _UPVALUE2_.FVector2D
  L6_1 = 1
  L7_1 = 1
  L5_1, L6_1, L7_1, L8_1 = L5_1(L6_1, L7_1)
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
  L4_1 = L2_1
  L5_1 = _UPVALUE2_.FVector2D
  L6_1 = L3_1.X
  L7_1 = L2_1.X
  L6_1 = L6_1 - L7_1
  L7_1 = L3_1.Y
  L8_1 = L2_1.Y
  L7_1 = L7_1 - L8_1
  L5_1, L6_1, L7_1, L8_1 = L5_1(L6_1, L7_1)
  return L4_1, L5_1, L6_1, L7_1, L8_1
end

-- Original source =?, lines 2437-2452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetLocalPosAndSize]
GuideLogic.GetLocalPosAndSize = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  if A0_1 == nil then
    L3_1 = _ENV
    L4_1 = "GetLocalPosAndSize fail, nil parentWidget"
    L3_1(L4_1)
    L3_1 = _UPVALUE1_.FVector2D
    L4_1 = 0
    L5_1 = 0
    L3_1 = L3_1(L4_1, L5_1)
    L4_1 = _UPVALUE1_.FVector2D
    L5_1 = 0
    L6_1 = 0
    L4_1, L5_1, L6_1, L7_1 = L4_1(L5_1, L6_1)
    return L3_1, L4_1, L5_1, L6_1, L7_1
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetCachedGeometry
  L3_1 = L3_1(L4_1)
  if L3_1 == nil then
    L4_1 = _ENV
    L5_1 = "GetLocalPosAndSize fail, nil parentWidgetGeometry"
    L4_1(L5_1)
    L4_1 = _UPVALUE1_.FVector2D
    L5_1 = 0
    L6_1 = 0
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = _UPVALUE1_.FVector2D
    L6_1 = 0
    L7_1 = 0
    L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
    return L4_1, L5_1, L6_1, L7_1
  end
  L5_1 = L3_1
  L4_1 = L3_1.AbsoluteToLocal
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  L6_1 = L3_1
  L5_1 = L3_1.AbsoluteToLocal
  L7_1 = A1_1 + A2_1
  L5_1 = L5_1(L6_1, L7_1)
  L5_1 = L5_1 - L4_1
  L6_1 = L4_1
  L7_1 = L5_1
  return L6_1, L7_1
end

-- Original source =?, lines 2457-2498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetRealClickTipsText]
GuideLogic.GetRealClickTipsText = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1.TipsText
  L2_1 = A0_1.Options
  L3_1 = EGuideClickConfigOption
  L3_1 = L3_1.HDNoFallbackText
  L2_1 = L2_1 & L3_1
  L2_1 = L2_1 ~= 0
  L3_1 = _UPVALUE1_.IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = _UPVALUE1_.string
    L3_1 = L3_1.isempty
    L4_1 = A0_1.TipsTextForHD
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L1_1 = A0_1.TipsTextForHD
    else
      if L2_1 then
        L1_1 = ""
      else
      end
    end
  end
  L3_1 = _UPVALUE1_.IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = _UPVALUE2_.IsGamepad
    L3_1 = L3_1()
    if L3_1 then
      L1_1 = ""
      L3_1 = A0_1.TipsTextForGamePad
      L4_1 = _UPVALUE2_.IsXBoxGamepad
      L4_1 = L4_1()
      if L4_1 then
        L4_1 = #L3_1
        if 1 <= L4_1 then
          L4_1 = L3_1[1]
          if L4_1 then
            L5_1 = _UPVALUE1_.string
            L5_1 = L5_1.isempty
            L6_1 = L4_1
            L5_1 = L5_1(L6_1)
            if not L5_1 then
              L1_1 = L4_1
            end
          end
        end
      end
      L4_1 = _UPVALUE2_.IsPSGamepad
      L4_1 = L4_1()
      if L4_1 then
        L4_1 = #L3_1
        if 2 <= L4_1 then
          L4_1 = L3_1[2]
          if L4_1 then
            L5_1 = _UPVALUE1_.string
            L5_1 = L5_1.isempty
            L6_1 = L4_1
            L5_1 = L5_1(L6_1)
            if not L5_1 then
              L1_1 = L4_1
            end
          end
        end
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 2500-2529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetRealClickTipsAudio]
GuideLogic.GetRealClickTipsAudio = function(A0_1)
  local L1_1, L2_1
  if not A0_1 then
    return
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.IsGamepad
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = A0_1.TipsAudioForConsole
      if L1_1 then
        L1_1 = FLuaHelper
        L1_1 = L1_1.SoftObjectPtrToString
        L2_1 = A0_1.TipsAudioForConsole
        L1_1 = L1_1(L2_1)
        if L1_1 ~= "" then
          L1_1 = A0_1.TipsAudioForConsole
          return L1_1
        end
      end
    end
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.IsGamepad
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = A0_1.TipsAudioForGamePad
      if L1_1 then
        L1_1 = FLuaHelper
        L1_1 = L1_1.SoftObjectPtrToString
        L2_1 = A0_1.TipsAudioForGamePad
        L1_1 = L1_1(L2_1)
        if L1_1 ~= "" then
          L1_1 = A0_1.TipsAudioForGamePad
          return L1_1
        end
      end
    end
  end
  L1_1 = DFHD_LUA
  if L1_1 == 1 then
    L1_1 = A0_1.TipsAudioForHD
    if L1_1 then
      L1_1 = FLuaHelper
      L1_1 = L1_1.SoftObjectPtrToString
      L2_1 = A0_1.TipsAudioForHD
      L1_1 = L1_1(L2_1)
      if L1_1 ~= "" then
        L1_1 = A0_1.TipsAudioForHD
        return L1_1
      end
    end
  end
  L1_1 = A0_1.TipsAudio
  return L1_1
end

-- Original source =?, lines 2534-2562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetRealPopWindowDesc]
GuideLogic.GetRealPopWindowDesc = function(A0_1)
  local L1_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.IsGamepad
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = A0_1.DescInfoForHDWithGamepad
      if L1_1 then
        L1_1 = A0_1.DescInfoForHDWithGamepad
        L1_1 = #L1_1
        if 0 < L1_1 then
          L1_1 = A0_1.DescInfoForHDWithGamepad
          return L1_1
        end
      end
    end
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.IsGamepad
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = A0_1.DescInfoForGamePad
      if L1_1 then
        L1_1 = A0_1.DescInfoForGamePad
        L1_1 = #L1_1
        if 0 < L1_1 then
          L1_1 = A0_1.DescInfoForGamePad
          return L1_1
        end
      end
    end
  end
  L1_1 = DFHD_LUA
  if L1_1 == 1 then
    L1_1 = A0_1.DescInfoForHD
    if L1_1 then
      L1_1 = A0_1.DescInfoForHD
      L1_1 = #L1_1
      if 0 < L1_1 then
        L1_1 = A0_1.DescInfoForHD
        return L1_1
      end
    end
  end
  L1_1 = A0_1.DescInfo
  return L1_1
end

-- Original source =?, lines 2564-2590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetRealPopWindowAudio]
GuideLogic.GetRealPopWindowAudio = function(A0_1)
  local L1_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.IsGamepad
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = A0_1.AudioForHDWithGamepad
      if L1_1 ~= nil then
        L1_1 = A0_1.AudioForHDWithGamepad
        return L1_1
      end
    end
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.IsGamepad
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = A0_1.AudioForGamePad
      if L1_1 ~= nil then
        L1_1 = A0_1.AudioForGamePad
        return L1_1
      end
    end
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1.AudioForHD
    return L1_1
  end
  L1_1 = A0_1.Audio
  return L1_1
end

-- Original source =?, lines 2594-2614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:StaticAsyncSetImagePath]
GuideLogic.StaticAsyncSetImagePath = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  if A0_1 == nil then
    L2_1 = _ENV
    L3_1 = "GuideLogicStaticAsyncSetImagePath = "
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
    return
  end

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = nil
    L2_2 = _UPVALUE0_.type
    L3_2 = A0_1
    L2_2 = L2_2(L3_2)
    if L2_2 == "string" then
      L2_2 = A0_1
      L1_2 = A0_2[L2_2]
    else
      L2_2 = A0_1.AssetPathName
      L1_2 = A0_2[L2_2]
    end
    L2_2 = _UPVALUE0_.hasdestroy
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = _ENV
      L3_2 = "GuideLogicStaticAsyncSetImagePath load image fail = "
      L4_2 = A0_1
      L2_2(L3_2, L4_2)
    end
    L2_2 = _UPVALUE3_
    L3_2 = L1_2
    L2_2(L3_2)
  end

  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ResourceManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncLoadResource
  L5_1 = _UPVALUE1_.Facade
  L5_1 = L5_1.UIManager
  L5_1 = L5_1.UIImagePaperSpriteStub
  L6_1 = A0_1
  L7_1 = L2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 2627-2633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsGuideGMShow]
GuideLogic.IsGuideGMShow = function()
  local L0_1, L1_1
  L0_1 = VersionUtil
  L0_1 = L0_1.IsShipping
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = false
    return L0_1
  end
  L0_1 = CloseModuleType
  L0_1 = L0_1.bIsCloseGM
  L0_1 = IsInEditor
  L0_1 = not L0_1 or L0_1
  return L0_1
end

-- Original source =?, lines 2638-2641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsForceGuide]
GuideLogic.IsForceGuide = function()
  local L0_1, L1_1, L2_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetCurGuideData
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.IsForceGuideByData
  L2_1 = L0_1
  return L1_1(L2_1)
end

-- Original source =?, lines 2643-2669.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsForceGuideByData]
GuideLogic.IsForceGuideByData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  if not A0_1 then
    L1_1 = false
    return L1_1
  end
  L2_1 = A0_1
  L1_1 = A0_1.GetGuideType
  L1_1 = L1_1(L2_1)
  L2_1 = EGuideData
  L3_1 = L2_1.WeakClick
  if L1_1 == L3_1 then
    L3_1 = false
    return L3_1
  else
    L3_1 = L2_1.HDWeakClick
    if L1_1 == L3_1 then
      L3_1 = false
      return L3_1
    else
      L3_1 = L2_1.HDPopDescAndWeakClick
      if L1_1 == L3_1 then
        L3_1 = false
        return L3_1
      else
        L3_1 = L2_1.Event
        if L1_1 == L3_1 then
          L4_1 = A0_1
          L3_1 = A0_1.GetGuideCfg
          L3_1 = L3_1(L4_1)
          L3_1 = L3_1.IsSwallowTouch
          return L3_1
        else
          L3_1 = L2_1.HDPopTips
          if L1_1 == L3_1 then
            L4_1 = A0_1
            L3_1 = A0_1.GetGuideCfg
            L3_1 = L3_1(L4_1)
            L3_1 = L3_1.IsSwallowTouch
            return L3_1
          else
            L3_1 = L2_1.Delay
            if L1_1 == L3_1 then
              L4_1 = A0_1
              L3_1 = A0_1.GetGuideCfg
              L3_1 = L3_1(L4_1)
              L3_1 = L3_1.IsSwallowTouch
              return L3_1
            else
              L3_1 = L2_1.Click
              if L1_1 ~= L3_1 then
                L3_1 = L2_1.HDClick
                if not L3_1 then
                  goto lbl_61
                end
              end
              L3_1 = A0_1.bNoMask
              if L3_1 == true then
                L3_1 = false
                return L3_1
              end
            end
          end
        end
      end
    end
  end
  ::lbl_61::
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 2673-2708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:UpdateHDInputState]
GuideLogic.UpdateHDInputState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = DFHD_LUA
  if L1_1 == 1 then
    L1_1 = setdefault
    L2_1 = A0_1
    L3_1 = _UPVALUE1_.IsForceGuide
    L3_1 = L3_1()
    L3_1 = Module
    L3_1 = L3_1.Guide
    L3_1 = L3_1.Field
    L4_1 = L3_1
    L3_1 = L3_1.GetInputStateInGame
    L3_1 = not L3_1 and L3_1
    L1_1 = L1_1(L2_1, L3_1)
    A0_1 = L1_1
    L1_1 = _UPVALUE2_
    L2_1 = "UpdateHDInputState"
    L3_1 = A0_1
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.GetHUD
    L2_1 = GetWorld
    L2_1 = L2_1()
    L3_1 = 0
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L3_1 = L1_1
      L2_1 = L1_1.IsUseNewHudFramework
      L2_1 = L2_1(L3_1)
      if L2_1 then
        if A0_1 then
          L3_1 = L1_1
          L2_1 = L1_1.RemoveHudOrState
          L4_1 = "GHS_GuideDisableInput"
          L5_1 = false
          L6_1 = false
          L2_1(L3_1, L4_1, L5_1, L6_1)
        else
          L3_1 = L1_1
          L2_1 = L1_1.AddHudOrState
          L4_1 = "GHS_GuideDisableInput"
          L5_1 = nil
          L6_1 = false
          L2_1(L3_1, L4_1, L5_1, L6_1)
        end
    end
    else
      L2_1 = UE
      L2_1 = L2_1.HUDStateManager
      L2_1 = L2_1.Get
      L3_1 = GetWorld
      L3_1, L4_1, L5_1, L6_1 = L3_1()
      L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
      L3_1 = isvalid
      L4_1 = L2_1
      L3_1 = L3_1(L4_1)
      if L3_1 then
        if A0_1 then
          L4_1 = L2_1
          L3_1 = L2_1.RemoveState
          L5_1 = UE
          L5_1 = L5_1.GameHUDSate
          L5_1 = L5_1.GHS_GuideDisableInput
          L6_1 = true
          L3_1(L4_1, L5_1, L6_1)
        else
          L4_1 = L2_1
          L3_1 = L2_1.AddState
          L5_1 = UE
          L5_1 = L5_1.GameHUDSate
          L5_1 = L5_1.GHS_GuideDisableInput
          L6_1 = true
          L3_1(L4_1, L5_1, L6_1)
        end
      end
    end
  end
end

-- Original source =?, lines 2711-2726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetInputStateAllPlatform]
GuideLogic.SetInputStateAllPlatform = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "SetInputStateAllPlatform"
  L3_1 = A0_1
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.GuideServer
  L5_1 = L4_1
  L4_1 = L4_1.IsWaitServerUpdateGuideData
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE2_.IsInPauseState
  L5_1 = L5_1()
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.setdefault
  L2_1 = A0_1
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.GuideServer
  L4_1 = L3_1
  L3_1 = L3_1.IsWaitServerUpdateGuideData
  L3_1 = L3_1(L4_1)
  L3_1 = _UPVALUE2_.IsInPauseState
  L3_1 = not L3_1 or L3_1
  L1_1 = L1_1(L2_1, L3_1)
  A0_1 = L1_1
  if A0_1 then
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.EnableInput
    L3_1 = _UPVALUE1_.EInputChangeReason
    L3_1 = L3_1.BusinessPending
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.RemoveFlagShowUI
    L3_1 = _UPVALUE3_.EGuideShowUIFlag
    L3_1 = L3_1.WaitGuideData
    L1_1(L2_1, L3_1)
  else
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.DisableInput
    L3_1 = _UPVALUE1_.EInputChangeReason
    L3_1 = L3_1.BusinessPending
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.AddFlagShowUI
    L3_1 = _UPVALUE3_.EGuideShowUIFlag
    L3_1 = L3_1.WaitGuideData
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 2729-2755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetCustomRooleteeMedItem]
GuideLogic.SetCustomRooleteeMedItem = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = A0_1 ~= nil
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = Module
  L2_1 = L2_1.HUDToolBar
  L3_1 = L2_1
  L2_1 = L2_1.SetFlagDisableCommendInGuide
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1.bChangeRouletteState = A1_1
  if A0_1 == nil and A1_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = Module
  L2_1 = L2_1.HUDToolBar
  L3_1 = L2_1
  L2_1 = L2_1.GetMedItemsInOrder
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L3_1 = false
    return L3_1
  end
  L3_1 = nil
  L4_1 = ipairs
  L5_1 = L2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.id
    if A0_1 == L9_1 then
      L3_1 = L8_1
    end
  end
  if L3_1 then
    L4_1 = Module
    L4_1 = L4_1.HUDToolBar
    L5_1 = L4_1
    L4_1 = L4_1.SetCurSelectMedkitItemWrap
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    L4_1 = true
    return L4_1
  end
  L4_1 = false
  return L4_1
end

-- Original source =?, lines 2757-2766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DelayOpenUIInGame]
GuideLogic.DelayOpenUIInGame = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = _UPVALUE1_
  L2_1 = "DelayOpenUIInGame"
  L3_1 = L0_1._delayShowDataInGame
  L3_1 = #L3_1
  L1_1(L2_1, L3_1)
  L1_1 = ipairs
  L2_1 = L0_1._delayShowDataInGame
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_
    L7_1 = "DelayOpenUIInGame"
    L8_1 = L5_1[1]
    L9_1 = L5_1[2]
    L10_1 = L5_1[3]
    L6_1(L7_1, L8_1, L9_1, L10_1)
    L6_1 = _UPVALUE2_.CommonCloseCacheGuideUI
    L7_1 = L5_1[1]
    L8_1 = L5_1[2]
    L6_1(L7_1, L8_1)
    L6_1 = _UPVALUE2_.CommonOpenCacheGuideUI
    L7_1 = L5_1[1]
    L8_1 = L5_1[2]
    L9_1 = L5_1[3]
    L6_1(L7_1, L8_1, L9_1)
  end
  L1_1 = {}
  L0_1._delayShowDataInGame = L1_1
end

-- Original source =?, lines 2768-2772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:AddDelayOpenUIInGame]
GuideLogic.AddDelayOpenUIInGame = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = _UPVALUE1_
  L3_1 = "AddDelayOpenUIInGame"
  L4_1 = L1_1._delayShowDataInGame
  L4_1 = #L4_1
  L2_1(L3_1, L4_1)
  L2_1 = table
  L2_1 = L2_1.insert
  L3_1 = L1_1._delayShowDataInGame
  L4_1 = A0_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2774-2817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CommonOpenCacheGuideUI]
GuideLogic.CommonOpenCacheGuideUI = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.GetCurrentGameFlow
  L3_1 = L3_1(L4_1)
  L4_1 = EGameFlowStageType
  L4_1 = L4_1.LobbyToGame
  if L3_1 ~= L4_1 then
    L4_1 = EGameFlowStageType
    L4_1 = L4_1.SafeHouseToGame
    if L3_1 ~= L4_1 then
      goto lbl_27
    end
  end
  L4_1 = _UPVALUE1_
  L5_1 = "CommonOpenCacheGuideUI, need delay"
  L6_1 = L3_1
  L7_1 = A0_1
  L8_1 = A1_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = _UPVALUE2_.AddDelayOpenUIInGame
  L5_1 = {}
  L6_1 = A0_1
  L7_1 = A1_1
  L8_1 = A2_1
  L5_1[1] = L6_1
  L5_1[2] = L7_1
  L5_1[3] = L8_1
  L4_1(L5_1)
  do return end
  ::lbl_27::
  L4_1 = Module
  L4_1 = L4_1.Guide
  L4_1 = L4_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.GetCacheUIIns
  L6_1 = A0_1
  L4_1 = L4_1(L5_1, L6_1)

  function L5_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = Module
    L1_2 = L1_2.Guide
    L1_2 = L1_2.Field
    L1_2 = L1_2.curUseUIDict
    L2_2 = A0_1
    L1_2 = L1_2[L2_2]
    if not L1_2 then
      L2_2 = {}
      L1_2 = L2_2
      L2_2 = Module
      L2_2 = L2_2.Guide
      L2_2 = L2_2.Field
      L2_2 = L2_2.curUseUIDict
      L3_2 = A0_1
      L2_2[L3_2] = L1_2
    end
    L2_2 = _UPVALUE2_
    L1_2[L2_2] = A0_2
    L3_2 = A0_2
    L2_2 = A0_2.SetData
    L4_2 = _UPVALUE3_
    L2_2(L3_2, L4_2)
    L2_2 = _UPVALUE4_.bShe4ManageLoadingUI
    if L2_2 then
      L2_2 = Module
      L2_2 = L2_2.Guide
      L2_2 = L2_2.Field
      L2_2 = L2_2.curLoadingUIDict
      L3_2 = A0_1
      L2_2 = L2_2[L3_2]
      if L2_2 then
        L3_2 = _UPVALUE2_
        L2_2[L3_2] = nil
      end
    end
  end

  if L4_1 then
    L7_1 = L4_1
    L6_1 = L4_1.StopAllAnimations
    L6_1(L7_1)
    L6_1 = L5_1
    L7_1 = L4_1
    L6_1(L7_1)
    L7_1 = L4_1
    L6_1 = L4_1.SetVisibility
    L8_1 = ESlateVisibility
    L8_1 = L8_1.SelfHitTestInvisible
    L6_1(L7_1, L8_1)
    L7_1 = L4_1
    L6_1 = L4_1.Show
    L6_1(L7_1)
  else
    L6_1 = Facade
    L6_1 = L6_1.UIManager
    L7_1 = L6_1
    L6_1 = L6_1.AsyncShowUI
    L8_1 = A0_1
    L9_1 = L5_1
    L10_1 = nil
    L11_1 = A2_1
    L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
    L7_1 = _UPVALUE3_.bShe4ManageLoadingUI
    if L7_1 then
      L8_1 = L6_1
      L7_1 = L6_1.CheckIsPendingCreate
      L7_1 = L7_1(L8_1)
      if L7_1 then
        L7_1 = Module
        L7_1 = L7_1.Guide
        L7_1 = L7_1.Field
        L7_1 = L7_1.curLoadingUIDict
        L7_1 = L7_1[A0_1]
        if not L7_1 then
          L8_1 = Module
          L8_1 = L8_1.Guide
          L8_1 = L8_1.Field
          L8_1 = L8_1.curLoadingUIDict
          L9_1 = {}
          L8_1[A0_1] = L9_1
        end
        L8_1 = Module
        L8_1 = L8_1.Guide
        L8_1 = L8_1.Field
        L8_1 = L8_1.curLoadingUIDict
        L8_1 = L8_1[A0_1]
        L8_1[A1_1] = L6_1
      end
    end
  end
end

-- Original source =?, lines 2819-2860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CommonCloseCacheGuideUI]
GuideLogic.CommonCloseCacheGuideUI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = bShe4ManageLoadingUI
  if L2_1 then
    L2_1 = 0
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.Guide
    L3_1 = L3_1.Field
    L3_1 = L3_1.curLoadingUIDict
    L3_1 = L3_1[A0_1]
    if L3_1 then
      if A1_1 and 0 < A1_1 then
        L4_1 = L3_1[A1_1]
        if L4_1 then
          L4_1 = _UPVALUE1_.Facade
          L4_1 = L4_1.UIManager
          L5_1 = L4_1
          L4_1 = L4_1.CloseUIByHandle
          L6_1 = L3_1[A1_1]
          L4_1(L5_1, L6_1)
          L3_1[A1_1] = nil
          L2_1 = L2_1 + 1
        end
      else
        L4_1 = _UPVALUE1_.pairs
        L5_1 = L3_1
        L4_1, L5_1, L6_1 = L4_1(L5_1)
        for L7_1, L8_1 in L4_1, L5_1, L6_1 do
          L9_1 = _UPVALUE1_.Facade
          L9_1 = L9_1.UIManager
          L10_1 = L9_1
          L9_1 = L9_1.CloseUIByHandle
          L11_1 = L8_1
          L9_1(L10_1, L11_1)
          L2_1 = L2_1 + 1
        end
        L4_1 = _UPVALUE1_.Module
        L4_1 = L4_1.Guide
        L4_1 = L4_1.Field
        L4_1 = L4_1.curLoadingUIDict
        L5_1 = {}
        L4_1[A0_1] = L5_1
      end
    end
    if 0 < L2_1 then
      L4_1 = _UPVALUE2_
      L5_1 = "CommonCloseCacheGuideUI closed loading ui count:"
      L6_1 = L2_1
      L7_1 = A0_1
      L8_1 = A1_1
      L4_1(L5_1, L6_1, L7_1, L8_1)
    end
  end
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1 = L2_1.curUseUIDict
  L2_1 = L2_1[A0_1]
  if not L2_1 then
    return
  end
  if A1_1 and 0 < A1_1 then
    L3_1 = L2_1[A1_1]
    if L3_1 then
      L3_1 = L2_1[A1_1]
      L4_1 = L3_1
      L3_1 = L3_1.RecycleSelf
      L3_1(L4_1)
      L2_1[A1_1] = nil
      L3_1 = true
      return L3_1
    end
  else
    L3_1 = _UPVALUE1_.pairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L9_1 = L7_1
      L8_1 = L7_1.RecycleSelf
      L8_1(L9_1)
    end
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.Guide
    L3_1 = L3_1.Field
    L3_1 = L3_1.curUseUIDict
    L4_1 = {}
    L3_1[A0_1] = L4_1
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 2862-2890.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CommonCloseAllCacheGuideUI]
GuideLogic.CommonCloseAllCacheGuideUI = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L0_1 = bShe4ManageLoadingUI
  if L0_1 then
    L0_1 = 0
    L1_1 = _UPVALUE1_.pairs
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L2_1 = L2_1.curLoadingUIDict
    L1_1, L2_1, L3_1 = L1_1(L2_1)
    for L4_1, L5_1 in L1_1, L2_1, L3_1 do
      L6_1 = _UPVALUE1_.pairs
      L7_1 = L5_1
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      for L9_1, L10_1 in L6_1, L7_1, L8_1 do
        L11_1 = _UPVALUE1_.Facade
        L11_1 = L11_1.UIManager
        L12_1 = L11_1
        L11_1 = L11_1.CloseUIByHandle
        L13_1 = L10_1
        L11_1(L12_1, L13_1)
        L0_1 = L0_1 + 1
      end
    end
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = {}
    L1_1.curLoadingUIDict = L2_1
    if 0 < L0_1 then
      L1_1 = _UPVALUE2_
      L2_1 = "CommonCloseAllCacheGuideUI closed loading ui count:"
      L3_1 = L0_1
      L1_1(L2_1, L3_1)
    end
  end
  L0_1 = 0
  L1_1 = _UPVALUE1_.pairs
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1 = L2_1.curUseUIDict
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE1_.pairs
    L7_1 = L5_1
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    for L9_1, L10_1 in L6_1, L7_1, L8_1 do
      L12_1 = L10_1
      L11_1 = L10_1.RecycleSelf
      L11_1(L12_1)
      L0_1 = L0_1 + 1
    end
  end
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = {}
  L1_1.curUseUIDict = L2_1
  if 0 < L0_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "CommonCloseAllCacheGuideUI closed ui count:"
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 2892-2898.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CommonGetCacheGuideUI]
GuideLogic.CommonGetCacheGuideUI = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1 = L2_1.curUseUIDict
  L2_1 = L2_1[A0_1]
  if not L2_1 then
    return
  end
  if A1_1 and 0 < A1_1 then
    L3_1 = L2_1[A1_1]
    return L3_1
  end
end

-- Original source =?, lines 2900-2935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CommonSetGuideUIValidState]
GuideLogic.CommonSetGuideUIValidState = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = VersionUtil
  L3_1 = L3_1.IsShipping
  L3_1 = L3_1()
  if not A1_1 then
    L4_1 = false
    return L4_1
  end
  L4_1 = Module
  L4_1 = L4_1.Guide
  L4_1 = L4_1.Field
  L4_1 = L4_1.curUseUIDict
  L4_1 = L4_1[A0_1]
  if not L4_1 then
    L5_1 = false
    return L5_1
  end
  L5_1 = L4_1[A1_1]
  if L5_1 then
    L5_1 = L4_1[A1_1]
    if A2_1 then
      L6_1 = L5_1.Restart
      if L6_1 then
        L7_1 = L5_1
        L6_1 = L5_1.Restart
        L6_1(L7_1)
      else
        L7_1 = L5_1
        L6_1 = L5_1.SetVisibility
        L8_1 = ESlateVisibility
        L8_1 = L8_1.SelfHitTestInvisible
        L6_1(L7_1, L8_1)
      end
      if not L3_1 then
        L6_1 = _UPVALUE1_
        L7_1 = "CommonSetGuideUIValidState set valid"
        L8_1 = A0_1
        L9_1 = A1_1
        L10_1 = L5_1.Restart
        L10_1 = L10_1 == nil
        L6_1(L7_1, L8_1, L9_1, L10_1)
      end
    else
      L6_1 = L5_1.Pause
      if L6_1 then
        L7_1 = L5_1
        L6_1 = L5_1.Pause
        L6_1(L7_1)
      else
        L7_1 = L5_1
        L6_1 = L5_1.SetVisibility
        L8_1 = ESlateVisibility
        L8_1 = L8_1.Collapsed
        L6_1(L7_1, L8_1)
      end
      if not L3_1 then
        L6_1 = _UPVALUE1_
        L7_1 = "CommonSetGuideUIValidState set invalid"
        L8_1 = A0_1
        L9_1 = A1_1
        L10_1 = L5_1.Pause
        L10_1 = L10_1 == nil
        L6_1(L7_1, L8_1, L9_1, L10_1)
      end
    end
    L6_1 = true
    return L6_1
  end
  L5_1 = false
  return L5_1
end

-- Original source =?, lines 2940-2953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncMiniMapExit]
GuideLogic.getWidgetFuncMiniMapExit = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = import
  L2_1 = "DFMHudHelper"
  L1_1 = L1_1(L2_1)
  L2_1 = {}
  L3_1 = Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Field
  L4_1 = {}
  L3_1.miniMapMarkItemListInGame = L4_1
  L4_1 = pairs
  L5_1 = L1_1.GetActiveExitIconInBigMap
  L6_1 = GetWorld
  L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L6_1()
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  L4_1, L5_1, L6_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = ULuautils
    L9_1 = L9_1.GetWidgetByName
    L10_1 = L8_1
    L11_1 = "DFButton_Select"
    L9_1 = L9_1(L10_1, L11_1)
    L10_1 = L9_1
    L11_1 = table
    L11_1 = L11_1.insert
    L12_1 = L2_1
    L13_1 = L10_1
    L11_1(L12_1, L13_1)
    L11_1 = table
    L11_1 = L11_1.insert
    L12_1 = L3_1.miniMapMarkItemListInGame
    L13_1 = L8_1
    L11_1(L12_1, L13_1)
  end
  L4_1 = nil
  L5_1 = nil
  L6_1 = L2_1
  return L4_1, L5_1, L6_1
end

-- Original source =?, lines 2955-2965.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncMiniMapHighValueBox]
GuideLogic.getWidgetFuncMiniMapHighValueBox = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = import
  L2_1 = "DFMHudHelper"
  L1_1 = L1_1(L2_1)
  L2_1 = {}
  L3_1 = _UPVALUE1_.GetHighValueBoxIconInBigMap
  L3_1 = L3_1()
  L4_1 = pairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = ULuautils
    L9_1 = L9_1.GetWidgetByName
    L10_1 = L8_1
    L11_1 = "DFButton_Select"
    L9_1 = L9_1(L10_1, L11_1)
    L10_1 = L9_1
    L11_1 = table
    L11_1 = L11_1.insert
    L12_1 = L2_1
    L13_1 = L10_1
    L11_1(L12_1, L13_1)
  end
  L4_1 = nil
  L5_1 = nil
  L6_1 = L2_1
  return L4_1, L5_1, L6_1
end

-- Original source =?, lines 2967-2979.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncQuestObject]
GuideLogic.getWidgetFuncQuestObject = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = import
  L2_1 = "DFMHudHelper"
  L1_1 = L1_1(L2_1)
  L2_1 = {}
  L3_1 = Module
  L3_1 = L3_1.Guide
  L4_1 = L3_1
  L3_1 = L3_1.GetNewPlayerGuideItemInfo
  L5_1 = _UPVALUE1_.NewPlayerGuideSpecItem
  L5_1 = L5_1.questObjectIdInGame
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = nil
  if L3_1 then
    L5_1 = tonumber
    L6_1 = L3_1[1]
    L5_1 = L5_1(L6_1)
    L4_1 = L5_1
  else
    L5_1 = nil
    return L5_1
  end
  L5_1 = L1_1.GetQuestObjectionIconInBigMap
  L6_1 = GetWorld
  L6_1 = L6_1()
  L7_1 = L4_1
  L5_1 = L5_1(L6_1, L7_1)
  return L5_1
end

-- Original source =?, lines 2981-2990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncMiniMapExitMark]
GuideLogic.getWidgetFuncMiniMapExitMark = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = pairs
  L2_1 = L0_1.miniMapMarkItemListInGame
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = L5_1.bIsSelected
    if L6_1 then
      L6_1 = L5_1.MarkBtn
      L7_1 = L6_1
      L8_1 = nil
      L9_1 = nil
      return L7_1, L8_1, L9_1
    end
  end
  L1_1 = nil
  L2_1 = nil
  L3_1 = nil
  return L1_1, L2_1, L3_1
end

-- Original source =?, lines 2992-2998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncWarehouseSlotView]
GuideLogic.getWidgetFuncWarehouseSlotView = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetStackUIByUINavId
  L2_1 = UIName2ID
  L2_1 = L2_1.WarehouseMain
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L1_1 = nil
    return L1_1
  end
  L2_1 = L0_1
  L1_1 = L0_1.GetWarehousePanel
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.GetWarehouseWidget
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.GetWarehouseSlotView
  L1_1 = L1_1(L2_1)
  return L1_1
end

-- Original source =?, lines 3000-3005.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncWarehouseWidget]
GuideLogic.getWidgetFuncWarehouseWidget = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetStackUIByUINavId
  L2_1 = UIName2ID
  L2_1 = L2_1.WarehouseMain
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L1_1 = nil
    return L1_1
  end
  L2_1 = L0_1
  L1_1 = L0_1.GetWarehousePanel
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.GetWarehouseWidget
  L1_1 = L1_1(L2_1)
  return L1_1
end

-- Original source =?, lines 3007-3013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncWarehouseEquipPanel]
GuideLogic.getWidgetFuncWarehouseEquipPanel = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetStackUIByUINavId
  L2_1 = UIName2ID
  L2_1 = L2_1.WarehouseMain
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L1_1 = nil
    return L1_1
  end
  L2_1 = L0_1
  L1_1 = L0_1.GetWarehouseEquipPanel
  L1_1 = L1_1(L2_1)
  return L1_1
end

-- Original source =?, lines 3015-3046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncLootingDeadBody]
GuideLogic.getWidgetFuncLootingDeadBody = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = Module
  L0_1 = L0_1.Looting
  L1_1 = L0_1
  L0_1 = L0_1.GetMainPanel
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "looting ui is nil"
    L1_1(L2_1)
    L1_1 = nil
    return L1_1
  end
  L1_1 = nil
  L2_1 = IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = L0_1
    L3_1 = L2_1.UINavID
    L4_1 = UIName2ID
    L4_1 = L4_1.LootingMainView_HD
    if L3_1 ~= L4_1 then
      L3_1 = _UPVALUE1_
      L4_1 = "subUI.UINavID ~= UIName2ID.LootingMainView_HD"
      L3_1(L4_1)
      L3_1 = nil
      return L3_1
    end
    L3_1 = L2_1._wtLootDeadbodyPanel
    return L3_1
  else
    L3_1 = L0_1
    L2_1 = L0_1.GetCurrentSubView
    L2_1 = L2_1(L3_1)
    L1_1 = L2_1
    if not L1_1 then
      L2_1 = _UPVALUE1_
      L3_1 = "_currentSubView ui is nil"
      L2_1(L3_1)
      L2_1 = nil
      return L2_1
    end
    L1_1 = L1_1._wtLootDeadbodyPanel
    if not L1_1 then
      L2_1 = _UPVALUE1_
      L3_1 = "_wtLootDeadbodyPanel ui is nil"
      L2_1(L3_1)
      L2_1 = nil
      return L2_1
    end
  end
  return L1_1
end

-- Original source =?, lines 3048-3069.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncCurShopList]
GuideLogic.getWidgetFuncCurShopList = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetStackUIByUINavId
  L2_1 = UIName2ID
  L2_1 = L2_1.ShopMainPanel
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L1_1 = nil
    return L1_1
  end
  L2_1 = L0_1
  L1_1 = L0_1.Wnd
  L3_1 = "NamedSlot_ShopContent"
  L4_1 = UINamedSlot
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if not L1_1 then
    L2_1 = nil
    return L2_1
  end
  L2_1 = false
  L3_1 = pairs
  L5_1 = L1_1
  L4_1 = L1_1.GetAllChildren
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L4_1(L5_1)
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.UINavID
    L9_1 = UIName2ID
    L9_1 = L9_1.ShopMerchantContent
    if L8_1 == L9_1 then
      L0_1 = L7_1
      L2_1 = true
      break
    end
  end
  if not L2_1 then
    L3_1 = nil
    return L3_1
  end
  L2_1 = false
  L1_1 = L0_1._wtScrollGridShopItems
  L3_1 = {}
  L4_1 = pairs
  L6_1 = L1_1
  L5_1 = L1_1.GetAllChildren
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L5_1(L6_1)
  L4_1, L5_1, L6_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = table
    L9_1 = L9_1.insert
    L10_1 = L3_1
    L11_1 = L8_1
    L9_1(L10_1, L11_1)
  end
  return L3_1
end

-- Original source =?, lines 3071-3074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncAssemblySelectionMain]
GuideLogic.getWidgetFuncAssemblySelectionMain = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetStackUIByUINavId
  L2_1 = UIName2ID
  L2_1 = L2_1.AssemblySelectionMain
  L0_1 = L0_1(L1_1, L2_1)
  return L0_1
end

-- Original source =?, lines 3076-3079.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncAssemblyBulletView]
GuideLogic.getWidgetFuncAssemblyBulletView = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetStackUIByUINavId
  L2_1 = UIName2ID
  L2_1 = L2_1.AssemblyQuickOperationMainView
  L0_1 = L0_1(L1_1, L2_1)
  return L0_1
end

-- Original source =?, lines 3081-3085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncAssemblyMedicineViewUI]
GuideLogic.getWidgetFuncAssemblyMedicineViewUI = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetStackUIByUINavId
  L2_1 = UIName2ID
  L2_1 = L2_1.AssemblyQuickOperationMainView
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = Facade
    L0_1 = L0_1.UIManager
    L1_1 = L0_1
    L0_1 = L0_1.GetStackUIByUINavId
    L2_1 = UIName2ID
    L2_1 = L2_1.AssemblyHDQuickOperationMainView
    L0_1 = L0_1(L1_1, L2_1)
  end
  return L0_1
end

-- Original source =?, lines 3088-3093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncRedeployFindSuitableVehicleSelectWidget]
GuideLogic.getWidgetFuncRedeployFindSuitableVehicleSelectWidget = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = import
  L2_1 = "BreakthroughUtil"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.FindSuitableVehicleSelectWidget
  L3_1 = GetWorld
  L3_1 = L3_1()
  L2_1 = L2_1(L3_1)
  return L2_1
end

-- Original source =?, lines 3096-3101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncRedeployFindSuitableVehicleSelectWidgetForCalSizeAndPos]
GuideLogic.getWidgetFuncRedeployFindSuitableVehicleSelectWidgetForCalSizeAndPos = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = import
  L2_1 = "BreakthroughUtil"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.FindSuitableVehicleSelectWidgetForCalSizeAndPos
  L3_1 = GetWorld
  L3_1 = L3_1()
  L2_1 = L2_1(L3_1)
  return L2_1
end

-- Original source =?, lines 3104-3109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncRedeployFindSuitableCampPointSelectWidget]
GuideLogic.getWidgetFuncRedeployFindSuitableCampPointSelectWidget = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = import
  L2_1 = "BreakthroughUtil"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.FindSuitableCampPointSelectWidget
  L3_1 = GetWorld
  L3_1 = L3_1()
  L2_1 = L2_1(L3_1)
  return L2_1
end

-- Original source =?, lines 3112-3121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncRedeployFindSuitableCampPointOrBoatSelectWidget]
GuideLogic.getWidgetFuncRedeployFindSuitableCampPointOrBoatSelectWidget = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = import
  L2_1 = "BreakthroughUtil"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.FindSuitableCampPointSelectWidget
  L3_1 = GetWorld
  L3_1, L4_1 = L3_1()
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 == nil then
    L3_1 = L1_1.FindSuitableVehicleSelectWidget
    L4_1 = GetWorld
    L4_1 = L4_1()
    L3_1 = L3_1(L4_1)
    L2_1 = L3_1
  end
  return L2_1
end

-- Original source =?, lines 3124-3128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncLongStayRedeployFindCampPointSelectWidget]
GuideLogic.getWidgetFuncLongStayRedeployFindCampPointSelectWidget = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = import
  L2_1 = "BreakthroughUtil"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.FindLongStayRedeployCampPointSelectWidget
  L3_1 = GetWorld
  L3_1 = L3_1()
  L2_1 = L2_1(L3_1)
  return L2_1
end

-- Original source =?, lines 3131-3133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncHeroViewSkills]
GuideLogic.getWidgetFuncHeroViewSkills = function()
  local L0_1, L1_1, L2_1
  L0_1 = Module
  L0_1 = L0_1.CommonBar
  L1_1 = L0_1
  L0_1 = L0_1.GetBottomBarItemByActionName
  L2_1 = "ViewSkills"
  return L0_1(L1_1, L2_1)
end

-- Original source =?, lines 3136-3154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncLootingWarehouse]
GuideLogic.getWidgetFuncLootingWarehouse = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.Looting
  L1_1 = L0_1
  L0_1 = L0_1.GetMainPanel
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "looting ui is nil"
    L1_1(L2_1)
    L1_1 = nil
    return L1_1
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = L0_1._wtLootBackpackPanel
    return L1_1
  end
  L2_1 = L0_1
  L1_1 = L0_1.GetCurrentSubView
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L1_1.UINavID
    L3_1 = UIName2ID
    L3_1 = L3_1.LootingMainView
    if L2_1 == L3_1 then
      goto lbl_32
    end
  end
  L2_1 = _UPVALUE1_
  L3_1 = "_currentSubView ui is nil or not LootingMainView"
  L2_1(L3_1)
  L2_1 = nil
  do return L2_1 end
  ::lbl_32::
  L2_1 = L1_1._wtLootingEquipPanelV1
  return L2_1
end

-- Original source =?, lines 3156-3158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncLootingMainUI]
GuideLogic.getWidgetFuncLootingMainUI = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Looting
  L1_1 = L0_1
  L0_1 = L0_1.GetMainPanel
  return L0_1(L1_1)
end

-- Original source =?, lines 3160-3167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFunc_Stage2MerchantScrollBox]
GuideLogic.getWidgetFunc_Stage2MerchantScrollBox = function()
  local L0_1, L1_1, L2_1
  L0_1 = TableGuideWidgetConfig
  L0_1 = L0_1[305]
  if not L0_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "getWidgetFunc_Stage2MerchantScrollBox widgetCfg is nil"
    L1_1(L2_1)
    L1_1 = nil
    return L1_1
  end
  L1_1 = _UPVALUE2_.GetWidgetByConfig
  L2_1 = L0_1
  return L1_1(L2_1)
end

-- Original source =?, lines 3169-3197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFunc_Stage2MerchantEntryWidget]
GuideLogic.getWidgetFunc_Stage2MerchantEntryWidget = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = getWidgetFunc_Stage2MerchantScrollBox
  L0_1, L1_1 = L0_1()
  L2_1 = _UPVALUE1_.hasdestroy
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.warn
    L3_1 = "getWidgetFunc_Stage2MerchantEntryWidget targetWidget is nil"
    L2_1(L3_1)
    L2_1 = nil
    return L2_1
  end
  L2_1 = _UPVALUE1_.hasdestroy
  L3_1 = L0_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.warn
    L3_1 = "getWidgetFunc_Stage2MerchantEntryWidget targetUI is nil"
    L2_1(L3_1)
    L2_1 = nil
    return L2_1
  end
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L3_1 = L2_1
  L2_1 = L2_1.GetNewPlayerGuideItemInfo
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.Guide
  L4_1 = L4_1.Config
  L4_1 = L4_1.NewPlayerGuideSpecItem
  L4_1 = L4_1.merchantId
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L3_1 = _UPVALUE1_.warn
    L4_1 = "getWidgetFunc_Stage2MerchantEntryWidget specGuideItemInfo is nil"
    L3_1(L4_1)
    L3_1 = nil
    return L3_1
  end
  L3_1 = _UPVALUE2_
  L4_1 = "getWidgetFunc_Stage2MerchantEntryWidget mid="
  L5_1 = L2_1[1]
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.tonumber
  L4_1 = L2_1[1]
  L3_1 = L3_1(L4_1)
  L4_1 = L0_1.GetItemByIndex
  if not L4_1 then
    L4_1 = _UPVALUE3_
    L5_1 = "getWidgetFunc_Stage2MerchantEntryWidget targetUI.GetItemByIndex is nil"
    L4_1(L5_1)
    L4_1 = nil
    return L4_1
  end
  L5_1 = L0_1
  L4_1 = L0_1.GetItemByIndex
  L6_1 = L3_1 - 1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = _UPVALUE1_.hasdestroy
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L5_1 = _UPVALUE1_.warn
    L6_1 = "getWidgetFunc_Stage2MerchantEntryWidget ui is nil"
    L5_1(L6_1)
    L5_1 = nil
    return L5_1
  end
  return L4_1
end

-- Original source =?, lines 3199-3229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:getWidgetFuncGetSOLChallengeCurrencyWidget]
GuideLogic.getWidgetFuncGetSOLChallengeCurrencyWidget = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = Module
  L0_1 = L0_1.CommonBar
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetTopBar
  L0_1 = L0_1(L1_1)
  L1_1 = hasdestroy
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "getWidgetFuncGetSOLChallengeCurrencyWidget topBar is nil"
    L1_1(L2_1)
    L1_1 = nil
    return L1_1
  end
  L1_1 = L0_1._mapId2InstanceId
  L2_1 = ECurrencyClientId
  L2_1 = L2_1.SOLChallengeCoin
  L1_1 = L1_1[L2_1]
  if not L1_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "getWidgetFuncGetSOLChallengeCurrencyWidget SOLChallengeCoin instanceId not found"
    L2_1(L3_1)
    L2_1 = nil
    return L2_1
  end
  L2_1 = IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = UIName2ID
    L2_1 = L2_1.CurrencyIconNumHD
    if L2_1 then
      goto lbl_37
    end
  end
  L2_1 = UIName2ID
  L2_1 = L2_1.CurrencyIconNum
  ::lbl_37::
  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.GetSubUI
  L5_1 = L0_1
  L6_1 = L2_1
  L7_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  L4_1 = getfromweak
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  L5_1 = hasdestroy
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L5_1 = _UPVALUE1_
    L6_1 = "getWidgetFuncGetSOLChallengeCurrencyWidget currencyWidget is nil"
    L5_1(L6_1)
    L5_1 = nil
    return L5_1
  end
  L6_1 = L4_1
  L5_1 = L4_1.IsVisible
  L5_1 = L5_1(L6_1)
  if not L5_1 then
    L5_1 = nil
    return L5_1
  end
  return L4_1
end

-- Original source =?, lines 3236-3322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetLootingContainerView]
GuideLogic.GetLootingContainerView = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = true
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = Module
  L2_1 = L2_1.Looting
  L3_1 = L2_1
  L2_1 = L2_1.GetMainPanel
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "looting ui is nil"
    L3_1(L4_1)
    L3_1 = nil
    return L3_1
  end
  L3_1 = IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = L2_1
    L4_1 = L3_1.UINavID
    L5_1 = UIName2ID
    L5_1 = L5_1.LootingMainView_HD
    if L4_1 ~= L5_1 then
      L4_1 = _UPVALUE1_
      L5_1 = "subUI.UINavID ~= UIName2ID.LootingMainView_HD"
      L4_1(L5_1)
      L4_1 = nil
      return L4_1
    end
    if A1_1 then
      L4_1 = L3_1._wtLootBackpackPanel
      equipmentView = L4_1
      L4_1 = equipmentView
      L4_1 = L4_1.UINavID
      L5_1 = UIName2ID
      L5_1 = L5_1.LootBackpackPanelV2_HD
      if L4_1 ~= L5_1 then
        L4_1 = _UPVALUE1_
        L5_1 = "equipmentView.UINavID ~= UIName2ID.LootBackpackPanelV2_HD"
        L4_1(L5_1)
        L4_1 = nil
        return L4_1
      end
      L4_1 = equipmentView
      if not L4_1 then
        L4_1 = _UPVALUE1_
        L5_1 = "_wtLootEquipPanel ui is nil"
        L4_1(L5_1)
        L4_1 = nil
        return L4_1
      end
      L4_1 = ESlotType
      L4_1 = L4_1.ChestHangingContainer
      if A0_1 == L4_1 then
        L4_1 = equipmentView
        L4_1 = L4_1._wtCHContainerView
        return L4_1
      else
        L4_1 = ESlotType
        L4_1 = L4_1.Pocket
        if A0_1 == L4_1 then
          L4_1 = equipmentView
          L4_1 = L4_1._wtPocketContainerView
          return L4_1
        else
          L4_1 = ESlotType
          L4_1 = L4_1.BagContainer
          if A0_1 == L4_1 then
            L4_1 = equipmentView
            L4_1 = L4_1._wtBagContainerView
            return L4_1
          else
            L4_1 = ESlotType
            L4_1 = L4_1.KeyChainContainer
            if A0_1 == L4_1 then
              L4_1 = equipmentView
              L4_1 = L4_1._wtKeyContainerView
              return L4_1
            else
              L4_1 = ESlotType
              L4_1 = L4_1.SafeBoxContainer
              if A0_1 == L4_1 then
                L4_1 = equipmentView
                L4_1 = L4_1._wtSafeBoxContainerView
                return L4_1
              else
                L4_1 = assert
                L5_1 = false
                L6_1 = "unimplemented"
                L4_1(L5_1, L6_1)
              end
            end
          end
        end
      end
    else
      L4_1 = ESlotType
      L4_1 = L4_1.NearbyContainer
      if A0_1 == L4_1 then
        L4_1 = L3_1._wtLootingLitter
        L4_1 = L4_1._wtContainerPanel
        return L4_1
      else
        L4_1 = assert
        L5_1 = false
        L6_1 = "unimplemented"
        L4_1(L5_1, L6_1)
      end
    end
  else
    L4_1 = L2_1
    L3_1 = L2_1.GetCurrentSubView
    L3_1 = L3_1(L4_1)
    L4_1 = L3_1.UINavID
    L5_1 = UIName2ID
    L5_1 = L5_1.LootingMainView
    if L4_1 ~= L5_1 then
      L4_1 = _UPVALUE1_
      L5_1 = "subUI.UINavID ~= UIName2ID.LootingMainView"
      L4_1(L5_1)
      L4_1 = nil
      return L4_1
    end
    if not L3_1 then
      L4_1 = _UPVALUE1_
      L5_1 = "_currentSubView ui is nil"
      L4_1(L5_1)
      L4_1 = nil
      return L4_1
    end
    if A1_1 == false then
      L4_1 = ESlotType
      L4_1 = L4_1.NearbyContainer
      if A0_1 == L4_1 then
        L4_1 = L3_1._wtLootingLitter
        slotView = L4_1
        L4_1 = slotView
        L4_1 = L4_1._wtContainerPanel
        return L4_1
      end
    end
    L4_1 = nil
    if A1_1 then
      L4_1 = L3_1._wtLootingEquipPanelV1
    else
      L4_1 = L3_1._wtLootDeadbodyPanel
    end
    if not L4_1 then
      L5_1 = _UPVALUE1_
      L6_1 = "_wtLootingEquipPanelV1 ui is nil"
      L5_1(L6_1)
      L5_1 = nil
      return L5_1
    end
    L6_1 = L4_1
    L5_1 = L4_1.GetSlotViewByType
    L7_1 = A0_1
    return L5_1(L6_1, L7_1)
  end
  L3_1 = nil
  return L3_1
end

-- Original source =?, lines 3334-3349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:Is3CFinished]
GuideLogic.Is3CFinished = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = true
  do return L0_1 end
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L1_1 = L0_1
  L0_1 = L0_1.GetBoolean
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.keys
  L2_1 = L2_1.GuideInGame3CFinished
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L1_1 = _UPVALUE1_.IsNewPlayerGuideFinished
    L1_1 = L1_1()
    L0_1 = L1_1
  end
  if not L0_1 then
    L1_1 = Server
    L1_1 = L1_1.GuideServer
    L2_1 = L1_1
    L1_1 = L1_1.GetMatchCount
    L3_1 = MatchGameRule
    L3_1 = L3_1.SOLGameRule
    L1_1 = L1_1(L2_1, L3_1)
    if 0 < L1_1 then
      L1_1 = _UPVALUE1_.Set3CFinishedState
      L2_1 = true
      L1_1(L2_1)
      L0_1 = true
    end
  end
  return L0_1
end

-- Original source =?, lines 3352-3356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:Set3CFinishedState]
GuideLogic.Set3CFinishedState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  do return end
  L1_1 = Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.SetBoolean
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.GuideInGame3CFinished
  L4_1 = A0_1
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_
  L2_1 = "Set3CFinishedState"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 3358-3366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:UpdateGuideInGameData]
GuideLogic.UpdateGuideInGameData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = import
  L2_1 = "GuideUtils"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.ClientSetNotFinishGuideCount
  L3_1 = GetWorld
  L3_1 = L3_1()
  L4_1 = _UPVALUE1_.GetNotFinishGuideCount
  L4_1 = L4_1()
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3369-3375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:Set3CFinished]
GuideLogic.Set3CFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  do return end
  L1_1 = Is3CFinished
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_
  L3_1 = "Set3CFinished"
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.import
  L3_1 = "GuideUtils"
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1.SetFinished3CGuideState
  L4_1 = _UPVALUE2_.GetWorld
  L4_1 = L4_1()
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 3379-3381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetNotFinishGuideCount]
GuideLogic.GetNotFinishGuideCount = function()
  local L0_1, L1_1
  L0_1 = 1
  return L0_1
end

-- Original source =?, lines 3391-3417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetGuideInputGate]
GuideLogic.SetGuideInputGate = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  if A1_1 then
    L3_1 = L2_1.useInputGateList
    L3_1[A0_1] = true
  else
    L3_1 = L2_1.useInputGateList
    L3_1[A0_1] = false
  end
  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.GetInputMonitor
  L3_1 = L3_1(L4_1)
  L4_1 = L2_1.useInputGateList
  L4_1 = L4_1.GuidePause
  if L4_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "setGuideInputGate failed, paused"
    L6_1 = A0_1
    L7_1 = A1_1
    L8_1 = "GuidePause active"
    L4_1(L5_1, L6_1, L7_1, L8_1)
    L5_1 = L3_1
    L4_1 = L3_1.SetActionsPriorityGate
    L6_1 = EDisplayInputActionPriority
    L6_1 = L6_1.UI_Guide
    L7_1 = false
    L4_1(L5_1, L6_1, L7_1)
    return
  end
  L4_1 = pairs
  L5_1 = L2_1.useInputGateList
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    if L8_1 then
      L9_1 = _UPVALUE1_
      L10_1 = string
      L10_1 = L10_1.format
      L11_1 = "setGuideInputGate true, idx: %s, ctx: %s, "
      L12_1 = L7_1
      L13_1 = A0_1
      L14_1 = A1_1
      L10_1, L11_1, L12_1, L13_1, L14_1 = L10_1(L11_1, L12_1, L13_1, L14_1)
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1)
      L10_1 = L3_1
      L9_1 = L3_1.SetActionsPriorityGate
      L11_1 = EDisplayInputActionPriority
      L11_1 = L11_1.UI_Guide
      L12_1 = true
      L9_1(L10_1, L11_1, L12_1)
      return
    end
  end
  L4_1 = _UPVALUE1_
  L5_1 = "setGuideInputGate false"
  L6_1 = A0_1
  L7_1 = A1_1
  L4_1(L5_1, L6_1, L7_1)
  L5_1 = L3_1
  L4_1 = L3_1.SetActionsPriorityGate
  L6_1 = EDisplayInputActionPriority
  L6_1 = L6_1.UI_Guide
  L7_1 = false
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 3425-3428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetEnableWantInputMode]
GuideLogic.SetEnableWantInputMode = function(A0_1)
  local L1_1, L2_1, L3_1
  _bEnableWantInputMode = A0_1
  L1_1 = _UPVALUE1_
  L2_1 = "SetEnableWantInputMode"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 3430-3441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:WantInputMode_UIOnly]
GuideLogic.WantInputMode_UIOnly = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = _bEnableWantInputMode
  if not L4_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "WantInputMode_UIOnly skipped (disabled)"
    L6_1 = A1_1
    L7_1 = A2_1
    L4_1(L5_1, L6_1, L7_1)
    return
  end
  L4_1 = _UPVALUE1_
  L5_1 = "WantInputMode_UIOnly"
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = _inputModeCallerWhiteList
  L4_1 = L4_1[A1_1]
  if not L4_1 then
    return
  end
  L4_1 = _UPVALUE2_.WantInputMode_UIOnly
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
end

-- Original source =?, lines 3443-3453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:WantInputMode_GameOnly]
GuideLogic.WantInputMode_GameOnly = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = _bEnableWantInputMode
  if not L4_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "WantInputMode_GameOnly skipped (disabled)"
    L6_1 = A1_1
    L7_1 = A2_1
    L4_1(L5_1, L6_1, L7_1)
    return
  end
  L4_1 = _UPVALUE1_
  L5_1 = "WantInputMode_GameOnly"
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = _inputModeCallerWhiteList
  L4_1 = L4_1[A1_1]
  if not L4_1 then
    return
  end
  L4_1 = _UPVALUE2_.WantInputMode_GameOnly
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
end

-- Original source =?, lines 3455-3458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SafeHouseNpcSpeak]
GuideLogic.SafeHouseNpcSpeak = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = GetLevelSubsystem
  L2_1 = _UPVALUE1_.GetWorld
  L2_1 = L2_1()
  L3_1 = _UPVALUE2_
  L1_1 = L1_1(L2_1, L3_1)
  L3_1 = L1_1
  L2_1 = L1_1.ServerRequestSubtitleSequence
  L4_1 = A0_1
  L5_1 = 3
  L6_1 = nil
  L7_1 = {}
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 3460-3462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsMpMode]
GuideLogic.IsMpMode = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1
  L0_1 = L0_1.IsMPMode
  return L0_1(L1_1)
end

-- Original source =?, lines 3464-3466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsSOLMode]
GuideLogic.IsSOLMode = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1
  L0_1 = L0_1.IsSOLMode
  return L0_1(L1_1)
end

-- Original source =?, lines 3468-3480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsGameAndSolMode]
GuideLogic.IsGameAndSolMode = function(A0_1)
  local L1_1, L2_1
  if not A0_1 then
    L1_1 = Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.GetCurrentGameFlow
    L1_1 = L1_1(L2_1)
    A0_1 = L1_1
  end
  L1_1 = EGameFlowStageType
  L1_1 = L1_1.Game
  if A0_1 == L1_1 then
    L1_1 = _UPVALUE1_.IsSOLMode
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = true
      return L1_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 3482-3502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DoSendGuideSpecLog]
GuideLogic.DoSendGuideSpecLog = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  if not A0_1 then
    L2_1 = _ENV
    L3_1 = "DoSendGuideSpecLog id is nil"
    L2_1(L3_1)
  end
  if A1_1 then
    L2_1 = A0_1 % 1000
    L3_1 = _UPVALUE1_.Server
    L3_1 = L3_1.TipsRecordServer
    L5_1 = L3_1
    L4_1 = L3_1.GetMap
    L6_1 = L3_1.keys
    L6_1 = L6_1.GuideSpecLogSend
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = _UPVALUE1_.tostring
    L6_1 = L2_1
    L5_1 = L5_1(L6_1)
    L5_1 = L4_1[L5_1]
    if L5_1 then
      L5_1 = _UPVALUE2_
      L6_1 = "DoSendGuideSpecLog log was send, only send once, key:"
      L7_1 = L2_1
      L5_1(L6_1, L7_1)
      return
    else
      L5_1 = _UPVALUE1_.LogAnalysisTool
      L5_1 = L5_1.DoSendClientCommonEventLog
      L6_1 = A0_1
      L5_1(L6_1)
      L5_1 = _UPVALUE1_.tostring
      L6_1 = L2_1
      L5_1 = L5_1(L6_1)
      L4_1[L5_1] = 1
      L6_1 = L3_1
      L5_1 = L3_1.SetMap
      L7_1 = L3_1.keys
      L7_1 = L7_1.GuideSpecLogSend
      L8_1 = L4_1
      L5_1(L6_1, L7_1, L8_1)
    end
  else
    L2_1 = _UPVALUE1_.LogAnalysisTool
    L2_1 = L2_1.DoSendClientCommonEventLog
    L3_1 = A0_1
    L2_1(L3_1)
  end
end

-- Original source =?, lines 3504-3507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetPopTipsInGameVisibility]
GuideLogic.SetPopTipsInGameVisibility = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "SetPopTipsInGameVisibility"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetGuideUIState
  L4_1 = _UPVALUE1_.UIName2ID
  L4_1 = L4_1.GuideHDPopTipsUI
  L5_1 = A1_1
  L6_1 = A0_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 3509-3513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetPopWindowInGameVisibility]
GuideLogic.SetPopWindowInGameVisibility = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  L3_1 = "SetPopWindowInGameVisibility"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE1_.UIName2ID
    L2_1 = L2_1.GuideHDPopWindowUI
    if L2_1 then
      goto lbl_16
    end
  end
  L2_1 = _UPVALUE1_.UIName2ID
  L2_1 = L2_1.GuidePopWindowUI
  ::lbl_16::
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.SetGuideUIState
  L5_1 = L2_1
  L6_1 = A1_1
  L7_1 = A0_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 3515-3518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetPopButtonInGameVisibility]
GuideLogic.SetPopButtonInGameVisibility = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "SetPopButtonInGameVisibility"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetGuideUIState
  L4_1 = _UPVALUE1_.UIName2ID
  L4_1 = L4_1.GuideHDPopButtonUI
  L5_1 = A1_1
  L6_1 = A0_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 3520-3524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:SetForceClickInGameVisibility]
GuideLogic.SetForceClickInGameVisibility = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  L3_1 = "SetClickInGameVisibility"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE1_.UIName2ID
    L2_1 = L2_1.GuideHDClickUI
    if L2_1 then
      goto lbl_16
    end
  end
  L2_1 = _UPVALUE1_.UIName2ID
  L2_1 = L2_1.GuideClickUI
  ::lbl_16::
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.SetGuideUIState
  L5_1 = L2_1
  L6_1 = A1_1
  L7_1 = A0_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 3529-3545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:StopGuideNotInList]
GuideLogic.StopGuideNotInList = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = _ENV
  L2_1 = "StopNotForceGuide"
  L3_1 = _UPVALUE1_.IsGuiding
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L3_1()
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = _UPVALUE1_.IsGuiding
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE2_.pairs
    L3_1 = A0_1
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = _ENV
      L8_1 = "StopNotForceGuide whiteList have:"
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
    L3_1 = L1_1
    L2_1 = L1_1.GetCurGuideId
    L2_1 = L2_1(L3_1)
    L4_1 = L1_1
    L3_1 = L1_1.GetGuideCfg
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    L3_1 = L3_1.GuideStageId
    L4_1 = _UPVALUE2_.table
    L4_1 = L4_1.contains
    L5_1 = A0_1
    L6_1 = L3_1
    L4_1 = L4_1(L5_1, L6_1)
    if L4_1 then
      L4_1 = _ENV
      L5_1 = "StopNotForceGuide cur in whitelist"
      L6_1 = L3_1
      L4_1(L5_1, L6_1)
    else
      L4_1 = _ENV
      L5_1 = "StopNotForceGuide stop"
      L6_1 = L3_1
      L7_1 = L2_1
      L4_1(L5_1, L6_1, L7_1)
      L4_1 = _UPVALUE2_.Module
      L4_1 = L4_1.Guide
      L5_1 = L4_1
      L4_1 = L4_1.StopAllGuide
      L4_1(L5_1)
    end
  end
end

-- Original source =?, lines 3548-3551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:StopGuideNotFirst]
GuideLogic.StopGuideNotFirst = function()
  local L0_1, L1_1, L2_1
  L0_1 = {}
  L1_1 = EGuideStage
  L1_1 = L1_1.newPlayerGuideStage1
  L0_1[1] = L1_1
  L1_1 = _UPVALUE1_.StopGuideNotInList
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 3553-3557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsAuctionUnlockSell]
GuideLogic.IsAuctionUnlockSell = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.ModuleUnlock
  L1_1 = L0_1
  L0_1 = L0_1.IsModuleUnlock
  L2_1 = SwitchModuleID
  L2_1 = L2_1.ModuleAuctionSell
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = "GuideLogic.IsAuctionUnlockSell"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  return L0_1
end

-- Original source =?, lines 3559-3563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsAuctionUnlockBuy]
GuideLogic.IsAuctionUnlockBuy = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.ModuleUnlock
  L1_1 = L0_1
  L0_1 = L0_1.IsModuleUnlock
  L2_1 = SwitchModuleID
  L2_1 = L2_1.ModuleAuctionBuy
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = "GuideLogic.IsAuctionUnlockBuy"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  return L0_1
end

-- Original source =?, lines 3565-3569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsInSubStage3dSafehouse]
GuideLogic.IsInSubStage3dSafehouse = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentSubStage
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_
  L2_1 = "IsInSubStage3dSafehouse cur substage"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  L1_1 = ESubStage
  L1_1 = L1_1.SafeHouse3D
  L1_1 = L0_1 == L1_1
  return L1_1
end

-- Original source =?, lines 3572-3576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsInSubStageRange]
GuideLogic.IsInSubStageRange = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentSubStage
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_
  L2_1 = "IsInSubStageRange cur substage"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  L1_1 = ESubStage
  L1_1 = L1_1.Range
  L1_1 = L0_1 == L1_1
  return L1_1
end

-- Original source =?, lines 3578-3582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsTopbarEnable]
GuideLogic.IsTopbarEnable = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.CommonBar
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentTopTabIndex
  L2_1 = 1
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = "GuideLogic.IsTopbarEnable"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  L1_1 = 0 < L0_1
  return L1_1
end

-- Original source =?, lines 3584-3588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsTopbarVisible]
GuideLogic.IsTopbarVisible = function()
  local L0_1, L1_1, L2_1
  L0_1 = Module
  L0_1 = L0_1.CommonBar
  L1_1 = L0_1
  L0_1 = L0_1.GetTopBarUIInst
  L2_1 = 1
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = L0_1 or L1_1
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.IsVisible
    L1_1 = L1_1(L2_1)
  end
  return L1_1
end

-- Original source =?, lines 3591-3593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsWarehouseOpened]
GuideLogic.IsWarehouseOpened = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L1_1 = L0_1
  L0_1 = L0_1.GetBoolean
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.keys
  L2_1 = L2_1.GuideWarehouseOpened
  return L0_1(L1_1, L2_1)
end

-- Original source =?, lines 3596-3598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsDepartmentOpened]
GuideLogic.IsDepartmentOpened = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L1_1 = L0_1
  L0_1 = L0_1.GetBoolean
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.keys
  L2_1 = L2_1.GuideDepartmentOpened
  return L0_1(L1_1, L2_1)
end

-- Original source =?, lines 3603-3610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsMarkHighValueBox]
GuideLogic.IsMarkHighValueBox = function()
  local L0_1, L1_1, L2_1
  L0_1 = import
  L1_1 = "DFMHudHelper"
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.HasMapSignHighValueBox
  L2_1 = GetWorld
  L2_1 = L2_1()
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 3612-3642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:TryAutoSetBulletSelectNum]
GuideLogic.TryAutoSetBulletSelectNum = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L3_1 = getWidgetFuncAssemblyBulletView
  L3_1 = L3_1()
  if not L3_1 then
    L4_1 = false
    return L4_1
  end
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.ArmedForce
  L5_1 = L4_1
  L4_1 = L4_1.GetAllQuickOperationDataInfo
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE1_.Server
  L5_1 = L5_1.InventoryServer
  L6_1 = L5_1
  L5_1 = L5_1.GetSlot
  L7_1 = A0_1
  L8_1 = _UPVALUE1_.ESlotGroup
  L8_1 = L8_1.Preset
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  if not L5_1 then
    L6_1 = _UPVALUE2_
    L7_1 = "TryAutoSetBulletSelectNum() ==> slot is nil!"
    L8_1 = A0_1
    L6_1(L7_1, L8_1)
    L6_1 = false
    return L6_1
  end
  L6_1 = _UPVALUE1_.import
  L7_1 = "AmmoDataManager"
  L6_1 = L6_1(L7_1)
  L7_1 = _UPVALUE1_.require
  L8_1 = "DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool"
  L7_1 = L7_1(L8_1)
  L8_1 = L6_1.Get
  L8_1 = L8_1()
  L10_1 = L5_1
  L9_1 = L5_1.GetEquipItem
  L9_1 = L9_1(L10_1)
  L10_1 = _UPVALUE1_.pairs
  L11_1 = L4_1
  L10_1, L11_1, L12_1 = L10_1(L11_1)
  for L13_1, L14_1 in L10_1, L11_1, L12_1 do
    L16_1 = L8_1
    L15_1 = L8_1.IsMatchWeapon
    L17_1 = L9_1.id
    L18_1 = L13_1
    L15_1 = L15_1(L16_1, L17_1, L18_1)
    if L15_1 then
      L15_1 = L7_1.GetItemQuality
      L16_1 = L13_1
      L15_1 = L15_1(L16_1)
      if L15_1 == A1_1 then
        L16_1 = L14_1
        L15_1 = L14_1.GetDepositoryNum
        L15_1 = L15_1(L16_1)
        if 0 < L15_1 then
          L15_1 = _UPVALUE1_.math
          L15_1 = L15_1.min
          L17_1 = L14_1
          L16_1 = L14_1.GetDepositoryNum
          L16_1 = L16_1(L17_1)
          L18_1 = L14_1
          L17_1 = L14_1.GetOperationNum
          L17_1 = L17_1(L18_1)
          L17_1 = A2_1 - L17_1
          L15_1 = L15_1(L16_1, L17_1)
          L16_1 = _UPVALUE1_.math
          L16_1 = L16_1.max
          L17_1 = 0
          L18_1 = L15_1
          L16_1 = L16_1(L17_1, L18_1)
          L15_1 = L16_1
          L17_1 = L3_1
          L16_1 = L3_1.OnOperationItemAdd_DepositoryNum
          L18_1 = A0_1
          L19_1 = L13_1
          L20_1 = L15_1
          L16_1(L17_1, L18_1, L19_1, L20_1)
          L16_1 = true
          return L16_1
        end
      end
    end
  end
  L10_1 = false
  return L10_1
end

-- Original source =?, lines 3644-3673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:TryAutoSetMedicineSelectNum]
GuideLogic.TryAutoSetMedicineSelectNum = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = getWidgetFuncAssemblyBulletView
  L3_1 = L3_1()
  if not L3_1 then
    L4_1 = false
    return L4_1
  end
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.ArmedForce
  L5_1 = L4_1
  L4_1 = L4_1.GetAllQuickOperationDataInfo
  L4_1 = L4_1(L5_1)
  L5_1 = L4_1[A1_1]
  if not L5_1 then
    L6_1 = _UPVALUE2_
    L7_1 = "TryAutoSetMedicineSelectNum  data is nil, id:"
    L8_1 = A1_1
    L6_1(L7_1, L8_1)
    L6_1 = false
    return L6_1
  end
  L7_1 = L5_1
  L6_1 = L5_1.GetDepositoryNum
  L6_1 = L6_1(L7_1)
  if 0 < L6_1 then
    L6_1 = _UPVALUE1_.math
    L6_1 = L6_1.min
    L8_1 = L5_1
    L7_1 = L5_1.GetDepositoryNum
    L7_1 = L7_1(L8_1)
    L9_1 = L5_1
    L8_1 = L5_1.GetOperationNum
    L8_1 = L8_1(L9_1)
    L8_1 = A2_1 - L8_1
    L6_1 = L6_1(L7_1, L8_1)
    L7_1 = _UPVALUE1_.math
    L7_1 = L7_1.max
    L8_1 = 0
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    L6_1 = L7_1
    L8_1 = L3_1
    L7_1 = L3_1.OnOperationItemAdd_DepositoryNum
    L9_1 = A0_1
    L10_1 = A1_1
    L11_1 = L6_1
    L7_1(L8_1, L9_1, L10_1, L11_1)
    L7_1 = true
    return L7_1
  else
    L6_1 = L3_1.OnOperationItemAdd_DepositoryZeroNum
    if L6_1 then
      L7_1 = L3_1
      L6_1 = L3_1.OnOperationItemAdd_DepositoryZeroNum
      L6_1(L7_1)
    end
  end
  L6_1 = false
  return L6_1
end

-- Original source =?, lines 3675-3741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckCanGetBullet]
GuideLogic.CheckCanGetBullet = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSlot
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "CheckCanGetBullet() ==> slot is nil!"
    L5_1 = A0_1
    L3_1(L4_1, L5_1)
    L3_1 = false
    return L3_1
  end
  L4_1 = L2_1
  L3_1 = L2_1.GetEquipItem
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "not equip item"
    L6_1 = A0_1
    L4_1(L5_1, L6_1)
    L4_1 = false
    return L4_1
  end
  L4_1 = import
  L5_1 = "AmmoDataManager"
  L4_1 = L4_1(L5_1)
  L5_1 = require
  L6_1 = "DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool"
  L5_1 = L5_1(L6_1)
  L6_1 = L4_1.Get
  L6_1 = L6_1()
  L7_1 = {}
  L8_1 = {}
  L9_1 = Module
  L9_1 = L9_1.ArmedForce
  L9_1 = L9_1.Config
  L9_1 = L9_1.SlotType2Type
  L10_1 = ESlotType
  L10_1 = L10_1.BulletLeft
  L9_1 = L9_1[L10_1]
  if L9_1 then
    L10_1 = Server
    L10_1 = L10_1.AuctionServer
    L11_1 = L10_1
    L10_1 = L10_1.GetSaleIdListFromType
    L12_1 = L9_1.mainType
    L13_1 = L9_1.subType
    L10_1 = L10_1(L11_1, L12_1, L13_1)
    L7_1 = L10_1
  end
  L10_1 = ipairs
  L11_1 = L7_1
  L10_1, L11_1, L12_1 = L10_1(L11_1)
  for L13_1, L14_1 in L10_1, L11_1, L12_1 do
    L16_1 = L6_1
    L15_1 = L6_1.IsMatchWeapon
    L17_1 = L3_1.id
    L18_1 = L14_1
    L15_1 = L15_1(L16_1, L17_1, L18_1)
    if L15_1 then
      L15_1 = L5_1.GetItemQuality
      L16_1 = L14_1
      L15_1 = L15_1(L16_1)
      if L15_1 == A1_1 then
        L15_1 = table
        L15_1 = L15_1.insert
        L16_1 = L8_1
        L17_1 = L14_1
        L15_1(L16_1, L17_1)
      end
    end
  end
  L10_1 = #L8_1
  if L10_1 == 0 then
    L10_1 = _UPVALUE1_
    L11_1 = "matchQualityIds num is 0! weapon id"
    L12_1 = L3_1.id
    L10_1(L11_1, L12_1)
    L10_1 = false
    return L10_1
  end
  L10_1 = pairs
  L11_1 = L8_1
  L10_1, L11_1, L12_1 = L10_1(L11_1)
  for L13_1, L14_1 in L10_1, L11_1, L12_1 do
    L15_1 = Server
    L15_1 = L15_1.InventoryServer
    L16_1 = L15_1
    L15_1 = L15_1.GetItemsById
    L17_1 = L14_1
    L15_1 = L15_1(L16_1, L17_1)
    L16_1 = #L15_1
    if 0 < L16_1 then
      L16_1 = Server
      L16_1 = L16_1.InventoryServer
      L17_1 = L16_1
      L16_1 = L16_1.GetSlot
      L18_1 = ESlotType
      L18_1 = L18_1.ChestHangingContainer
      L16_1 = L16_1(L17_1, L18_1)
      if L16_1 then
        L18_1 = L16_1
        L17_1 = L16_1.TryFindLocationForItem
        L19_1 = L15_1[1]
        L17_1 = L17_1(L18_1, L19_1)
        if L17_1 then
          L17_1 = true
          return L17_1
        end
      end
      L17_1 = Server
      L17_1 = L17_1.InventoryServer
      L18_1 = L17_1
      L17_1 = L17_1.GetSlot
      L19_1 = ESlotType
      L19_1 = L19_1.Pocket
      L17_1 = L17_1(L18_1, L19_1)
      L16_1 = L17_1
      if L16_1 then
        L18_1 = L16_1
        L17_1 = L16_1.TryFindLocationForItem
        L19_1 = L15_1[1]
        L17_1 = L17_1(L18_1, L19_1)
        if L17_1 then
          L17_1 = true
          return L17_1
        end
      end
      L17_1 = Server
      L17_1 = L17_1.InventoryServer
      L18_1 = L17_1
      L17_1 = L17_1.GetSlot
      L19_1 = ESlotType
      L19_1 = L19_1.BagSpaceContainer
      L17_1 = L17_1(L18_1, L19_1)
      L16_1 = L17_1
      if L16_1 then
        L18_1 = L16_1
        L17_1 = L16_1.TryFindLocationForItem
        L19_1 = L15_1[1]
        L17_1 = L17_1(L18_1, L19_1)
        if L17_1 then
          L17_1 = true
          return L17_1
        end
      end
      L17_1 = Server
      L17_1 = L17_1.InventoryServer
      L18_1 = L17_1
      L17_1 = L17_1.GetSlot
      L19_1 = ESlotType
      L19_1 = L19_1.SafeBoxContainer
      L17_1 = L17_1(L18_1, L19_1)
      L16_1 = L17_1
      if L16_1 then
        L18_1 = L16_1
        L17_1 = L16_1.TryFindLocationForItem
        L19_1 = L15_1[1]
        L17_1 = L17_1(L18_1, L19_1)
        if L17_1 then
          L17_1 = true
          return L17_1
        end
      end
      L17_1 = _UPVALUE1_
      L18_1 = "TryFindLocationForItem fail!"
      L19_1 = L14_1
      L17_1(L18_1, L19_1)
      L17_1 = false
      return L17_1
    end
  end
  L10_1 = false
  return L10_1
end

-- Original source =?, lines 3743-3790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsGuidingOrWaitGuide]
GuideLogic.IsGuidingOrWaitGuide = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = Server
  L0_1 = L0_1.GuideServer
  L0_1 = L0_1.FlagEnableGuide
  if not L0_1 then
    L0_1 = false
    return L0_1
  end
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentGameFlow
  L0_1 = L0_1(L1_1)
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.CheckMainFlowSOL
  L3_1 = L0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = _UPVALUE1_.IsGuiding
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = _UPVALUE2_
      L2_1 = "IsGuidingOrWaitGuide, cur is sol guiding"
      L1_1(L2_1)
      L1_1 = true
      return L1_1
    end
    L1_1 = _UPVALUE1_.GetCurNewPlayerGuideStage
    L1_1 = L1_1()
    if L1_1 then
      L2_1 = _UPVALUE2_
      L3_1 = "IsGuidingOrWaitGuide, cur new player guide not finish"
      L4_1 = L1_1
      L2_1(L3_1, L4_1)
      L2_1 = true
      return L2_1
    end
  else
    L1_1 = EGameFlowStageType
    L1_1 = L1_1.Lobby
    if L0_1 == L1_1 then
      L1_1 = _UPVALUE1_.IsGuiding
      L1_1 = L1_1()
      if L1_1 then
        L1_1 = _UPVALUE2_
        L2_1 = "IsGuidingOrWaitGuide, cur is mp guiding"
        L1_1(L2_1)
        L1_1 = true
        return L1_1
      end
      L1_1 = pairs
      L2_1 = _UPVALUE3_.MpNewPlayerGuideStageList
      if not L2_1 then
        L2_1 = {}
      end
      L1_1, L2_1, L3_1 = L1_1(L2_1)
      for L4_1, L5_1 in L1_1, L2_1, L3_1 do
        L6_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
        L7_1 = L5_1
        L6_1 = L6_1(L7_1)
        if L6_1 then
          L6_1 = _UPVALUE2_
          L7_1 = "IsGuidingOrWaitGuide, mp guide not finish: "
          L8_1 = L4_1
          L6_1(L7_1, L8_1)
          L6_1 = true
          return L6_1
        end
      end
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 3793-3805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsMpRankUnlock]
GuideLogic.IsMpRankUnlock = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.ModuleUnlockServer
  L1_1 = L0_1
  L0_1 = L0_1.GetModuleUnlockInfoById
  L2_1 = SwitchModuleID
  L2_1 = L2_1.ModuleScoreMP
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L1_1 = Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Config
    L1_1 = L1_1.bMock
    if L1_1 then
      L1_1 = _UPVALUE1_
      L2_1 = "GuideLogic.IsMpRankUnlock, mock unlock true"
      L1_1(L2_1)
      L1_1 = true
      return L1_1
    end
    L1_1 = L0_1.bIsUnlocked
    return L1_1
  end
  L1_1 = _UPVALUE2_
  L2_1 = "GuideLogic.IsMpRankUnlock, moduleInfo is nil"
  L1_1(L2_1)
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 3808-3819.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsSolFailGuide]
GuideLogic.IsSolFailGuide = function(A0_1)
  local L1_1
  if not A0_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = EGuideStage
  L1_1 = L1_1.solFailGiveNewEquip
  if A0_1 == L1_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = EGuideStage
  L1_1 = L1_1.solFailGiveNewEquipBegin
  if A0_1 >= L1_1 then
    L1_1 = EGuideStage
    L1_1 = L1_1.solFailGiveNewEquipEnd
    if A0_1 < L1_1 then
      L1_1 = true
      return L1_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 3824-3834.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetEquipmentFeature]
GuideLogic.GetEquipmentFeature = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Server
  L1_1 = L1_1.InventoryServer
  L2_1 = L1_1
  L1_1 = L1_1.GetSlot
  L3_1 = A0_1
  L4_1 = ESlotGroup
  L4_1 = L4_1.Player
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetEquipItem
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L4_1 = L2_1
      L3_1 = L2_1.GetFeature
      L5_1 = EFeatureType
      L5_1 = L5_1.Equipment
      return L3_1(L4_1, L5_1)
    end
  end
  L2_1 = nil
  return L2_1
end

-- Original source =?, lines 3839-3852.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetPlayerEquipSlotDurabilityPercent]
GuideLogic.GetPlayerEquipSlotDurabilityPercent = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = GetEquipmentFeature
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "GetPlayerEquipSlotDurabilityPercent"
    L4_1 = A0_1
    L5_1 = L1_1.ArmorLevel
    L6_1 = L1_1.curDurability
    L7_1 = L1_1.maxDurability
    L8_1 = L1_1.maxDurabilityOriginal
    L9_1 = L1_1.MIN_CAN_REPAIR_DURABILITY
    L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
    L2_1 = L1_1.curDurability
    if not L2_1 then
      L2_1 = 0
    end
    L3_1 = L1_1.maxDurability
    if not L3_1 then
      L3_1 = 0
    end
    L4_1 = L1_1.MIN_CAN_REPAIR_DURABILITY
    L4_1 = L3_1 > L4_1
    L5_1 = L2_1 / L3_1
    L6_1 = L4_1
    return L5_1, L6_1
  end
  L2_1 = _UPVALUE2_
  L3_1 = "GetPlayerEquipSlotDurabilityPercent, feature is nil, slotType:"
  L4_1 = A0_1
  L2_1(L3_1, L4_1)
  L2_1 = nil
  L3_1 = nil
  return L2_1, L3_1
end

-- Original source =?, lines 3856-3862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:ToggleTopbarBlackSiteAnim]
GuideLogic.ToggleTopbarBlackSiteAnim = function(A0_1)
  local L1_1, L2_1, L3_1
  if A0_1 then
    L1_1 = Module
    L1_1 = L1_1.Guide
    L2_1 = L1_1
    L1_1 = L1_1.OpenGuideHDWeakClickUI
    L3_1 = 222
    L1_1(L2_1, L3_1)
  else
    L1_1 = Module
    L1_1 = L1_1.Guide
    L2_1 = L1_1
    L1_1 = L1_1.CloseGuideHDWeakClickUI
    L3_1 = 222
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 3865-3870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetNewPlayerLevelSafeBoxLootItems]
GuideLogic.GetNewPlayerLevelSafeBoxLootItems = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.GetNewPlayerGuideItemInfo
  L2_1 = _UPVALUE1_.NewPlayerGuideSpecItem
  L2_1 = L2_1.newPlayerLevelSafeBoxLootItem
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = tonumber
  L2_1 = L0_1[1]
  L1_1 = L1_1(L2_1)
  L2_1 = tonumber
  L3_1 = L0_1[3]
  L2_1 = L2_1(L3_1)
  L3_1 = L1_1
  L4_1 = L2_1
  return L3_1, L4_1
end

-- Original source =?, lines 3879-3910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsStructTutorial]
GuideLogic.IsStructTutorial = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if not A0_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = StructTutorial
  L2_1 = 1 << L2_1
  L3_1 = A0_1.ModeType
  L2_1 = L2_1 & L3_1
  L2_1 = L2_1 ~= 0
  if L2_1 then
    if A1_1 == nil then
      L3_1 = true
      return L3_1
    end
    L3_1 = _UPVALUE1_.TableGuideStructuredConfig
    L4_1 = _UPVALUE2_.Server
    L4_1 = L4_1.GuideServer
    L4_1 = L4_1.mapGuideStageId2StructTutorialId
    L5_1 = A0_1.GuideStageId
    L4_1 = L4_1[L5_1]
    L5_1 = L3_1[L4_1]
    L6_1 = _UPVALUE3_
    L7_1 = "GuideLogic.IsStructTutorial, "
    L8_1 = A1_1
    L9_1 = "structGuideType:"
    L10_1 = L5_1.GuideType
    L6_1(L7_1, L8_1, L9_1, L10_1)
    L6_1 = L5_1.GuideType
    L6_1 = A1_1 == L6_1
    return L6_1
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 3913-3961.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_TryInsertStructTutorial]
GuideLogic.TryInsertStructTutorial = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L4_1 = Server
  L4_1 = L4_1.GuideServer
  L4_1 = L4_1.mapStructTutorialId2GuideStageId
  L4_1 = L4_1[A1_1]
  L5_1 = _UPVALUE1_.TableGuideStageConfig
  L5_1 = L5_1[L4_1]
  if not L5_1 then
    L6_1 = _UPVALUE2_
    L7_1 = "_TryInsertStructTutorial, stageCfg is nil, stageId:"
    L8_1 = L4_1
    L9_1 = "structTutorialId:"
    L10_1 = A1_1
    L6_1(L7_1, L8_1, L9_1, L10_1)
    L6_1 = false
    return L6_1
  end
  L6_1 = _UPVALUE3_.IsStructTutorial
  L7_1 = L5_1
  L8_1 = A2_1
  L6_1 = L6_1(L7_1, L8_1)
  if not L6_1 then
    L6_1 = _UPVALUE4_
    L7_1 = "_TryInsertStructTutorial not a struct tutorial"
    L8_1 = A1_1
    L6_1(L7_1, L8_1)
    L6_1 = false
    return L6_1
  end
  L6_1 = _UPVALUE1_.EGuideStructTutorialStage
  L6_1 = L6_1.InGameHud
  if A2_1 == L6_1 then
    L6_1 = Facade
    L6_1 = L6_1.GameFlowManager
    L7_1 = L6_1
    L6_1 = L6_1.GetCurrentGameFlow
    L6_1 = L6_1(L7_1)
    L7_1 = EGameFlowStageType
    L7_1 = L7_1.Game
    if L6_1 ~= L7_1 then
      L6_1 = _UPVALUE4_
      L7_1 = "_TryInsertStructTutorial current not in `game` flow"
      L8_1 = A1_1
      L6_1(L7_1, L8_1)
      L6_1 = false
      return L6_1
    end
  else
    L6_1 = _UPVALUE1_.EGuideStructTutorialStage
    L6_1 = L6_1.SettlementView
    if A2_1 == L6_1 then
      L6_1 = A3_1.endGameInfo
      L7_1 = L6_1.type
      L8_1 = EGspPlayerResultType
      L8_1 = L8_1.kGspPlayerResultEscaped
      L7_1 = L7_1 == L8_1
      L8_1 = table
      L8_1 = L8_1.contains
      L9_1 = _UPVALUE1_.EStructTutorialStageHallView_Failed
      L10_1 = L4_1
      L8_1 = L8_1(L9_1, L10_1)
      L9_1 = _UPVALUE5_
      L10_1 = "bWin:"
      L11_1 = L7_1
      L12_1 = "bFailedGuide:"
      L13_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1)
      if L8_1 and L7_1 then
        L9_1 = _UPVALUE5_
        L10_1 = "not this condition to show struct tutorial"
        L9_1(L10_1)
        L9_1 = false
        return L9_1
      end
    end
  end
  L6_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
  L7_1 = L4_1
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    L6_1 = _UPVALUE4_
    L7_1 = "_TryInsertStructTutorial not meet start condition"
    L8_1 = L4_1
    L6_1(L7_1, L8_1)
    L6_1 = false
    return L6_1
  end
  L6_1 = _UPVALUE5_
  L7_1 = "add structTutorial stage"
  L8_1 = L4_1
  L9_1 = "structTutorialId:"
  L10_1 = A1_1
  L6_1(L7_1, L8_1, L9_1, L10_1)
  L6_1 = table
  L6_1 = L6_1.insert
  L7_1 = A0_1
  L8_1 = L5_1
  L6_1(L7_1, L8_1)
end

-- Original source =?, lines 3967-3982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:HandleStructTutorialStart]
GuideLogic.HandleStructTutorialStart = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  if not A0_1 then
    return
  end
  L3_1 = assert
  L4_1 = A1_1 ~= nil
  L5_1 = "the structTutorialStage is nil"
  L3_1(L4_1, L5_1)
  L3_1 = Server
  L3_1 = L3_1.GuideServer
  L4_1 = L3_1
  L3_1 = L3_1.GetTraceStructTutorialStageIds
  L3_1 = L3_1(L4_1)
  L4_1 = #L3_1
  if 0 < L4_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "cur structTutorialIds:"
    L6_1 = table
    L6_1 = L6_1.concat
    L7_1 = L3_1
    L8_1 = ","
    L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L6_1(L7_1, L8_1)
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  end
  L4_1 = pairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = _UPVALUE2_._TryInsertStructTutorial
    L10_1 = A0_1
    L11_1 = L8_1
    L12_1 = A1_1
    L13_1 = A2_1
    L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
  end
end

-- Original source =?, lines 3985-4028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:HandleStructTutorialEnd]
GuideLogic.HandleStructTutorialEnd = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L2_1 = Server
  L2_1 = L2_1.GuideServer
  L2_1 = L2_1.mapGuideStageId2StructTutorialId
  L2_1 = L2_1[A0_1]
  if not L2_1 then
    return
  end
  L3_1 = {}
  L4_1 = {}
  L5_1 = _UPVALUE1_.TableGuideStructuredConfig
  L6_1 = L5_1[L2_1]
  L6_1 = L6_1.GuideType
  L7_1 = _UPVALUE1_.EGuideStructTutorialStage
  L7_1 = L7_1.InGameHud
  if L6_1 ~= L7_1 then
    L7_1 = Server
    L7_1 = L7_1.GuideServer
    L8_1 = L7_1
    L7_1 = L7_1.GetTraceStructTutorialStageIds
    L7_1 = L7_1(L8_1)
    L8_1 = pairs
    L9_1 = L7_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = L5_1[L12_1]
      L14_1 = L13_1.GuideType
      if L14_1 == L6_1 then
        L14_1 = table
        L14_1 = L14_1.insert
        L15_1 = L3_1
        L16_1 = L12_1
        L14_1(L15_1, L16_1)
      end
    end
    L8_1 = simpleclone
    L9_1 = L3_1
    L10_1 = false
    L8_1 = L8_1(L9_1, L10_1)
    L4_1 = L8_1
    L8_1 = table
    L8_1 = L8_1.removebyvalue
    L9_1 = L4_1
    L10_1 = L2_1
    L8_1(L9_1, L10_1)
  end
  L5_1 = Server
  L5_1 = L5_1.GuideServer
  L6_1 = L5_1
  L5_1 = L5_1.ReportStructGuideTrigger
  L7_1 = L2_1
  L8_1 = {}

  function L9_1()
    local L0_2, L1_2, L2_2
    L0_2 = Server
    L0_2 = L0_2.GuideServer
    L1_2 = L0_2
    L0_2 = L0_2.RemoveStructTutorialIds
    L2_2 = _UPVALUE1_
    L0_2(L1_2, L2_2)
  end

  L8_1.onPreReport = L9_1

  function L9_1()
    local L0_2, L1_2, L2_2
    L0_2 = Server
    L0_2 = L0_2.GuideServer
    L1_2 = L0_2
    L0_2 = L0_2.ReportStructGuideSkip
    L2_2 = _UPVALUE1_
    L0_2(L1_2, L2_2)
  end

  L8_1.onReportSuccess = L9_1

  function L9_1()
    local L0_2, L1_2, L2_2
    L0_2 = Server
    L0_2 = L0_2.GuideServer
    L1_2 = L0_2
    L0_2 = L0_2.AddStructTutorialIds
    L2_2 = _UPVALUE1_
    L0_2(L1_2, L2_2)
  end

  L8_1.onReportFailed = L9_1
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 4031-4049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetActionKeyMapping]
GuideLogic.GetActionKeyMapping = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = Get
  L2_1 = _UPVALUE1_.GetGameInstance
  L2_1, L3_1, L4_1, L5_1, L6_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetRowByActionOrAxisName
  L4_1 = A0_1
  L5_1 = 0
  L6_1 = true
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
  if not L2_1 then
    L3_1 = _UPVALUE2_
    L4_1 = "no such row in DFHDKeySettingMgr, actionName:"
    L5_1 = A0_1
    L3_1(L4_1, L5_1)
    L3_1 = nil
    return L3_1
  end
  L3_1 = {}
  L4_1 = L2_1.KeyInfo
  L4_1 = L4_1.Key
  L3_1.Key = L4_1
  L4_1 = L2_1.IsAxis
  if not L4_1 then
    L4_1 = L2_1.KeyInfo
    L4_1 = L4_1.NeedModifierKeys
    L4_1 = L4_1[1]
    L3_1.bCtrl = L4_1
    L4_1 = L2_1.KeyInfo
    L4_1 = L4_1.NeedModifierKeys
    L4_1 = L4_1[2]
    L3_1.bShift = L4_1
    L4_1 = L2_1.KeyInfo
    L4_1 = L4_1.NeedModifierKeys
    L4_1 = L4_1[3]
    L3_1.bAlt = L4_1
    L4_1 = L2_1.KeyInfo
    L4_1 = L4_1.NeedModifierKeys
    L4_1 = L4_1[4]
    L3_1.bCmd = L4_1
  end
  return L3_1
end

-- Original source =?, lines 4057-4066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:RecordSettlementVideoGuidePlayed]
GuideLogic.RecordSettlementVideoGuidePlayed = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "GuideLogic.RecordSettlementVideoGuidePlayed"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMap
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.GuideSettlementVideoPlayed
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE1_.tostring
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  L3_1 = L1_1[L2_1]
  if L3_1 == true then
    L3_1 = _ENV
    L4_1 = "GuideLogic.RecordSettlementVideoGuidePlayed, already played"
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
  end
  L1_1[L2_1] = true
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.TipsRecordServer
  L4_1 = L3_1
  L3_1 = L3_1.SetMap
  L5_1 = _UPVALUE1_.Server
  L5_1 = L5_1.TipsRecordServer
  L5_1 = L5_1.keys
  L5_1 = L5_1.GuideSettlementVideoPlayed
  L6_1 = L1_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 4069-4157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:TryPlaySettlementVideoGuide]
GuideLogic.TryPlaySettlementVideoGuide = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L2_1 = nil
  if A1_1 == nil then
    L3_1 = Server
    L3_1 = L3_1.SettlementServer
    L4_1 = L3_1
    L3_1 = L3_1.GetCachedSOLData
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L5_1 = L3_1
      L4_1 = L3_1.PlayerInfo
      L4_1 = L4_1(L5_1)
      if L4_1 ~= nil then
        L5_1 = L3_1
        L4_1 = L3_1.EscapeResultType
        L4_1 = L4_1(L5_1)
        L2_1 = L4_1
        L4_1 = _UPVALUE1_
        L5_1 = "TryPlaySettlementVideoGuide"
        L6_1 = A0_1
        L7_1 = L2_1
        L4_1(L5_1, L6_1, L7_1)
      end
    end
  else
    L2_1 = A1_1
  end
  if not L2_1 then
    L3_1 = _UPVALUE2_
    L4_1 = "evacuationReason is nil"
    L3_1(L4_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE3_.EPlayerEscapeType2VideoId
  L3_1 = L3_1[L2_1]
  targetVideo = L3_1
  L3_1 = targetVideo
  if L3_1 == nil then
    L3_1 = _UPVALUE4_
    L4_1 = "target settlement reason's video is nil"
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = nil
  L4_1 = false
  L5_1 = nil

  function L6_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_.RecordSettlementVideoGuidePlayed
    L1_2 = _UPVALUE1_
    L0_2(L1_2)
  end

  function L7_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L1_2 = _UPVALUE0_
    if L1_2 then
      L1_2 = _UPVALUE1_
      L2_2 = "doReport, already reported"
      L1_2(L2_2)
      return
    end
    L1_2 = A0_2 or L1_2
    if A0_2 then
      L1_2 = hasdestroy
      L2_2 = A0_2
      L1_2 = L1_2(L2_2)
      L1_2 = not L1_2
    end
    L2_2 = true
    _UPVALUE0_ = L2_2
    if L1_2 then
      L2_2 = A0_2.bWasSkip
    end
    L2_2 = not L2_2 or L2_2
    L3_2 = _UPVALUE3_
    if L3_2 then
      L3_2 = os
      L3_2 = L3_2.clock
      L3_2 = L3_2()
      L4_2 = _UPVALUE3_
      L3_2 = L3_2 - L4_2
      if L3_2 then
        goto lbl_36
      end
    end
    L3_2 = -1
    ::lbl_36::
    L4_2 = _UPVALUE4_
    if L4_2 ~= nil then
      L4_2 = _UPVALUE4_
      if not (L3_2 < L4_2 or L3_2 < 0) then
        goto lbl_49
      end
    end
    L4_2 = _UPVALUE5_
    L5_2 = "videoLen == nil or gap < videoLen or gap < 0"
    L6_2 = L3_2
    L7_2 = _UPVALUE4_
    L4_2(L5_2, L6_2, L7_2)
    ::lbl_49::
    L4_2 = Module
    L4_2 = L4_2.Guide
    L5_2 = L4_2
    L4_2 = L4_2.OnPlayEvacuateTeachingFinish
    L6_2 = targetVideo
    L7_2 = A0_1
    L8_2 = L3_2
    L9_2 = L2_2
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  end

  L8_1 = Module
  L8_1 = L8_1.CommonWidget
  L9_1 = L8_1
  L8_1 = L8_1.ShowFullScreenVideoView
  L10_1 = targetVideo
  L11_1 = false
  L12_1 = true

  function L13_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _UPVALUE0_
    L2_2 = "TryPlaySettlementVideoGuide onMediaPlayEnd"
    L3_2 = A0_2
    L4_2 = targetVideo
    L5_2 = _UPVALUE2_
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = _UPVALUE3_
    L2_2 = A0_2
    L1_2(L2_2)
    L1_2 = _UPVALUE4_
    L1_2()
    L1_2 = Module
    L1_2 = L1_2.Guide
    L1_2 = L1_2.Config
    L1_2 = L1_2.EGuideEvent
    L1_2 = L1_2.evtOnGuideMsg
    L2_2 = L1_2
    L1_2 = L1_2.Invoke
    L3_2 = EGuideMsgSig
    L3_2 = L3_2.SettlementVideoEnd
    L1_2(L2_2, L3_2)
  end

  L14_1 = nil
  L15_1 = 3
  L16_1 = 6
  L17_1 = true

  function L18_1(A0_2)
    local L1_2
    _UPVALUE0_ = A0_2
  end

  function L19_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _UPVALUE0_
    L2_2 = "GuideLogic.TryPlaySettlementVideoGuide onMediaPlayBegin"
    L3_2 = targetVideo
    L1_2(L2_2, L3_2)
    L1_2 = os
    L1_2 = L1_2.clock
    L1_2 = L1_2()
    _UPVALUE2_ = L1_2
    L1_2 = assert
    L2_2 = hasdestroy
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L2_2 = not L2_2
    L3_2 = "TryPlaySettlementVideoGuide uiIns is destroyed, targetVideo:"
    L4_2 = tostring
    L5_2 = targetVideo
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 .. L4_2
    L1_2(L2_2, L3_2)
    
    function L1_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = _UPVALUE0_
      L2_3 = A0_3
      L1_3(L2_3)
      L1_3 = _UPVALUE1_
      L1_3()
      L1_3 = Module
      L1_3 = L1_3.Guide
      L1_3 = L1_3.Config
      L1_3 = L1_3.EGuideEvent
      L1_3 = L1_3.evtOnGuideMsg
      L2_3 = L1_3
      L1_3 = L1_3.Invoke
      L3_3 = EGuideMsgSig
      L3_3 = L3_3.SettlementVideoEnd
      L1_3(L2_3, L3_3)
    end
    
    L3_2 = A0_2
    L2_2 = A0_2.AddCloseOrRecycleCallback
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end

  L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
  return L8_1
end

-- Original source =?, lines 4161-4173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:RecordStageDayplayInfo]
GuideLogic.RecordStageDayplayInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = Server
  L1_1 = L1_1.TipsRecordServer
  L1_1 = L1_1.keys
  L1_1 = L1_1.GuideStageDayPlayed
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L3_1 = L2_1
  L2_1 = L2_1.GetDailyMap
  L4_1 = L1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = tostring
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L4_1 = L2_1[L3_1]
  L5_1 = L4_1 or L5_1
  if not L4_1 then
    L5_1 = 0
  end
  L5_1 = L5_1 + 1
  L2_1[L3_1] = L5_1
  L6_1 = _UPVALUE1_
  L7_1 = "RecordStageDayplayInfo"
  L8_1 = L3_1
  L9_1 = L4_1
  L10_1 = L5_1
  L6_1(L7_1, L8_1, L9_1, L10_1)
  L6_1 = Server
  L6_1 = L6_1.TipsRecordServer
  L7_1 = L6_1
  L6_1 = L6_1.SetMap
  L8_1 = L1_1
  L9_1 = L2_1
  L6_1(L7_1, L8_1, L9_1)
  return L5_1
end

-- Original source =?, lines 4178-4183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetStageDayPlayCount]
GuideLogic.GetStageDayPlayCount = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetDailyMap
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.GuideStageDayPlayed
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = tostring
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_
  L4_1 = "GetStageDayPlayCount"
  L5_1 = L2_1
  L6_1 = L1_1[L2_1]
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = L1_1[L2_1]
  if not L3_1 then
    L3_1 = 0
  end
  return L3_1
end

-- Original source =?, lines 4191-4216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetKilledSavedDataFlow]
GuideLogic.GetKilledSavedDataFlow = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.hasdestroy
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "GetSkillDataFlow in game controller is nil"
    L1_1(L2_1)
    L1_1 = nil
    return L1_1
  end
  L2_1 = L0_1
  L1_1 = L0_1.GetGPCharacter
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.hasdestroy
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "GetSkillDataFlow in gpCharacter is nil"
    L2_1(L3_1)
    L2_1 = nil
    return L2_1
  end
  L2_1 = _UPVALUE1_.hasdestroy
  L3_1 = L1_1.Blackboard
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "GetSkillDataFlow in gpCharacter.Blackboard is nil"
    L2_1(L3_1)
    L2_1 = nil
    return L2_1
  end
  L2_1 = _UPVALUE1_.hasdestroy
  L3_1 = L1_1.Blackboard
  L3_1 = L3_1.GPSkill
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "GetSkillDataFlow in gpCharacter.Blackboard.GPSkill is nil"
    L2_1(L3_1)
    L2_1 = nil
    return L2_1
  end
  L2_1 = L1_1.Blackboard
  L2_1 = L2_1.GPSkill
  L2_1 = L2_1.KilledSavedDataFlow
  return L2_1
end

-- Original source =?, lines 4218-4241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetFirstAvailableSkillAgainstEntry]
GuideLogic.GetFirstAvailableSkillAgainstEntry = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L0_1 = nil
  L1_1 = Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMap
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.GuideSkillDataFlowInfo
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = ""
  L3_1 = ipairs
  L4_1 = _UPVALUE1_.AvailableHeroAgainstSkill
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.name
    L8_1 = L1_1[L8_1]
    L9_1 = L2_1
    L10_1 = L7_1.name
    L11_1 = ":"
    L12_1 = tostring
    L13_1 = L8_1
    L12_1 = L12_1(L13_1)
    L13_1 = ", "
    L2_1 = L9_1 .. L10_1 .. L11_1 .. L12_1 .. L13_1
    if L8_1 and 3 <= L8_1 then
      L0_1 = L7_1
      break
    end
  end
  L3_1 = _UPVALUE2_
  L4_1 = "GetFirstAvailableSkillAgainstEntry"
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  if not L0_1 then
    L3_1 = _UPVALUE1_.bMockSkillDataFlow
    if L3_1 then
      L3_1 = _UPVALUE1_.AvailableHeroAgainstSkill
      L4_1 = math
      L4_1 = L4_1.random
      L5_1 = 1
      L6_1 = _UPVALUE1_.AvailableHeroAgainstSkill
      L6_1 = #L6_1
      L4_1 = L4_1(L5_1, L6_1)
      L0_1 = L3_1[L4_1]
    end
  end
  return L0_1
end

-- Original source =?, lines 4249-4312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:ActionNam2RichIconText]
GuideLogic.ActionNam2RichIconText = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = Get
  L2_1 = _UPVALUE1_.GetGameInstance
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetRowByActionOrAxisName
  L4_1 = A0_1
  L5_1 = 0
  L6_1 = true
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
  if not L2_1 then
    L3_1 = _UPVALUE2_
    L4_1 = "ActionNam2RichIconText no such row in DFHDKeySettingMgr, actionName:"
    L5_1 = A0_1
    L3_1(L4_1, L5_1)
    L3_1 = nil
    return L3_1
  end
  L3_1 = {}
  L4_1 = L2_1.KeyInfo
  L4_1 = L4_1.Key
  L3_1.Key = L4_1
  L4_1 = L2_1.IsAxis
  if not L4_1 then
    L4_1 = L2_1.KeyInfo
    L4_1 = L4_1.NeedModifierKeys
    L4_1 = L4_1[1]
    L3_1.bCtrl = L4_1
    L4_1 = L2_1.KeyInfo
    L4_1 = L4_1.NeedModifierKeys
    L4_1 = L4_1[2]
    L3_1.bShift = L4_1
    L4_1 = L2_1.KeyInfo
    L4_1 = L4_1.NeedModifierKeys
    L4_1 = L4_1[3]
    L3_1.bAlt = L4_1
    L4_1 = L2_1.KeyInfo
    L4_1 = L4_1.NeedModifierKeys
    L4_1 = L4_1[4]
    L3_1.bCmd = L4_1
  end
  L4_1 = _UPVALUE1_.string
  L4_1 = L4_1.format
  L5_1 = " <dfmrichtext type=\"img\" id=\"KeyIcon_%s\"/> "
  L6_1 = L3_1.Key
  L6_1 = L6_1.KeyName
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = _UPVALUE1_.IsHD
  L5_1 = L5_1()
  if L5_1 then
    L5_1 = _UPVALUE3_.IsGamepad
    L5_1 = L5_1()
    if L5_1 then
      L5_1 = _UPVALUE4_.Get
      L6_1 = _UPVALUE1_.GetGameInstance
      L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L6_1()
      L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
      L7_1 = L5_1
      L6_1 = L5_1.GetBestInputTriggerByName
      L8_1 = A0_1
      L9_1 = true
      L6_1 = L6_1(L7_1, L8_1, L9_1)
      if L6_1 then
        L8_1 = L6_1
        L7_1 = L6_1.GetKey1
        L7_1 = L7_1(L8_1)
        L3_1.Key = L7_1
        L8_1 = L6_1
        L7_1 = L6_1.GetKey2
        L7_1 = L7_1(L8_1)
        L3_1.Key2 = L7_1
      end
      L7_1 = nil
      L8_1 = nil
      L9_1 = _UPVALUE3_.IsXBoxGamepad
      L9_1 = L9_1()
      if not L9_1 then
        L9_1 = L3_1.Key
        if L9_1 then
          L9_1 = _UPVALUE1_.string
          L9_1 = L9_1.format
          L10_1 = "<dfmrichtext type=\"img\" id=\"KeyIcon_%s_Sony\"/>"
          L11_1 = L3_1.Key
          L11_1 = L11_1.KeyName
          L9_1 = L9_1(L10_1, L11_1)
          L7_1 = L9_1
        end
        L9_1 = L3_1.Key2
        if L9_1 then
          L9_1 = _UPVALUE1_.string
          L9_1 = L9_1.format
          L10_1 = "<dfmrichtext type=\"img\" id=\"KeyIcon_%s_Sony\"/>"
          L11_1 = L3_1.Key2
          L11_1 = L11_1.KeyName
          L9_1 = L9_1(L10_1, L11_1)
          L8_1 = L9_1
        end
      else
        L9_1 = L3_1.Key
        if L9_1 then
          L9_1 = _UPVALUE1_.string
          L9_1 = L9_1.format
          L10_1 = "<dfmrichtext type=\"img\" id=\"KeyIcon_%s\"/>"
          L11_1 = L3_1.Key
          L11_1 = L11_1.KeyName
          L9_1 = L9_1(L10_1, L11_1)
          L7_1 = L9_1
        end
        L9_1 = L3_1.Key2
        if L9_1 then
          L9_1 = _UPVALUE1_.string
          L9_1 = L9_1.format
          L10_1 = "<dfmrichtext type=\"img\" id=\"KeyIcon_%s\"/>"
          L11_1 = L3_1.Key2
          L11_1 = L11_1.KeyName
          L9_1 = L9_1(L10_1, L11_1)
          L8_1 = L9_1
        end
      end
      L9_1 = L3_1.Key2
      if L9_1 then
        L9_1 = L3_1.Key2
        L9_1 = L9_1.KeyName
        if L9_1 ~= "None" then
          L9_1 = L3_1.Key2
          L9_1 = L9_1.keyname
          if L9_1 ~= "" then
            L9_1 = _UPVALUE1_.string
            L9_1 = L9_1.format
            L10_1 = " %s %s "
            L11_1 = L7_1
            L12_1 = L8_1
            L9_1 = L9_1(L10_1, L11_1, L12_1)
            L4_1 = L9_1
        end
      end
      else
        L9_1 = _UPVALUE1_.string
        L9_1 = L9_1.format
        L10_1 = " %s "
        L11_1 = L7_1
        L9_1 = L9_1(L10_1, L11_1)
        L4_1 = L9_1
      end
    end
  end
  L5_1 = L3_1.Key
  L5_1 = L5_1.KeyName
  if L5_1 == "None" then
    L5_1 = _UPVALUE1_.StringUtil
    L5_1 = L5_1.SequentialFormat
    L6_1 = _UPVALUE1_.Module
    L6_1 = L6_1.Guide
    L6_1 = L6_1.Config
    L6_1 = L6_1.Loc
    L6_1 = L6_1.guideTipsKeyIsNone
    L7_1 = L4_1
    L5_1 = L5_1(L6_1, L7_1)
    L4_1 = L5_1
  end
  return L4_1
end

-- Original source =?, lines 4314-4345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsWidgetActualInvisible]
GuideLogic.IsWidgetActualInvisible = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = hasdestroy
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = A0_1.Visibility
  L2_1 = ESlateVisibility
  L2_1 = L2_1.Hidden
  if L1_1 ~= L2_1 then
    L2_1 = ESlateVisibility
    L2_1 = L2_1.Collapsed
    if L1_1 ~= L2_1 then
      goto lbl_19
    end
  end
  L2_1 = true
  do return L2_1 end
  ::lbl_19::
  L3_1 = A0_1
  L2_1 = A0_1.GetParent
  L2_1 = L2_1(L3_1)
  while L2_1 do
    L3_1 = hasdestroy
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = true
      return L3_1
    end
    L3_1 = L2_1.Visibility
    L4_1 = ESlateVisibility
    L4_1 = L4_1.Collapsed
    if L3_1 ~= L4_1 then
      L3_1 = L2_1.Visibility
      L4_1 = ESlateVisibility
      L4_1 = L4_1.Hidden
      if L3_1 ~= L4_1 then
        goto lbl_42
      end
    end
    L3_1 = true
    do return L3_1 end
    ::lbl_42::
    L4_1 = L2_1
    L3_1 = L2_1.GetParent
    L3_1 = L3_1(L4_1)
    L2_1 = L3_1
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 4347-4363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:OnSkillAgainstVideoStepEnd]
GuideLogic.OnSkillAgainstVideoStepEnd = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L0_1 = L0_1.lastPlayedSkillAgainstEntry
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L1_1.lastPlayedSkillAgainstEntry = nil
  if not L0_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "OnSkillAgainstVideoStepEnd, lastPlayedSkillAgainstEntry is nil"
    L1_1(L2_1)
    return
  end
  L1_1 = _UPVALUE2_.RecordStageDayplayInfo
  L2_1 = _UPVALUE3_.EGuideStage
  L2_1 = L2_1.solSkillAgainstPopWindow
  L1_1(L2_1)
  L1_1 = Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMap
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.GuideSkillDataFlowInfo
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = L0_1.name
  L1_1[L2_1] = 0
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L3_1 = L2_1
  L2_1 = L2_1.SetMap
  L4_1 = Server
  L4_1 = L4_1.TipsRecordServer
  L4_1 = L4_1.keys
  L4_1 = L4_1.GuideSkillDataFlowInfo
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE4_
  L3_1 = "reset GuideSkillDataFlowDayInfo to 0  for entry: "
  L4_1 = L0_1.name
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 4366-4395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetGuidePopWindowShowData]
GuideLogic.GetGuidePopWindowShowData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L1_1 = TableGuidePopWindowConfig
  L1_1 = L1_1[A0_1]
  L2_1 = {}
  L2_1.popWindowId = A0_1
  L3_1 = L1_1.ShowType
  L2_1.showType = L3_1
  L3_1 = L1_1.bHideHudUI
  L2_1.bHideHudUI = L3_1
  L3_1 = _UPVALUE1_.GetRealPopWindowAudio
  L4_1 = L1_1
  L3_1 = L3_1(L4_1)
  L2_1.audio = L3_1
  L3_1 = _UPVALUE1_.GetRealPopWindowDesc
  L4_1 = L1_1
  L3_1 = L3_1(L4_1)
  L4_1 = L3_1[1]
  L4_1 = L4_1.Title
  L2_1.title = L4_1
  L4_1 = {}
  L2_1.descInfo = L4_1
  L4_1 = _UPVALUE2_.ipairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = {}
    L10_1 = L8_1.Title
    L9_1.title = L10_1
    L10_1 = L8_1.DescText
    L9_1.descText = L10_1
    L10_1 = L8_1.ExContentType
    L9_1.exContentType = L10_1
    L10_1 = {}
    L9_1.exContentParams = L10_1
    L10_1 = _UPVALUE2_.ipairs
    L11_1 = L8_1.ExContentParams
    L10_1, L11_1, L12_1 = L10_1(L11_1)
    for L13_1, L14_1 in L10_1, L11_1, L12_1 do
      L15_1 = _UPVALUE2_.table
      L15_1 = L15_1.insert
      L16_1 = L9_1.exContentParams
      L17_1 = L14_1
      L15_1(L16_1, L17_1)
    end
    L10_1 = L8_1.Image
    L9_1.Image = L10_1
    L10_1 = _UPVALUE2_.table
    L10_1 = L10_1.insert
    L11_1 = L2_1.descInfo
    L12_1 = L9_1
    L10_1(L11_1, L12_1)
  end
  L2_1.callbackOnEnd = nil
  return L2_1
end

-- Original source =?, lines 4399-4435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:ProcessCurrentMatchSkillDataFlow]
GuideLogic.ProcessCurrentMatchSkillDataFlow = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L0_1 = false
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L1_1 = L1_1.LastDsRoomIdOnDeathDamageInfoView
  L2_1 = L1_1
  L1_1 = L1_1.Get
  L1_1 = L1_1(L2_1)
  L2_1 = Server
  L2_1 = L2_1.MatchServer
  L3_1 = L2_1
  L2_1 = L2_1.GetDsRoomId
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_
  L4_1 = "_ProcessCurrentMatchSkillDataFlow lastDsRoomId = "
  L5_1 = L1_1
  L6_1 = " curDsRoomId = "
  L7_1 = L2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = assert
  L4_1 = L2_1
  L5_1 = "curDsRoomId should not be nil"
  L3_1(L4_1, L5_1)
  if L2_1 == L1_1 then
    L3_1 = _UPVALUE2_
    L4_1 = "_OnDeathDamageInfoViewOnOpen curDsRoomId == lastDsRoomId, no need to process skill data flow"
    L3_1(L4_1)
    return L0_1
  end
  L3_1 = Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Field
  L3_1 = L3_1.LastDsRoomIdOnDeathDamageInfoView
  L4_1 = L3_1
  L3_1 = L3_1.Set
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L4_1 = L3_1
  L3_1 = L3_1.GetMap
  L5_1 = Server
  L5_1 = L5_1.TipsRecordServer
  L5_1 = L5_1.keys
  L5_1 = L5_1.GuideSkillDataFlowInfo
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = _UPVALUE3_.GetKilledSavedDataFlow
  L4_1 = L4_1()
  L5_1 = hasdestroy
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L5_1 = _UPVALUE4_
    L6_1 = "_OnDeathDamageInfoViewOnOpen skillDataFlow  is destroyed!!!"
    L5_1(L6_1)
    return L0_1
  end
  L5_1 = ipairs
  L6_1 = _UPVALUE5_.AvailableHeroAgainstSkill
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = ipairs
    L11_1 = L9_1.matches
    L10_1, L11_1, L12_1 = L10_1(L11_1)
    for L13_1, L14_1 in L10_1, L11_1, L12_1 do
      L15_1 = L4_1[L14_1]
      L16_1 = _UPVALUE1_
      L17_1 = "_ProcesssCurrentMatchSkillDataFlow "
      L18_1 = L9_1.name
      L19_1 = L14_1
      L20_1 = L15_1
      L21_1 = L9_1.name
      L21_1 = L3_1[L21_1]
      L16_1(L17_1, L18_1, L19_1, L20_1, L21_1)
      if L15_1 and 0 < L15_1 then
        L16_1 = L9_1.name
        L17_1 = L9_1.name
        L17_1 = L3_1[L17_1]
        if not L17_1 then
          L17_1 = 0
        end
        L17_1 = L17_1 + 1
        L3_1[L16_1] = L17_1
        L0_1 = true
      end
    end
  end
  L5_1 = Server
  L5_1 = L5_1.TipsRecordServer
  L6_1 = L5_1
  L5_1 = L5_1.SetMap
  L7_1 = Server
  L7_1 = L7_1.TipsRecordServer
  L7_1 = L7_1.keys
  L7_1 = L7_1.GuideSkillDataFlowInfo
  L8_1 = L3_1
  L5_1(L6_1, L7_1, L8_1)
  return L0_1
end

-- Original source =?, lines 4437-4446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DumpFinishedGuideStage]
GuideLogic.DumpFinishedGuideStage = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L0_1 = _ENV
  L1_1 = "Dump GuideStageFinished..."
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TipsRecordServer
  L1_1 = L0_1
  L0_1 = L0_1.GetMap
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.keys
  L2_1 = L2_1.GuideStageFinished
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = ""
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Config
  L2_1 = L2_1.TableGuideStageConfig
  L3_1 = _UPVALUE1_.pairs
  L4_1 = L0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _UPVALUE1_.string
    L8_1 = L8_1.format
    L9_1 = "%s(stage-%s: %s), \n"
    L10_1 = L1_1
    L11_1 = L6_1
    L12_1 = _UPVALUE1_.tostring
    L13_1 = L7_1
    L12_1, L13_1 = L12_1(L13_1)
    L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
    L1_1 = L8_1
  end
  L3_1 = _ENV
  L4_1 = L1_1
  L3_1(L4_1)
end

-- Original source =?, lines 4448-4455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:IsInSpectating]
GuideLogic.IsInSpectating = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = Get
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L1_1 = L0_1.bIsLiveSpectating
  L2_1 = L0_1.bIsInObserverMode
  L3_1 = L0_1.bIsOBFreeCamera
  L4_1 = _UPVALUE2_
  L5_1 = "IsInSpectating"
  L6_1 = L1_1
  L7_1 = L2_1
  L8_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = L1_1 or L4_1
  L4_1 = L2_1 or L4_1
  if not L1_1 and not L2_1 then
    L4_1 = L3_1
  end
  return L4_1
end

-- Original source =?, lines 4461-4481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CacheSettlementData]
GuideLogic.CacheSettlementData = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = Server
  L0_1 = L0_1.SettlementServer
  L1_1 = L0_1
  L0_1 = L0_1.GetSOLData
  L0_1 = L0_1(L1_1)
  L1_1 = Server
  L1_1 = L1_1.SettlementServer
  L2_1 = L1_1
  L1_1 = L1_1.GetTDMData
  L1_1 = L1_1(L2_1)
  L2_1 = L0_1 or L2_1
  if L0_1 then
    L3_1 = L0_1
    L2_1 = L0_1.GetMatchInfo
    L2_1 = L2_1(L3_1)
  end
  L3_1 = L0_1 or L3_1
  if L0_1 then
    L4_1 = L0_1
    L3_1 = L0_1.PlayerInfo
    L3_1 = L3_1(L4_1)
  end
  L4_1 = {}
  L5_1 = Server
  L5_1 = L5_1.SettlementServer
  L6_1 = L5_1
  L5_1 = L5_1.GetSettlementMatchInfo
  L5_1 = L5_1(L6_1)
  L4_1.matchInfo = L5_1
  L5_1 = L0_1 or L5_1
  if L0_1 then
    L5_1 = L0_1.EndGameType
    if L5_1 then
      L6_1 = L0_1
      L5_1 = L0_1.EndGameType
      L5_1 = L5_1(L6_1)
    end
  end
  L4_1.solEndGameType = L5_1
  L5_1 = L0_1 or L5_1
  if L0_1 then
    L5_1 = L0_1.EscapeResultType
    if L5_1 then
      L6_1 = L0_1
      L5_1 = L0_1.EscapeResultType
      L5_1 = L5_1(L6_1)
    end
  end
  L4_1.solEscapeResultType = L5_1
  L4_1.solPlayerInfo = L3_1
  L5_1 = L0_1 or L5_1
  if L0_1 then
    L5_1 = L0_1.EndGameInfo
    if L5_1 then
      L6_1 = L0_1
      L5_1 = L0_1.EndGameInfo
      L5_1 = L5_1(L6_1)
    end
  end
  L4_1.solEndGameInfo = L5_1
  L5_1 = L3_1 or L5_1
  if L3_1 then
    L5_1 = L3_1.basic_info
    if L5_1 then
      L5_1 = L3_1.basic_info
      L5_1 = L5_1.hero_id
    end
  end
  L4_1.solHeroID = L5_1
  L5_1 = L2_1 or L5_1
  if L2_1 then
    L5_1 = L2_1.mode_info
    if L5_1 then
      L5_1 = L2_1.mode_info
      L5_1 = L5_1.reborn_boss_type
      L5_1 = L5_1 == 1
    end
  end
  L4_1.bRebornBossTypeSaeed = L5_1
  L5_1 = L1_1 or L5_1
  if L1_1 then
    L5_1 = L1_1.TDMData
    if L5_1 then
      L6_1 = L1_1
      L5_1 = L1_1.TDMData
      L5_1 = L5_1(L6_1)
    end
  end
  L4_1.tdmData = L5_1
  L5_1 = L0_1 or L5_1
  if L0_1 then
    L5_1 = L0_1.IsRankShieldTriggered
    if L5_1 then
      L6_1 = L0_1
      L5_1 = L0_1.IsRankShieldTriggered
      L5_1 = L5_1(L6_1)
    end
  end
  L4_1.bSolRankShield = L5_1
  L5_1 = L1_1 or L5_1
  if L1_1 then
    L5_1 = L1_1.IsLeave
    if L5_1 then
      L6_1 = L1_1
      L5_1 = L1_1.IsLeave
      L5_1 = L5_1(L6_1)
    end
  end
  L4_1.bMPQuitGameIsLeave = L5_1
  L5_1 = L1_1 or L5_1
  if L1_1 then
    L5_1 = L1_1.MyResult
    if L5_1 then
      L6_1 = L1_1
      L5_1 = L1_1.MyResult
      L5_1 = L5_1(L6_1)
    end
  end
  L4_1.tdmResult = L5_1
  L5_1 = Module
  L5_1 = L5_1.Guide
  L5_1 = L5_1.Field
  L5_1._cachedSettlementData = L4_1
  L5_1 = _UPVALUE1_
  L6_1 = "CacheSettlementData done"
  L5_1(L6_1)
end

-- Original source =?, lines 4484-4489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:ClearCachedSettlementData]
GuideLogic.ClearCachedSettlementData = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L0_1 = L0_1._cachedSettlementData
  if L0_1 then
    L0_1 = _UPVALUE1_
    L1_1 = "ClearCachedSettlementData"
    L0_1(L1_1)
    L0_1 = Module
    L0_1 = L0_1.Guide
    L0_1 = L0_1.Field
    L0_1._cachedSettlementData = nil
  end
end

-- Original source =?, lines 4492-4494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetCachedSettlementData]
GuideLogic.GetCachedSettlementData = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L0_1 = L0_1._cachedSettlementData
  return L0_1
end

-- Original source =?, lines 4497-4510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:FetchMpMatchData]
GuideLogic.FetchMpMatchData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = _ENV
  L3_1 = "FetchMpMatchData"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)

  function L2_1(...)
    local L0_2, L1_2, L2_2
    L0_2 = A0_1
    if L0_2 then
      L0_2 = A0_1
      L1_2, L2_2 = ...
      L0_2(L1_2, L2_2)
    end
    L0_2 = _ENV
    L1_2 = "FetchMpMatchData done"
    L2_2 = _UPVALUE2_
    L0_2(L1_2, L2_2)
  end

  L3_1 = {}
  L4_1 = _UPVALUE1_.setdefault
  L5_1 = A1_1
  L6_1 = true
  L4_1 = L4_1(L5_1, L6_1)
  A1_1 = L4_1
  L4_1 = _UPVALUE1_.MatchGameMode
  L4_1 = L4_1.TDMGameMode
  L3_1.game_mode = L4_1
  L3_1.game_rule = 0
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.RoleInfoServer
  L5_1 = L4_1
  L4_1 = L4_1.FetchMPSeasonTotalDataByMatchInfo
  L6_1 = L3_1
  L7_1 = nil
  L8_1 = L2_1
  L9_1 = A1_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 4515-4542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:WarmUpNewPlayerLevelFirstSequence]
GuideLogic.WarmUpNewPlayerLevelFirstSequence = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = UE
  L0_1 = L0_1.DFMIrisEnterSubsystem
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L2_1 = GetWorld
  L2_1, L3_1, L4_1, L5_1, L6_1 = L2_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1)
  L1_1 = Server
  L1_1 = L1_1.MatchServer
  L2_1 = L1_1
  L1_1 = L1_1.CheckIsEnableSeamless
  L1_1 = L1_1(L2_1)
  L3_1 = L0_1
  L2_1 = L0_1.CollectSeamlessEnterObject
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_
  L4_1 = "WarmUpNewPlayerLevelFirstSequence"
  L5_1 = L2_1
  L6_1 = L1_1
  L3_1(L4_1, L5_1, L6_1)
  if L2_1 then
    L4_1 = L0_1
    L3_1 = L0_1.WarmUpSequenceAndAudio
    L3_1(L4_1)
    L4_1 = L0_1
    L3_1 = L0_1.IsFirstSequenceReady
    L3_1 = L3_1(L4_1)
    L4_1 = _UPVALUE1_
    L5_1 = "WarmUpNewPlayerLevelFirstSequence FirstSequence Ready? "
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    if not L1_1 then
      L4_1 = 3
      return L4_1
    end
    if L3_1 then
      L4_1 = _UPVALUE2_
      L5_1 = "finish WarmUpFirstSequence"
      L4_1(L5_1)
      L4_1 = 2
      return L4_1
    else
      L4_1 = _UPVALUE2_
      L5_1 = "begin WarmUpFirstSequence"
      L4_1(L5_1)
      L4_1 = 1
      return L4_1
    end
  else
    L3_1 = _UPVALUE3_
    L4_1 = "cant WarmUpFirstSequence"
    L3_1(L4_1)
    L3_1 = 3
    return L3_1
  end
end

return GuideLogic
