-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot
-- Debug sources: @ReddotDot.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotDot = {}

-- Original source @ReddotDot.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:GetDataWithStyleByData].<upvalue:log>
ReddotDot.GetDataWithStyleByData = function(...)
  print(" >>>>>>>>>>>>>> [ReddotTrieModule] >> ReddotDot >> ", ...)
end

-- Original source @ReddotDot.lua, lines 14-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:New]
ReddotDot.New = function(self, targetWidget, dataWithStyleList, isDynamic)
  self.__index = self
  setmetatable(self, ReddotWidget)
  local obj = ReddotWidget:New()
  setmetatable(obj, self)
  obj.dataWithStyleList = dataWithStyleList or {}
  obj._currIndex = 1
  obj._targetWidget = makeweak(targetWidget) or nil
  obj.isDynamic = isDynamic or false
  obj._isValid = true
  obj:SetDataWithStyleList(dataWithStyleList)
  return obj
end

-- Original source @ReddotDot.lua, lines 31-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:_AddUpdateListener]
ReddotDot.AddUpdateListener = function(self)
  if self.dataWithStyleList ~= nil then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      if dataWithStyle.reddotData then
        dataWithStyle.reddotData:GetUpdateEvent():AddListener(self.UpdateDotVisibility, self)
      else
        return
      end
    end
  end
end

-- Original source @ReddotDot.lua, lines 44-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:_RemoveUpdateListener]
ReddotDot.RemoveUpdateListener = function(self)
  if self.dataWithStyleList ~= nil then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      if dataWithStyle.reddotData then
        dataWithStyle.reddotData:GetUpdateEvent():RemoveListener(self.UpdateDotVisibility, self)
      else
        return
      end
    end
  end
end

-- Original source @ReddotDot.lua, lines 56-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetData]
ReddotDot.SetData = function(self, reddotDataWithStyle)
  reddotDataWithStyle.reddotStyle = setdefault(reddotDataWithStyle.reddotStyle, {})
  self:SetCurReddotData(reddotDataWithStyle.reddotData)
  self:SetReddotType(reddotDataWithStyle.reddotStyle.reddotType)
  self:SetPlaceMode(reddotDataWithStyle.reddotStyle.placeMode, reddotDataWithStyle.reddotStyle.fPlaceOperation)
  self:SetPlaceOffset(reddotDataWithStyle.reddotStyle.placeOffset)
  self:SetEmbedded(reddotDataWithStyle.reddotStyle.bEmbedded)
  self:SetCustomSize(reddotDataWithStyle.reddotStyle.customSize)
  self:SetContentText(reddotDataWithStyle.reddotStyle.contentText)
  self:SetSizeMode(reddotDataWithStyle.reddotStyle.sizeMode)
  self:SetReddotIns(reddotDataWithStyle.reddotStyle.reddotInst)
  self:SetCallbackFunc(reddotDataWithStyle.reddotStyle.fSetStyleCallback)
  self:SetPlayInAnim(reddotDataWithStyle.reddotStyle.playInAnim)
  self:SetInAnimDelay(reddotDataWithStyle.reddotStyle.inAnimDelay)
  self:SetZOrder(reddotDataWithStyle.reddotStyle.zOrder)
end

-- Original source @ReddotDot.lua, lines 73-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:UpdateDotVisibility]
ReddotDot.UpdateDotVisibility = function(self)
  local newIndx = 0
  local reddotData
  if not self.dataWithStyleList then
    log("ReddotDot UpdateDotVisibility: dataWithStyleList is nil")
    return
  end
  for idx, dataWithStyle in pairs(self.dataWithStyleList) do
    dataWithStyle.reddotStyle = setdefault(dataWithStyle.reddotStyle, {})
    dataWithStyle.reddotStyle.priority = setdefault(dataWithStyle.reddotStyle.priority, 0)
    if dataWithStyle.reddotData and dataWithStyle.reddotData:GetReddotFlag() == true and dataWithStyle.reddotData.obType and Module.ReddotTrie.Field:GetGlobalReddotFlag(dataWithStyle.reddotData.obType) then
      if newIndx == 0 then
        newIndx = idx
        reddotData = dataWithStyle.reddotData
      elseif dataWithStyle.reddotStyle.priority > self.dataWithStyleList[newIndx].reddotStyle.priority then
        newIndx = idx
        reddotData = dataWithStyle.reddotData
      end
    end
  end
  if newIndx == 0 then
    self:SetReddotVisible(false)
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      local node = dataWithStyle.reddotData
      if node then
        local fullKey = node:GetFullKey()
        local dataFlag = node:GetReddotFlag()
        local obType = node.obType
        if dataFlag ~= true then
          logwarning("[ReddotDot] hide", "key=", fullKey, "| reason=dataFlag is not true, dataFlag=", dataFlag, "count=", node:GetReddotCount())
          break
        end
        if not obType then
          logwarning("[ReddotDot] hide", "key=", fullKey, "| reason=obType is nil, global level gate skipped")
          break
        end
        logwarning("[ReddotDot] hide", "key=", fullKey, "| reason=GetGlobalReddotFlag=false, dataFlag=true, obType=", obType, "| see ReddotTrieField log for level/whitelist detail")
        break
      end
    end
    if Module.ReddotTrie:GetNeedPrintAllData() then
      log("ReddotDot UpdateDotVisibility: FALSE -" .. self.dataWithStyleList[1].reddotData:GetFullKey())
    end
  else
    self._currIndex = newIndx
    if self.dataWithStyleList[newIndx].reddotStyle.reddotType == EReddotType.Number then
      self.dataWithStyleList[newIndx].reddotStyle.contentText = tostring(self:GetCount())
    end
    self:SetData(self.dataWithStyleList[newIndx])
    self:SetReddotVisible(true)
    if Module.ReddotTrie:GetNeedPrintAllData() then
      log("ReddotDot UpdateDotVisibility: TRUE  -" .. self.dataWithStyleList[1].reddotData:GetFullKey())
    end
  end
