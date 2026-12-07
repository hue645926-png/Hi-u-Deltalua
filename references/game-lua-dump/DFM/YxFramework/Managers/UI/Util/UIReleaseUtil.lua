-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Util.UIReleaseUtil
-- Debug sources: @UIReleaseUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIReleaseUtil = {}

-- Original source @UIReleaseUtil.lua, lines 35-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:MuteRelease]
UIReleaseUtil.MuteRelease = function(self)
  if bMuteRelease ~= true and (self.bFinalClose ~= true or not FINAL_CLOSE_CLEAR_REF) then
    return
  end
  local uiSettings = self:GetUISettings()
  if uiSettings then
    local layer = uiSettings.UILayer
    if layer ~= EUILayer.Sub then
      local root = Facade.UIManager:GetFrameRoot()
      if isvalid(root) then
        root:RemoveChild_CallFromChild(self)
      end
    end
    local bProcessReleaseLayers = UIReleaseUtil._CheckIsMuteReleaseType(layer, uiSettings.IsMuteRelease)
    if bProcessReleaseLayers then
      UIReleaseUtil._ProcessReleaseUnbindLuaRefs(self, uiSettings)
      self.bHasMuteRelease = true
    else
      local bProcessUnRefOnlyLayers = self.bFinalClose == true and FINAL_CLOSE_CLEAR_REF and PlatformLogic.IsOutOfAreaType(layer)
      if bProcessUnRefOnlyLayers then
        if bForceSubUIReleaseAll and layer == EUILayer.Sub then
          UIReleaseUtil._ProcessReleaseUnbindLuaRefs(self, uiSettings)
        elseif bForceHUDUIReleaseAll and layer == EUILayer.HUD then
          UIReleaseUtil._ProcessReleaseUnbindLuaRefs(self, uiSettings)
        else
          UIReleaseUtil._ProcessUnbindLuaRefsOnly(self)
        end
        self.bHasMuteRelease = true
      end
    end
  end
end

-- Original source @UIReleaseUtil.lua, lines 73-84.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:_CheckIsMuteReleaseType]
UIReleaseUtil.CheckIsMuteReleaseType = function(layerType, bIsMuteRelease)
  if bIsMuteRelease ~= nil then
    return bIsMuteRelease
  end
  if layerType and not PlatformLogic.IsOutOfAreaType(layerType) and not PlatformLogic.IsForceAreaType(layerType) and not PlatformLogic.IsHUDAreaType(layerType) then
    return true
  end
  return false
end

-- Original source @UIReleaseUtil.lua, lines 100-123.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:_ProcessReleaseUnbindLuaRefs_NonRecursively].<upvalue:fRecursiveCollectUnbindLuaRefs>
UIReleaseUtil.ProcessReleaseUnbindLuaRefs_NonRecursively = function(uiIns, t, visited)
  visited = visited or {}
  local childWidgets = rawget(uiIns, "_childWidgets")
  if childWidgets then
    for i = 1, #childWidgets do
      local childIns = childWidgets[i]
      if not visited[childIns] and type(childIns) == "table" and not hasdestroy(childIns) then
        fRecursiveCollectUnbindLuaRefs(childIns, t, visited)
      end
    end
  end
  local wndWidgets = rawget(uiIns, "_wndWidgets")
  if wndWidgets then
    for name, wndUIIns in pairs(wndWidgets) do
      if not visited[wndUIIns] and type(wndUIIns) == "table" and not hasdestroy(wndUIIns) then
        fRecursiveCollectUnbindLuaRefs(wndUIIns, t, visited)
      end
    end
  end
  table.insert(t, uiIns)
  visited[uiIns] = true
end

