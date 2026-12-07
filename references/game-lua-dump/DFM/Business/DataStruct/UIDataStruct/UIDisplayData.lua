-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.UIDataStruct.UIDisplayData
-- Debug source: @UIDisplayData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/UIDataStruct/UIDisplayData.lua
-- Native chunk: module_bytecode/000122_UIDisplayData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local UIDisplayData = class("UIDisplayData", LuaObject)

function UIDisplayData:Ctor(inWidget, fcontrolFunc, controlFuncCaller, updateEvt)
  if fcontrolFunc then
    self._controlCallback = SafeCallBack(fcontrolFunc, controlFuncCaller)
  end
  if updateEvt then
    self._updateEvt = makeweak(updateEvt)
  end
  if inWidget then
    self:BindWidget(inWidget)
  end
end

function UIDisplayData:ShouldDisplay()
  if self._controlCallback then
    return self._controlCallback()
  end
  return true
end

function UIDisplayData:UpdateWidgetState()
  if self._widget then
    local widget = getfromweak(self._widget)
    if widget then
      if self:ShouldDisplay() then
        widget:Show()
      else
        widget:Hide()
      end
    end
  end
end

function UIDisplayData:_AddEventListeners()
  if self._updateEvt then
    local updateEvt = getfromweak(self._updateEvt)
    if updateEvt then
      self:AddLuaEvent(updateEvt, self.UpdateWidgetState, self)
    end
  end
end

function UIDisplayData:_RemoveEventListeners()
  self:RemoveAllLuaEvent()
  self._updateEvt = nil
end

function UIDisplayData:BindWidget(inWidget)
  self._widget = makeweak(inWidget)
  self:_AddEventListeners()
  self:UpdateWidgetState()
end

function UIDisplayData:UnbindWidget()
  if self._widget then
    local widget = getfromweak(self._widget)
    if widget then
    end
  end
  self._widget = nil
end

function UIDisplayData:Destroy()
  self:UnbindWidget()
  self:_RemoveEventListeners()
end

return UIDisplayData
