-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIWidgetBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIWidgetBase = {}

-- Original source @UIWidgetBase.lua, lines 14-18.
-- First live path: PRIMARY._G[string:UIWidgetBase][string:Ctor]
UIWidgetBase.UIWidgetBase_Ctor = function(self)
  self.bIsUIWidgetBase = true
  self._wndWidgets = {}
  self._mapName2bNothingFound = {}
end

-- Original source @UIWidgetBase.lua, lines 20-37.
-- First live path: PRIMARY._G[string:UIWidgetBase][string:Destroy]
UIWidgetBase.UIWidgetBase_Destroy = function(self)
  self:RemoveAllLuaEvent()
  local cppInst = self:GetCppInst()
  if isvalid(cppInst) and self.RemoveFromParent then
    self:RemoveFromParent()
  else
  end
  rawset(self, "_wndWidgets", nil)
  rawset(self, "_childWidgets", nil)
  rawset(self, "_mapName2Widget", nil)
  rawset(self, "_mapClass2Widgets", nil)
  rawset(self, "_wtParent", nil)
end

-- Original source @UIWidgetBase.lua, lines 39-41.
-- First live path: PRIMARY._G[string:UIVisionImage][string:GetInjectionList]
UIWidgetBase.UIVisionImage_GetInjectionList = function(self)
  return false
end

-- Original source @UIWidgetBase.lua, lines 142-167.
-- First live path: PRIMARY._G[string:UIVisionImage][string:Event]
UIWidgetBase.UIVisionImage_Event = function(self, delegateName, callback, widgetIns, ...)
  ensure(type(delegateName) == "string")
  local cppDelegateIns = self[delegateName]
  if not cppDelegateIns and not cppDelegateIns then
    logframe(delegateName .. " not exists")
  end
  self._delegateNames = rawget(self, "_delegateNames") or {}
  self._delegateNames[delegateName] = true
  local fCallBackIns = SafeCallBack(callback, widgetIns, ...)
  if type(cppDelegateIns) == "userdata" then
    if cppDelegateIns.Add then
      return cppDelegateIns:Add(fCallBackIns)
    elseif cppDelegateIns.Bind then
      return cppDelegateIns:Bind(fCallBackIns)
    end
  else
    logframe(tostring(cppDelegateIns) .. "  type is not correct", type(cppDelegateIns))
  end
end

-- Original source @UIWidgetBase.lua, lines 169-178.
-- First live path: PRIMARY._G[string:UIVisionImage][string:RemoveEvent]
UIWidgetBase.UIVisionImage_RemoveEvent = function(self, delegateName)
  local cppDelegateIns = self[delegateName]
  if cppDelegateIns then
    if type(cppDelegateIns) == "userdata" then
      cppDelegateIns:Clear()
    else
      logerror("current delegateName isnt matched with type 'userdata'", delegateName, self._cname)
    end
  end
end

-- Original source @UIWidgetBase.lua, lines 180-189.
-- First live path: PRIMARY._G[string:UIVisionImage][string:RemoveEventByHandle]
UIWidgetBase.UIVisionImage_RemoveEventByHandle = function(self, delegateName, r)
  local cppDelegateIns = self[delegateName]
  if cppDelegateIns then
    if type(cppDelegateIns) == "userdata" then
      cppDelegateIns:Remove(r)
    else
      logerror("current delegateName isnt matched with type 'userdata'", delegateName, self._cname)
    end
  end
end

-- Original source @UIWidgetBase.lua, lines 191-199.
-- First live path: PRIMARY._G[string:UIVisionImage][string:RemoveAllLuaEvent]
UIWidgetBase.UIVisionImage_RemoveAllLuaEvent = function(self)
  self:_ClearLuaEvent()
  if rawget(self, "_delegateNames") ~= nil then
    for name in pairs(self._delegateNames) do
      self:RemoveEvent(name)
    end
  end
  UIUtil.RemoveAllLuaEvent(self)
end

-- Original source @UIWidgetBase.lua, lines 202-204.
-- First live path: PRIMARY._G[string:UIVisionImage][string:TryRemoveUWidgetDelegate]
UIWidgetBase.UIVisionImage_TryRemoveUWidgetDelegate = function(self, widget, delegateName)
  UIUtil.TryRemoveUWidgetDelegate(widget, delegateName)
end

-- Original source @UIWidgetBase.lua, lines 223-229.
-- First live path: PRIMARY._G[string:UIVisionImage][string:RefreshName2Widget]
UIWidgetBase.UIVisionImage_RefreshName2Widget = function(self)
  local name2Widget = rawget(self, "_mapName2Widget")
  if name2Widget == nil then
    declare_if_nil(self, "_wndWidgets", {})
    self._mapName2Widget = getName2WidgetTable(self)
  end
end

