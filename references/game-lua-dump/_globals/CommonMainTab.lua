-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonMainTab.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonMainTab = {}

-- Original source @CommonMainTab.lua, lines 10-24.
-- First live path: PRIMARY._G[string:CommonMainTab][string:Ctor]
CommonMainTab.CommonMainTab_Ctor = function(self)
  self.bEnabled = true
  self._wtTabName = self:Wnd("TabName", UITextBlock)
  self._wtMainTabBtn = self:Wnd("MainTabBtn", UIButton)
  self._wtSwitcher = self:Wnd("WidgetSwitcher_0", UIWidgetSwitcher)
  self._wtNamedSlot = self:Wnd("NamedSlot_C", UIWidgetBase)
  self._wtImageIcon = self:Wnd("ImageIcon", UIImage)
  self._wtArrowSwitcher = self:Wnd("ArrowSwitcher", UIWidgetSwitcher)
  self._index = 0
  self._wtMainTabBtn:OverLoadSound(DFMAudioRes.UITab)
  self._wtMainTabBtn:Event("OnClicked", self.OnClicked, self)
end

-- Original source @CommonMainTab.lua, lines 26-28.
-- First live path: PRIMARY._G[string:CommonMainTab][string:OnInitExtraData]
CommonMainTab.CommonMainTab_OnInitExtraData = function(self, idx)
  self._index = idx
end

-- Original source @CommonMainTab.lua, lines 30-31.
-- First live path: PRIMARY._G[string:CommonMainTab][string:OnOpen]
CommonMainTab.CommonMainTab_OnOpen = function(self)
end

-- Original source @CommonMainTab.lua, lines 34-54.
-- First live path: PRIMARY._G[string:CommonMainTab][string:InitBp]
CommonMainTab.CommonMainTab_InitBp = function(self, bSelected, bShowArrow, bShowName, tabName, bLeft, alingment)
  if type(bSelected) == "boolean" then
    self:SetCppValue("Bp_Selected", bSelected)
  end
  if type(bShowArrow) == "boolean" then
    self:SetCppValue("Bp_ShowArrow", bShowArrow)
  end
  if type(bShowName) == "boolean" then
    self:SetCppValue("Bp_IsShowName", bShowName)
  end
  if type(tabName) == "string" then
    self:SetCppValue("ClassName", tabName)
  end
  if type(bLeft) == "boolean" then
    self:SetCppValue("Bp_DirectionIsLeft", bLeft)
  end
  if alingment ~= nil then
    self:SetCppValue("Bp_HAlingment", alingment)
  end
  self:Bp_RefreshTab()
end

-- Original source @CommonMainTab.lua, lines 56-62.
-- First live path: PRIMARY._G[string:CommonMainTab][string:InitTabBtn]
CommonMainTab.CommonMainTab_InitTabBtn = function(self, TabName)
  if type(TabName) ~= "string" then
    TabName = tostring(TabName)
  end
  self:SetCppValue("ClassName", TabName)
  self._wtTabName:SetText(TabName)
end

-- Original source @CommonMainTab.lua, lines 64-72.
-- First live path: PRIMARY._G[string:CommonMainTab][string:ShowNamedSlot]
CommonMainTab.CommonMainTab_ShowNamedSlot = function(self, bShow)
  if bShow then
    self._wtNamedSlot:SelfHitTestInvisible()
    self._wtArrowSwitcher:SetActiveWidgetIndex(0)
  else
    self._wtNamedSlot:Collapsed()
    self._wtArrowSwitcher:SetActiveWidgetIndex(1)
  end
end

-- Original source @CommonMainTab.lua, lines 74-76.
-- First live path: PRIMARY._G[string:CommonMainTab][string:IsNamedSlotShowed]
CommonMainTab.CommonMainTab_IsNamedSlotShowed = function(self)
  return self._wtNamedSlot:IsVisible()
end

-- Original source @CommonMainTab.lua, lines 78-80.
-- First live path: PRIMARY._G[string:CommonMainTab][string:SetOnClickedCallback]
CommonMainTab.CommonMainTab_SetOnClickedCallback = function(self, Func)
  self._wtOnClickedCallback = Func
end

-- Original source @CommonMainTab.lua, lines 82-87.
-- First live path: PRIMARY._G[string:CommonMainTab][string:OnClicked]
CommonMainTab.CommonMainTab_OnClicked = function(self)
  if self._wtOnClickedCallback then
    loginfo("CommonMainTab:OnClicked()")
    self._wtOnClickedCallback()
  end
end

-- Original source @CommonMainTab.lua, lines 92-100.
-- First live path: PRIMARY._G[string:CommonMainTab][string:SetTabEnabled]
CommonMainTab.CommonMainTab_SetTabEnabled = function(self, bEnabled)
  if bEnabled then
    self._wtImageIcon:SetRenderOpacity(DEFAULT_OPACITY)
  else
    self._wtImageIcon:SetRenderOpacity(DISABLED_OPACITY)
  end
  self.bEnabled = bEnabled
end

-- Original source @CommonMainTab.lua, lines 102-104.
-- First live path: PRIMARY._G[string:CommonMainTab][string:GetImageIcon]
CommonMainTab.CommonMainTab_GetImageIcon = function(self)
  return self._wtImageIcon
end

-- Original source @CommonMainTab.lua, lines 106-119.
-- First live path: PRIMARY._G[string:CommonMainTab][string:SetImageIcon]
CommonMainTab.CommonMainTab_SetImageIcon = function(self, imagePath)
  local function OnImageLoadFinished(mapPath2ResIns)
    local sprite
    
    if type(imagePath) == "string" then
      sprite = mapPath2ResIns[imagePath]
    else
      sprite = mapPath2ResIns[imagePath.AssetPathName]
    end
    self:SetCppValue("Bp_Icon", sprite)
    self._wtImageIcon:SetImage(sprite)
  end

  Facade.ResourceManager:AsyncLoadResource(nil, imagePath, OnImageLoadFinished)
end

-- Original source @CommonMainTab.lua, lines 121-123.
-- First live path: PRIMARY._G[string:CommonMainTab][string:GetIndex]
CommonMainTab.CommonMainTab_GetIndex = function(self)
  return self._index
end

-- Original source @CommonMainTab.lua, lines 125-127.
-- First live path: PRIMARY._G[string:CommonMainTab][string:SetTabWidth]
CommonMainTab.CommonMainTab_SetTabWidth = function(self, width)
  self:SetCppValue("Bp_TabSizeWidth", width)
end

return CommonMainTab
