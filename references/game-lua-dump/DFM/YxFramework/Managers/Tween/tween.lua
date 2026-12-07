-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Tween.tween
-- Debug sources: @tween.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local tween = {}

-- Original source @tween.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inQuad].<upvalue:pow>
tween.easing_inQuad = function(x, y)
  return x ^ y
end

-- Original source @tween.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:linear]
tween.easing_linear = function(t, b, c, d)
  return c * t / d + b
end

-- Original source @tween.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inQuad]
tween.easing_inQuad__L57_59 = function(t, b, c, d)
  return c * pow(t / d, 2) + b
end

-- Original source @tween.lua, lines 60-63.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outQuad]
tween.easing_outQuad = function(t, b, c, d)
  t = t / d
  return -c * t * (t - 2) + b
end

-- Original source @tween.lua, lines 64-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inOutQuad]
tween.easing_inOutQuad = function(t, b, c, d)
  t = t / d * 2
  if t < 1 then
    return c / 2 * pow(t, 2) + b
  end
  return -c / 2 * ((t - 1) * (t - 3) - 1) + b
end

-- Original source @tween.lua, lines 71-76.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outInQuad]
tween.easing_outInQuad = function(t, b, c, d)
  if t < d / 2 then
    return outQuad(t * 2, b, c / 2, d)
  end
  return inQuad(t * 2 - d, b + c / 2, c / 2, d)
end

-- Original source @tween.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inCubic]
tween.easing_inCubic = function(t, b, c, d)
  return c * pow(t / d, 3) + b
end

-- Original source @tween.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outCubic]
tween.easing_outCubic = function(t, b, c, d)
  return c * (pow(t / d - 1, 3) + 1) + b
end

-- Original source @tween.lua, lines 85-92.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inOutCubic]
tween.easing_inOutCubic = function(t, b, c, d)
  t = t / d * 2
  if t < 1 then
    return c / 2 * t * t * t + b
  end
  t = t - 2
  return c / 2 * (t * t * t + 2) + b
end

-- Original source @tween.lua, lines 93-98.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outInCubic]
tween.easing_outInCubic = function(t, b, c, d)
  if t < d / 2 then
    return outCubic(t * 2, b, c / 2, d)
  end
  return inCubic(t * 2 - d, b + c / 2, c / 2, d)
end

-- Original source @tween.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inQuart]
tween.easing_inQuart = function(t, b, c, d)
  return c * pow(t / d, 4) + b
end

-- Original source @tween.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outQuart]
tween.easing_outQuart = function(t, b, c, d)
  return -c * (pow(t / d - 1, 4) - 1) + b
end

-- Original source @tween.lua, lines 107-113.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inOutQuart]
tween.easing_inOutQuart = function(t, b, c, d)
  t = t / d * 2
  if t < 1 then
    return c / 2 * pow(t, 4) + b
  end
  return -c / 2 * (pow(t - 2, 4) - 2) + b
end

-- Original source @tween.lua, lines 114-119.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outInQuart]
tween.easing_outInQuart = function(t, b, c, d)
  if t < d / 2 then
    return outQuart(t * 2, b, c / 2, d)
  end
  return inQuart(t * 2 - d, b + c / 2, c / 2, d)
end

-- Original source @tween.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inQuint]
tween.easing_inQuint = function(t, b, c, d)
  return c * pow(t / d, 5) + b
end

-- Original source @tween.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outQuint]
tween.easing_outQuint = function(t, b, c, d)
  return c * (pow(t / d - 1, 5) + 1) + b
end

-- Original source @tween.lua, lines 128-134.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inOutQuint]
tween.easing_inOutQuint = function(t, b, c, d)
  t = t / d * 2
  if t < 1 then
    return c / 2 * pow(t, 5) + b
  end
  return c / 2 * (pow(t - 2, 5) + 2) + b
end

-- Original source @tween.lua, lines 135-140.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outInQuint]
tween.easing_outInQuint = function(t, b, c, d)
  if t < d / 2 then
    return outQuint(t * 2, b, c / 2, d)
  end
  return inQuint(t * 2 - d, b + c / 2, c / 2, d)
end

-- Original source @tween.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inSine]
tween.easing_inSine = function(t, b, c, d)
  return -c * cos(t / d * (pi / 2)) + c + b
end

-- Original source @tween.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outSine]
tween.easing_outSine = function(t, b, c, d)
  return c * sin(t / d * (pi / 2)) + b
