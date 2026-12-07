-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @NetworkBusinessModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NetworkBusinessModule = {}

-- Original source @NetworkBusinessModule.lua, lines 450-452.
-- First live path: PRIMARY._G[string:UECall_UdpRecvTime]
NetworkBusinessModule.UECall_UdpRecvTime = function(rtt, seqId, packetnums)
  Module.NetworkBusiness:UdpRecvTime(rtt, seqId, packetnums)
end

return NetworkBusinessModule
