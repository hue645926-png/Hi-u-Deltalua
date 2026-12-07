-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel
-- Debug sources: @ChatEmojiPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatEmojiPanel = {}

-- Original source @ChatEmojiPanel.lua, lines 13-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:Ctor]
ChatEmojiPanel.Ctor = function(self)
  self._wtWrapBoxEmoji = self:Wnd("WrapBox_Emoji", UIWidgetBase)
  self._mRecordCount = 0
end

-- Original source @ChatEmojiPanel.lua, lines 18-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:OnOpen]
ChatEmojiPanel.OnOpen = function(self)
end

-- Original source @ChatEmojiPanel.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:OnShow]
ChatEmojiPanel.OnShow = function(self)
  self:FillEmojiList()
  self:OnEventCallAdd()
end

-- Original source @ChatEmojiPanel.lua, lines 26-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:OnEventCallAdd]
ChatEmojiPanel.OnEventCallAdd = function(self)
  if IsHD() then
    self:_RegisterNavGroup()
    self:_InitGamepadInput()
  end
  if self._mRecordCount > 1 then
    return
  end
  if not self._OnMouseButtonDownEventHandle then
    self._OnMouseButtonDownEventHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(self._OnMouseButtonDown, self)
    self._mRecordCount = self._mRecordCount + 1
  end
end

-- Original source @ChatEmojiPanel.lua, lines 45-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:OnInitExtraData]
ChatEmojiPanel.OnInitExtraData = function(self, parent, checkbox)
  self._parent = parent
  self._emojiCheckbox = checkbox
end

-- Original source @ChatEmojiPanel.lua, lines 50-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:OnHide]
ChatEmojiPanel.OnHide = function(self)
  if IsHD() then
    self:_RemoveNavGroup()
    self:_RemoveGamepadInput()
  end
  self._parent:_CloseEmojiPanel()
  self:RemoveAllLuaEvent()
  self:OnEventCallRemove()
end

-- Original source @ChatEmojiPanel.lua, lines 62-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:OnEventCallRemove]
ChatEmojiPanel.OnEventCallRemove = function(self)
  if IsHD() then
    self:_RemoveNavGroup()
    self:_RemoveGamepadInput()
  end
  if self._mRecordCount <= 0 then
    return
  end
  if self._OnMouseButtonDownEventHandle then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Remove(self._OnMouseButtonDownEventHandle)
    self._mRecordCount = self._mRecordCount - 1
    self._OnMouseButtonDownEventHandle = nil
  end
end

-- Original source @ChatEmojiPanel.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:OnClose]
ChatEmojiPanel.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtWrapBoxEmoji)
end

-- Original source @ChatEmojiPanel.lua, lines 87-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:FillEmojiList]
ChatEmojiPanel.FillEmojiList = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWrapBoxEmoji)
  local min, max = Module.Chat.Field:GetEmojiIdRange()
  for i = min, max do
    local key = "%" .. i
    Facade.UIManager:AddSubUI(self, UIName2ID.ChatEmoji, self._wtWrapBoxEmoji, nil, key, self)
  end
end

-- Original source @ChatEmojiPanel.lua, lines 98-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:_OnMouseButtonDown]
ChatEmojiPanel.OnMouseButtonDown = function(self, mouseEvent)
  local sceenPos = mouseEvent:GetScreenSpacePosition()
  local geometry = self._emojiCheckbox:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
  if isUnder then
    return
  end
  geometry = self:GetCachedGeometry()
  isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
  if not isUnder then
    self:CloseEmojiPanel()
  end
end

-- Original source @ChatEmojiPanel.lua, lines 112-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:CloseEmojiPanel]
ChatEmojiPanel.CloseEmojiPanel = function(self)
  if self._parent and self._parent._CloseEmojiPanel then
    self._parent:_CloseEmojiPanel()
  end
end

-- Original source @ChatEmojiPanel.lua, lines 119-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:_RegisterNavGroup]
ChatEmojiPanel.RegisterNavGroup = function(self)
  if not self._NavGroup then
    local wtScrollBox = self:Wnd("ScrollBox_0", UIWidgetBase)
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(wtScrollBox, self, "Hittest")
    if self._NavGroup then
      self._NavGroup:AddNavWidgetToArray(wtScrollBox)
      self._NavGroup:SetScrollRecipient(wtScrollBox)
      self._NavGroup:MarkIsStackControlGroup()
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
      wtScrollBox:ScrollToStart()
    end
  end
end

-- Original source @ChatEmojiPanel.lua, lines 134-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:_SetNavGroupFocus]
ChatEmojiPanel.SetNavGroupFocus = function(self)
  if self._NavGroup then
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
    local wtScrollBox = self:Wnd("ScrollBox_0", UIWidgetBase)
    wtScrollBox:ScrollToStart()
  end
end

-- Original source @ChatEmojiPanel.lua, lines 142-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:_RemoveNavGroup]
ChatEmojiPanel.RemoveNavGroup = function(self)
  if self._NavGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._NavGroup = nil
  end
end

-- Original source @ChatEmojiPanel.lua, lines 149-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:_InitGamepadInput]
ChatEmojiPanel.InitGamepadInput = function(self)
  if not self._ShortCuts_Close then
    self._ShortCuts_Close = self:AddInputActionBinding("back", EInputEvent.IE_Pressed, self._parent._CloseEmojiPanel, self._parent, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @ChatEmojiPanel.lua, lines 157-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatEmojiPanel][string:_RemoveGamepadInput]
ChatEmojiPanel.RemoveGamepadInput = function(self)
  if self._ShortCuts_Close then
    self:RemoveInputActionBinding(self._ShortCuts_Close)
    self._ShortCuts_Close = nil
  end
end

return ChatEmojiPanel
