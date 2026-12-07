-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.JumpRouteStruct.JumpRouteInfo
-- Debug source: @JumpRouteInfo.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/JumpRouteStruct/JumpRouteInfo.lua
-- Native chunk: module_bytecode/000090_JumpRouteInfo.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local JumpRouteInfo = class("JumpRouteInfo", LuaObject)

function JumpRouteInfo:Ctor(inRewardId, inJumpID, inJumpParams, inJumpTips, InJumpBtnTxt, inIsValidJump, inValidReason)
  self._RewardId = inRewardId
  self._JumpID = inJumpID
  self._JumpParams = inJumpParams
  self._JumpTips = inJumpTips
  self._JumpBtnTxt = InJumpBtnTxt
  self._IsValidJump = inIsValidJump
  self._InValidReason = inValidReason
end

function JumpRouteInfo:GetReawrdId()
  return self._RewardId
end

function JumpRouteInfo:GetJumpID()
  return self._JumpID
end

function JumpRouteInfo:GetJumpParams()
  return self._JumpParams
end

function JumpRouteInfo:GetJumpTips()
  return self._JumpTips
end

function JumpRouteInfo:GetJumpBtnTxt()
  return self._JumpBtnTxt
end

function JumpRouteInfo:IsValidJump()
  return self._IsValidJump, self._InValidReason
end

function JumpRouteInfo:ToString()
  return string.format("JumpRouteInfo: RewardId=%s, JumpID=%s, JumpParams=%s, JumpTips=%s, IsValid=%s ,InValidReason=%s", tostring(self._RewardId), tostring(self._JumpID), tostring(self._JumpParams), tostring(self._JumpTips), tostring(self._IsValidJump), tostring(self._InValidReason))
end

return JumpRouteInfo
