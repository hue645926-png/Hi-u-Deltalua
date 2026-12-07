-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.JumpRouteModule.JumpRouteField
-- Debug sources: @JumpRouteField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpRouteField = {}

-- Original source @JumpRouteField.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteField][string:Ctor]
JumpRouteField.Ctor = function(self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
  self._rewardId2ChannelInfos = nil
end

-- Original source @JumpRouteField.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteField][string:OnDestroyField]
JumpRouteField.OnDestroyField = function(self)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
end

-- Original source @JumpRouteField.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteField][string:_OnRelayConnected]
JumpRouteField.OnRelayConnected = function(self)
end

-- Original source @JumpRouteField.lua, lines 33-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteField][string:GetChannelInfosByRewardId]
JumpRouteField.GetChannelInfosByRewardId = function(self, rewardId)
  rewardId = tonumber(rewardId)
  if not self._rewardId2ChannelInfos then
    local rewardId2ChannelInfos = {}
    local HeroProfessionDataTable = Facade.TableManager:GetTable("JumpRouteConfig")
    if HeroProfessionDataTable then
      for _, data in pairs(HeroProfessionDataTable) do
        local rewardId = tonumber(data.RewardId)
        if not rewardId2ChannelInfos[rewardId] then
          rewardId2ChannelInfos[rewardId] = {}
        end
        local dataRow = {
          RewardId = data.RewardId,
          JumpID = data.JumpID,
          BelongModule = data.BelongModule,
          JumpPassBtnTxt = data.JumpPassBtnTxt,
          JumpFailedBtnTxt = data.JumpFailedBtnTxt,
          JumpPassTips = data.JumpPassTips,
          JumpFailedTips = data.JumpFailedTips,
          ExParams = data.ExParams
        }
        table.insert(rewardId2ChannelInfos[rewardId], dataRow)
      end
    else
      logerror("[jobsjunlin][JumpRouteField:GetChannelInfosByRewardId] no JumpRouteConfig table")
      return nil
    end
    for rewardId, channelInfos in pairs(rewardId2ChannelInfos) do
      table.sort(channelInfos, function(a, b)
        local aJump = Server.JumpServer:GetJumpConfigById(a.JumpID)
        local bJump = Server.JumpServer:GetJumpConfigById(b.JumpID)
        if not aJump or not bJump then
          logerror(string.format("[jobsjunlin][JumpRouteField:GetChannelInfosByRewardId] no jump config for a.JumpID:%s or b.JumpID:%s ajump:%s or bJump:%s", tostring(a.JumpID), tostring(b.JumpID), tostring(aJump), tostring(bJump)))
          return false
        end
        return aJump.JumpSecendEnum < bJump.JumpSecendEnum
      end)
    end
    self._rewardId2ChannelInfos = rewardId2ChannelInfos
  end
  return self._rewardId2ChannelInfos[rewardId]
end

return JumpRouteField
