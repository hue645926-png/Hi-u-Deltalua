-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.UITraceTool
-- Debug sources: @UITraceTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UITraceTool = {}

-- Original source @UITraceTool.lua, lines 35-41.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.UITraceTool][string:MarkUIShow]
UITraceTool.MarkUIShow = function(UINavID)
  local uiSettings = UITable[UINavID]
  if uiSettings and uiSettings.UILayer ~= EUILayer.Sub then
    UITraceTool.EnqueueTraceData(UINavID, uiSettings, UITraceActions.Show)
  end
end

-- Original source @UITraceTool.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.UITraceTool][string:GetCurTime]
UITraceTool.GetCurTime = function()
  return TimeUtil.GetCurrentTime()
end

-- Original source @UITraceTool.lua, lines 49-55.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.UITraceTool][string:MarkUIHide]
UITraceTool.MarkUIHide = function(UINavID)
  local uiSettings = UITable[UINavID]
  if uiSettings and uiSettings.UILayer ~= EUILayer.Sub then
    UITraceTool.EnqueueTraceData(UINavID, uiSettings, UITraceActions.Hide)
  end
end

-- Original source @UITraceTool.lua, lines 57-84.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.UITraceTool][string:EnqueueTraceData]
UITraceTool.EnqueueTraceData = function(UINavID, uiSettings, action)
  if not ENABLE_TRACE_UI then
    return
  end
  if uiSettings.LuaPath == nil or uiSettings.BPKey == nil then
    return
  end
  local traceData = {}
  traceData.uiid = tostring(UINavID)
  local cls = require(uiSettings.LuaPath)
  traceData.uiname = cls._cname
  traceData.time = UITraceTool.GetCurTime()
  traceData.wbpname = tostring(uiSettings.BPKey)
  traceData.action = action
  if ENABLE_TRACE_LOG then
    local action = "show"
    if traceData.action == UITraceActions.Hide then
      action = "close"
    end
    local datas = "[" .. tostring(traceData.uiid) .. "][" .. tostring(traceData.time) .. "]" .. traceData.uiname .. "[" .. traceData.wbpname .. "]" .. " ==> " .. action
    logwarning("TraceDataLog: ", datas)
  end
  table.insert(UITraceTool.UITraceData, traceData)
end

-- Original source @UITraceTool.lua, lines 86-97.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.UITraceTool][string:GetTraceDataInfo_Debug]
UITraceTool.GetTraceDataInfo_Debug = function()
  local info = ""
  for _, val in ipairs(UITraceTool.UITraceData) do
    local action = "show"
    if val.action == UITraceActions.Hide then
      action = "close"
    end
    local datas = "[" .. tostring(val.uiid) .. "][" .. tostring(val.time) .. "]" .. val.uiname .. "[" .. val.wbpname .. "]" .. " ==> " .. action .. "\n"
    info = datas .. info
  end
  return info
end

-- Original source @UITraceTool.lua, lines 99-157.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.UITraceTool][string:SendTraceData]
UITraceTool.SendTraceData = function()
  if not ENABLE_TRACE_UI then
    return
  end
  if pb == nil then
    return
  end
  if Facade == nil then
    return
  end
  if Facade.GameFlowManager == nil then
    return
  end
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if curGameFlow == EGameFlowStageType.Login or curGameFlow == EGameFlowStageType.LaunchToLogin or curGameFlow == EGameFlowStageType.PostLaunch or curGameFlow == EGameFlowStageType.LobbyToLogin then
    return
  end
  local entry_array = {}
  logwarning("[UITraceTool.SendTraceData] Try send trace tglog data. Tglog num = ", tostring(#UITraceTool.UITraceData))
  local req = pb.CSTlogAgentTglogReq:New()
  for _, val in ipairs(UITraceTool.UITraceData) do
    local uiTracepb = pb.ClientUiOpFlow:New()
    uiTracepb.UiID = tostring(val.uiid)
    uiTracepb.UiName = val.uiname
    uiTracepb.WbpName = val.wbpname
    uiTracepb.ClientTime = val.time
    local action = "show"
    if val.action == UITraceActions.Hide then
      action = "close"
    end
    uiTracepb.Action = action
    local pb_TgLogEntry = pb.TgLogEntry:New()
    pb_TgLogEntry.name = LogAnalysisTool._GetPbName(uiTracepb)
    local buffer = LogAnalysisTool._EncodeProtoData(uiTracepb)
    if buffer then
      pb_TgLogEntry.pbtlog = buffer
      table.insert(entry_array, pb_TgLogEntry)
    end
  end
  UITraceTool.UITraceData = {}
  if 0 < #entry_array then
    req.player_id = Server.AccountServer:GetPlayerId()
    req.entry_array = entry_array
    req:SendNtf({bEnableHighFrequency = true})
  end
end

return UITraceTool
