-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIComboBoxString.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIComboBoxString = {}

-- Original source @UIComboBoxString.lua, lines 10-12.
-- First live path: PRIMARY._G[string:UIComboBoxString][string:Ctor]
UIComboBoxString.UIComboBoxString_Ctor = function(self)
  self:Event("OnOpening", self.PlaySound, self)
end

-- Original source @UIComboBoxString.lua, lines 14-16.
-- First live path: PRIMARY._G[string:UIComboBoxString][string:PlaySound]
UIComboBoxString.UIComboBoxString_PlaySound = function(self)
  Facade.SoundManager:PlayButtonClickSound()
end

return UIComboBoxString