-- Original source @UIReleaseUtil.lua, lines 125-190.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:RecursiveReleaseUnbindLuaRefs]
UIReleaseUtil.RecursiveReleaseUnbindLuaRefs = function(uiIns, bAutoClearRef, bAutoClearSubUI, recursiveCount, visited)
  recursiveCount = recursiveCount + 1
  visited = visited or {}
  local childWidgets = rawget(uiIns, "_childWidgets")
  if childWidgets then
    for i = 1, #childWidgets do
      local childIns = childWidgets[i]
      if not hasdestroy(childIns) and childIns.Release and not visited[childIns] then
        UIReleaseUtil.RecursiveReleaseUnbindLuaRefs(childIns, bAutoClearRef, bAutoClearSubUI, recursiveCount, visited)
      end
    end
  end
  local wndWidgets = rawget(uiIns, "_wndWidgets")
  if wndWidgets then
    for name, wndUIIns in pairs(wndWidgets) do
      if not hasdestroy(wndUIIns) and wndUIIns.Release and not visited[wndUIIns] then
        UIReleaseUtil.RecursiveReleaseUnbindLuaRefs(wndUIIns, bAutoClearRef, false, recursiveCount, visited)
      end
    end
  end
  safecall(uiIns.PreReleaseOnUnBindLuaRefs, uiIns)
  if bAutoClearSubUI then
    trycall(Facade.UIManager.ClearAllSubUI, Facade.UIManager, uiIns, false)
  end
  if bAutoClearRef and not hasdestroy(uiIns) then
    if uiIns.TryMute then
      uiIns:TryMute()
    elseif uiIns.OnClose then
      uiIns:OnClose()
    end
  end
  if bAutoClearRef and bLowMemoryRemoveChildRef then
    if not VersionUtil.IsShipping() then
      local uiNavId = uiIns.UINavID
      local uiTokenID = uiIns.UITokenID
      if Facade.UIManager:IsLuaPendingKill(uiTokenID) and LUA_PENDING_KILL_ENABLE then
        logwarning("[Low Memory Log - AliveCount - AliveInsEnd] ******* ReleaseUnbindLuaRefs LuaPendingKill -----【ChildSubUI】 -------------", uiNavId, UIName2ID.GetNameByID(uiNavId), uiIns, uiTokenID, UIName2ID.GetBPKeyByID(uiNavId), UIName2ID.GetBPFullPathByID(uiNavId), recursiveCount)
        Facade.UIManager:AliveInsEndDebugInfo(uiNavId, uiIns, uiTokenID)
      else
        logwarning("[Low Memory Log - AliveCount - AliveInsEnd] ******* ReleaseUnbindLuaRefs -----【ChildSubUI】 -------------", uiNavId, UIName2ID.GetNameByID(uiNavId), uiIns, uiTokenID, UIName2ID.GetBPKeyByID(uiNavId), UIName2ID.GetBPFullPathByID(uiNavId), recursiveCount)
        Facade.UIManager:AliveInsEndDebugInfo(uiNavId, uiIns, uiTokenID)
      end
    end
    rawset(uiIns, "_wtParent", nil)
    UIUtil.UnbindLuaCppRef(uiIns)
  end
  trycall(uiIns.Release, uiIns)
  visited[uiIns] = true
end

