-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTip
-- Debug sources: @CharacterBuffDetailTip.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CharacterBuffDetailTip = {}

-- Original source @CharacterBuffDetailTip.lua, lines 11-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTip][string:Ctor]
CharacterBuffDetailTip.Ctor = function(self)
  self._wtWindow = self.wtBuffDetialTipWindow
  self._wtBuffTipGridBox = self.wtBuffTipGridBox
  self._wtBuffItemClass = self.BPBuffItemTipClass
  self._luaWidgets = {}
  self.visbleBuffArray = {}
end

-- Original source @CharacterBuffDetailTip.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTip][string:OnGetBuffItemCount]
CharacterBuffDetailTip.OnGetBuffItemCount = function(self)
  return #self.visbleBuffArray
end

-- Original source @CharacterBuffDetailTip.lua, lines 24-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTip][string:OnProcessItemWidget]
CharacterBuffDetailTip.OnProcessItemWidget = function(self, dataIdx, uiWidget)
  local data = self.visbleBuffArray[dataIdx + 1]
  local buffData = data.buff
  local num = data.num
  local luaWidget
  if self._luaWidgets[uiWidget] then
    luaWidget = self._luaWidgets[uiWidget]
  else
    luaWidget = CharacterBuffDetailTipItem:NewIns(uiWidget)
    self._luaWidgets[uiWidget] = luaWidget
  end
  luaWidget:RefreshData(buffData, num)
end

-- Original source @CharacterBuffDetailTip.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTip][string:InitData]
CharacterBuffDetailTip.InitData = function(self, targetUI)
  self.targetUI = targetUI
  self._bShow = true
end

-- Original source @CharacterBuffDetailTip.lua, lines 44-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTip][string:Tick]
CharacterBuffDetailTip.Tick = function(self, t)
  if self._bShow then
    for key, value in pairs(self._luaWidgets) do
      value:Tick(t)
    end
  end
end

-- Original source @CharacterBuffDetailTip.lua, lines 53-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTip][string:UpdateBuffTip]
CharacterBuffDetailTip.UpdateBuffTip = function(self, visbleBuffArray)
  visbleBuffArray = visbleBuffArray or {}
  if not self.BPBuffItemTipClass then
    logerror("CharacterBuffDetailTip BPBuffItemTipClass==nil")
    return
  end
  local lastNum = 0
  if self.visbleBuffArray then
    lastNum = #self.visbleBuffArray
  end
  self.visbleBuffArray = visbleBuffArray
  local arrayNum = #visbleBuffArray
  local showNum = 0

  local function AddNewWidget()
    local widget = UWidgetBlueprintLibrary.Create(self, self.BPBuffItemTipClass, nil)
    self._wtBuffTipGridBox:AddChild(widget)
    if widget then
      local luaWidget = CharacterBuffDetailTipItem:NewIns(widget)
      table.insert(self._luaWidgets, luaWidget)
      return luaWidget
    end
  end

  for index = 1, arrayNum do
    showNum = showNum + 1
    local visbleBuffTable = self.visbleBuffArray[index]
    local buffData = visbleBuffTable.buff
    local num = visbleBuffTable.num
    local widget
    if index > #self._luaWidgets then
      widget = AddNewWidget()
    else
      widget = self._luaWidgets[index]
    end
    if widget then
      widget:RefreshData(buffData, num)
    end
  end
  if 1 <= showNum and showNum <= #self._luaWidgets then
    self._luaWidgets[showNum]:SetLineVisibility(ESlateVisibility.Collapsed)
  end
  for i = showNum + 1, #self._luaWidgets do
    self._luaWidgets[i]:Hide()
  end
end

-- Original source @CharacterBuffDetailTip.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTip][string:OnAnim_OutFinsh]
CharacterBuffDetailTip.OnAnim_OutFinsh = function(self)
end

return CharacterBuffDetailTip
