-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DirectLoginEntryDefer_OS = {}

-- Original source =?, lines 35-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:ReleaseDeferredEntryMask].<upvalue:(*no name)>
DirectLoginEntryDefer_OS.ReleaseDeferredEntryMask = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = _UPVALUE2_
    L3_1 = A0_1
    L4_1 = ...
    L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 41-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:ReleaseDeferredEntryMask].<upvalue:(*no name)>
DirectLoginEntryDefer_OS.ReleaseDeferredEntryMask__L41_46 = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  if L0_1 then
    L0_1 = Facade
    L0_1 = L0_1.UIManager
    if L0_1 then
      L0_1 = Facade
      L0_1 = L0_1.UIManager
      L0_1 = L0_1.GetIsJumpRollbackTransition
      if L0_1 then
        goto lbl_15
      end
    end
  end
  L0_1 = "nil"
  do return L0_1 end
  ::lbl_15::
  L0_1 = tostring
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetIsJumpRollbackTransition
  L1_1, L2_1 = L1_1(L2_1)
  return L0_1(L1_1, L2_1)
end

-- Original source =?, lines 48-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:ReleaseDeferredEntryMask].<upvalue:(*no name)>
DirectLoginEntryDefer_OS.ReleaseDeferredEntryMask__L48_56 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  if not A0_1 then
    L1_1 = "nil"
    return L1_1
  end
  L1_1 = string
  L1_1 = L1_1.format
  L2_1 = "light=%s switch=%s mat=%s"
  L3_1 = tostring
  L4_1 = A0_1._osDeferLightReady
  if not L4_1 then
    L4_1 = false
  end
  L3_1 = L3_1(L4_1)
  L4_1 = tostring
  L5_1 = A0_1._osDeferSwitchFlowReady
  if not L5_1 then
    L5_1 = false
  end
  L4_1 = L4_1(L5_1)
  L5_1 = tostring
  L6_1 = A0_1._osDeferMaterialReady
  if not L6_1 then
    L6_1 = false
  end
  L5_1, L6_1 = L5_1(L6_1)
  return L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:ReleaseDeferredEntryMask].<upvalue:(*no name)>.<upvalue:(*no name)>
DirectLoginEntryDefer_OS.ReleaseDeferredEntryMask__L73_75 = function()
  local L0_1, L1_1
  L0_1 = ETransitionChangeReason
  if L0_1 then
    L0_1 = ETransitionChangeReason
    L0_1 = L0_1.ProtoWaiting
    if L0_1 then
      goto lbl_9
    end
  end
  L0_1 = nil
  ::lbl_9::
  return L0_1
end

-- Original source =?, lines 77-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:BeginTransitionGuard].<upvalue:(*no name)>
DirectLoginEntryDefer_OS.BeginTransitionGuard = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = Facade
  if L0_1 then
    L0_1 = Facade
    L0_1 = L0_1.UIManager
  end
  if L0_1 then
    L1_1 = L0_1.CommitTransition
    if L1_1 then
      L2_1 = L0_1
      L1_1 = L0_1.CommitTransition
      L3_1 = true
      L4_1 = 1
      L5_1 = 99
      L6_1 = _UPVALUE1_
      L6_1 = L6_1()
      L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 85-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:ReleaseDeferredEntryMask].<upvalue:(*no name)>
DirectLoginEntryDefer_OS.ReleaseDeferredEntryMask__L85_90 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = Facade
  if L0_1 then
    L0_1 = Facade
    L0_1 = L0_1.UIManager
  end
  if L0_1 then
    L1_1 = L0_1.CommitTransition
    if L1_1 then
      L2_1 = L0_1
      L1_1 = L0_1.CommitTransition
      L3_1 = false
      L4_1 = 1
      L5_1 = nil
      L6_1 = _UPVALUE1_
      L6_1 = L6_1()
      L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 102-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:BeginTransitionGuard].<upvalue:(*no name)>
