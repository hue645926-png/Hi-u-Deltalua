-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UILightWidget.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UILightWidget = {}

-- Original source @UILightWidget.lua, lines 17-26.
-- First live path: PRIMARY._G[string:UIImage][string:NewOn]
UILightWidget.UIImage_NewOn = function(self, inscpp)
  local ins = self:Ins()
  rawset(ins, _cppinstance_str, inscpp)
  return ins
end

-- Original source @UILightWidget.lua, lines 28-30.
-- First live path: PRIMARY._G[string:UIImage][string:PreCppInstRelease]
UILightWidget.UIImage_PreCppInstRelease = function(self)
  CppObject.PreCppInstRelease(self)
end

-- Original source @UILightWidget.lua, lines 32-35.
-- First live path: PRIMARY._G[string:UIImage][string:Release]
UILightWidget.UIImage_Release = function(self)
  LuaObject.Release(self)
  CppObject.Release(self)
end

-- Original source @UILightWidget.lua, lines 37-46.
-- First live path: PRIMARY._G[string:UILightWidget][string:Destroy]
UILightWidget.UILightWidget_Destroy = function(self)
  local cppInst = self:GetCppInst()
  if isvalid(cppInst) and self.RemoveFromParent then
    self:RemoveFromParent()
  else
  end
  rawset(self, "_mapName2Widget", nil)
end

-- Original source @UILightWidget.lua, lines 48-55.
-- First live path: PRIMARY._G[string:UIImage][string:SetCppValue]
UILightWidget.UIImage_SetCppValue = function(self, k, v)
  local cppinst = self[_cppinstance_str]
  if not cppinst then
    logwarning("You are calling CppObject:SetCppValue, but cppinst is null.")
  else
    cppinst[k] = v
  end
end

-- Original source @UILightWidget.lua, lines 58-60.
-- First live path: PRIMARY._G[string:UIImage][string:GetIsIgnoreWorldForceGc]
UILightWidget.UIImage_GetIsIgnoreWorldForceGc = function(self)
  return rawget(self, "_bIgnoreWorldForceGc")
end

-- Original source @UILightWidget.lua, lines 62-64.
-- First live path: PRIMARY._G[string:UIImage][string:SetIsIgnoreWorldForceGc]
UILightWidget.UIImage_SetIsIgnoreWorldForceGc = function(self, bIgnoreWorldForceGc)
  rawset(self, "_bIgnoreWorldForceGc", bIgnoreWorldForceGc)
end

-- Original source @UILightWidget.lua, lines 69-71.
-- First live path: PRIMARY._G[string:UIImage][string:RefreshName2Widget]
UILightWidget.UIImage_RefreshName2Widget = function(self, bIsForce)
  return UIWidgetBase.RefreshName2Widget(self, bIsForce)
end

-- Original source @UILightWidget.lua, lines 73-75.
-- First live path: PRIMARY._G[string:UIImage][string:Wnd]
UILightWidget.UIImage_Wnd = function(self, widgetName, widgetLuaClass, ...)
  return UIWidgetBase.Wnd(self, widgetName, widgetLuaClass, ...)
end

-- Original source @UILightWidget.lua, lines 77-79.
-- First live path: PRIMARY._G[string:UIImage][string:WndOperation]
UILightWidget.UIImage_WndOperation = function(self, widgetName, widgetLuaClass, ...)
  return UIWidgetBase.WndOperation(self, widgetName, widgetLuaClass, ...)
end

-- Original source @UILightWidget.lua, lines 81-83.
-- First live path: PRIMARY._G[string:UIImage][string:ClassWnd]
UILightWidget.UIImage_ClassWnd = function(self, class, widgetLuaClass)
  return UIWidgetBase.ClassWnd(self, class, widgetLuaClass)
end

-- Original source @UILightWidget.lua, lines 85-87.
-- First live path: PRIMARY._G[string:UIImage][string:ClassMultiWnd]
UILightWidget.UIImage_ClassMultiWnd = function(self, class, widgetLuaClass)
  return UIWidgetBase.ClassMultiWnd(self, class, widgetLuaClass)
end

