-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine .
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Actor.ActorManager
-- Debug sources: @ActorManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ActorManager = {}

-- Original source @ActorManager.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Actor.ActorManager][string:Ctor]
ActorManager.Ctor = function(self)
  self._existObject = {}
  self._onDestroyed = {}
end

-- Original source @ActorManager.lua, lines 27-35.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Actor.ActorManager][string:BindActor]
ActorManager.BindActor = function(self, inscpp, classpath)
  self._existObject[classpath] = self._existObject[classpath] or {}
  if not self._existObject[classpath][inscpp] then
    local ins = require(classpath):NewOn(inscpp)
    self._existObject[classpath][inscpp] = ins
  end
  return self._existObject[classpath][inscpp]
end

-- Original source @ActorManager.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Actor.ActorManager][string:CtorCpp]
ActorManager.CtorCpp = function(self, inscpp, classpath, ...)
  if self._existObject[classpath] and self._existObject[classpath][inscpp] then
    return
  end
  local class = require(classpath)
  local luains = self:BindActor(inscpp, classpath)
  class:CtorFromCpp(luains, ...)
end

-- Original source @ActorManager.lua, lines 44-52.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Actor.ActorManager][string:CallLuaInsFunc]
ActorManager.CallLuaInsFunc = function(self, inscpp, classpath, functionName, ...)
  local luains = self:BindActor(inscpp, classpath)
  if not self._onDestroyed[inscpp] then
    self._onDestroyed[inscpp] = inscpp.OnDestroyed
    local f = CreateCallBack(self.DestroyActor, self)
    self._onDestroyed[inscpp]:Add(f)
  end
  return luains[functionName](luains, ...)
end

-- Original source @ActorManager.lua, lines 54-63.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Actor.ActorManager][string:DestroyActor]
ActorManager.DestroyActor = function(self, ins)
  local inscpp = ins
  if type(ins) == "table" then
    inscpp = ins.__cppinst
  end
  for k, v in pairs(self._existObject) do
    v[inscpp] = nil
  end
  self._onDestroyed[inscpp] = nil
end

-- Original source @ActorManager.lua, lines 65-71.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Actor.ActorManager][string:GetIns]
ActorManager.GetIns = function(self, inscpp, classpath)
  if classpath then
    return self:BindActor(inscpp, classpath)
  else
    return inscpp
  end
end

-- Original source @ActorManager.lua, lines 73-86.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Actor.ActorManager][string:Reset]
ActorManager.Reset = function(self)
  local actorToDelete = {}
  for Actor in pairs(LuaActor.LevelActors) do
    local ActorWorld = ULuautils.GetActorWorld(Actor)
    if not ActorWorld or ActorWorld == GetWorld() then
      table.insert(actorToDelete, Actor)
    end
  end
  for i, Actor in ipairs(actorToDelete) do
    Actor:Release()
    LuaActor.LevelActors[Actor] = nil
  end
  actorToDelete = nil
end

-- Original source @ActorManager.lua, lines 89-93.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Actor.ActorManager][string:OnGameFlowChangeLeave]
ActorManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  if not GF_CheckIsLoadingFlowType(gameFlowType) then
    self:Reset()
  end
end

-- Original source @ActorManager.lua, lines 96-97.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Actor.ActorManager][string:OnGameFlowChangeEnter]
ActorManager.OnGameFlowChangeEnter = function(self, gameFlowType)
end

-- Original source @ActorManager.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Actor.ActorManager][string:OnPostManagerCleanUp]
ActorManager.OnPostManagerCleanUp = function(self)
  self:Reset()
end

return ActorManager
