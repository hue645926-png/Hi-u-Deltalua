-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Agent.InputBindingAgent
-- Debug source: @InputBindingAgent.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Agent/InputBindingAgent.lua
-- Native chunk: module_bytecode/000020_InputBindingAgent.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local InjectionAgentBase = require("DFM.Business.DataStruct.Common.Agent.InjectionAgentBase")
local InputBindingAgent = class("InputBindingAgent", InjectionAgentBase)
local Table = require("DFM.Business.DataStruct.Common.Base.Table")
local Sort = require("DFM.Business.DataStruct.Common.Base.Sort")
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local UGPInputDelegates = import("GPInputDelegates")
local EGPInputType = import("EGPInputType")
InputBindingAgent.EGPInputType = EGPInputType

function InputBindingAgent:Ctor(...)
  self:Init(...)
end

function InputBindingAgent:AgentType()
  return "InputBindingAgent"
end

function InputBindingAgent:DestroyAgent()
  self:ClearAll()
  InjectionAgentBase.DestroyAgent(self)
end

function InputBindingAgent:GetInjectionList()
  return {
    AddInputSummary = "AddSummary",
    AddInputAction = "AddBinding",
    ActivateBinding = "Activate",
    DeactivateBinding = "Deactivate",
    DeactivateAllBindings = "DeactivateAll",
    RemoveBinding = "Remove",
    UpdateBottomBar = "UpdateBottomBar",
    ClearAllBindings = "ClearAll",
    BindInputTypeChange = "BindInputTypeChangeCallback"
  }
end

function InputBindingAgent.New(owner, bDisableInjection)
  return InputBindingAgent:NewIns(owner, bDisableInjection)
end

function InputBindingAgent:Init(owner, bDisableInjection)
  self._owner = owner
  self._summaryItems = {}
  self._bindingItems = {}
  self._activeSummaryItems = {}
  self._activeBindingHandles = {}
  self._summaryOrderMap = {}
end

function InputBindingAgent:AddSummary(id, item, bIsDisabled, bUpdateBottomBar)
  if not IsHD() then
    return
  end
  if bUpdateBottomBar == nil then
    bUpdateBottomBar = not bIsDisabled
  end
  self:Remove(id, bUpdateBottomBar)
  self._summaryItems[id] = item
  if not bIsDisabled then
    self:Activate(id, bUpdateBottomBar)
  end
end

function InputBindingAgent:AddBinding(id, bindingData, bIsDisabled, bUpdateBottomBar)
  if not IsHD() then
    return
  end
  if bUpdateBottomBar == nil then
    bUpdateBottomBar = not bIsDisabled
  end
  self:Remove(id, bUpdateBottomBar)
  self._bindingItems[id] = bindingData
  if not bIsDisabled then
    self:Activate(id, bUpdateBottomBar)
  end
end

function InputBindingAgent:GetSummaryConfig(id)
  if self._summaryItems[id] then
    return self._summaryItems[id]
  end
end

function InputBindingAgent:GetBindingConfig(id)
  if self._bindingItems[id] then
    return self._bindingItems[id]
  end
end

function InputBindingAgent:Activate(id, bUpdateBottomBar)
  if not IsHD() then
    return
  end
  if self._bindingItems[id] then
    self:_RemoveActualBinding(id)
    self:_AddActualBinding(id)
  elseif self._summaryItems[id] then
    self._activeSummaryItems[id] = self._summaryItems[id]
    if bUpdateBottomBar ~= false then
      self:UpdateBottomBar()
    end
  end
end

function InputBindingAgent:SetSummaryOrder(idList)
  if not IsHD() then
    return
  end
  for i, id in ipairs(idList) do
    self._summaryOrderMap[id] = i
  end
end

function InputBindingAgent:ClearSummaryOrder()
  self._summaryOrderMap = {}
end

function InputBindingAgent:Deactivate(id, bUpdateBottomBar)
  if not IsHD() then
    return
  end
  if self._activeBindingHandles[id] then
    self._owner:RemoveInputActionBinding(self._activeBindingHandles[id])
  elseif self._activeSummaryItems[id] then
    self._activeSummaryItems[id] = nil
    if bUpdateBottomBar then
      self:UpdateBottomBar()
    end
  end
end

function InputBindingAgent:DeactivateAll()
  if not IsHD() then
    return
  end
  self._activeSummaryItems = {}
  self:UpdateBottomBar()
  for id, handle in pairs(self._activeBindingHandles) do
    self._owner:RemoveInputActionBinding(handle)
  end
  self._activeBindingHandles = {}
end

function InputBindingAgent:Remove(id, bUpdateBottomBar)
  if not IsHD() then
    return
  end
  self:Deactivate(id, bUpdateBottomBar)
  if self._bindingItems[id] then
    self._bindingItems[id] = nil
  end
  if self._summaryItems[id] then
    self._summaryItems[id] = nil
  end
end

function InputBindingAgent:ClearAll()
  if not IsHD() then
    return
  end
  self:DeactivateAll()
  self._summaryItems = {}
  self._bindingItems = {}
end

function InputBindingAgent:UpdateBottomBar()
  if not IsHD() then
    return
  end
  local activeItems = Table.ToList(self._activeSummaryItems)
  if next(self._summaryOrderMap) then
    activeItems = Sort.SortBy(activeItems, function(x)
      return self._summaryOrderMap[x] or 99999
    end, table.sort, nil, true)
  end
  Module.CommonBar:SetBottomBarInputSummaryList(activeItems, false)
end

function InputBindingAgent:_RemoveActualBinding(id)
  if not IsHD() then
    return
  end
  if self._activeBindingHandles[id] then
    self._owner:RemoveInputActionBinding(self._activeBindingHandles[id])
    self._activeBindingHandles[id] = nil
  end
end

function InputBindingAgent:_AddActualBinding(id)
  if not IsHD() then
    return
  end
  local bindingData = self._bindingItems[id]
  if bindingData.isAxis then
    self._activeBindingHandles[id] = self._owner:AddAxisInputActionBinding(bindingData.actionName, bindingData.callback, bindingData.caller, bindingData.displayPriority or EDisplayInputActionPriority.UI_Stack)
  else
    self._activeBindingHandles[id] = self._owner:AddInputActionBinding(bindingData.actionName, bindingData.inputEvent or EInputEvent.IE_Pressed, bindingData.callback, bindingData.caller, bindingData.displayPriority or EDisplayInputActionPriority.UI_Stack)
  end
end

function InputBindingAgent:BindInputTypeChangeCallback(bInvokeNow, callback)
  if not IsHD() then
    return
  end
  if self._inputTypeChangedEventHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._inputTypeChangedEventHandle)
    self._inputTypeChangedEventHandle = nil
  end
  if not callback then
    return
  end
  self._inputTypeChangedEventHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(function(_owner, _self, inputType)
    _self:_OnInputTypeChanged(inputType)
  end, self._owner, self))
  self._inputTypeChangeCallback = callback
  if bInvokeNow then
    callback(self:GetInputType())
  end
end

function InputBindingAgent:_OnInputTypeChanged(inputType)
  self._inputTypeChangeCallback(inputType)
end

function InputBindingAgent:GetInputType()
  return WidgetUtil.GetCurrentInputType()
end

return InputBindingAgent
