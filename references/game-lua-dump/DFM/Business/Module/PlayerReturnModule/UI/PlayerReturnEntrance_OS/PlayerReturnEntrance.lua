-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS
-- Debug sources: @PlayerReturnEntrance.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnEntrance_OS = {}

-- Original source @PlayerReturnEntrance.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:OnHideBegin].<upvalue:(*no name)>
PlayerReturnEntrance_OS.OnHideBegin = function(self)
  self:_SetCountDownEnable(false)
  ChronoTimer:Cancel(self._playerReturnExpireTimer)
end

-- Original source @PlayerReturnEntrance.lua, lines 126-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:_UpdateCountdownText].<upvalue:(*no name)>
PlayerReturnEntrance_OS.UpdateCountdownText = function(self)
  self._wtCountDownText:SetText(Module.PlayerReturn:GetCountdownText(not IsHD()))
end

return PlayerReturnEntrance_OS
