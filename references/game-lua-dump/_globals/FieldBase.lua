-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @FieldBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FieldBase = {}

-- Original source @FieldBase.lua, lines 24-26.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:DeclareField]
FieldBase.PlayerReturnField_DeclareField = function(self)
  self:OnDeclareField()
end

-- Original source @FieldBase.lua, lines 28-56.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:ClearField]
FieldBase.PlayerReturnField_ClearField = function(self)
  FieldUtil.ClearFieldTable(self)
  local insKeyList = {}
  local needClearTable = simpleclone(self)
  if self and not hasdestroy(self) then
    for k, v in pairs(needClearTable) do
      if v and type(v) == "table" and not hasdestroy(v) and v.IsChildOf then
        if v:IsChildOf(LuaUIBaseView) then
          Facade.UIManager:CloseUI(v)
          table.insert(insKeyList, k)
        elseif v:Class() == SingleUIHandle then
          Facade.UIManager:CloseUIByHandle(v)
          table.insert(insKeyList, k)
        elseif v:Class() == BatchUIHandle then
          Facade.UIManager:CloseUIByBatchHandle(v)
          table.insert(insKeyList, k)
        end
      end
    end
  end
  for idx, key in ipairs(insKeyList) do
    if self[key] then
      loginfo("[ GameFlow Debug ] ******* Lua Clean All UI------------Field 释放引用 this object -> ", self[key]._cname, key)
      self[key] = nil
    end
  end
  self:OnClearField()
end

-- Original source @FieldBase.lua, lines 68-70.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:DeclareProperty]
FieldBase.PlayerReturnField_DeclareProperty = function(self, key, defaultValue)
  return FieldUtil.DeclareProperty(self, key, defaultValue)
end

-- Original source @FieldBase.lua, lines 72-74.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:SetProperty]
FieldBase.PlayerReturnField_SetProperty = function(self, key, value)
  return FieldUtil.RealSetValue(self, key, value)
end

-- Original source @FieldBase.lua, lines 76-78.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:GetProperty]
FieldBase.PlayerReturnField_GetProperty = function(self, key)
  return FieldUtil.RealGetValue(self, key)
end

-- Original source @FieldBase.lua, lines 80-82.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:ReadAllProperty]
FieldBase.PlayerReturnField_ReadAllProperty = function(self)
  return FieldUtil.ReadFieldTable(self)
end

-- Original source @FieldBase.lua, lines 84-86.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:ReadSetKeyFuncName]
FieldBase.PlayerReturnField_ReadSetKeyFuncName = function(self, key)
  return FieldUtil.ReadSetKeyFuncName(key)
end

-- Original source @FieldBase.lua, lines 88-90.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:ReadGetKeyFuncName]
FieldBase.PlayerReturnField_ReadGetKeyFuncName = function(self, key)
  return FieldUtil.ReadGetKeyFuncName(key)
end

-- Original source @FieldBase.lua, lines 104-105.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:OnDestroyField]
FieldBase.PlayerReturnField_OnDestroyField = function(self)
end

-- Original source @FieldBase.lua, lines 111-113.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:SetEnable]
FieldBase.PlayerReturnField_SetEnable = function(self, bEnable)
  rawset(self, "_is_enable_", bEnable)
end

-- Original source @FieldBase.lua, lines 120-122.
-- First live path: PRIMARY._G[string:PlayerReturnField][string:CanReceiveEvent]
FieldBase.PlayerReturnField_CanReceiveEvent = function(self)
  return self._is_enable_
end

return FieldBase