end

-- Original source @tween.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inOutSine]
tween.easing_inOutSine = function(t, b, c, d)
  return -c / 2 * (cos(pi * t / d) - 1) + b
end

-- Original source @tween.lua, lines 152-157.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outInSine]
tween.easing_outInSine = function(t, b, c, d)
  if t < d / 2 then
    return outSine(t * 2, b, c / 2, d)
  end
  return inSine(t * 2 - d, b + c / 2, c / 2, d)
end

-- Original source @tween.lua, lines 160-165.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inExpo]
tween.easing_inExpo = function(t, b, c, d)
  if t == 0 then
    return b
  end
  return c * pow(2, 10 * (t / d - 1)) + b - c * 0.001
end

-- Original source @tween.lua, lines 166-171.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outExpo]
tween.easing_outExpo = function(t, b, c, d)
  if t == d then
    return b + c
  end
  return c * 1.001 * (-pow(2, -10 * t / d) + 1) + b
end

-- Original source @tween.lua, lines 172-184.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inOutExpo]
tween.easing_inOutExpo = function(t, b, c, d)
  if t == 0 then
    return b
  end
  if t == d then
    return b + c
  end
  t = t / d * 2
  if t < 1 then
    return c / 2 * pow(2, 10 * (t - 1)) + b - c * 5.0E-4
  end
  return c / 2 * 1.0005 * (-pow(2, -10 * (t - 1)) + 2) + b
end

-- Original source @tween.lua, lines 185-190.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outInExpo]
tween.easing_outInExpo = function(t, b, c, d)
  if t < d / 2 then
    return outExpo(t * 2, b, c / 2, d)
  end
  return inExpo(t * 2 - d, b + c / 2, c / 2, d)
end

-- Original source @tween.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inCirc]
tween.easing_inCirc = function(t, b, c, d)
  return -c * (sqrt(1 - pow(t / d, 2)) - 1) + b
end

-- Original source @tween.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outCirc]
tween.easing_outCirc = function(t, b, c, d)
  return c * sqrt(1 - pow(t / d - 1, 2)) + b
end

-- Original source @tween.lua, lines 199-206.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inOutCirc]
tween.easing_inOutCirc = function(t, b, c, d)
  t = t / d * 2
  if t < 1 then
    return -c / 2 * (sqrt(1 - t * t) - 1) + b
  end
  t = t - 2
  return c / 2 * (sqrt(1 - t * t) + 1) + b
end

-- Original source @tween.lua, lines 207-212.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outInCirc]
tween.easing_outInCirc = function(t, b, c, d)
  if t < d / 2 then
    return outCirc(t * 2, b, c / 2, d)
  end
  return inCirc(t * 2 - d, b + c / 2, c / 2, d)
end

-- Original source @tween.lua, lines 215-221.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inOutElastic].<upvalue:calculatePAS>
tween.easing_inOutElastic = function(p, a, c, d)
  p, a = p or d * 0.3, a or 0
  if a < abs(c) then
    return p, c, p / 4
  end
  return p, a, p / (2 * pi) * asin(c / a)
end

-- Original source @tween.lua, lines 222-234.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inElastic]
tween.easing_inElastic = function(t, b, c, d, a, p)
  local s
  if t == 0 then
    return b
  end
  t = t / d
  if t == 1 then
    return b + c
  end
  p, a, s = calculatePAS(p, a, c, d)
  t = t - 1
  return -(a * pow(2, 10 * t) * sin((t * d - s) * (2 * pi) / p)) + b
end

-- Original source @tween.lua, lines 235-246.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outElastic]
tween.easing_outElastic = function(t, b, c, d, a, p)
  local s
  if t == 0 then
    return b
  end
  t = t / d
  if t == 1 then
    return b + c
  end
  p, a, s = calculatePAS(p, a, c, d)
  return a * pow(2, -10 * t) * sin((t * d - s) * (2 * pi) / p) + c + b
end

-- Original source @tween.lua, lines 247-262.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inOutElastic]
tween.easing_inOutElastic__L247_262 = function(t, b, c, d, a, p)
  local s
  if t == 0 then
    return b
  end
  t = t / d * 2
  if t == 2 then
    return b + c
  end
  p, a, s = calculatePAS(p, a, c, d)
  t = t - 1
  if t < 0 then
    return -0.5 * (a * pow(2, 10 * t) * sin((t * d - s) * (2 * pi) / p)) + b
  end
  return a * pow(2, -10 * t) * sin((t * d - s) * (2 * pi) / p) * 0.5 + c + b