DirectLoginEntryDefer_OS.BeginTransitionGuard__L102_125 = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  if not L0_1 then
    L0_1 = _UPVALUE1_.Facade
    if L0_1 then
      L0_1 = _UPVALUE1_.Facade
      L0_1 = L0_1.UIManager
    end
    if L0_1 then
      L1_1 = L0_1.CommitTransition
      if L1_1 then
        L1_1 = true
        _ENV = L1_1
        L1_1 = L0_1.CommitTransition
        
        function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
          local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
          L5_2 = _UPVALUE0_
          if L5_2 then
            L5_2 = _UPVALUE1_.ETransitionChangeReason
            if L5_2 then
              L5_2 = _UPVALUE1_.ETransitionChangeReason
              L5_2 = L5_2.AssetLoading
              if A4_2 == L5_2 then
                return
              end
            end
          end
          L5_2 = _UPVALUE2_
          L6_2 = A0_2
          L7_2 = A1_2
          L8_2 = A2_2
          L9_2 = A3_2
          L10_2 = A4_2
          return L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
        end
        
        L0_1.CommitTransition = L2_1
      end
    end
  end
  L0_1 = _UPVALUE3_
  if not L0_1 then
    L0_1 = _UPVALUE1_.LuaGlobalEvents
    if L0_1 then
      L0_1 = _UPVALUE1_.LuaGlobalEvents
      L0_1 = L0_1.evtOnTransitionChanged
      if L0_1 then
        L0_1 = true
        _UPVALUE3_ = L0_1
        L0_1 = _UPVALUE1_.LuaGlobalEvents
        L0_1 = L0_1.evtOnTransitionChanged
        L1_1 = L0_1
        L0_1 = L0_1.AddListener
        L2_1 = _UPVALUE4_
        L0_1(L1_1, L2_1)
      end
    end
  end
end

-- Original source =?, lines 127-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:BeginTransitionGuard]
DirectLoginEntryDefer_OS.BeginTransitionGuard__L127_144 = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L0_1()
  L0_1 = true
  _UPVALUE1_ = L0_1
  L0_1 = _UPVALUE2_
  L0_1 = L0_1 + 1
  _UPVALUE2_ = L0_1
  L0_1 = _UPVALUE2_
  L1_1 = _UPVALUE3_
  L1_1()
  L1_1 = _UPVALUE4_
  L2_1 = "transition_guard"
  L3_1 = "armed"
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE5_.Timer
  if L1_1 then
    L1_1 = _UPVALUE5_.Timer
    L1_1 = L1_1.DelayCall
    if L1_1 then
      L1_1 = _UPVALUE5_.Timer
      L1_1 = L1_1.DelayCall
      L2_1 = _UPVALUE6_
      
      function L3_1()
        local L0_2, L1_2, L2_2
        L0_2 = _UPVALUE0_
        L1_2 = L0_1
        if L0_2 == L1_2 then
          L0_2 = _UPVALUE2_
          if L0_2 then
            L0_2 = false
            _UPVALUE2_ = L0_2
            L0_2 = _UPVALUE3_
            L0_2()
            L0_2 = _UPVALUE4_
            L1_2 = "transition_guard"
            L2_2 = "safety_timeout force uncover"
            L0_2(L1_2, L2_2)
          end
        end
      end
      
      L1_1(L2_1, L3_1)
    end
  end
end

-- Original source =?, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:ReleaseDeferredEntryMask].<upvalue:(*no name)>
DirectLoginEntryDefer_OS.ReleaseDeferredEntryMask__L146_148 = function()
  local L0_1, L1_1
  L0_1 = false
  _ENV = L0_1
end