-- Original source @UIReleaseUtil.lua, lines 192-199.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:FlushAllFramingTask]
UIReleaseUtil.FlushAllFramingTask = function()
  logwarning(string.format("[Low Memory Log - AliveCount] FlushAllFramingTask Num=%d", #allFramingHandles))
  for _, taskId in ipairs(allFramingHandles) do
    Facade.LuaFramingManager:FlushByTaskId(taskId)
  end
  table.clear(allFramingHandles)
end

-- Original source @UIReleaseUtil.lua, lines 201-316.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:_ProcessReleaseUnbindLuaRefs_NonRecursively]
UIReleaseUtil.ProcessReleaseUnbindLuaRefs_NonRecursively__L201_316 = function(self, uiSettings)
  local bAutoClearRef = false
  if bForceMemoryRemoveRef then
    bAutoClearRef = true
  elseif Facade.UIManager:GetIsLowMemoryState() then
    if bLowMemoryRemoveRef and uiSettings.IsReleaseClearRef then
      bAutoClearRef = true
    end
  elseif bHighMemoryRemoveRef and uiSettings.IsReleaseClearRef then
    bAutoClearRef = true
  end
  local allUnbindLuaRefs = {}
  local visited = {}
  fRecursiveCollectUnbindLuaRefs(self, allUnbindLuaRefs, visited)
  local num = #allUnbindLuaRefs
  local uiNavId = self.UINavID
  local uiTokenID = self.UITokenID
  local uiSettings = UITable[uiNavId]
  if uiSettings then
    local layerName = __DebugOnly_UILayerName(uiSettings.UILayer) or "Unknown"
    logwarning("[Low Memory Log - AliveCount - AliveInsEnd] ******* ReleaseUnbindLuaRefs WithoutRecursively -【EUILayer.", layerName, "Owner】 -------------", num, uiNavId, UIName2ID.GetNameByID(uiNavId), self, uiTokenID, UIName2ID.GetBPKeyByID(uiNavId), UIName2ID.GetBPFullPathByID(uiNavId))
    if not VersionUtil.IsShipping() then
      Facade.UIManager:AliveInsEndDebugInfo(uiNavId, self, uiTokenID)
    end
  end
  assert(allUnbindLuaRefs[num] == self)
  allUnbindLuaRefs[num] = nil
  if bUseFramingRelease_Global or bUseFramingRelease_GameOnly and Facade.GameFlowManager:CheckIsInGame() then
    local i = 1
    
    local function fFramingReleaseFunc()
      if i <= #allUnbindLuaRefs then
        local eachUI = allUnbindLuaRefs[i]
        if not hasdestroy(eachUI) then
          trycall(Facade.UIManager.PreReleaseSubUIPack, Facade.UIManager, eachUI)
          if bAutoClearRef then
            local fTryMute = eachUI.TryMute
            local fOnClose = eachUI.OnClose
            if fTryMute then
              fTryMute(eachUI)
            elseif fOnClose then
              fOnClose(eachUI)
            end
            rawset(eachUI, "_wtParent", nil)
            UIUtil.UnbindLuaCppRef(eachUI)
          end
          if not VersionUtil.IsShipping() then
            local uiNavIdEach = eachUI.UINavID
            local uiTokenIDEach = eachUI.UITokenID
            logwarning("[Low Memory Log - AliveCount - AliveInsEnd] ******* ReleaseUnbindLuaRefs WithoutRecursively -----【ChildSubUI】 -------------", uiNavIdEach, UIName2ID.GetNameByID(uiNavIdEach), eachUI, uiTokenIDEach, UIName2ID.GetBPKeyByID(uiNavIdEach), UIName2ID.GetBPFullPathByID(uiNavIdEach))
            Facade.UIManager:AliveInsEndDebugInfo(uiNavIdEach, eachUI, uiTokenIDEach)
          end
          eachUI:Release()
        end
        i = i + 1
        return false
      else
        if not hasdestroy(self) then
          trycall(Facade.UIManager.PreReleaseSubUIPack, Facade.UIManager, self)
          UIUtil.UnbindLuaCppRef(self)
          self:Release()
        end
        return true
      end
    end
    
    local taskId = Facade.LuaFramingManager:RegisterFrameMultiTask(fFramingReleaseFunc)
    table.insert(allFramingHandles, taskId)
  else
    local fTryMute, fOnClose
    for i, eachUI in ipairs(allUnbindLuaRefs) do
      trycall(Facade.UIManager.PreReleaseSubUIPack, Facade.UIManager, eachUI)
      if bAutoClearRef then
        fTryMute = eachUI.TryMute
        fOnClose = eachUI.OnClose
        if fTryMute then
          fTryMute(eachUI)
        elseif fOnClose then
          fOnClose(eachUI)
        end
        rawset(eachUI, "_wtParent", nil)
        UIUtil.UnbindLuaCppRef(eachUI)
      end
      eachUI:Release()
    end
    trycall(Facade.UIManager.PreReleaseSubUIPack, Facade.UIManager, self)
    UIUtil.UnbindLuaCppRef(self)
    self:Release()
  end
end

-- Original source @UIReleaseUtil.lua, lines 318-395.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:_ProcessReleaseUnbindLuaRefs]
UIReleaseUtil.ProcessReleaseUnbindLuaRefs = function(self, uiSettings)
  if not bUseRecursiveRelease then
    return UIReleaseUtil._ProcessReleaseUnbindLuaRefs_NonRecursively(self, uiSettings)
  end
  local bAutoClearRef = false
  if bForceMemoryRemoveRef then
    bAutoClearRef = true
  elseif Facade.UIManager:GetIsLowMemoryState() then
    if bLowMemoryRemoveRef and uiSettings.IsReleaseClearRef then
      bAutoClearRef = true
    end
  elseif bHighMemoryRemoveRef and uiSettings.IsReleaseClearRef then
    bAutoClearRef = true
  end
  local childWidgets = rawget(self, "_childWidgets")
  local recursiveCount = 0
  local visited = {}
  if childWidgets then
    for i = 1, #childWidgets do
      local childIns = childWidgets[i]
      if not hasdestroy(childIns) and childIns.Release and not visited[childIns] then
        UIReleaseUtil.RecursiveReleaseUnbindLuaRefs(childIns, bAutoClearRef, bAutoClearSubUI, recursiveCount, visited)
      else
      end
    end
  end
  local wndWidgets = rawget(self, "_wndWidgets")
  if wndWidgets then
    for name, wndUIIns in pairs(wndWidgets) do
      if not hasdestroy(wndUIIns) and wndUIIns.Release and not visited[wndUIIns] then
        UIReleaseUtil.RecursiveReleaseUnbindLuaRefs(wndUIIns, bAutoClearRef, bAutoClearSubUI, recursiveCount, visited)
      else
      end
    end
  end
  if bAutoClearSubUI then
    trycall(Facade.UIManager.ClearAllSubUI, Facade.UIManager, self, false)
  end
  if bAutoClearRef then
    local layerName = __DebugOnly_UILayerName(uiSettings.UILayer) or "Unknown"
    local uiNavId = self.UINavID
    local uiTokenID = self.UITokenID
    logwarning("[Low Memory Log - AliveCount - AliveInsEnd] ******* ReleaseUnbindLuaRefs -【EUILayer.", layerName, "Owner】 -------------", uiNavId, UIName2ID.GetNameByID(uiNavId), self, uiTokenID, UIName2ID.GetBPKeyByID(uiNavId), UIName2ID.GetBPFullPathByID(uiNavId))
    if not VersionUtil.IsShipping() then
      Facade.UIManager:AliveInsEndDebugInfo(uiNavId, self, uiTokenID)
    end
    UIUtil.UnbindLuaCppRef(self)
  end
  self:Release()
