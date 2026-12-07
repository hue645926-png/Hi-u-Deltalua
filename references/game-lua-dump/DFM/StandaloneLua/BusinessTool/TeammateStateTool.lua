-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.TeammateStateTool
-- Debug sources: @TeammateStateTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TeammateStateTool = {}

-- Original source @TeammateStateTool.lua, lines 13-37.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.TeammateStateTool][string:HasState].<upvalue:Converter>[string:ConvertStateFromServer]
TeammateStateTool.HasState_ConvertStateFromServer = function(serverState)
  local ServerTeammateState = TeamMemberState
  if serverState == ServerTeammateState.MemUnReady then
    return ETeammateState.Unready
  elseif serverState == ServerTeammateState.MemReady then
    return ETeammateState.Ready
  elseif serverState == ServerTeammateState.MemOffline then
    return ETeammateState.Offline
  elseif serverState == ServerTeammateState.MemInMatch then
    return ETeammateState.InMatch
  elseif serverState == ServerTeammateState.MemFinish then
    return ETeammateState.Unready
  elseif serverState == ServerTeammateState.MemEquitp then
    return ETeammateState.Equiping
  elseif serverState == ServerTeammateState.MemPrepare then
    return ETeammateState.Prepare
  elseif serverState == ServerTeammateState.MemWaitPrepare then
    return ETeammateState.WaitPrepare
  elseif serverState == ServerTeammateState.MemRefusePrepare then
    return ETeammateState.RefusePrepare
  elseif serverState == ServerTeammateState.MemPrepareComplete then
    return ETeammateState.PrepareComplete
  end
  return ETeammateState.Unknown
end

-- Original source @TeammateStateTool.lua, lines 40-54.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.TeammateStateTool][string:HasState].<upvalue:Converter>[string:ResolveStateFromServer]
TeammateStateTool.HasState_ResolveStateFromServer = function(serverState)
  local resolvedStates = {}
  local NumServerState = table.nums(TeamMemberState)
  for i = NumServerState, 1, -1 do
    local ServerStateMask = 1 << i - 1
    local ResolvedState = serverState & ServerStateMask
    ResolvedState = Converter.ConvertStateFromServer(ResolvedState)
    if (i == 1 or i ~= 1 and ResolvedState ~= ETeammateState.Unready) and ResolvedState ~= ETeammateState.Unknown and not table.contains(resolvedStates, ResolvedState) then
      table.insert(resolvedStates, ResolvedState)
    end
  end
  return resolvedStates
end

-- Original source @TeammateStateTool.lua, lines 55-69.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.TeammateStateTool][string:HasState].<upvalue:Converter>[string:GetTopPriorityState]
TeammateStateTool.HasState_GetTopPriorityState = function(states)
  if not states or table.nums(states) == 0 then
    return ETeammateState.Unknown
  end
  local topPriorityState = ETeammateState.Unknown
  local maxPriority = -1
  for _, state in pairs(states) do
    local currPriority = Converter.GetStatePriority(state)
    if maxPriority < currPriority then
      maxPriority = currPriority
      topPriorityState = state
    end
  end
  return topPriorityState
end

-- Original source @TeammateStateTool.lua, lines 70-82.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.TeammateStateTool][string:HasState].<upvalue:Converter>[string:GetStatePriority]
TeammateStateTool.HasState_GetStatePriority = function(state)
  if state == ETeammateState.Offline then
    return 9
  end
  if state == ETeammateState.RefusePrepare then
    return 8
  end
  if state == ETeammateState.WaitPrepare then
    return 7
  end
  if state == ETeammateState.InMatch then
    return 6
  end
  if state == ETeammateState.Equiping then
    return 5
  end
  if state == ETeammateState.Ready then
    return 4
  end
  if state == ETeammateState.Prepare then
    return 3
  end
  if state == ETeammateState.PrepareComplete then
    return 3
  end
  if state == ETeammateState.Unready then
    return 2
  end
  if state == ETeammateState.Finish then
    return 1
  end
  return 0
end

