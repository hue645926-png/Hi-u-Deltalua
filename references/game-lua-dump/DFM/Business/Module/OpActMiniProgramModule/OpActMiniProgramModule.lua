-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActMiniProgramModule.OpActMiniProgramModule
-- Debug sources: @OpActMiniProgramModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActMiniProgramModule = {}

-- Original source @OpActMiniProgramModule.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActMiniProgramModule.OpActMiniProgramModule][string:Ctor]
OpActMiniProgramModule.Ctor = function(self)
end

-- Original source @OpActMiniProgramModule.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActMiniProgramModule.OpActMiniProgramModule][string:OnDestroyModule]
OpActMiniProgramModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @OpActMiniProgramModule.lua, lines 63-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActMiniProgramModule.OpActMiniProgramModule][string:OnLoadingFrontend2Game]
OpActMiniProgramModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @OpActMiniProgramModule.lua, lines 71-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActMiniProgramModule.OpActMiniProgramModule][string:OpenMiniProgramPage]
OpActMiniProgramModule.OpenMiniProgramPage = function(self)
  if IsMobile() then
    local channel = Server.SDKInfoServer:GetChannel()
    if channel == EChannelType.kChannelQQ then
      Module.GCloudSDK:OpenUrl("https://m.q.qq.com/a/p/wx1c36464bbea2507a?s=pages%2Findex%2Findex", 1, false, false, "", false)
      if not Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.MiniProgramMsgRedDot) then
        Server.TipsRecordServer:SetBoolean(Server.TipsRecordServer.keys.MiniProgramMsgRedDot, true)
      end
    elseif channel == EChannelType.kChannelWechat then
      Module.GCloudSDK:OpenUrl("https://df.qq.com/cp/a20260526zz/", 1, false, false, "", false)
      if not Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.MiniProgramMsgRedDot) then
        Server.TipsRecordServer:SetBoolean(Server.TipsRecordServer.keys.MiniProgramMsgRedDot, true)
      end
    end
  end
end

return OpActMiniProgramModule