end

-- Original source @ReddotDot.lua, lines 128-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:GetCount]
ReddotDot.GetCount = function(self)
  local dataWithStyle = self.dataWithStyleList[self._currIndex]
  if dataWithStyle ~= nil and dataWithStyle.reddotData ~= nil then
    return dataWithStyle.reddotData:GetReddotCount()
  end
  return 0
end

-- Original source @ReddotDot.lua, lines 137-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetDataWithStyleList]
ReddotDot.SetDataWithStyleList = function(self, dataWithStyleList)
  self.dataWithStyleList = dataWithStyleList or {}
  if dataWithStyleList ~= nil then
    self:_AddUpdateListener()
    self:UpdateDotVisibility()
  else
    log("ReddotDot:SetDataWithStyleList(dataWithStyleList) : dataWithStyleList 传入值为 nil")
  end
end

-- Original source @ReddotDot.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetCurReddotData]
ReddotDot.SetCurReddotData = function(self, data)
  self.curDataNode = data
end

-- Original source @ReddotDot.lua, lines 154-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:AddReddotData]
ReddotDot.AddReddotData = function(self, data)
  self:GetDataWithStyleByData(data)
  self:UpdateDotVisibility()
end

-- Original source @ReddotDot.lua, lines 160-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetReddotData]
ReddotDot.SetReddotData = function(self, data)
  if not data then
    return nil
  end
  if self:GetIsValid() and self.dataWithStyleList and #self.dataWithStyleList > 0 then
    local style = self.dataWithStyleList[1].reddotStyle
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      if dataWithStyle.reddotData then
        dataWithStyle.reddotData:GetUpdateEvent():RemoveListener(self.UpdateDotVisibility, self)
        self:SetCurReddotData(data)
      end
    end
    self.dataWithStyleList = {
      {reddotData = data, reddotStyle = style}
    }
  end
  data:GetUpdateEvent():AddListener(self.UpdateDotVisibility, self)
  self:UpdateDotVisibility()
end

-- Original source @ReddotDot.lua, lines 176-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:GetReddotDataList]
ReddotDot.GetReddotDataList = function(self)
  local dataList = {}
  if self.dataWithStyleList and #self.dataWithStyleList > 0 then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      if dataWithStyle.reddotData then
        table.insert(dataList, dataWithStyle.reddotData)
      end
    end
  end
  return dataList
end

-- Original source @ReddotDot.lua, lines 190-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetDotReddotType]
ReddotDot.SetDotReddotType = function(self, reddotType, data)
  if not data and self.dataWithStyleList then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      dataWithStyle.reddotStyle.reddotType = reddotType
      self:UpdateDotVisibility()
    end
    return
  end
  local dataWithStyle = self:GetDataWithStyleByData(data)
  if dataWithStyle then
    dataWithStyle.reddotStyle.reddotType = reddotType
    self:UpdateDotVisibility()
  end
end

-- Original source @ReddotDot.lua, lines 208-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetDotPlaceMode]
ReddotDot.SetDotPlaceMode = function(self, placeMode, fPlaceOperation, data)
  if not data and self.dataWithStyleList then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      dataWithStyle.reddotStyle.placeMode = placeMode
      dataWithStyle.reddotStyle.fPlaceOperation = fPlaceOperation
      self:UpdateDotVisibility()
    end
    return
  end
  local dataWithStyle = self:GetDataWithStyleByData(data)
  if dataWithStyle then
    dataWithStyle.reddotStyle.placeMode = placeMode
    dataWithStyle.reddotStyle.fPlaceOperation = fPlaceOperation
    self:UpdateDotVisibility()
  end
end