-- Original source =?, lines 150-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:ResetSession]
DirectLoginEntryDefer_OS.ResetSession = function()
  local L0_1, L1_1
  L0_1 = false
  _ENV = L0_1
  L0_1 = false
  _UPVALUE1_ = L0_1
  L0_1 = nil
  _UPVALUE2_ = L0_1
  L0_1 = _UPVALUE3_.BeginTransitionGuard
  L0_1()
end

-- Original source =?, lines 157-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:ReleaseDeferredEntryMask]
DirectLoginEntryDefer_OS.ReleaseDeferredEntryMask__L157_170 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  if A0_1 then
    L3_1 = A0_1._osDeferMaskRelease
    if L3_1 then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  A0_1._osDeferMaskRelease = false
  L3_1 = A0_1._osDeferMaskGen
  if not L3_1 then
    L3_1 = 0
  end
  L3_1 = L3_1 + 1
  A0_1._osDeferMaskGen = L3_1
  L3_1 = nil
  _ENV = L3_1
  L3_1 = _UPVALUE1_
  L3_1()
  L3_1 = _UPVALUE2_
  L3_1()
  L3_1 = _UPVALUE3_
  L4_1 = A2_1 or L4_1
  if not A2_1 then
    L4_1 = "panel"
  end
  L5_1 = "mask_release"
  L6_1 = "reason="
  L7_1 = A1_1
  L8_1 = "mask="
  L9_1 = _UPVALUE4_
  L9_1 = L9_1()
  L10_1 = "gates="
  L11_1 = _UPVALUE5_
  L12_1 = A0_1
  L11_1, L12_1 = L11_1(L12_1)
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
end

-- Original source =?, lines 172-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:NotifyScreenMaterialReady].<upvalue:(*no name)>
DirectLoginEntryDefer_OS.NotifyScreenMaterialReady = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  if A0_1 then
    L1_1 = A0_1._osDeferMaskRelease
    if L1_1 then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  L1_1 = A0_1._osDeferLightReady
  if L1_1 then
    L1_1 = A0_1._osDeferSwitchFlowReady
    if L1_1 then
      L1_1 = A0_1._osDeferMaterialReady
      if L1_1 then
        goto lbl_17
      end
    end
  end
  do return end
  ::lbl_17::
  L1_1 = A0_1._osDeferMaskGen
  L2_1 = A0_1._osDeferPanelTag
  L3_1 = Timer
  L3_1 = L3_1.DelayCall
  L4_1 = 0

  function L5_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = A0_1._osDeferMaskGen
    L1_2 = _UPVALUE1_
    if L0_2 == L1_2 then
      L0_2 = A0_1._osDeferMaskRelease
      if L0_2 then
        L0_2 = _UPVALUE2_.ReleaseDeferredEntryMask
        L1_2 = A0_1
        L2_2 = "scene_ready"
        L3_2 = _UPVALUE3_
        L0_2(L1_2, L2_2, L3_2)
      end
    end
  end

  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 192-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:TryBeginDeferOnShow].<upvalue:(*no name)>.<upvalue:(*no name)>