end

-- Original source @UIReleaseUtil.lua, lines 400-437.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:RecursiveUnbindLuaRefsOnly]
UIReleaseUtil.RecursiveUnbindLuaRefsOnly = function(self, recursiveCount)
  recursiveCount = recursiveCount + 1
  local childWidgets = rawget(self, "_childWidgets")
  if childWidgets then
    for i = 1, #childWidgets do
      local childIns = childWidgets[i]
      if not hasdestroy(childIns) and childIns.Release then
        UIReleaseUtil.RecursiveUnbindLuaRefsOnly(childIns, recursiveCount)
      else
      end
    end
  end
  local wndWidgets = rawget(self, "_wndWidgets")
  if wndWidgets then
    for name, wndUIIns in pairs(wndWidgets) do
      if not hasdestroy(wndUIIns) and wndUIIns.Release then
        UIReleaseUtil.RecursiveUnbindLuaRefsOnly(wndUIIns, recursiveCount)
      else
      end
    end
  end
  if not VersionUtil.IsShipping() then
    local uiNavId = self.UINavID
    local uiTokenID = self.UITokenID
    logwarning("[Low Memory Log - AliveCount - AliveInsEnd] ******* ReleaseUnbindLuaRefs WithoutUIOpt -----【ChildSubUI RefUtil.RemoveRef】 -------------", uiNavId, UIName2ID.GetNameByID(uiNavId), self, uiTokenID, UIName2ID.GetBPKeyByID(uiNavId), UIName2ID.GetBPFullPathByID(uiNavId), recursiveCount)
    Facade.UIManager:AliveInsEndDebugInfo(uiNavId, self, uiTokenID)
  end
  RefUtil.RemoveRef(self)
