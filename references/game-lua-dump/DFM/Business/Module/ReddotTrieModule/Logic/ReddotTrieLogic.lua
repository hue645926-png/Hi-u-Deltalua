-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic
-- Debug sources: @ReddotTrieLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotTrieLogic = {}

-- Original source @ReddotTrieLogic.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:RegisterReddotData]
ReddotTrieLogic.RegisterReddotData = function(obType, key, fOptionalCheckFunc, param)
  local observer = ReddotTrieLogic.GetObserver(obType)
  if observer ~= nil then
    return observer:AddReddotDataNode(key, fOptionalCheckFunc, param)
  end
end

-- Original source @ReddotTrieLogic.lua, lines 22-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:GetReddotData]
ReddotTrieLogic.GetReddotData = function(obType, key)
  local observer = ReddotTrieLogic.GetObserver(obType) or Module.ReddotTrie.Field:InitObserver(obType)
  if observer ~= nil then
    return observer:GetReddotDataNodeByKey(key)
  end
  return nil
end

-- Original source @ReddotTrieLogic.lua, lines 32-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:RegisterStaticReddotDot]
ReddotTrieLogic.RegisterStaticReddotDot = function(targetWidget, reddotDataWithStyleList)
  for _, dataWithStyle in pairs(reddotDataWithStyleList) do
    if not dataWithStyle.reddotData then
      logerror("ReddotTrieLogic.RegisterStaticReddotDot name = " .. dataWithStyle.reddotData.name .. "对应Data不存在")
      return nil
    end
  end
  local reddot = ReddotDot:New(targetWidget, reddotDataWithStyleList)
  Module.ReddotTrie.Field:AddReddot(reddot)
  return reddot
end

-- Original source @ReddotTrieLogic.lua, lines 44-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:RegisterStaticReddotDotWithConfig]
ReddotTrieLogic.RegisterStaticReddotDotWithConfig = function(targetWidget, reddotDataConfigWithStyleList)
  for _, config in pairs(reddotDataConfigWithStyleList) do
    local data = ReddotTrieLogic.GetReddotData(config.obType, config.key)
    if not data then
      logerror("ReddotTrieLogic.RegisterStaticReddotDotWithConfig observerType = ", config.obType, "key = ", config.key)
      return nil
    else
      loginfo("ReddotTrieLogic.RegisterStaticReddotDotWithConfig targetWidget = ", targetWidget._cname, "key = ", "obType = ", config.obType, config.key, "data.flag = ", data.reddotFlag)
    end
    config.reddotData = data
  end
  return ReddotTrieLogic.RegisterStaticReddotDot(targetWidget, reddotDataConfigWithStyleList)
end

-- Original source @ReddotTrieLogic.lua, lines 59-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:UnRegisterStaticReddotDot]
ReddotTrieLogic.UnRegisterStaticReddotDot = function(reddot)
  if reddot ~= nil then
    return Module.ReddotTrie.Field:RemoveReddot(reddot)
  end
  return false
end

-- Original source @ReddotTrieLogic.lua, lines 67-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:RegisterDynamicReddot]
ReddotTrieLogic.RegisterDynamicReddot = function(obType, dynamicType, fOptionalCheckFunc, param, targetWidget, styleParams)
  local dataNode = ReddotDataNode:New(obType, "", fOptionalCheckFunc, param, true)
  local observer = ReddotTrieLogic.GetObserver(obType)
  if observer then
    observer:AddDynamicDataNode(dynamicType, dataNode)
  end
  local data2StyleList = {
    {reddotData = dataNode, reddotStyle = styleParams}
  }
  local reddot = ReddotDot:New(targetWidget, data2StyleList, true)
  Module.ReddotTrie.Field:AddDynamicDot(obType .. dynamicType, reddot)
  reddot:UpdateDotVisibility()
  return reddot
end

-- Original source @ReddotTrieLogic.lua, lines 86-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:UpdateDynamicReddotCheckFunc]
ReddotTrieLogic.UpdateDynamicReddotCheckFunc = function(targetWidget, obType, dynamicType, reddot, fChekcFunc, param)
  local dataNode = ReddotDataNode:New(obType, "", fChekcFunc, param, true)
  local observer = ReddotTrieLogic.GetObserver(obType)
  if dataNode and observer then
    if reddot and reddot.isDynamic then
      local dataNodeList = reddot:GetReddotDataList()
      if dataNodeList then
        for _, dataNode in ipairs(dataNodeList) do
          observer:RemoveDynamicDataNode(dynamicType, dataNode)
        end
      end
      reddot._targetWidget = makeweak(targetWidget)
      reddot:SetReddotData(dataNode)
    end
    observer:AddDynamicDataNode(dynamicType, dataNode)
  end
end

-- Original source @ReddotTrieLogic.lua, lines 104-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:UnRegisterDynamicReddot]
ReddotTrieLogic.UnRegisterDynamicReddot = function(obType, dynamicType, reddot)
  local observer = ReddotTrieLogic.GetObserver(obType)
  if observer then
    if not reddot then
      observer:RemoveDynamicDataNodeByType(dynamicType)
      Module.ReddotTrie.Field:RemoveDynamicDots(obType .. dynamicType)
    elseif reddot and reddot.isDynamic then
      local dataNodeList = reddot:GetReddotDataList()
      if dataNodeList then
        for _, dataNode in ipairs(dataNodeList) do
          observer:RemoveDynamicDataNode(dynamicType, dataNode)
        end
      end
      Module.ReddotTrie.Field:RemoveDynamicDot(obType .. dynamicType, reddot)
    end
  end
end

-- Original source @ReddotTrieLogic.lua, lines 126-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:GetObserver]
ReddotTrieLogic.GetObserver = function(reddotObType)
  local observer = Module.ReddotTrie.Field:GetObserverByType(reddotObType)
  if observer ~= nil then
    return observer
  else
    logerror("ReddotLogic.UpdateReddotTreeVisibility reddotObType 没有注册observer")
    return nil
  end
end

-- Original source @ReddotTrieLogic.lua, lines 138-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:CreateReddotIns]
ReddotTrieLogic.CreateReddotIns = function(targetWidget, reddotType, bEmbedded, placeMode, placeOffset, fPlaceOperation, sizeMode, customSize, contentText)
  local reddotWidget = ReddotWidget:New()
  reddotWidget:SetTargetWidget(targetWidget)
  reddotWidget:SetReddotType(reddotType)
  reddotWidget:SetEmbedded(bEmbedded)
  reddotWidget:SetPlaceMode(placeMode, fPlaceOperation)
  reddotWidget:SetPlaceOffset(placeOffset)
  reddotWidget:SetSizeMode(sizeMode)
  reddotWidget:SetCustomSize(customSize)
  reddotWidget:SetContentText(contentText)
  return reddotWidget
end

-- Original source @ReddotTrieLogic.lua, lines 153-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:IsTimeToHandle]
ReddotTrieLogic.IsTimeToHandle = function(bOutputLog)
  bOutputLog = setdefault(bOutputLog, false)
  local bIsValid = Facade.GameFlowManager:CheckIsInFrontEnd()
  return bIsValid
end

-- Original source @ReddotTrieLogic.lua, lines 159-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic][string:ResetDataNodeUpdateState]
ReddotTrieLogic.ResetDataNodeUpdateState = function(dataNode)
  if dataNode then
    local curNode = dataNode
    curNode:SetIsUpdated(false)
    if curNode.childList then
      for _, child in pairs(curNode.childList) do
        ReddotTrieLogic.ResetDataNodeUpdateState(child)
      end
    end
  end
end

return ReddotTrieLogic