-- Original source @UIWidgetBase.lua, lines 239-276.
-- First live path: PRIMARY._G[string:UIVisionImage][string:Wnd]
UIWidgetBase.UIVisionImage_Wnd = function(self, widgetName, widgetLuaClass, ...)
  declare_if_nil(self, "_mapName2bNothingFound", {})
  self:RefreshName2Widget()
  if not widgetName or widgetName == "" then
    if not VersionUtil.EnablePerformanceMode() then
      logerror(widgetName .. " WndOperation failed, widgetName is valid", debug.traceback())
    end
    return nil
  end
  local targetWidgetLuaIns = self:WndOperation(widgetName, widgetLuaClass, ...)
  if not targetWidgetLuaIns then
    if DFHD_LUA == 1 then
      local widgetNamePC = widgetName .. "_PCOnly"
      if self._mapName2bNothingFound[widgetNamePC] then
        if IsInEditor() then
          logwarning(widgetName .. "[控件不存在，请处理废弃Wnd代码或修复名称] WndOperation failed, doesn't exist")
        end
        return nil
      else
        targetWidgetLuaIns = self:WndOperation(widgetNamePC, widgetLuaClass, ...)
        if not targetWidgetLuaIns then
          self._mapName2bNothingFound[widgetNamePC] = true
          if IsInEditor() then
            logwarning(widgetName .. "[控件不存在，请处理废弃Wnd代码或修复名称] WndOperation failed, doesn't exist")
          end
        end
      end
    else
      if IsInEditor() then
        logwarning(widgetName .. "[控件不存在，请处理废弃Wnd代码或修复名称] WndOperation failed, doesn't exist")
      end
      return nil
    end
  end
  return targetWidgetLuaIns
end

-- Original source @UIWidgetBase.lua, lines 278-314.
-- First live path: PRIMARY._G[string:UIVisionImage][string:WndOperation]
UIWidgetBase.UIVisionImage_WndOperation = function(self, widgetName, widgetLuaClass, ...)
  if self._wndWidgets == nil then
    return
  end
  local targetWidgetLuaIns = self._wndWidgets[widgetName]
  if not targetWidgetLuaIns then
    targetWidgetLuaIns = self._mapName2Widget[widgetName]
    targetWidgetLuaIns = targetWidgetLuaIns or self[widgetName]
    if targetWidgetLuaIns then
      if type(targetWidgetLuaIns) == "table" then
      elseif widgetLuaClass then
        local name = widgetLuaClass._cname
        if white_list[name] then
          targetWidgetLuaIns = UILightWidget:NewOn(targetWidgetLuaIns)
        else
          targetWidgetLuaIns = widgetLuaClass:NewOn(targetWidgetLuaIns, ...)
        end
      else
        error("You should specify a widget class")
      end
      self._wndWidgets[widgetName] = targetWidgetLuaIns
    else
      return nil
    end
  end
  return targetWidgetLuaIns
end

-- Original source @UIWidgetBase.lua, lines 317-340.
-- First live path: PRIMARY._G[string:UIVisionImage][string:SetIsIgnoreWorldForceGc]
UIWidgetBase.UIVisionImage_SetIsIgnoreWorldForceGc = function(self, bIgnoreWorldForceGc)
  CppObject.SetIsIgnoreWorldForceGc(self, bIgnoreWorldForceGc)
  local childWidgets = rawget(self, "_childWidgets")
  if childWidgets then
    for i = 1, #childWidgets do
      local v = childWidgets[i]
      if v and type(v) == "table" and v.SetIsIgnoreWorldForceGc and not hasdestroy(v) then
        v:SetIsIgnoreWorldForceGc(bIgnoreWorldForceGc)
      end
    end
  end
  local widgets = rawget(self, "_wndWidgets")
  if widgets then
    for k, v in pairs(widgets) do
      if v and type(v) == "table" and v.SetIsIgnoreWorldForceGc and not hasdestroy(v) then
        v:SetIsIgnoreWorldForceGc(bIgnoreWorldForceGc)
      end
    end
  end
end

-- Original source @UIWidgetBase.lua, lines 347-358.
-- First live path: PRIMARY._G[string:UIVisionImage][string:MultiWnd]
UIWidgetBase.UIVisionImage_MultiWnd = function(self, widgetName, widgetLuaClass)
  local ret = {}
  assertlog(widgetName, "the name which UIWidgetBase MultiWnd is nil")
  self:RefreshName2Widget()
  for k, ins in pairs(self._mapName2Widget) do
    if string.find(k, widgetName) then
      table.insert(ret, self:Wnd(k, widgetLuaClass))
    end
  end
  table.sort(ret, function(a, b)
    return UKismetSystemLibrary.GetObjectName(a) < UKismetSystemLibrary.GetObjectName(b)
  end)
  return ret
end

-- Original source @UIWidgetBase.lua, lines 360-365.
-- First live path: PRIMARY._G[string:UIVisionImage][string:ClassWnd]
UIWidgetBase.UIVisionImage_ClassWnd = function(self, Class, widgetLuaClass)
  local WidgetsMatch = self:ClassMultiWnd(Class, widgetLuaClass)
  if 0 < #WidgetsMatch then
    return WidgetsMatch[1]
  end
