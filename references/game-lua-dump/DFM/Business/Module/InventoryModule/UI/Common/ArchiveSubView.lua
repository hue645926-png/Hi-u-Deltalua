-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Common.ArchiveSubView
-- Debug sources: @ArchiveSubView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArchiveSubView = {}

-- Original source @ArchiveSubView.lua, lines 16-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ArchiveSubView][string:Ctor]
ArchiveSubView.Ctor = function(self)
  self._wtDeathReason = self:Wnd("wtDeathReason", UITextBlock)
  self._wtPlayerName = self:Wnd("wtPlayerName", UITextBlock)
  self._wtCharacterName = self:Wnd("wtCharacterName", UITextBlock)
  self._wtDescription = self:Wnd("wtDescription", UITextBlock)
  self._wtMainSwitcher = self:Wnd("wtMainSwitcher", UIWidgetSwitcher)
end

-- Original source @ArchiveSubView.lua, lines 25-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.ArchiveSubView][string:SetArchiveByItem]
ArchiveSubView.SetArchiveByItem = function(self, item)
  local archiveInfo = item:GetArchiveInfo()
  local characterName = archiveInfo.CharacterName
  local deathTxt = Module.Archive:ProcessArchiveDesc(item)
  self._wtDeathReason:SetText(deathTxt)
  if archiveInfo.Ascription == EArchiveAscription.EArchiveAscription_Player then
    self._wtPlayerName:SetText(characterName)
    self._wtMainSwitcher:SetActiveWidgetIndex(0)
  elseif archiveInfo.Ascription == EArchiveAscription.EArchiveAscription_AI then
    self._wtMainSwitcher:SetActiveWidgetIndex(1)
    self._wtCharacterName:SetText(characterName)
    local nameConfig = Module.Looting:GetAICharacterNameConfig(characterName)
    if nameConfig then
      self._wtDescription:SetText(nameConfig.Desc)
      self:Bp_SetCharacterHalfBodyIcon(characterName)
    end
  end
end

return ArchiveSubView