DirectLoginEntryDefer_OS.TryBeginDeferOnShow = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  if A0_1 then
    L1_1 = A0_1._osDeferMaskRelease
    if L1_1 then
      L1_1 = A0_1._osDeferMaterialReapplyScheduled
      if not L1_1 then
        goto lbl_10
      end
    end
  end
  do return end
  ::lbl_10::
  L1_1 = A0_1._osDeferLightReady
  if L1_1 then
    L1_1 = A0_1._osDeferSwitchFlowReady
    if L1_1 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  A0_1._osDeferMaterialReapplyScheduled = true
  L1_1 = A0_1._osDeferMaskGen
  L2_1 = A0_1._osDeferPanelTag
  L3_1 = Timer
  L3_1 = L3_1.DelayCall
  L4_1 = _UPVALUE1_

  function L5_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
    L0_2 = A0_1._osDeferMaskGen
    L1_2 = _UPVALUE1_
    if L0_2 == L1_2 then
      L0_2 = A0_1._osDeferMaskRelease
      if L0_2 then
        goto lbl_9
      end
    end
    do return end
    ::lbl_9::
    L0_2 = A0_1._osDeferMaterialReady
    if L0_2 then
      return
    end
    L0_2 = A0_1._osDeferOrigScreenMaterialFn
    if L0_2 then
      L1_2 = A0_1._osDeferMaterialReapplied
      if not L1_2 then
        A0_1._osDeferMaterialReapplied = true
        L1_2 = pcall
        L2_2 = L0_2
        L3_2 = A0_1
        L1_2, L2_2 = L1_2(L2_2, L3_2)
        L3_2 = _UPVALUE3_
        L4_2 = _UPVALUE4_
        L5_2 = "material_reapply"
        L6_2 = "ok="
        L7_2 = tostring
        L8_2 = L1_2
        L7_2 = L7_2(L8_2)
        L8_2 = "err="
        L9_2 = tostring
        L10_2 = L2_2
        L9_2 = L9_2(L10_2)
        L10_2 = "gates="
        L11_2 = _UPVALUE5_
        L12_2 = A0_1
        L11_2, L12_2 = L11_2(L12_2)
        L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    end
    else
      L1_2 = _UPVALUE3_
      L2_2 = _UPVALUE4_
      L3_2 = "material_reapply_skip"
      L4_2 = "noOrig="
      L5_2 = tostring
      L6_2 = L0_2 == nil
      L5_2 = L5_2(L6_2)
      L6_2 = "gates="
      L7_2 = _UPVALUE5_
      L8_2 = A0_1
      L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    end
    A0_1._osDeferMaterialReady = true
    L1_2 = _UPVALUE6_
    L2_2 = A0_1
    L1_2(L2_2)
  end

  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 227-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:TryBeginDeferOnShow].<upvalue:(*no name)>
DirectLoginEntryDefer_OS.TryBeginDeferOnShow__L227_239 = function(A0_1)
  local L1_1, L2_1
  if A0_1 then
    L1_1 = A0_1._osDeferMaskRelease
    if L1_1 then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  L1_1 = _ENV
  if L1_1 then
    A0_1._osDeferLightReady = true
  end
  L1_1 = _UPVALUE1_
  if L1_1 then
    A0_1._osDeferSwitchFlowReady = true
  end
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE3_
  L2_1 = A0_1
  L1_1(L2_1)
end

-- Original source =?, lines 241-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:EnsureSetLightGroupGateInstalled].<upvalue:(*no name)>
DirectLoginEntryDefer_OS.EnsureSetLightGroupGateInstalled = function()
  local L0_1, L1_1
  L0_1 = true
  _ENV = L0_1
  L0_1 = _UPVALUE1_
  L1_1 = _UPVALUE2_
  L0_1(L1_1)
end

-- Original source =?, lines 246-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:EnsureSetLightGroupGateInstalled].<upvalue:(*no name)>
DirectLoginEntryDefer_OS.EnsureSetLightGroupGateInstalled__L246_254 = function()
  local L0_1, L1_1
  L0_1 = Facade
  if L0_1 then
    L0_1 = Facade
    L0_1 = L0_1.GameFlowManager
    if L0_1 then
      L0_1 = Facade
      L0_1 = L0_1.GameFlowManager
      L0_1 = L0_1.GetCurrentSubStage
      if L0_1 then
        L0_1 = Facade
        L0_1 = L0_1.GameFlowManager
        L1_1 = L0_1
        L0_1 = L0_1.GetCurrentSubStage
        L0_1 = L0_1(L1_1)
        L1_1 = ESubStage
        L1_1 = L1_1.MainFlowLobby
        if L0_1 ~= L1_1 then
          return
        end
      end
    end
  end
  L0_1 = true
  _UPVALUE1_ = L0_1
  L0_1 = _UPVALUE2_
  L1_1 = _UPVALUE3_
  L0_1(L1_1)
