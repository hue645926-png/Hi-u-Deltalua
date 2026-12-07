-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @BinaryKeyUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BinaryKeyUtil = {}

-- Original source @BinaryKeyUtil.lua, lines 7-14.
-- First live path: PRIMARY._G[string:CreateBinaryKey]
BinaryKeyUtil.CreateBinaryKey = function(digits, booleanList, ownerDes, ...)
  assertlog(digits and 0 < digits, "CreateBinaryKey Please check digits")
  local binaryData = BinaryKeyUtil.InitBinaryData(digits, booleanList, ...)
  binaryData.ownerDes = ownerDes
  BinaryKeyUtil._DumpBinaryInfo(binaryData, "InitBinaryData")
  table.insert(BinaryKeyUtil.WeakBinaryKeys, binaryData)
  return binaryData
end

-- Original source @BinaryKeyUtil.lua, lines 21-25.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:InitBinaryData]
BinaryKeyUtil.BinaryKeyUtil_InitBinaryData = function(digits, booleanList, ...)
  local binaryData = BinaryKeyUtil._CreateBinaryData(digits, booleanList, ...)
  binaryData:Init(digits, booleanList)
  return binaryData
end

-- Original source @BinaryKeyUtil.lua, lines 27-31.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:DumpAllBinaryKeys]
BinaryKeyUtil.BinaryKeyUtil_DumpAllBinaryKeys = function()
  for k, binaryDataValid in ipairs(BinaryKeyUtil.WeakBinaryKeys) do
    BinaryKeyUtil._DumpBinaryInfo(binaryDataValid, "DumpAllBinaryKeys Current Valid")
  end
end

-- Original source @BinaryKeyUtil.lua, lines 33-39.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:ReleaseAllKeys]
BinaryKeyUtil.BinaryKeyUtil_ReleaseAllKeys = function()
  for k, binaryDataValid in ipairs(BinaryKeyUtil.WeakBinaryKeys) do
    BinaryKeyUtil._DumpBinaryInfo(binaryDataValid, "ReleaseAllKeys Current Valid")
    binaryDataValid:Destroy()
  end
  BinaryKeyUtil.WeakBinaryKeys = setmetatable({}, weakmeta_value)
end

-- Original source @BinaryKeyUtil.lua, lines 41-74.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_CreateBinaryData]
BinaryKeyUtil.BinaryKeyUtil_CreateBinaryData = function(digits, booleanList, ...)
  assert(booleanList and #booleanList == digits, "BinaryKeyUtil._CreateBinaryData booleanList length isnt equal to digits")
  local binaryData
  if #BinaryKeyUtil.__table_Pool__ > 0 then
    binaryData = BinaryKeyUtil.__table_Pool__[1]
    table.remove(BinaryKeyUtil.__table_Pool__, 1)
  else
    binaryData = {
      Init = BinaryKeyUtil._Init,
      Clear = BinaryKeyUtil._Clear,
      UpdateBinaryKey = BinaryKeyUtil._UpdateBinaryKey,
      BooleanListToBinaryKey = BinaryKeyUtil._BooleanListToBinaryKey,
      BinaryKeyToBooleanList = BinaryKeyUtil._BinaryKeyToBooleanList,
      UpdateBinaryKeyByIdx = BinaryKeyUtil._UpdateBinaryKeyByIdx,
      AddListener = BinaryKeyUtil._AddListener,
      RemoveListener = BinaryKeyUtil._RemoveListener,
      GetBinaryKey = BinaryKeyUtil._GetBinaryKey,
      GetBool = BinaryKeyUtil._GetBool,
      CheckAllTrue = BinaryKeyUtil._CheckAllTrue,
      CheckAllFalse = BinaryKeyUtil._CheckAllFalse,
      DumpBinaryInfo = BinaryKeyUtil._DumpBinaryInfo,
      SetParams = DelegateUtil._SetParams,
      GetParams = DelegateUtil._GetParams,
      Destroy = BinaryKeyUtil._Destroy
    }
  end
  binaryData.bIsValid = true
  binaryData:SetParams(...)
  return binaryData
end

-- Original source @BinaryKeyUtil.lua, lines 76-79.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_Init]
BinaryKeyUtil.BinaryKeyUtil_Init = function(binaryData, digits, booleanList)
  binaryData.digits = digits
  BinaryKeyUtil._CacheToBinary(binaryData, booleanList)
end

-- Original source @BinaryKeyUtil.lua, lines 81-87.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_Clear]
BinaryKeyUtil.BinaryKeyUtil_Clear = function(binaryData)
  BinaryKeyUtil._Init(binaryData, 0, {})
  local evt = binaryData._dataEvt
  if evt and not hasdestroy(evt) then
    return evt:RemoveAllListener()
  end
