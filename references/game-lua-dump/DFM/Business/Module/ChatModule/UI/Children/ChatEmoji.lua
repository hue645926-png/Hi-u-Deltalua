-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatEmoji
-- Debug sources: @ChatEmoji.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatEmoji = {}

-- Original source @ChatEmoji.lua, lines 10-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmoji][string:Ctor]
ChatEmoji.Ctor = function(self)
  self._wtImg = self:Wnd("Image_Emoji", UIImage)
  self._wtBtn = self:Wnd("Button_Emoji", UIButton)
  self._wtBtn:Event("OnClicked", self._OnBtnClick, self)
  self._key = nil
end

-- Original source @ChatEmoji.lua, lines 18-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmoji][string:OnInitExtraData]
ChatEmoji.OnInitExtraData = function(self, key, parent)
  self._key = key
  self._parent = parent
  local brush = Module.Chat.Field:GetEmoji(key)
  self._wtImg:SetBrush(brush)
  self._wtImg:SetBrushSize(FVector2D(64, 64))
end

-- Original source @ChatEmoji.lua, lines 26-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmoji][string:_OnBtnClick]
ChatEmoji.OnBtnClick = function(self)
  Module.Chat.Config.evtInputEmoji:Invoke(self._key)
  self._parent:CloseEmojiPanel()
end

return ChatEmoji