end

-- Original source =?, lines 256-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:EnsureSetLightGroupGateInstalled]
DirectLoginEntryDefer_OS.EnsureSetLightGroupGateInstalled__L256_291 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  if L0_1 then
    return
  end
  L0_1 = true
  _ENV = L0_1
  L0_1 = _UPVALUE1_.pcall
  L1_1 = _UPVALUE1_.require
  L2_1 = "DFM.Business.Module.LobbyDisplayModule.Logic.LobbyDisplayLogic"
  L0_1, L1_1 = L0_1(L1_1, L2_1)
  if not L0_1 or not L1_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "defer_gate_skip"
    L4_1 = "LobbyDisplayLogic unavailable"
    L2_1(L3_1, L4_1)
    return
  end
  L2_1 = L1_1.SetLightGroup
  if L2_1 then
    L2_1 = L1_1._osV2EntryDeferSetLightGroupOrig
    if not L2_1 then
      L2_1 = L1_1.SetLightGroup
    end
    L1_1._osV2EntryDeferSetLightGroupOrig = L2_1
    
    function L3_1(A0_2)
      local L1_2, L2_2
      L1_2 = _UPVALUE0_
      L2_2 = A0_2
      L1_2 = L1_2(L2_2)
      L2_2 = _UPVALUE1_
      L2_2()
      return L1_2
    end
    
    L1_1.SetLightGroup = L3_1
  end
  L2_1 = L1_1.SwitchMainFlow2
  if L2_1 then
    L2_1 = L1_1._osV2EntryDeferSwitchMainFlow2Orig
    if not L2_1 then
      L2_1 = L1_1._osV2EntryProbeSwitchMainFlow2
      if not L2_1 then
        L2_1 = L1_1.SwitchMainFlow2
      end
    end
    L1_1._osV2EntryDeferSwitchMainFlow2Orig = L2_1
    
    function L3_1(A0_2, A1_2)
      local L2_2, L3_2, L4_2
      L2_2 = _UPVALUE0_
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = _UPVALUE1_
      L3_2()
      return L2_2
    end
    
    L1_1.SwitchMainFlow2 = L3_1
  end
end

-- Original source =?, lines 297-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:NotifyScreenMaterialReady]
DirectLoginEntryDefer_OS.NotifyScreenMaterialReady__L297_305 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  if A0_1 then
    L1_1 = A0_1._osDeferMaskRelease
    if L1_1 then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  A0_1._osDeferMaterialReady = true
  L1_1 = _ENV
  L2_1 = A0_1._osDeferPanelTag
  if not L2_1 then
    L2_1 = "panel"
  end
  L3_1 = "OnScreenMaterialLoadedComplete"
  L4_1 = "gates="
  L5_1 = _UPVALUE1_
  L6_1 = A0_1
  L5_1, L6_1 = L5_1(L6_1)
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L1_1(L2_1)
end

