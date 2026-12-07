-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField
-- Debug sources: @LobbyDisplayField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyDisplayField = {}

-- Original source @LobbyDisplayField.lua, lines 13-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:Ctor]
LobbyDisplayField.Ctor = function(self)
  self._curSlotGroupId = ESlotGroup.Player
  self._characterDisplayStage = nil
  self._showTeam = false
  self._bOperateState = true
  self._mapStackUIId2bCharVisible = {}
  self._slotType = ESlotType.None
  self._tryOnEquipmentSlotType2ItemId = {}
  self.OnSwitchingMainFlow = true
  self.OnSwitchMainFlowEnd = true
  self.bFullfillSelfCharacter = false
  self._MainFlowCtrlType = EMainFlowCtrlType.MainFlowCtrl_SOL
  self._LobbyDisplayWatchDisplayItemId = 0
  self._ChageTabIng = false
end

-- Original source @LobbyDisplayField.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:SetOperateState]
LobbyDisplayField.SetOperateState = function(self, state)
  self._bOperateState = state
end

-- Original source @LobbyDisplayField.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:GetOperateState]
LobbyDisplayField.GetOperateState = function(self)
  return self._bOperateState
end

-- Original source @LobbyDisplayField.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:AddCustomCharVisible]
LobbyDisplayField.AddCustomCharVisible = function(self, customCharStackUIId, bVisible)
  self._mapStackUIId2bCharVisible[customCharStackUIId] = bVisible
end

-- Original source @LobbyDisplayField.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:GetCustomCharVisible]
LobbyDisplayField.GetCustomCharVisible = function(self, customCharStackUIId)
  return self._mapStackUIId2bCharVisible[customCharStackUIId]
end

-- Original source @LobbyDisplayField.lua, lines 55-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:SetCharacterDisplayStage]
LobbyDisplayField.SetCharacterDisplayStage = function(self, characterDisplayStage)
end

-- Original source @LobbyDisplayField.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:GetCharacterDisplayStage]
LobbyDisplayField.GetCharacterDisplayStage = function(self)
  return self._characterDisplayStage
end

-- Original source @LobbyDisplayField.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:SetShowTeam]
LobbyDisplayField.SetShowTeam = function(self, bShowTeam)
  self._showTeam = bShowTeam
end

-- Original source @LobbyDisplayField.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:IsShowTeam]
LobbyDisplayField.IsShowTeam = function(self)
  return self._showTeam
end

-- Original source @LobbyDisplayField.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:SetEmptyBodyFlag]
LobbyDisplayField.SetEmptyBodyFlag = function(self, bEmptyBody)
  self._bEmptyBody = bEmptyBody
end

-- Original source @LobbyDisplayField.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:IsEmptyBody]
LobbyDisplayField.IsEmptyBody = function(self)
  return self._bEmptyBody or false
end

-- Original source @LobbyDisplayField.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:SetWearSuit]
LobbyDisplayField.SetWearSuit = function(self, bWearSuit)
  self._bWearSuit = bWearSuit
end

-- Original source @LobbyDisplayField.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:IsWearSuit]
LobbyDisplayField.IsWearSuit = function(self)
  return self._bWearSuit or false
end

-- Original source @LobbyDisplayField.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:ClearLobbyLevel]
LobbyDisplayField.ClearLobbyLevel = function(self)
  self._displayCtrl = nil
  self._characterDisplayStage = nil
end

-- Original source @LobbyDisplayField.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:OnClearField]
LobbyDisplayField.OnClearField = function(self)
  self:ClearLobbyLevel()
  self._mapStackUIId2bCharVisible = {}
end

-- Original source @LobbyDisplayField.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:SetCurrentGameFlow]
LobbyDisplayField.SetCurrentGameFlow = function(self, gameFlow)
  self._currentGameFlow = gameFlow
end

-- Original source @LobbyDisplayField.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:GetCurrentGameFlow]
LobbyDisplayField.GetCurrentGameFlow = function(self)
  return self._currentGameFlow or EGameFlowStageType.None
end

-- Original source @LobbyDisplayField.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:SetHallDisplayCtrl]
LobbyDisplayField.SetHallDisplayCtrl = function(self, inDisplayCtrl)
  self._HallDisplayCtrl = inDisplayCtrl
end

-- Original source @LobbyDisplayField.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:GetHallDisplayCtrl]
LobbyDisplayField.GetHallDisplayCtrl = function(self)
  return self._HallDisplayCtrl
end

-- Original source @LobbyDisplayField.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:SetSwitchMainFlowEnd]
LobbyDisplayField.SetSwitchMainFlowEnd = function(self, isEnd)
  self.OnSwitchMainFlowEnd = isEnd
end

-- Original source @LobbyDisplayField.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:GetSwitchMainFlowEnd]
LobbyDisplayField.GetSwitchMainFlowEnd = function(self)
  return self.OnSwitchMainFlowEnd
end

-- Original source @LobbyDisplayField.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:SetDisplayWatchItemId]
LobbyDisplayField.SetDisplayWatchItemId = function(self, inWatchItemId)
  self._LobbyDisplayWatchDisplayItemId = inWatchItemId
end

-- Original source @LobbyDisplayField.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:SetChangeTabState]
LobbyDisplayField.SetChangeTabState = function(self, State)
  self._ChageTabIng = State
end

-- Original source @LobbyDisplayField.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayField][string:GetChangeTabState]
LobbyDisplayField.GetChangeTabState = function(self)
  return self._ChageTabIng
end

return LobbyDisplayField
