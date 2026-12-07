-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActPerksModule.OpActPerksModule
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActPerksModule = {}

-- Original source =?, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActPerksModule.OpActPerksModule][string:Ctor]
OpActPerksModule.Ctor = function(A0_1)
  local L1_1
end

-- Original source =?, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActPerksModule.OpActPerksModule][string:OnDestroyModule]
OpActPerksModule.OnDestroyModule = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.RemoveAllLuaEvent
  L1_1(L2_1)
end

-- Original source =?, lines 63-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActPerksModule.OpActPerksModule][string:OnLoadingFrontend2Game]
OpActPerksModule.OnLoadingFrontend2Game = function(A0_1, A1_1)
end

-- Original source =?, lines 71-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActPerksModule.OpActPerksModule][string:OpenPerksPage]
OpActPerksModule.OpenPerksPage = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = IsMobile
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.SDKInfoServer
    L2_1 = L1_1
    L1_1 = L1_1.GetChannel
    L1_1 = L1_1(L2_1)
    L2_1 = EChannelType
    L2_1 = L2_1.kChannelQQ
    if L1_1 == L2_1 then
      L2_1 = Module
      L2_1 = L2_1.GCloudSDK
      L3_1 = L2_1
      L2_1 = L2_1.OpenUrl
      L4_1 = "https://df.qq.com/cp/a20250311zzy/index_q.html"
      L5_1 = 1
      L6_1 = false
      L7_1 = true
      L8_1 = ""
      L9_1 = false
      L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
    else
      L2_1 = EChannelType
      L2_1 = L2_1.kChannelWechat
      if L1_1 == L2_1 then
        L2_1 = Module
        L2_1 = L2_1.GCloudSDK
        L3_1 = L2_1
        L2_1 = L2_1.OpenUrl
        L4_1 = "https://df.qq.com/cp/a20250311zzy/index_w.html"
        L5_1 = 1
        L6_1 = false
        L7_1 = true
        L8_1 = ""
        L9_1 = false
        L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
      end
    end
  end
end

return OpActPerksModule
