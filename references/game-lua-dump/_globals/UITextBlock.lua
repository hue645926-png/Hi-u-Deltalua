-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UITextBlock.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UITextBlock = {}

-- Original source @UITextBlock.lua, lines 13-22.
-- First live path: PRIMARY._G[string:UITextBlock][string:SetText]
UITextBlock.UITextBlock_SetText = function(self, Text)
  if not Text then
    return
  end
  if type(Text) == "string" then
    Text = string.gsub(Text, "\\n", "\n")
  end
  self.__cppinst:SetText(Text)
end

return UITextBlock