-- Original source =?, lines 311-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:TryBeginDeferOnShow]
DirectLoginEntryDefer_OS.TryBeginDeferOnShow__L311_347 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = EnsureLobbyDeferGatesInstalled
  L2_1()
  L2_1 = _UPVALUE1_.require
  L3_1 = "DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS"
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1.IsV2
  L3_1 = L3_1()
  if not L3_1 then
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.UIManager
  if L3_1 then
    L4_1 = L3_1.GetIsJumpRollbackTransition
    if L4_1 then
      L5_1 = L3_1
      L4_1 = L3_1.GetIsJumpRollbackTransition
      L4_1 = L4_1(L5_1)
      if L4_1 then
        goto lbl_25
      end
    end
  end
  L4_1 = false
  do return L4_1 end
  ::lbl_25::
  L5_1 = L3_1
  L4_1 = L3_1.SetIsJumpRollbackTransition
  L6_1 = false
  L4_1(L5_1, L6_1)
  A0_1._osDeferMaskRelease = true
  A0_1._osDeferPanelTag = A1_1
  L4_1 = A0_1._osDeferMaskGen
  if not L4_1 then
    L4_1 = 0
  end
  L4_1 = L4_1 + 1
  A0_1._osDeferMaskGen = L4_1
  A0_1._osDeferLightReady = false
  A0_1._osDeferSwitchFlowReady = false
  A0_1._osDeferMaterialReady = false
  A0_1._osDeferMaterialReapplyScheduled = false
  A0_1._osDeferMaterialReapplied = false
  L4_1 = A0_1._osDeferMaskGen
  _UPVALUE2_ = A0_1
  L5_1 = _UPVALUE1_.Timer
  L5_1 = L5_1.DelayCall
  L6_1 = _UPVALUE3_

  function L7_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = A0_1._osDeferMaskGen
    L1_2 = _UPVALUE1_
    if L0_2 == L1_2 then
      L0_2 = A0_1._osDeferMaskRelease
      if L0_2 then
        L0_2 = ReleaseDeferredEntryMask
        L1_2 = A0_1
        L2_2 = "fallback_timeout"
        L3_2 = _UPVALUE3_
        L0_2(L1_2, L2_2, L3_2)
      end
    end
  end

  L5_1(L6_1, L7_1)
  L5_1 = _UPVALUE4_
  L6_1 = A1_1
  L7_1 = "OnShow defer"
  L8_1 = "wait scene_ready"
  L9_1 = "mask="
  L10_1 = _UPVALUE5_
  L10_1 = L10_1()
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  L5_1 = _UPVALUE6_
  L6_1 = A0_1
  L5_1(L6_1)
  L5_1 = _UPVALUE4_
  L6_1 = A1_1
  L7_1 = "OnShow defer preflight"
  L8_1 = "gates="
  L9_1 = _UPVALUE7_
  L10_1 = A0_1
  L9_1, L10_1 = L9_1(L10_1)
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  L5_1 = true
  return L5_1
end

-- Original source =?, lines 349-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:WrapOnShow]
DirectLoginEntryDefer_OS.WrapOnShow = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L1_2 = TryBeginDeferOnShow
    L2_2 = A0_2
    L3_2 = _UPVALUE1_
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE2_
    if L1_2 then
      L1_2 = _UPVALUE2_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE3_
    if L1_2 then
      L1_2 = _UPVALUE3_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE4_
    L2_2 = _UPVALUE1_
    L3_2 = "OnShow done"
    L4_2 = "mask="
    L5_2 = _UPVALUE5_
    L5_2 = L5_2()
    L6_2 = "defer="
    L7_2 = _UPVALUE6_.tostring
    L8_2 = A0_2._osDeferMaskRelease
    if not L8_2 then
      L8_2 = false
    end
    L7_2 = L7_2(L8_2)
    L8_2 = "gates="
    L9_2 = _UPVALUE7_
    L10_2 = A0_2
    L9_2, L10_2 = L9_2(L10_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  end

  A0_1.OnShow = L4_1
end

-- Original source =?, lines 364-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS][string:WrapScreenMaterialLoadedComplete]
DirectLoginEntryDefer_OS.WrapScreenMaterialLoadedComplete = function(A0_1, A1_1, A2_1)
  local L3_1
  A0_1._osDeferOrigScreenMaterialFn = A2_1

  function L3_1(A0_2)
    local L1_2, L2_2
    L1_2 = NotifyScreenMaterialReady
    L2_2 = A0_2
    L1_2(L2_2)
    L1_2 = _UPVALUE1_
    if L1_2 then
      L1_2 = _UPVALUE1_
      L2_2 = A0_2
      L1_2(L2_2)
    end
  end

  A0_1.OnScreenMaterialLoadedComplete = L3_1
end

return DirectLoginEntryDefer_OS
