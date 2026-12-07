-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.CommonSelectBtnBase
-- Debug sources: @CommonSelectBtnBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonSelectBtnBase = {}

-- Original source @CommonSelectBtnBase.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonSelectBtnBase][string:Ctor]
CommonSelectBtnBase.Ctor = function(self)
  self._bSelect = false
  self._childHandle = nil
end

-- Original source @CommonSelectBtnBase.lua, lines 17-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonSelectBtnBase][string:OnInitExtraData]
CommonSelectBtnBase.OnInitExtraData = function(self)
end

-- Original source @CommonSelectBtnBase.lua, lines 20-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonSelectBtnBase][string:SetSelectState]
CommonSelectBtnBase.SetSelectState = function(self, state)
  if self.BpSetSelectState then
    self:BpSetSelectState(state)
  end
  self._bSelect = state
  if state == false then
    self._childHandle = nil
  end
end

-- Original source @CommonSelectBtnBase.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonSelectBtnBase][string:GetSelectState]
CommonSelectBtnBase.GetSelectState = function(self)
  return self._bSelect
end

-- Original source @CommonSelectBtnBase.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonSelectBtnBase][string:GetChildHandle]
CommonSelectBtnBase.GetChildHandle = function(self)
  return self._childHandle
end

-- Original source @CommonSelectBtnBase.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.CommonSelectBtnBase][string:SetChildHandle]
CommonSelectBtnBase.SetChildHandle = function(self, childHandle)
  self._childHandle = childHandle
end

return CommonSelectBtnBase
