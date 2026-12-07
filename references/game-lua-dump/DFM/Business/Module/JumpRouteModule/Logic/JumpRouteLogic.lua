-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.JumpRouteModule.Logic.JumpRouteLogic
-- Debug sources: @JumpRouteLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpRouteLogic = {}

-- Original source @JumpRouteLogic.lua, lines 17-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.Logic.JumpRouteLogic][string:IsDisplayReward]
JumpRouteLogic.IsDisplayReward = function(moduleName, rewardId)
  rewardId = tonumber(rewardId)
  local getRewardDisplayTypeFunc = JumpRouteConfig.ModuleName2GetRewardDisplayTypeFunc[moduleName]
  local isOwnedRewardFunc = JumpRouteConfig.ModuleName2IsOwnedRewardFunc[moduleName]
  local IsRewardDisplayByModule = JumpRouteConfig.ModuleName2IsRewardDisplayByModuleFunc[moduleName]
  local isOwned = isOwnedRewardFunc(rewardId)
  local isDisplayByModule = IsRewardDisplayByModule(rewardId)
  local isDisplayByDisplayType = false
  local displayType = getRewardDisplayTypeFunc(rewardId)
  if displayType == JumpRouteConfig.RewardDisplayType.OnlyDisplay then
    isDisplayByDisplayType = true
  elseif displayType == JumpRouteConfig.RewardDisplayType.OwnedDisplay then
    isDisplayByDisplayType = isOwned
  elseif displayType == JumpRouteConfig.RewardDisplayType.ChannelDisplay then
    if isOwned then
      isDisplayByDisplayType = true
    else
      local channelInfos = Module.JumpRoute.Field:GetChannelInfosByRewardId(rewardId)
      if not channelInfos then
        logwarning("[jobsjunlin][JumpRouteLogic.IsDisplayReward] no channelInfos. moduleName:" .. tostring(moduleName) .. " rewardId:" .. tostring(rewardId))
        isDisplayByDisplayType = false
      else
        local IsValidJumpFunc = JumpRouteConfig.ModuleName2IsValidJumpFunc[moduleName]
        for _, channelInfo in ipairs(channelInfos) do
          local isValid = IsValidJumpFunc(rewardId, channelInfo.JumpID)
          if isValid then
            isDisplayByDisplayType = true
            break
          end
        end
      end
    end
  end
  loginfo("[jobsjunlin][JumpRouteLogic.IsDisplayReward] moduleName:" .. tostring(moduleName) .. " rewardId:" .. tostring(rewardId) .. " isOwned:" .. tostring(isOwned) .. " isDisplayByModule:" .. tostring(isDisplayByModule) .. " isDisplayByDisplayType:" .. tostring(isDisplayByDisplayType))
  return isDisplayByModule and isDisplayByDisplayType
end

-- Original source @JumpRouteLogic.lua, lines 59-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.Logic.JumpRouteLogic][string:GetRewardDisplayType]
JumpRouteLogic.GetRewardDisplayType = function(moduleName, rewardId)
  rewardId = tonumber(rewardId)
  local getRewardDisplayTypeFunc = JumpRouteConfig.ModuleName2GetRewardDisplayTypeFunc[moduleName]
  return getRewardDisplayTypeFunc(rewardId)
end

