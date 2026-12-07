-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UINamedSlot.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UINamedSlot = {}

-- Original source @UINamedSlot.lua, lines 10-13.
-- First live path: PRIMARY._G[string:UINamedSlot][string:OnClose]
UINamedSlot.UINamedSlot_OnClose = function(self)
  self:ClearChildren()
  loginfo("[ Lua GC Debug ] ******* UINamedSlot:OnClose()")
end

-- Original source @UINamedSlot.lua, lines 15-21.
-- First live path: PRIMARY._G[string:UINamedSlot][string:ClearChildren]
UINamedSlot.UINamedSlot_ClearChildren = function(self)
  local uiContent = self:GetContent()
  if issubclass(LAI.GetObjectClass(uiContent), ULuaUIBaseView) then
    Facade.UIManager:CloseUI(uiContent)
  end
  self:GetCppInst():ClearChildren()
end

return UINamedSlot