-- Original source @ReddotDot.lua, lines 229-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetDotPlaceOffset]
ReddotDot.SetDotPlaceOffset = function(self, placeOffset, data)
  if not data and self.dataWithStyleList then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      dataWithStyle.reddotStyle.placeOffset = placeOffset
      self:UpdateDotVisibility()
    end
    return
  end
  local dataWithStyle = self:GetDataWithStyleByData(data)
  if dataWithStyle then
    dataWithStyle.reddotStyle.placeOffset = placeOffset
    self:UpdateDotVisibility()
  end
end

-- Original source @ReddotDot.lua, lines 247-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetDotEmbedded]
ReddotDot.SetDotEmbedded = function(self, bEmbedded, data)
  if not data and self.dataWithStyleList then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      dataWithStyle.reddotStyle.bEmbedded = bEmbedded
      self:UpdateDotVisibility()
    end
    return
  end
  local dataWithStyle = self:GetDataWithStyleByData(data)
  if dataWithStyle then
    dataWithStyle.reddotStyle.bEmbedded = bEmbedded
    self:UpdateDotVisibility()
  end
end

-- Original source @ReddotDot.lua, lines 266-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetDotCustomSize]
ReddotDot.SetDotCustomSize = function(self, customSize, data)
  if not data and self.dataWithStyleList then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      dataWithStyle.reddotStyle.customSize = customSize
      self:UpdateDotVisibility()
    end
    return
  end
  local dataWithStyle = self:GetDataWithStyleByData(data)
  if dataWithStyle then
    dataWithStyle.reddotStyle.customSize = customSize
    self:UpdateDotVisibility()
  end
end

-- Original source @ReddotDot.lua, lines 285-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetDotContentText]
ReddotDot.SetDotContentText = function(self, contentText, data)
  if not data and self.dataWithStyleList then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      dataWithStyle.reddotStyle.contentText = contentText
      self:UpdateDotVisibility()
    end
    return
  end
  local dataWithStyle = self:GetDataWithStyleByData(data)
  if dataWithStyle then
    dataWithStyle.reddotStyle.contentText = contentText
    self:UpdateDotVisibility()
  end
end

-- Original source @ReddotDot.lua, lines 303-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetDotSizeMode]
ReddotDot.SetDotSizeMode = function(self, sizeMode, data)
  if not data and self.dataWithStyleList then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      dataWithStyle.reddotStyle.sizeMode = sizeMode
      self:UpdateDotVisibility()
    end
    return
  end
  local dataWithStyle = self:GetDataWithStyleByData(data)
  if dataWithStyle then
    dataWithStyle.reddotStyle.sizeMode = sizeMode
    self:UpdateDotVisibility()
  end
end

-- Original source @ReddotDot.lua, lines 320-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetDotReddotIns]
ReddotDot.SetDotReddotIns = function(self, reddotInst, data)
  if not data and self.dataWithStyleList then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      dataWithStyle.reddotStyle.reddotInst = reddotInst
      self:UpdateDotVisibility()
    end
    return
  end
  local dataWithStyle = self:GetDataWithStyleByData(data)
  if dataWithStyle then
    dataWithStyle.reddotStyle.reddotInst = reddotInst
    self:UpdateDotVisibility()
  end
end

-- Original source @ReddotDot.lua, lines 337-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:SetDotCallbackFunc]
ReddotDot.SetDotCallbackFunc = function(self, fSetStyleCallback, data)
  if not data and self.dataWithStyleList then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      dataWithStyle.reddotStyle.fSetStyleCallback = fSetStyleCallback
      self:UpdateDotVisibility()
    end
    return
  end
  local dataWithStyle = self:GetDataWithStyleByData(data)
  if dataWithStyle then
    dataWithStyle.reddotStyle.fSetStyleCallback = fSetStyleCallback
    self:UpdateDotVisibility()
  end
end

-- Original source @ReddotDot.lua, lines 356-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:GetDataWithStyleByData]
ReddotDot.GetDataWithStyleByData__L356_370 = function(self, data)
  if not data then
    return nil
  end
  if #self.dataWithStyleList == 0 then
    log("ReddotDot:GetDataWithStyleByData 没有注册dataWithStyleList")
  end
  if #self.dataWithStyleList > 0 then
    for _, dataWithStyle in pairs(self.dataWithStyleList) do
      if dataWithStyle.reddotData == data then
        return dataWithStyle
      end
    end
  end
  data:GetUpdateEvent():AddListener(self.UpdateDotVisibility, self)
  local dataWithStyle = {reddotData = data}
  table.insert(self.dataWithStyleList, dataWithStyle)
  return dataWithStyle
end

-- Original source @ReddotDot.lua, lines 372-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.ReddotBase.ReddotDot][string:DestroyReddot]
ReddotDot.DestroyReddot = function(self)
  self:_RemoveUpdateListener()
  self:DestroyReddotWidget()
  self._reddotInst = nil
  self._handle = nil
  self._contentText = ""
  self.isCreating = false
  self._targetWidget = nil
  self.dataWithStyleList = nil
end

return ReddotDot
