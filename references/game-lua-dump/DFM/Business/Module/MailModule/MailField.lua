-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MailModule.MailField
-- Debug sources: @MailField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MailField = {}

-- Original source @MailField.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailField][string:Ctor]
MailField.Ctor = function(self)
  self._selectedMailID = nil
  self._attachmentIdxes = {}
end

-- Original source @MailField.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailField][string:GetSelectedMailID]
MailField.GetSelectedMailID = function(self)
  return self._selectedMailID
end

-- Original source @MailField.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailField][string:SetSelectedMailID]
MailField.SetSelectedMailID = function(self, mailID)
  self._selectedMailID = mailID
end

-- Original source @MailField.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailField][string:SetSocialMainUIins]
MailField.SetSocialMainUIins = function(self, UIins)
  self._SocialMainUIins = UIins
end

-- Original source @MailField.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailField][string:GetSocialMainUIins]
MailField.GetSocialMainUIins = function(self)
  return self._SocialMainUIins
end

-- Original source @MailField.lua, lines 32-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailField][string:UpdateAttachmentIdxes]
MailField.UpdateAttachmentIdxes = function(self, idx, bAdd)
  bAdd = setdefault(bAdd, true)
  if bAdd and not table.contains(self._attachmentIdxes, idx - 1) then
    table.insert(self._attachmentIdxes, idx - 1)
  else
    for k, v in ipairs(self._attachmentIdxes) do
      if v == idx - 1 then
        table.remove(self._attachmentIdxes, k)
        return
      end
    end
  end
end

-- Original source @MailField.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailField][string:GetAttachmentIdxes]
MailField.GetAttachmentIdxes = function(self)
  return self._attachmentIdxes
end

-- Original source @MailField.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailField][string:ClearAttachmentIdxes]
MailField.ClearAttachmentIdxes = function(self)
  self._attachmentIdxes = {}
end

-- Original source @MailField.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailField][string:OnClearField]
MailField.OnClearField = function(self)
  self._selectedMailID = nil
end

-- Original source @MailField.lua, lines 60-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.MailField][string:OnDestroyField]
MailField.OnDestroyField = function(self)
end

return MailField