end

-- Original source @UIReleaseUtil.lua, lines 439-442.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:_ProcessUnbindLuaRefsOnly]
UIReleaseUtil.ProcessUnbindLuaRefsOnly = function(self)
  local recursiveCount = 0
  UIReleaseUtil.RecursiveUnbindLuaRefsOnly(self, recursiveCount)
end

-- Original source @UIReleaseUtil.lua, lines 447-467.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:LuaPendingKillRelease]
UIReleaseUtil.LuaPendingKillRelease = function(self)
  local bProcessPendingUnbindLuaLayers = self.bFinalClose == true and FINAL_CLOSE_CLEAR_REF and LUA_PENDING_KILL_ENABLE
  if bProcessPendingUnbindLuaLayers then
    UIReleaseUtil._ProcessMarkLuaPendingKill(self)
  end
end

-- Original source @UIReleaseUtil.lua, lines 469-503.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:RecursiveMarkLuaPendingKill]
UIReleaseUtil.RecursiveMarkLuaPendingKill = function(self, recursiveCount, visited)
  visited = visited or {}
  recursiveCount = recursiveCount + 1
  local childWidgets = rawget(self, "_childWidgets")
  if childWidgets then
    for i = 1, #childWidgets do
      local childIns = childWidgets[i]
      if not hasdestroy(childIns) then
        local subUIOwnerPack = Facade.UIManager:TryGetOwnerPack(childIns, false)
        if not visited[childIns] and (childIns.IsChildOf and childIns:IsChildOf(LuaUIBaseView) or subUIOwnerPack ~= nil) then
          UIReleaseUtil.RecursiveMarkLuaPendingKill(childIns, recursiveCount, visited)
        end
      end
    end
  end
  local wndWidgets = rawget(self, "_wndWidgets")
  if wndWidgets then
    for name, wndUIIns in pairs(wndWidgets) do
      if not hasdestroy(wndUIIns) then
        local subUIOwnerPack = Facade.UIManager:TryGetOwnerPack(wndUIIns, false)
        if not visited[wndUIIns] and (wndUIIns.IsChildOf and wndUIIns:IsChildOf(LuaUIBaseView) or subUIOwnerPack ~= nil) then
          UIReleaseUtil.RecursiveMarkLuaPendingKill(wndUIIns, recursiveCount, visited)
        end
      end
    end
  end
  if not VersionUtil.IsShipping() then
  end
  local uiTokenID = self.UITokenID
  if uiTokenID then
    Facade.UIManager:MarkLuaPendingKill(uiTokenID)
  end
end

-- Original source @UIReleaseUtil.lua, lines 505-511.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:_ProcessMarkLuaPendingKill]
UIReleaseUtil.ProcessMarkLuaPendingKill = function(self)
  local recursiveCount = 0
  if not VersionUtil.IsShipping() then
    logerror("[Low Memory Log - LuaPendingKill - Start! ] ******* Before TryClose -----【ProcessMarkLuaPendingKill】 -------------", self, self._cname, self.UITokenID)
  end
  UIReleaseUtil.RecursiveMarkLuaPendingKill(self, recursiveCount)
end

-- Original source @UIReleaseUtil.lua, lines 516-524.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:ToggleMuteRelease]
UIReleaseUtil.ToggleMuteRelease = function(bToggle)
  if bToggle == 1 or bToggle == true then
    bMuteRelease = true
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleMuteRelease(bToggle)", tostring(bMuteRelease))
  else
    bMuteRelease = false
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleMuteRelease(bToggle)", tostring(bMuteRelease))
  end
end