end

-- Original source @BinaryKeyUtil.lua, lines 89-94.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_UpdateBinaryKey]
BinaryKeyUtil.BinaryKeyUtil_UpdateBinaryKey = function(binaryData, booleanList, ...)
  assert(booleanList and #booleanList == binaryData.digits, "BinaryKeyUtil._UpdateBinaryKey booleanList length isnt equal to digits")
  BinaryKeyUtil._CacheToBinary(binaryData, booleanList, ...)
  BinaryKeyUtil._DumpBinaryInfo(binaryData, "_UpdateBinaryKey")
end

-- Original source @BinaryKeyUtil.lua, lines 96-101.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_UpdateBinaryKeyByIdx]
BinaryKeyUtil.BinaryKeyUtil_UpdateBinaryKeyByIdx = function(binaryData, idx, boolValue, ...)
  assert(idx and idx <= binaryData.digits, "BinaryKeyUtil._UpdateBinaryKeyByIdx update idx is out of range")
  BinaryKeyUtil._UpdateBinaryCache(binaryData, idx, boolValue, ...)
  BinaryKeyUtil._DumpBinaryInfo(binaryData, "_UpdateBinaryKey")
end

-- Original source @BinaryKeyUtil.lua, lines 103-106.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_AddListener]
BinaryKeyUtil.BinaryKeyUtil_AddListener = function(binaryData, listenerFunc, caller)
  local evt = BinaryKeyUtil._GetOrCreateEvt(binaryData)
  return evt:AddListener(listenerFunc, caller)
end

-- Original source @BinaryKeyUtil.lua, lines 108-113.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_RemoveListener]
BinaryKeyUtil.BinaryKeyUtil_RemoveListener = function(binaryData, listenerFunc, caller)
  local evt = binaryData._dataEvt
  if evt and not hasdestroy(evt) then
    return evt:RemoveListener(listenerFunc, caller)
  end
end

-- Original source @BinaryKeyUtil.lua, lines 115-120.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_InvokeEvtIfExist]
BinaryKeyUtil.BinaryKeyUtil_InvokeEvtIfExist = function(binaryData, ...)
  local evt = binaryData._dataEvt
  if evt and not hasdestroy(evt) then
    return evt:Invoke(binaryData.binaryKey, ...)
  end
end

-- Original source @BinaryKeyUtil.lua, lines 122-127.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_GetOrCreateEvt]
BinaryKeyUtil.BinaryKeyUtil_GetOrCreateEvt = function(binaryData)
  if binaryData._dataEvt == nil or hasdestroy(binaryData._dataEvt) then
    binaryData._dataEvt = LuaEvent:NewIns(binaryData.ownerDes)
  end
  return binaryData._dataEvt
end

-- Original source @BinaryKeyUtil.lua, lines 129-146.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_CacheToBinary]
BinaryKeyUtil.BinaryKeyUtil_CacheToBinary = function(binaryData, booleanList, ...)
  local digits = binaryData.digits or 0
  local binaryKey = ""
  if 0 < digits then
    for i = 1, binaryData.digits do
      if booleanList[i] then
        binaryKey = binaryKey .. "1"
      else
        binaryKey = binaryKey .. "0"
      end
    end
  end
  binaryData.binaryKey = binaryKey
  BinaryKeyUtil._InvokeEvtIfExist(binaryData, ...)
end

-- Original source @BinaryKeyUtil.lua, lines 148-160.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_UpdateBinaryCache]
BinaryKeyUtil.BinaryKeyUtil_UpdateBinaryCache = function(binaryData, idx, boolValue, ...)
  local digits = binaryData.digits or 0
  local binaryKey = binaryData.binaryKey
  local deltaChar = boolValue and "1" or "0"
  if 0 < digits then
    local frontChar = string.sub(binaryKey, 1, idx - 1)
    local endChar = string.sub(binaryKey, idx + 1, digits)
    binaryData.binaryKey = frontChar .. deltaChar .. endChar
  end
  BinaryKeyUtil._InvokeEvtIfExist(binaryData, ...)
end

-- Original source @BinaryKeyUtil.lua, lines 162-164.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_GetBinaryKey]
BinaryKeyUtil.BinaryKeyUtil_GetBinaryKey = function(binaryData)
  return binaryData.binaryKey
end

-- Original source @BinaryKeyUtil.lua, lines 166-177.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_GetBool]
BinaryKeyUtil.BinaryKeyUtil_GetBool = function(binaryData, idx)
  local digits = binaryData.digits or 0
  if 0 < digits then
    if string.sub(binaryData.binaryKey, idx, idx) == "1" then
      return true
    else
      return false
    end
  else
    return false
  end