-- Original source @TeammateStateTool.lua, lines 83-95.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.TeammateStateTool][string:HasState].<upvalue:Converter>[string:ClampCaptialState]
TeammateStateTool.HasState_ClampCaptialState = function(captialState)
  if not TeammateStateTool._IsValidState(captialState) then
    return ETeammateState.Unknown
  end
  if captialState == ETeammateState.Unready or captialState == ETeammateState.Ready or captialState == ETeammateState.Unready or captialState == ETeammateState.Prepare or captialState == ETeammateState.Equiping then
    return ETeammateState.Captial
  end
  return captialState
end

-- Original source @TeammateStateTool.lua, lines 97-100.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.TeammateStateTool][string:_IsValidState]
TeammateStateTool.IsValidState = function(teammateState)
  return type(teammateState) == "number" and teammateState > ETeammateState.TeammateStateStart and teammateState < ETeammateState.TeammateStateEnd
end

-- Original source @TeammateStateTool.lua, lines 102-127.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.TeammateStateTool][string:TeammateStateToDebugInfo]
TeammateStateTool.TeammateStateToDebugInfo = function(teammateState)
  if teammateState == ETeammateState.Unready then
    return "ETeammateState.Unready"
  elseif teammateState == ETeammateState.Ready then
    return "ETeammateState.Ready"
  elseif teammateState == ETeammateState.Offline then
    return "ETeammateState.Offline"
  elseif teammateState == ETeammateState.InMatch then
    return "ETeammateState.InMatch"
  elseif teammateState == ETeammateState.Finish then
    return "ETeammateState.Finish"
  elseif teammateState == ETeammateState.Equiping then
    return "ETeammateState.Equiping"
  elseif teammateState == ETeammateState.Captial then
    return "ETeammateState.Captial"
  elseif teammateState == ETeammateState.WaitPrepare then
    return "ETeammateState.WaitPrepare"
  elseif teammateState == ETeammateState.RefusePrepare then
    return "ETeammateState.RefusePrepare"
  elseif teammateState == ETeammateState.Prepare then
    return "ETeammateState.Prepare"
  elseif teammateState == ETeammateState.PrepareComplete then
    return "ETeammateState.PrepareComplete"
  end
  return "ETeammateState.Unknown"
end

-- Original source @TeammateStateTool.lua, lines 130-139.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.TeammateStateTool][string:ResolveState]
TeammateStateTool.ResolveState = function(serverState)
  if not serverState then
    return ETeammateState.Unknown
  end
  local resolvedStates = Converter.ResolveStateFromServer(serverState)
  local topPriorityState = Converter.GetTopPriorityState(resolvedStates)
  return topPriorityState
end

-- Original source @TeammateStateTool.lua, lines 141-148.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.TeammateStateTool][string:ResolveStateForPrepare]
TeammateStateTool.ResolveStateForPrepare = function(serverState)
  if not serverState then
    return ETeammateState.Unknown
  end
  local resolvedStates = Converter.ResolveStateFromServer(serverState)
  return Converter.GetTopPriorityState(resolvedStates)
end

-- Original source @TeammateStateTool.lua, lines 150-169.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.TeammateStateTool][string:ResolveStateForTeam]
TeammateStateTool.ResolveStateForTeam = function(serverState, bIsCaptial)
  if not serverState then
    return ETeammateState.Online
  end
  local resolvedStates = Converter.ResolveStateFromServer(serverState)
  local filterStates = {}
  for _, state in pairs(resolvedStates) do
    if not (state ~= ETeammateState.Offline and state ~= ETeammateState.Equiping and (state ~= ETeammateState.Ready or bIsCaptial)) or state == ETeammateState.InMatch then
      table.insert(filterStates, state)
    end
  end
  if #filterStates == 0 then
    return ETeammateState.Online
  end
  return Converter.GetTopPriorityState(filterStates)
end

-- Original source @TeammateStateTool.lua, lines 173-179.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.TeammateStateTool][string:HasState]
TeammateStateTool.HasState = function(serverState, state)
  if serverState == nil then
    return false
  end
  local resolvedStates = Converter.ResolveStateFromServer(serverState)
  return table.contains(resolvedStates, state)
end

return TeammateStateTool