-- Original source @UILightWidget.lua, lines 94-115.
-- First live path: PRIMARY._G[string:UIImage][string:Event]
UILightWidget.UIImage_Event = function(self, delegateName, callback, ins, ...)
  local delegateIns = self[delegateName]
  if not delegateIns then
    logbox("Event: " .. delegateName .. " not exist")
  end
  local wrapCallback = CreateCallBack(callback, ins, ...)
  local insAddFunc = delegateIns.Add
  if insAddFunc then
    insAddFunc(delegateIns, wrapCallback)
    return
  end
  local insBindFunc = delegateIns.Bind
  if insBindFunc then
    insBindFunc(delegateIns, wrapCallback)
    return
  end
end

-- Original source @UILightWidget.lua, lines 117-122.
-- First live path: PRIMARY._G[string:UIImage][string:RemoveEvent]
UILightWidget.UIImage_RemoveEvent = function(self, delegateName)
  local delegateIns = self[delegateName]
  if delegateIns then
    delegateIns:Clear()
  end
end

-- Original source @UILightWidget.lua, lines 124-126.
-- First live path: PRIMARY._G[string:UIImage][string:Collapsed]
UILightWidget.UIImage_Collapsed = function(self)
  self:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @UILightWidget.lua, lines 128-130.
-- First live path: PRIMARY._G[string:UIImage][string:Visible]
UILightWidget.UIImage_Visible = function(self)
  self:SetVisibility(ESlateVisibility.Visible)
end

-- Original source @UILightWidget.lua, lines 132-134.
-- First live path: PRIMARY._G[string:UIImage][string:SelfHitTestInvisible]
UILightWidget.UIImage_SelfHitTestInvisible = function(self)
  self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @UILightWidget.lua, lines 136-138.
-- First live path: PRIMARY._G[string:UIImage][string:HitTestInvisible]
UILightWidget.UIImage_HitTestInvisible = function(self)
  self:SetVisibility(ESlateVisibility.HitTestInvisible)
end

-- Original source @UILightWidget.lua, lines 140-142.
-- First live path: PRIMARY._G[string:UIImage][string:Hidden]
UILightWidget.UIImage_Hidden = function(self)
  self:SetVisibility(ESlateVisibility.Hidden)
end

-- Original source @UILightWidget.lua, lines 147-155.
-- First live path: PRIMARY._G[string:UIImage][string:SetActive]
UILightWidget.UIImage_SetActive = function(self, bActive, activeState, deactiveState)
  local state
  if bActive then
    state = setdefault(activeState, ESlateVisibility.SelfHitTestInvisible)
  else
    state = setdefault(deactiveState, ESlateVisibility.Collapsed)
  end
  self:SetVisibility(state)
end

-- Original source @UILightWidget.lua, lines 158-164.
-- First live path: PRIMARY._G[string:UIImage][string:SetPosition]
UILightWidget.UIImage_SetPosition = function(self, position)
  local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self)
  if isinvalid(slot) then
    return
  end
  slot:SetPosition(position)
end

-- Original source @UILightWidget.lua, lines 167-173.
-- First live path: PRIMARY._G[string:UIImage][string:GetPosition]
UILightWidget.UIImage_GetPosition = function(self)
  local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self)
  if isinvalid(slot) then
    return nil
  end
  return slot:GetPosition()
end

-- Original source @UILightWidget.lua, lines 176-201.
-- First live path: PRIMARY._G[string:UIImage][string:PureClearChildren]
UILightWidget.UIImage_PureClearChildren = function(uContainerWidget)
  local idx = 0
  if isvalid(uContainerWidget) and uContainerWidget.ClearChildren then
    local allChildren = uContainerWidget:GetAllChildren()
    local childPendingClose = {}
    for k, ui in pairs(allChildren) do
      if issubclass(LAI.GetObjectClass(ui), ULuaUIBaseView) then
        table.insert(childPendingClose, ui)
        idx = idx + 1
      end
    end
    if 0 < idx then
      for k, ui in ipairs(childPendingClose) do
        if Facade then
          Facade.UIManager:CloseUI(ui)
        end
      end
      loginfo("放回对象池的[子UI]个数:", uContainerWidget, idx)
    elseif isvalid(uContainerWidget) then
      uContainerWidget:ClearChildren()
    end
  end
  return idx
end

return UILightWidget
