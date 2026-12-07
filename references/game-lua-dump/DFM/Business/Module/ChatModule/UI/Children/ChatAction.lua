-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatAction
-- Debug sources: @ChatAction.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatAction = {}

-- Original source @ChatAction.lua, lines 7-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:New]
ChatAction.New = function(owner, itemWidget, index, data)
  if not (owner and itemWidget) or not data then
    return nil
  end
  local ins = {
    _owner = owner,
    _itemWidget = itemWidget,
    _index = index,
    _data = data
  }
  setmetatable(ins, ChatAction)
  ins:Refresh()
  return ins
end

-- Original source @ChatAction.lua, lines 23-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:Refresh]
ChatAction.Refresh = function(self)
  local itemWidget = self._itemWidget
  local data = self._data
  if not itemWidget or not data then
    return
  end
  self:_ResetRenderState()
  self:_ApplyIcon()
  self:_InitItemData()
  self:_BindClickEvent()
  self:_ApplyItemLevelType()
  self:SetSelected(self._index == self._owner._mCurSelectedIndex)
  self:_ApplyLocked()
end

-- Original source @ChatAction.lua, lines 40-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:_ResetWidgetRenderState]
ChatAction.ResetWidgetRenderState = function(self, widget)
  if not isvalid(widget) then
    return
  end
  if widget.StopAllAnimations then
    widget:StopAllAnimations()
  end
  if widget.SetRenderOpacity then
    widget:SetRenderOpacity(1.0)
  end
end

-- Original source @ChatAction.lua, lines 54-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:_ResetRenderState]
ChatAction.ResetRenderState = function(self)
  local itemWidget = self._itemWidget
  self:_ResetWidgetRenderState(itemWidget)
  if not itemWidget or not itemWidget.Wnd then
    return
  end
  self:_ResetWidgetRenderState(itemWidget:Wnd("PlatformSizeBox_0", UIWidgetBase))
  self:_ResetWidgetRenderState(itemWidget:Wnd("DFButton_0", UIWidgetBase))
  self:_ResetWidgetRenderState(itemWidget:Wnd("DFCanvasPanel_148", UIWidgetBase))
  self:_ResetWidgetRenderState(itemWidget:Wnd("DFScaleBox_0", UIWidgetBase))
  self:_ResetWidgetRenderState(itemWidget:Wnd("DFImage_115", UIWidgetBase))
  self:_ResetWidgetRenderState(itemWidget:Wnd("wtItemQuality", UIWidgetBase))
end

-- Original source @ChatAction.lua, lines 70-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:_BindClickEvent]
ChatAction.BindClickEvent = function(self)
  local itemWidget = self._itemWidget
  if not itemWidget or not itemWidget.Wnd then
    return
  end
  if itemWidget.InitData then
    return
  end
  itemWidget._chatActionOwner = self._owner
  itemWidget._chatActionIndex = self._index
  local button = itemWidget:Wnd("DFButton_0", UIButton)
  if not isvalid(button) or itemWidget._bChatActionClickBinded then
    return
  end
  itemWidget._bChatActionClickBinded = true
  button:Event("OnClicked", function()
    local owner = itemWidget._chatActionOwner
    local actionIndex = itemWidget._chatActionIndex
    if owner and actionIndex then
      owner:_OnItemClicked(actionIndex)
    end
  end)
end

-- Original source @ChatAction.lua, lines 100-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:_ApplyIcon]
ChatAction.ApplyIcon = function(self)
  local itemWidget = self._itemWidget
  local data = self._data
  if itemWidget.SetFinisherIcon then
    itemWidget:SetFinisherIcon(data.AnimShowImage)
  elseif itemWidget.BP_SetIcon and data.AnimShowImage then
    itemWidget:BP_SetIcon(data.AnimShowImage)
  end
end

-- Original source @ChatAction.lua, lines 110-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:_InitItemData]
ChatAction.InitItemData = function(self)
  local itemWidget = self._itemWidget
  if not itemWidget.InitData then
    return
  end
  itemWidget._chatActionOwner = self._owner
  itemWidget._chatActionIndex = self._index
  itemWidget:InitData({
    _executionId = self._data.AnimShowID,
    _index = self._index,
    fOnFinisherSelected = function(selectedIndex)
      local owner = itemWidget._chatActionOwner
      local actionIndex = selectedIndex or itemWidget._chatActionIndex
      if owner and actionIndex then
        owner:_OnItemClicked(actionIndex)
      end
    end,
    fOnFinisherUsing = nil
  })
end

-- Original source @ChatAction.lua, lines 137-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:_ApplyItemLevelType]
ChatAction.ApplyItemLevelType = function(self)
  local itemWidget = self._itemWidget
  local level = self._data and tonumber(self._data.Level)
  if not level then
    return
  end
  if itemWidget.SetLevelType then
    itemWidget:SetLevelType(level)
  end
  local wtItemQuality = itemWidget.Wnd and itemWidget:Wnd("wtItemQuality", UIImage)
  if isvalid(wtItemQuality) then
    wtItemQuality:SetCppValue("BpType", level - 1)
    if wtItemQuality.BP_SetType then
      wtItemQuality:BP_SetType()
    end
    local qualityColor = HeroConfig.OperatorItemColor and HeroConfig.OperatorItemColor[level]
    if qualityColor then
      wtItemQuality:SetColorAndOpacity(qualityColor)
    end
  end
end

-- Original source @ChatAction.lua, lines 162-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:SetSelected]
ChatAction.SetSelected = function(self, bSelected)
  local itemWidget = self._itemWidget
  if not itemWidget then
    return
  end
  if itemWidget.OnSelected then
    itemWidget:OnSelected(bSelected)
  else
    self:_ApplySelectedVisual(bSelected)
  end
end

-- Original source @ChatAction.lua, lines 175-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:_ApplySelectedVisual]
ChatAction.ApplySelectedVisual = function(self, bSelected)
  local itemWidget = self._itemWidget
  if not itemWidget then
    return
  end
  local wtSelected = itemWidget:Wnd("WBP_SlotCompSelected", UIWidgetBase)
  if not isvalid(wtSelected) then
    return
  end
  if bSelected then
    wtSelected:SelfHitTestInvisible()
  else
    wtSelected:Collapsed()
  end
end

-- Original source @ChatAction.lua, lines 193-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:_ApplyLocked]
ChatAction.ApplyLocked = function(self)
  local itemWidget = self._itemWidget
  local data = self._data
  if not (itemWidget.OnLocked and Server and Server.HeroServer) or not Server.HeroServer.IsAccessoryUnlocked then
    return
  end
  local heroId = Module.Hero and Module.Hero:GetCurShowHeroId(false)
  local isUnlocked = false
  if heroId then
    isUnlocked = Server.HeroServer:IsAccessoryUnlocked(heroId, tonumber(data.AnimShowID)) == true
  end
  itemWidget:OnLocked(isUnlocked)
end

-- Original source @ChatAction.lua, lines 208-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatAction][string:RefreshSelectedItems]
ChatAction.RefreshSelectedItems = function(actionMap, selectedIndex)
  if not actionMap then
    return
  end
  for i, action in pairs(actionMap) do
    if action and action.SetSelected then
      action:SetSelected(i == selectedIndex)
    end
  end
end

return ChatAction