end

-- Original source @tween.lua, lines 263-268.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outInElastic]
tween.easing_outInElastic = function(t, b, c, d, a, p)
  if t < d / 2 then
    return outElastic(t * 2, b, c / 2, d, a, p)
  end
  return inElastic(t * 2 - d, b + c / 2, c / 2, d, a, p)
end

-- Original source @tween.lua, lines 271-275.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inBack]
tween.easing_inBack = function(t, b, c, d, s)
  s = s or 1.70158
  t = t / d
  return c * t * t * ((s + 1) * t - s) + b
end

-- Original source @tween.lua, lines 276-280.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outBack]
tween.easing_outBack = function(t, b, c, d, s)
  s = s or 1.70158
  t = t / d - 1
  return c * (t * t * ((s + 1) * t + s) + 1) + b
end

-- Original source @tween.lua, lines 281-289.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inOutBack]
tween.easing_inOutBack = function(t, b, c, d, s)
  s = (s or 1.70158) * 1.525
  t = t / d * 2
  if t < 1 then
    return c / 2 * (t * t * ((s + 1) * t - s)) + b
  end
  t = t - 2
  return c / 2 * (t * t * ((s + 1) * t + s) + 2) + b
end

-- Original source @tween.lua, lines 290-295.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outInBack]
tween.easing_outInBack = function(t, b, c, d, s)
  if t < d / 2 then
    return outBack(t * 2, b, c / 2, d, s)
  end
  return inBack(t * 2 - d, b + c / 2, c / 2, d, s)
end

-- Original source @tween.lua, lines 298-312.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outBounce]
tween.easing_outBounce = function(t, b, c, d)
  t = t / d
  if t < 0.36363636363636365 then
    return c * (7.5625 * t * t) + b
  end
  if t < 0.7272727272727273 then
    t = t - 0.5454545454545454
    return c * (7.5625 * t * t + 0.75) + b
  elseif t < 0.9090909090909091 then
    t = t - 0.8181818181818182
    return c * (7.5625 * t * t + 0.9375) + b
  end
  t = t - 0.9545454545454546
  return c * (7.5625 * t * t + 0.984375) + b
end

-- Original source @tween.lua, lines 313-315.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inBounce]
tween.easing_inBounce = function(t, b, c, d)
  return c - outBounce(d - t, 0, c, d) + b
end

-- Original source @tween.lua, lines 316-321.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:inOutBounce]
tween.easing_inOutBounce = function(t, b, c, d)
  if t < d / 2 then
    return inBounce(t * 2, 0, c, d) * 0.5 + b
  end
  return outBounce(t * 2 - d, 0, c, d) * 0.5 + c * 0.5 + b
end

-- Original source @tween.lua, lines 322-327.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:easing][string:outInBounce]
tween.easing_outInBounce = function(t, b, c, d)
  if t < d / 2 then
    return outBounce(t * 2, b, c / 2, d)
  end
  return inBounce(t * 2 - d, b + c / 2, c / 2, d)
end

-- Original source @tween.lua, lines 375-389.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:checkNewParams>.<upvalue:checkSubjectAndTargetRecursively>.<upvalue:copyTables>
tween.new = function(destination, keysTable, valuesTable)
  valuesTable = valuesTable or keysTable
  local mt = getmetatable(keysTable)
  if mt and getmetatable(destination) == nil then
    setmetatable(destination, mt)
  end
  for k, v in pairs(keysTable) do
    if type(v) == "table" then
      destination[k] = copyTables({}, v, valuesTable[k])
    else
      destination[k] = valuesTable[k]
    end
  end
  return destination
end

-- Original source @tween.lua, lines 391-411.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:checkNewParams>.<upvalue:checkSubjectAndTargetRecursively>
tween.new__L391_411 = function(subject, target, path)
  path = path or {}
  local targetType, newPath
  for k, targetValue in pairs(target) do
    targetType, newPath = type(targetValue), copyTables({}, path)
    table.insert(newPath, tostring(k))
    if targetType == "number" then
      assert(type(subject[k]) == "number", "Parameter '" .. table.concat(newPath, "/") .. "' is missing from subject or isn't a number")
    elseif targetType == "table" then
      checkSubjectAndTargetRecursively(subject[k], targetValue, newPath)
    else
      assert(targetType == "number", "Parameter '" .. table.concat(newPath, "/") .. "' must be a number or table of numbers")
    end
  end