end

-- Original source @UIWidgetBase.lua, lines 367-385.
-- First live path: PRIMARY._G[string:UIVisionImage][string:ClassMultiWnd]
UIWidgetBase.UIVisionImage_ClassMultiWnd = function(self, Class, widgetLuaClass)
  if not self._mapClass2Widgets then
    self._mapClass2Widgets = {}
  end
  local WidgetsMatch = ULuautils.GetWidgetsByClassTable(self.__cppinst, Class)
  local Ret = {}
  for Index, Widget in ipairs(table.values(WidgetsMatch)) do
    if widgetLuaClass and type(Widget) == GlobalStr.USERDATA then
      Ret[Index] = widgetLuaClass:NewOn(Widget)
    else
      Ret[Index] = Widget
    end
  end
  self._mapClass2Widgets[Class] = Ret
  return Ret
end

-- Original source @UIWidgetBase.lua, lines 387-395.
-- First live path: PRIMARY._G[string:UIVisionImage][string:AddChild]
UIWidgetBase.UIVisionImage_AddChild = function(self, child)
  local cppinstance = rawget(self, "__cppinst")
  assertlog(cppinstance, "the add child is nil")
  local canvasSlot = cppinstance:AddChild(child)
  if child.OnAddToParent then
    child:OnAddToParent(self)
  end
  return canvasSlot
end

-- Original source @UIWidgetBase.lua, lines 397-402.
-- First live path: PRIMARY._G[string:UIVisionImage][string:OnAddToParent]
UIWidgetBase.UIVisionImage_OnAddToParent = function(self, parent)
  if not Facade.UIManager:IsFrameContainer(parent) then
    local bIgnoreWorldForceGc = rawget(parent, "_bIgnoreWorldForceGc")
    self:SetIsIgnoreWorldForceGc(bIgnoreWorldForceGc)
  end
end

-- Original source @UIWidgetBase.lua, lines 413-414.
-- First live path: PRIMARY._G[string:UIVisionImage][string:OnDeactivate]
UIWidgetBase.UIVisionImage_OnDeactivate = function(self)
end

-- Original source @UIWidgetBase.lua, lines 416-419.
-- First live path: PRIMARY._G[string:UIVisionImage][string:AddChild_CallFromChild]
UIWidgetBase.UIVisionImage_AddChild_CallFromChild = function(self, childIns)
  self._childWidgets = rawget(self, "_childWidgets") or {}
  table.insert(self._childWidgets, childIns)
end

-- Original source @UIWidgetBase.lua, lines 421-426.
-- First live path: PRIMARY._G[string:UIVisionImage][string:RemoveChild_CallFromChild]
UIWidgetBase.UIVisionImage_RemoveChild_CallFromChild = function(self, childIns)
  local childWidgets = rawget(self, "_childWidgets")
  if childWidgets then
    table.removebyvalue(childWidgets, childIns)
  end
end

-- Original source @UIWidgetBase.lua, lines 428-430.
-- First live path: PRIMARY._G[string:UIVisionImage][string:TryOpen]
UIWidgetBase.UIVisionImage_TryOpen = function(self)
  self:Open()
end

-- Original source @UIWidgetBase.lua, lines 432-446.
-- First live path: PRIMARY._G[string:UIVisionImage][string:Open]
UIWidgetBase.UIVisionImage_Open = function(self)
  local childWidgets = rawget(self, "_childWidgets")
  if childWidgets then
    for i = 1, #childWidgets do
      local widgetIns = childWidgets[i]
      if type(widgetIns) == GlobalStr.TABLE and rawget(widgetIns, "bIsUIWidgetBase") then
        trycall(widgetIns.Open, widgetIns)
      end
    end
  end
  trycall(self.OnOpen, self)
end

-- Original source @UIWidgetBase.lua, lines 448-450.
-- First live path: PRIMARY._G[string:UIVisionImage][string:TryClose]
UIWidgetBase.UIVisionImage_TryClose = function(self)
  self:Close()
end

-- Original source @UIWidgetBase.lua, lines 452-469.
-- First live path: PRIMARY._G[string:UIVisionImage][string:Close]
UIWidgetBase.UIVisionImage_Close = function(self)
  local childWidgets = rawget(self, "_childWidgets")
  if childWidgets then
    for i = 1, #childWidgets do
      local widgetIns = childWidgets[i]
      if type(widgetIns) == GlobalStr.TABLE and rawget(widgetIns, "bIsUIWidgetBase") then
        trycall(widgetIns.Close, widgetIns)
      end
    end
  end
  ResImageUtil.ClearLoadImgObjPath(self)
  self:RemoveFromParent()
  trycall(self.OnClose, self)
  self:RemoveAllLuaEvent()
end

-- Original source @UIWidgetBase.lua, lines 471-473.
-- First live path: PRIMARY._G[string:UIVisionImage][string:VerifyClose]
UIWidgetBase.UIVisionImage_VerifyClose = function(self)
  return true
end

return UIWidgetBase