-- Original source @JumpRouteLogic.lua, lines 70-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.Logic.JumpRouteLogic][string:GetJumpRouteInfo]
JumpRouteLogic.GetJumpRouteInfo = function(moduleName, rewardId)
  rewardId = tonumber(rewardId)
  local chnnelInfos = Module.JumpRoute.Field:GetChannelInfosByRewardId(rewardId)
  if not chnnelInfos then
    logwarning("[jobsjunlin][JumpRouteLogic.GetJumpRouteInfo] no config JumpRouteConfig. moduleName:" .. tostring(moduleName) .. " rewardId:" .. tostring(rewardId))
    local defaultText = Module.JumpRoute.Config.Loc.Hero
    if UClientSettingHelperHD and UClientSettingHelperHD.IsEditor() then
      defaultText = StringUtil.Key2StrFormat(Module.JumpRoute.Config.Loc.NoConfig, {rewardId = rewardId})
    end
    return JumpRouteInfo:NewIns(rewardId, 0, nil, defaultText, defaultText, false)
  end
  local IsValidJumpFunc = JumpRouteConfig.ModuleName2IsValidJumpFunc[moduleName]
  local passChannelInfo, lastChannelInfo, lastInvalidReason
  for _, channelInfo in ipairs(chnnelInfos) do
    local isValid, invalidReason = IsValidJumpFunc(rewardId, channelInfo.JumpID)
    if isValid then
      passChannelInfo = channelInfo
      break
    end
    lastChannelInfo = channelInfo
    lastInvalidReason = invalidReason
  end
  local ret
  if passChannelInfo then
    ret = JumpRouteInfo:NewIns(passChannelInfo.RewardId, passChannelInfo.JumpID, passChannelInfo.JumpParams, passChannelInfo.JumpPassTips, passChannelInfo.JumpPassBtnTxt, true)
  elseif lastChannelInfo then
    ret = JumpRouteInfo:NewIns(lastChannelInfo.RewardId, lastChannelInfo.JumpID, lastChannelInfo.JumpParams, lastChannelInfo.JumpFailedTips, lastChannelInfo.JumpFailedBtnTxt, false, lastInvalidReason)
  end
  if not ret then
    local defaultText = Module.JumpRoute.Config.Loc.Hero
    if UClientSettingHelperHD.IsEditor() then
      defaultText = StringUtil.Key2StrFormat(Module.JumpRoute.Config.Loc.NoConfig, {rewardId = rewardId})
    end
    ret = JumpRouteInfo:NewIns(rewardId, 0, nil, defaultText, defaultText, false, Module.JumpRoute.Config.InvalidReason.NoConfig)
  end
  loginfo("[jobsjunlin][JumpRouteLogic.GetJumpRouteInfo] resoult: \n" .. tostring(ret and ret:ToString() or "nil"))
  return ret
end

-- Original source @JumpRouteLogic.lua, lines 122-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.Logic.JumpRouteLogic][string:FiltterDataByDisplayType]
JumpRouteLogic.FiltterDataByDisplayType = function(moduleName, fGetIdFunc, dataList)
  local displayDataList = {}
  for _, data in ipairs(dataList) do
    local id = fGetIdFunc(data)
    local isDisplay = JumpRouteLogic.IsDisplayReward(moduleName, id)
    if isDisplay then
      table.insert(displayDataList, data)
    end
  end
  return displayDataList
end

-- Original source @JumpRouteLogic.lua, lines 139-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.Logic.JumpRouteLogic][string:SetBtnAndTipsInfo]
JumpRouteLogic.SetBtnAndTipsInfo = function(jumpRouteInfo, wtBtnWidget, wtTipsWidget)
  if not jumpRouteInfo then
    logerror("[jobsjunlin][JumpRouteLogic] SetBtnAndTipsInfo jumpRouteInfo is nil.")
    return
  end
  local isValidJump = jumpRouteInfo:IsValidJump()
  local mainTxt = jumpRouteInfo:GetJumpBtnTxt()
  local subTxt = jumpRouteInfo:GetJumpTips()
  if wtBtnWidget then
    if wtBtnWidget.SetIsEnabled then
      wtBtnWidget:SetIsEnabled(isValidJump)
    end
    if wtBtnWidget.SetIsEnabledStyle then
      wtBtnWidget:SetIsEnabledStyle(isValidJump)
    end
    if wtBtnWidget.BP_SetMainTitle then
      wtBtnWidget:BP_SetMainTitle(mainTxt)
    else
      logerror("[jobsjunlin][JumpRouteLogic] SetBtnAndTipsInfo wtBtnWidget has no found function.")
    end
  end
  if wtTipsWidget then
    if wtTipsWidget.SetMainTitle then
      wtTipsWidget:SetMainTitle(subTxt)
    elseif wtTipsWidget.SetText then
      wtTipsWidget:SetText(subTxt)
    else
      logerror("[jobsjunlin][JumpRouteLogic] SetBtnAndTipsInfo wtTipsWidget has no found function.")
    end
  end
end

return JumpRouteLogic