end

-- Original source @tween.lua, lines 413-426.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:checkNewParams>
tween.new__L413_426 = function(duration, subject, target, easing)
  assert(type(duration) == "number" and 0 < duration, "duration must be a positive number. Was " .. tostring(duration))
  local tsubject = type(subject)
  assert(tsubject == "table" or tsubject == "userdata", "subject must be a table or userdata. Was " .. tostring(subject))
  assert(type(target) == "table", "target must be a table. Was " .. tostring(target))
  assert(type(easing) == "function", "easing must be a function. Was " .. tostring(easing))
  checkSubjectAndTargetRecursively(subject, target)
end

-- Original source @tween.lua, lines 428-438.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:getEasingFunction>
tween.new__L428_438 = function(easing)
  easing = easing or "linear"
  if type(easing) == "string" then
    local name = easing
    easing = tween.easing[name]
    if type(easing) ~= "function" then
      error("The easing function name '" .. name .. "' is invalid")
    end
  end
  return easing
end

-- Original source @tween.lua, lines 440-450.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:Tween_mt>[string:__index][string:set].<upvalue:performEasingOnSubject>
tween.new_index_set = function(subject, target, initial, clock, duration, easing)
  local t, b, c, d
  for k, v in pairs(target) do
    if type(v) == "table" then
      performEasingOnSubject(subject[k], v, initial[k], clock, duration, easing)
    else
      t, b, c, d = clock, initial[k], v - initial[k], duration
      subject[k] = easing(t, b, c, d)
    end
  end
end

-- Original source @tween.lua, lines 457-478.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:Tween_mt>[string:__index][string:set]
tween.new_index_set__L457_478 = function(self, clock)
  assert(type(clock) == "number", "clock must be a positive number or 0")
  self.initial = self.initial or copyTables({}, self.target, self.subject)
  self.clock = clock
  if self.clock <= 0 then
    self.clock = 0
    copyTables(self.subject, self.initial)
  elseif self.clock >= self.duration then
    self.clock = self.duration
    copyTables(self.subject, self.target)
    if self.bYieldCall and self.tweenCoHandle then
      self.tweenCoHandle:Resume()
    end
  else
    performEasingOnSubject(self.subject, self.target, self.initial, self.clock, self.duration, self.easing)
  end
  self._bFinish = self.clock >= self.duration
  return self._bFinish
end

-- Original source @tween.lua, lines 480-482.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:Tween_mt>[string:__index][string:reset]
tween.new_index_reset = function(self)
  return self:set(0)
end

-- Original source @tween.lua, lines 484-486.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:Tween_mt>[string:__index][string:cancel]
tween.new_index_cancel = function(self)
  self.isCancel = true
end

-- Original source @tween.lua, lines 488-498.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:Tween_mt>[string:__index][string:update]
tween.new_index_update = function(self, dt)
  assert(type(dt) == "number", "dt must be a number")
  local ret = self:set(self.clock + dt)
  if self.callback then
    self.callback(self.ins, self)
  end
  return ret
end

-- Original source @tween.lua, lines 500-503.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:Tween_mt>[string:__index][string:OnUpdate]
tween.new_index_OnUpdate = function(self, ins, callback)
  self.callback = callback
  self.ins = ins
end

-- Original source @tween.lua, lines 505-514.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:Tween_mt>[string:__index][string:YieldCall]
tween.new_index_YieldCall = function(self, ins, callback)
  self:OnUpdate(ins, callback)
  local handle = Facade.CoroutineManager:GetHandle()
  if handle and handle:IsValid() then
    self.tweenCoHandle = handle
    self.bYieldCall = true
    return self.tweenCoHandle:Yield()
  end
end

-- Original source @tween.lua, lines 516-518.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new].<upvalue:Tween_mt>[string:__index][string:IsFinish]
tween.new_index_IsFinish = function(self)
  return self._bFinish or self.isCancel
end

-- Original source @tween.lua, lines 522-536.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Tween.tween][string:new]
tween.new__L522_536 = function(duration, subject, target, easing)
  easing = getEasingFunction(easing)
  checkNewParams(duration, subject, target, easing)
  return setmetatable({
    duration = duration,
    subject = subject,
    target = target,
    easing = easing,
    clock = 0,
    isCancel = false
  }, Tween_mt)
end

return tween
