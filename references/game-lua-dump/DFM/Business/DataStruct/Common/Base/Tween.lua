-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.Tween
-- Debug source: @Tween.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/Tween.lua
-- Native chunk: module_bytecode/000040_Tween.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local Deep = require("DFM.Business.DataStruct.Common.Base.Deep")
local Tween = {}

function Tween.Lerp(a, b, ratio)
  ratio = math.clamp(ratio, 0, 1)
  return ratio * b + (1 - ratio) * a
end

function Tween.Exp(a, b, exp, ratio)
  local r = ratio ^ exp
  return Tween.Lerp(a, b, r)
end

function Tween.EaseOut(a, b, ratio)
  local r = 1 - math.exp(-6 * ratio)
  return Tween.Lerp(a, b, r)
end

function Tween.EaseIn(a, b, ratio)
  local r = math.exp(6 * (ratio - 1))
  return Tween.Lerp(a, b, r)
end

function Tween.ToMultiInterpolateFunc(interpolateFunc)
  return function(a, b, ratio)
    local result = Deep.DeepCopy(a, 1)
    for k in pairs(result) do
      if type(result[k]) == "number" and type(b[k]) == "number" then
        result[k] = interpolateFunc(result[k], b[k], ratio)
      end
    end
    return result
  end
end

function Tween.StartProceduralAnim(proceduralAnim)
  local obj = {
    animObj = proceduralAnim,
    t = 0,
    frames = 0,
    callbackCalled = false
  }
  
  function obj:Update(dt)
    self.t = self.t + dt
    self.frames = self.frames + 1
    if self.frames % 3 == 0 then
      LogUtil.LogInfo("[ProcedualAnim]: t = ", self.t, " frames = ", self.frames)
    end
    self.animObj.updateFunc(self.t)
    if self.t >= self.animObj.length then
      LogUtil.LogInfo("[ProcedualAnim] STOPPED", self.t)
      LuaTickController:Get():RemoveTick(self)
      if self.animObj.callback and not self.callbackCalled then
        self.callbackCalled = true
        self.animObj.callback()
      end
    end
  end
  
  function obj:Terminate(...)
    LuaTickController:Get():RemoveTick(self)
    if self.animObj.callback and not self.callbackCalled then
      self.callbackCalled = true
      self.animObj.callback(...)
    end
  end
  
  LuaTickController:Get():RegisterTick(obj)
  return obj
end

function Tween.CreateProceduralAnim(startParam, endParam, lengthSec, interpolateFunc, paramUpdateFunc, callback)
  local obj = {
    length = lengthSec,
    updateFunc = function(t)
      local param
      if t <= 0 then
        param = startParam
      end
      if t >= lengthSec then
        param = endParam
      end
      pcall(paramUpdateFunc, interpolateFunc(startParam, endParam, t / lengthSec))
    end,
    callback = callback,
    Start = function(self)
      return Tween.StartProceduralAnim(self)
    end
  }
  return obj
end

Tween.Timeline = {}

function Tween.Timeline.New()
  local obj = {}
  setmetatable(obj, {
    __index = Tween.Timeline
  })
  obj:Init()
  return obj
end

function Tween.Timeline:Init()
  self.tracks = {}
  self.eventTrack = {}
  self.length = 0
end

function Tween.Timeline:AddParam(paramName, paramSetter)
  self.tracks[paramName] = {
    setter = paramSetter,
    keyFrames = {}
  }
end

function Tween.Timeline:FindInsertPos(keyFrames, t)
  local prevTime = -1
  for _idx, keyFrame in ipairs(keyFrames) do
    if t < keyFrame.time then
      return _idx
    end
  end
  return 1
end

function Tween.Timeline:FindFrameIndex(keyFrames, t)
  for idx, keyFrame in ipairs(keyFrames) do
    if keyFrame.time == t then
      return idx
    end
  end
end

function Tween.Timeline:AddEvent(t, callback)
  local insertPos = self:FindInsertPos(self.eventTrack, t)
  local frame = {
    time = t,
    paramValue = callback,
    interpolateFunc = nil
  }
  table.insert(self.eventTrack, insertPos, frame)
  if t > self.length then
    self.length = t
  end
  return self
end

function Tween.Timeline:AddParamKey(paramName, t, value, interpolateFunc)
  if not self.tracks[paramName] then
    return
  end
  local frame = {
    time = t,
    paramValue = value,
    interpolateFunc = interpolateFunc
  }
  local replacePos = self:FindFrameIndex(self.tracks[paramName].keyFrames, t)
  if replacePos then
    self.tracks[paramName].keyFrames[replacePos] = frame
  else
    local insertPos = self:FindInsertPos(self.tracks[paramName].keyFrames, t)
    table.insert(self.tracks[paramName].keyFrames, insertPos, frame)
  end
  if t > self.length then
    self.length = t
  end
  return self
end

function Tween.Timeline:Play()
end

return Tween
