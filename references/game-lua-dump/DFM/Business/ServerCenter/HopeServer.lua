-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.HopeServer
-- Debug sources: @HopeServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HopeServer = {}

-- Original source @HopeServer.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HopeServer][string:OnCSHopeExecInstructionNtf].<upvalue:printtable>.<upvalue:log>
HopeServer.OnCSHopeExecInstructionNtf = function(...)
  print("", "[HopeServer]", ...)
end

-- Original source @HopeServer.lua, lines 13-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HopeServer][string:OnCSHopeExecInstructionNtf].<upvalue:printtable>
HopeServer.OnCSHopeExecInstructionNtf__L13_16 = function(t, prefix)
  log(prefix)
  logtable(t)
end

-- Original source @HopeServer.lua, lines 43-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HopeServer][string:Ctor]
HopeServer.Ctor = function(self)
  self.reports = {}
  self.Events = {
    evtOpenUrl = LuaEvent:NewIns("HopeServer.evtOpenUrl"),
    evtShowHopePanel = LuaEvent:NewIns("HopeServer.evtShowHopePanel"),
    evtBackToLogin = LuaEvent:NewIns("HopeServer.evtBackToLogin"),
    evtRequestAppStoreWindow = LuaEvent:NewIns("HopeServer.evtRequestAppStoreWindow"),
    evtNetworkStatusChange = LuaEvent:NewIns("HopeServer.evtNetworkStatusChange"),
    evtNetworkPingChange = LuaEvent:NewIns("HopeServer.evtNetworkPingChange"),
    evtRestRemindNtf = LuaEvent:NewIns("HopeServer.evtRestRemindNtf")
  }
end

-- Original source @HopeServer.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HopeServer][string:OnInitServer]
HopeServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSHopeExecInstructionNtf", self.OnCSHopeExecInstructionNtf, self)
  Facade.ProtoManager:AddNtfListener("CSPopularityNtf", self.CSAppStoreRequestNtf, self)
  Facade.ProtoManager:AddNtfListener("CSRestRemindNtf", self.OnCSRestRemindNtf, self)
end

-- Original source @HopeServer.lua, lines 62-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HopeServer][string:OnCSHopeExecInstructionNtf]
HopeServer.OnCSHopeExecInstructionNtf__L62_110 = function(self, hopeInfo)
  local trace_id = hopeInfo.trace_id
  local instructions = hopeInfo.instructions
  printtable(instructions, "OnCSHopeExecInstructionNtf")
  local bBackToLogin = false
  for _, instruction in ipairs(instructions) do
    if instruction == nil then
      return
    end
    if instruction.type == 0 then
      return
    elseif instruction.type == 2 or instruction.type == 1 then
      local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
      loginfo("OnCSHopeExecInstructionNtf - 1 or 2", curGameFlow, EGameFlowStageType.LoginToModeHall)
      self.gameFlow = curGameFlow
      self.type = instruction.type
      self.msg = instruction.msg
      self.title = instruction.title
      if not loadLevel[self.gameFlow] then
        self.Events.evtShowHopePanel:Invoke(self.msg, self.type, self.title)
        self.gameFlow = nil
      end
    elseif instruction.type == 3 then
      local url = ""
      if instruction.modal == 1 then
        bBackToLogin = true
        url = "{\"url\": \"" .. instruction.url .. "\", \"show_titlebar\": \"0\", \"show_title\": \"0\", \"buttons\": [] }"
      else
        url = "{\"url\": \"" .. instruction.url .. "\", \"show_titlebar\": \"0\", \"show_title\": \"0\", \"buttons\": [{\"buttonId\": \"1\", \"name\": \"返回游戏\", \"action\": \"0\"}] }"
      end
      self.Events.evtOpenUrl:Invoke(url)
    elseif instruction.type == 8 then
    else
      return
    end
    local info = {}
    info.trace_id = trace_id
    info.rule_name = instruction.rule_name
    info.exec_time = Facade.ClockManager:GetLocalTimestamp()
    table.insert(self.reports, info)
  end
  self:OnCSHopeReportExecuteBatchNtf()
  if bBackToLogin and IsMobile() then
    loginfo("OnCSHopeExecInstructionNtf backtoLogin")
    Timer.DelayCall(1.0, function()
      self.Events.evtBackToLogin:Invoke()
    end)
  end
end

-- Original source @HopeServer.lua, lines 112-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HopeServer][string:OnGameFlowChangeEnter]
HopeServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if not loadLevel[gameFlowType] and self.gameFlow then
    loginfo("createTipByGameFlow", gameFlowType, self.msg, self.type)
    self.gameFlow = nil
    self.Events.evtShowHopePanel:Invoke(self.msg, self.type, self.title)
  end
end

-- Original source @HopeServer.lua, lines 121-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HopeServer][string:OnCSHopeReportExecuteBatchNtf]
HopeServer.OnCSHopeReportExecuteBatchNtf = function(self)
  local hopeNtf = pb.CSHopeReportExecuteBatchNtf:New()
  hopeNtf.reports = self.reports
  hopeNtf:SendNtf()
  self.reports = {}
end

-- Original source @HopeServer.lua, lines 128-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HopeServer][string:CSAppStoreRequestNtf]
HopeServer.CSAppStoreRequestNtf = function(self, ntf)
  if ntf then
    self.Events.evtRequestAppStoreWindow:Invoke(ntf.trigger_type)
  end
end

-- Original source @HopeServer.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HopeServer][string:OnCSRestRemindNtf]
HopeServer.OnCSRestRemindNtf = function(self, ntf)
  self.Events.evtRestRemindNtf:Invoke(ntf)
end

-- Original source @HopeServer.lua, lines 138-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HopeServer][string:ReqHopeRestRemind]
HopeServer.ReqHopeRestRemind = function(self)
  local req = pb.CSHopeRestRemindPullReq:New()
  req:Request()
end

return HopeServer
