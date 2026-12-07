-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InviteModule.InviteField
-- Debug sources: @InviteField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InviteField = {}

-- Original source @InviteField.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteField][string:SetMainPanel]
InviteField.SetMainPanel = function(self, mainPanel)
end

-- Original source @InviteField.lua, lines 40-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteField][string:OnDestroyField]
InviteField.OnDestroyField = function(self)
end

-- Original source @InviteField.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteField][string:AddInvitedId]
InviteField.AddInvitedId = function(self, playerId)
  table.insert(self.mCurHasInvitedIds, playerId)
end

-- Original source @InviteField.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteField][string:ClearInvitedIds]
InviteField.ClearInvitedIds = function(self)
  self.mCurHasInvitedIds = {}
end

-- Original source @InviteField.lua, lines 51-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.InviteField][string:IsPlayerInInvitedIds]
InviteField.IsPlayerInInvitedIds = function(self, playerId)
  for _, curId in ipairs(self.mCurHasInvitedIds) do
    if curId == playerId then
      return true
    end
  end
  return false
end

return InviteField