-- Original source @UIReleaseUtil.lua, lines 526-536.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:ToggleForceMemoryRemoveRef]
UIReleaseUtil.ToggleForceMemoryRemoveRef = function(bToggle)
  if bToggle == 1 or bToggle == true then
    bForceMemoryRemoveRef = true
    bForceSubUIReleaseAll = true
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleForceMemoryRemoveRef(bToggle)", tostring(bForceMemoryRemoveRef))
  else
    bForceMemoryRemoveRef = false
    bForceSubUIReleaseAll = false
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleForceMemoryRemoveRef(bToggle)", tostring(bForceMemoryRemoveRef))
  end
end

-- Original source @UIReleaseUtil.lua, lines 538-546.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:ToggleLowMemoryRemoveRef]
UIReleaseUtil.ToggleLowMemoryRemoveRef = function(bToggle)
  if bToggle == 1 or bToggle == true then
    bLowMemoryRemoveRef = true
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleLowMemoryRemoveRef(bToggle)", tostring(bLowMemoryRemoveRef))
  else
    bLowMemoryRemoveRef = false
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleLowMemoryRemoveRef(bToggle)", tostring(bLowMemoryRemoveRef))
  end
end

-- Original source @UIReleaseUtil.lua, lines 548-556.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:ToggleLowMemoryRemoveChildRef]
UIReleaseUtil.ToggleLowMemoryRemoveChildRef = function(bToggle)
  if bToggle == 1 or bToggle == true then
    bLowMemoryRemoveChildRef = true
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleLowMemoryRemoveChildRef(bToggle)", tostring(bLowMemoryRemoveChildRef))
  else
    bLowMemoryRemoveChildRef = false
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleLowMemoryRemoveChildRef(bToggle)", tostring(bLowMemoryRemoveChildRef))
  end
end

-- Original source @UIReleaseUtil.lua, lines 558-566.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:ToggleHighMemoryRemoveRef]
UIReleaseUtil.ToggleHighMemoryRemoveRef = function(bToggle)
  if bToggle == 1 or bToggle == true then
    bHighMemoryRemoveRef = true
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleHighMemoryRemoveRef(bToggle)", tostring(bHighMemoryRemoveRef))
  else
    bHighMemoryRemoveRef = false
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleHighMemoryRemoveRef(bToggle)", tostring(bHighMemoryRemoveRef))
  end
end

-- Original source @UIReleaseUtil.lua, lines 568-575.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:ToggleRemoveRefToDefault]
UIReleaseUtil.ToggleRemoveRefToDefault = function()
  bMuteRelease = true
  bAutoClearSubUI = true
  bHighMemoryRemoveRef = true
  bLowMemoryRemoveRef = true
  bLowMemoryRemoveChildRef = true
  bForceMemoryRemoveRef = false
end

-- Original source @UIReleaseUtil.lua, lines 578-586.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:ToggleAutoClearSubUI]
UIReleaseUtil.ToggleAutoClearSubUI = function(bToggle)
  if bToggle == 1 or bToggle == true then
    bAutoClearSubUI = true
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleAutoClearSubUI(bToggle)", tostring(bAutoClearSubUI))
  else
    bAutoClearSubUI = false
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleAutoClearSubUI(bToggle)", tostring(bAutoClearSubUI))
  end
end

-- Original source @UIReleaseUtil.lua, lines 588-596.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIReleaseUtil][string:ToggleCheckMemoryUsage]
UIReleaseUtil.ToggleCheckMemoryUsage = function(bToggle)
  if bToggle == 1 or bToggle == true then
    LUA_CHECK_MEMORY_USAGE = true
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleCheckMemoryUsage(bToggle)", tostring(LUA_CHECK_MEMORY_USAGE))
  else
    LUA_CHECK_MEMORY_USAGE = false
    logframe("#[ Lua GC Debug ] *******【UIReleaseUtil】 ToggleCheckMemoryUsage(bToggle)", tostring(LUA_CHECK_MEMORY_USAGE))
  end
end

return UIReleaseUtil
