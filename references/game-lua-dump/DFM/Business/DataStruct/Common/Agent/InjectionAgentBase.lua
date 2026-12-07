-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Agent.InjectionAgentBase
-- Debug source: @InjectionAgentBase.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Agent/InjectionAgentBase.lua
-- Native chunk: module_bytecode/000019_InjectionAgentBase.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local InjectionAgentBase = class("AgentBase", LuaObject)

function InjectionAgentBase:Ctor(owner, bDisableInjection)
  self._weakOwner = makeweak(owner)
  owner.__agents = owner.__agents or {}
  assert(owner.__agents[self:AgentType()] == nil, "Owner already has this type of Agent: " .. tostring(self:AgentType()))
  owner.__agents[self:AgentType()] = self
  if not bDisableInjection then
    self:DoInjection()
  end
end

function InjectionAgentBase:AgentType()
  assert(false, "You've created an AgentBase instance. This is an abstract class for Agents.")
  return "UnknownAgentType"
end

function InjectionAgentBase:DestroyAgent()
  local owner = getfromweak(self._weakOwner)
  if not owner then
    return
  end
  local injectionList = self:GetInjectionList()
  for agentFuncName, ownerInjectionName in pairs(injectionList) do
    owner[ownerInjectionName] = nil
  end
end

function InjectionAgentBase:GetInjectionList()
  return {}
end

function InjectionAgentBase.GetAgent(owner, agentType)
  return owner and owner.__agents and owner.__agents[agentType]
end

function InjectionAgentBase.GetAgentChecked(owner, agentType)
  local agent = InjectionAgentBase.GetAgent(owner, agentType)
  if not agent then
    assert(false, "Failed to find Agent=" .. agentType .. " within Owner=" .. tostring(owner))
  end
  return agent
end

function InjectionAgentBase.AgentCall(owner, agentType, agentFuncName, ...)
  local agent = InjectionAgentBase.GetAgentChecked(owner, agentType)
  assert(agent[agentFuncName], "Function " .. agentFuncName .. " is not present in agent " .. agentType .. " " .. tostring(agent))
  return agent[agentFuncName](agent, ...)
end

function InjectionAgentBase:DoInjection()
  local owner = getfromweak(self._weakOwner)
  local injectionList = self:GetInjectionList()
  local myAgentType = self:AgentType()
  for ownerInjectionName, agentFuncName in pairs(injectionList) do
    owner[ownerInjectionName] = function(owner, ...)
      return InjectionAgentBase.AgentCall(owner, myAgentType, agentFuncName, ...)
    end
  end
end

function InjectionAgentBase:Owner()
  return getfromweak(self._weakOwner)
end

return InjectionAgentBase