end

-- Original source @BinaryKeyUtil.lua, lines 179-181.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_CheckAllTrue]
BinaryKeyUtil.BinaryKeyUtil_CheckAllTrue = function(binaryData)
  return BinaryKeyUtil._CheckAllState(binaryData, true)
end

-- Original source @BinaryKeyUtil.lua, lines 183-185.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_CheckAllFalse]
BinaryKeyUtil.BinaryKeyUtil_CheckAllFalse = function(binaryData)
  return BinaryKeyUtil._CheckAllState(binaryData, false)
end

-- Original source @BinaryKeyUtil.lua, lines 187-200.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_CheckAllState]
BinaryKeyUtil.BinaryKeyUtil_CheckAllState = function(binaryData, bSwitch)
  local checkStr = bSwitch and "1" or "0"
  local digits = binaryData.digits or 0
  if 0 < digits then
    for idx = 1, binaryData.digits do
      if string.sub(binaryData.binaryKey, idx, idx) ~= checkStr then
        return false
      end
    end
    return true
  else
    return false
  end
end

-- Original source @BinaryKeyUtil.lua, lines 202-207.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_DumpBinaryInfo]
BinaryKeyUtil.BinaryKeyUtil_DumpBinaryInfo = function(binaryData, logStr)
  logframe("[BinaryKeyUtil]", logStr, "Key:", binaryData.binaryKey, "ownerDes:", binaryData.ownerDes)
  if binaryData:GetParams() then
    logframe("[BinaryKeyUtil] --- Params:", binaryData:GetParams())
  end
end

-- Original source @BinaryKeyUtil.lua, lines 210-213.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_SetParams]
BinaryKeyUtil.BinaryKeyUtil_SetParams = function(binaryData, ...)
  binaryData.parameters = setmetatable({
    ...
  }, weakmeta)
  binaryData.parameters.n = select("#", ...)
end

-- Original source @BinaryKeyUtil.lua, lines 215-219.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_GetParams]
BinaryKeyUtil.BinaryKeyUtil_GetParams = function(binaryData)
  local parameters = binaryData.parameters
  local len = binaryData.parameters.n
  return unpack(parameters, 1, len)
end

-- Original source @BinaryKeyUtil.lua, lines 221-233.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_Destroy]
BinaryKeyUtil.BinaryKeyUtil_Destroy = function(binaryData)
  binaryData:Clear()
  local evt = binaryData._dataEvt
  if evt and not hasdestroy(evt) then
    evt:Release()
    binaryData._dataEvt = nil
  end
  binaryData.bIsValid = false
  table.removebyvalue(BinaryKeyUtil.WeakBinaryKeys, binaryData)
  if #BinaryKeyUtil.__table_Pool__ < BinaryKeyUtil._pool_max_length then
    table.insert(BinaryKeyUtil.__table_Pool__, binaryData)
  end
end

-- Original source @BinaryKeyUtil.lua, lines 238-249.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_BooleanListToBinaryKey]
BinaryKeyUtil.BinaryKeyUtil_BooleanListToBinaryKey = function(binaryData, booleanList)
  assertlog(booleanList, "BooleanListToBinaryKey: booleanList cannot be nil")
  assertlog(#booleanList == binaryData.digits, string.format("BinaryKeyUtil._BooleanListToBinaryKey booleanList length[%d] isnt equal to digits[%d]", #booleanList, binaryData.digits))
  local binaryKey = ""
  for i = 1, #booleanList do
    binaryKey = binaryKey .. (booleanList[i] and "1" or "0")
  end
  return binaryKey
end

-- Original source @BinaryKeyUtil.lua, lines 254-268.
-- First live path: PRIMARY._G[string:BinaryKeyUtil][string:_BinaryKeyToBooleanList]
BinaryKeyUtil.BinaryKeyUtil_BinaryKeyToBooleanList = function(binaryData, binaryKey)
  assertlog(binaryKey, "BinaryKeyToBooleanList: binaryKey cannot be nil")
  assertlog(binaryKey and string.len(binaryKey) == binaryData.digits, string.format("BinaryKeyUtil._UpdateByBinaryKey binaryKey length[%d] isnt equal to digits[%d]", string.len(binaryKey), binaryData.digits))
  assertlog(string.match(binaryKey, "^[01]+$"), "BinaryKeyToBooleanList: binaryKey should only contain 0 and 1")
  local booleanList = {}
  for i = 1, string.len(binaryKey) do
    booleanList[i] = string.sub(binaryKey, i, i) == "1"
  end
  return booleanList
end

return BinaryKeyUtil
