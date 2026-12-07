-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CppObject.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CppObject = {}

-- Original source @CppObject.lua, lines 13-20.
-- First live path: PRIMARY._G[string:CppObject][string:Ctor]
CppObject.CppObject_Ctor = function(self)
  self.bIsCppObject = true
  self._bIgnoreWorldForceGc = false
  self.bShouldInject = true
  if MemTool and MemTool.CppObj_TrackWeak then
    table.insert(MemTool.CppObj_TrackWeak, self)
  end
end

-- Original source @CppObject.lua, lines 25-27.
-- First live path: PRIMARY._G[string:UIVisionImage][string:Activate]
CppObject.UIVisionImage_Activate = function(self, ...)
  LuaObject.Activate(self, ...)
end

-- Original source @CppObject.lua, lines 29-31.
-- First live path: PRIMARY._G[string:UIVisionImage][string:Deactivate]
CppObject.UIVisionImage_Deactivate = function(self)
  LuaObject.Deactivate(self)
end

-- Original source @CppObject.lua, lines 36-43.
-- First live path: PRIMARY._G[string:UIVisionImage][string:SetCppValue]
CppObject.UIVisionImage_SetCppValue = function(self, k, v)
  local cppinst = self[_cppinstance_str]
  if not cppinst then
    LogUtil.LogWarning("You are calling CppObject:SetCppValue, but cppinst is null.")
  else
    cppinst[k] = v
  end
end

-- Original source @CppObject.lua, lines 49-51.
-- First live path: PRIMARY._G[string:UIVisionImage][string:InjectLua]
CppObject.UIVisionImage_InjectLua = function(self)
  self:CheckInjection(true)
end

-- Original source @CppObject.lua, lines 53-55.
-- First live path: PRIMARY._G[string:UIVisionImage][string:HasInjectLua]
CppObject.UIVisionImage_HasInjectLua = function(self)
  return ULuautils.HasInjected(self)
end

-- Original source @CppObject.lua, lines 57-59.
-- First live path: PRIMARY._G[string:UIVisionImage][string:RegisterInjectionCrossWorld]
CppObject.UIVisionImage_RegisterInjectionCrossWorld = function(self)
  ULuautils.RegisterClassWhitelist(self)
end

-- Original source @CppObject.lua, lines 61-63.
-- First live path: PRIMARY._G[string:UIVisionImage][string:CheckCppValid]
CppObject.UIVisionImage_CheckCppValid = function(self)
  return self.__cppinst and isvalid(self.__cppinst)
end

-- Original source @CppObject.lua, lines 65-102.
-- First live path: PRIMARY._G[string:UIVisionImage][string:CheckInjection]
CppObject.UIVisionImage_CheckInjection = function(self, bForceAuto)
  if self:HasInjectLua() then
    return
  end
  local injectionList = self:GetInjectionList()
  if injectionList == true or bForceAuto then
    injectionList = {}
    local class = self:Class()
    local seen = {}
    local cur = class
    while cur do
      for k, v in pairs(cur) do
        if type(v) == "function" and string.sub(k, 1, 4) == "Imp_" and not seen[k] then
          seen[k] = true
          table.insert(injectionList, string.sub(k, 5, #k))
        end
      end
      cur = rawget(cur, "_parentclass")
    end
  elseif type(injectionList) == "table" then
  else
    injectionList = {}
  end
  if 0 < #injectionList then
    ULuautils.LuaInjectByLuaFunctionNames(self, injectionList)
  end
end

-- Original source @CppObject.lua, lines 105-107.
-- First live path: PRIMARY._G[string:LuaSetHelper][string:GetInjectionList]
CppObject.LuaSetHelper_GetInjectionList = function(self)
  return true
end

-- Original source @CppObject.lua, lines 113-125.
-- First live path: PRIMARY._G[string:UIVisionImage][string:NewOn]
CppObject.UIVisionImage_NewOn = function(self, inscpp, ...)
  local ins = self:Ins()
  rawset(ins, _cppinstance_str, inscpp)
  if inscpp then
    FLuaSimpleBind.DynamicBindByTable(ins, inscpp, false)
  end
  ins:CheckInjection(false)
  ins:Initialize(...)
  return ins
end

-- Original source @CppObject.lua, lines 127-135.
-- First live path: PRIMARY._G[string:UIVisionImage][string:NewOnCallFromCpp]
CppObject.UIVisionImage_NewOnCallFromCpp = function(self, inscpp, ...)
  local ins = self:Ins()
  rawset(ins, _cppinstance_str, inscpp)
  ins:CheckInjection(false)
  ins:Initialize(...)
  return ins
end

-- Original source @CppObject.lua, lines 141-143.
-- First live path: PRIMARY._G[string:UIVisionImage][string:PreCppInstRelease]
CppObject.UIVisionImage_PreCppInstRelease = function(self)
  rawset(self, _cppinstance_str, nil)
end

-- Original source @CppObject.lua, lines 145-153.
-- First live path: PRIMARY._G[string:UIVisionImage][string:Release]
CppObject.UIVisionImage_Release = function(self)
  local cppInst = self:GetCppInst()
  if isinvalid(cppInst) then
    rawset(self, _cppinstance_str, nil)
  end
  Object.Release(self)
  rawset(self, _cppinstance_str, nil)
end

-- Original source @CppObject.lua, lines 171-173.
-- First live path: PRIMARY._G[string:UIVisionImage][string:AddSluaRef]
CppObject.UIVisionImage_AddSluaRef = function(self)
  RefUtil.AddRef(self)
end

-- Original source @CppObject.lua, lines 175-177.
-- First live path: PRIMARY._G[string:UIVisionImage][string:RemoveSluaRef]
CppObject.UIVisionImage_RemoveSluaRef = function(self)
  RefUtil.RemoveRef(self)
end

-- Original source @CppObject.lua, lines 180-182.
-- First live path: PRIMARY._G[string:UIVisionImage][string:GetIsIgnoreWorldForceGc]
CppObject.UIVisionImage_GetIsIgnoreWorldForceGc = function(self)
  return rawget(self, "_bIgnoreWorldForceGc")
end

-- Original source @CppObject.lua, lines 184-190.
-- First live path: PRIMARY._G[string:LuaSetHelper][string:SetIsIgnoreWorldForceGc]
CppObject.LuaSetHelper_SetIsIgnoreWorldForceGc = function(self, bIgnoreWorldForceGc)
  rawset(self, "_bIgnoreWorldForceGc", bIgnoreWorldForceGc)
  if bIgnoreWorldForceGc and self:GetCppInst() and self:HasInjectLua() then
    self:RegisterInjectionCrossWorld()
  end
end

return CppObject
