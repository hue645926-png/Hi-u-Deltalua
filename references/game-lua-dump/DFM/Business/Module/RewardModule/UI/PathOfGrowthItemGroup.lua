-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.UI.PathOfGrowthItemGroup
-- Debug sources: @PathOfGrowthItemGroup.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PathOfGrowthItemGroup = {}

-- Original source @PathOfGrowthItemGroup.lua, lines 9-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItemGroup][string:Ctor]
PathOfGrowthItemGroup.Ctor = function(self)
  self._wtLevelText = self:Wnd("wtLevelText", UITextBlock)
  self._wtItemsBox = self:Wnd("wtItemsBox", UIWidgetBase)
  self._wtDFImage_157 = self:Wnd("DFImage_157", UIImage)
end

-- Original source @PathOfGrowthItemGroup.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItemGroup][string:OnInitExtraData]
PathOfGrowthItemGroup.OnInitExtraData = function(self)
  self._items = {}
  self._instanceIds = {}
  self._level = -1
end

-- Original source @PathOfGrowthItemGroup.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItemGroup][string:OnOpen]
PathOfGrowthItemGroup.OnOpen = function(self)
  local path = "PaperSprite'/Game/UI/UIAtlas/System/PathofGrowth/BakedSprite/PatnofGrowth_De_38.PatnofGrowth_De_38'"
  self._wtDFImage_157:AsyncSetImagePath(path, false)
end

-- Original source @PathOfGrowthItemGroup.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItemGroup][string:OnClose]
PathOfGrowthItemGroup.OnClose = function(self)
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtItemsBox)
end

-- Original source @PathOfGrowthItemGroup.lua, lines 32-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItemGroup][string:SetGroupData]
PathOfGrowthItemGroup.SetGroupData = function(self, items, level, bIsLastGroup, bIsUnlocked, bIsHighlight)
  self._items = items
  self._level = level or 1
  self._instanceIds = {}
  self._wtLevelText:SetText(self._level)
  self:SetImage(bIsLastGroup == true and 0 or 1)
  self:CreateItemWidgets(bIsUnlocked)
  self:SetStyle(bIsUnlocked, bIsHighlight)
end

-- Original source @PathOfGrowthItemGroup.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItemGroup][string:SetStyle]
PathOfGrowthItemGroup.SetStyle = function(self, bIsUnlocked, bIsHighlight)
  self:SetGroupStyle(bIsUnlocked, bIsHighlight)
  self:SetItemStyle(bIsUnlocked)
end

-- Original source @PathOfGrowthItemGroup.lua, lines 47-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItemGroup][string:SetGroupStyle]
PathOfGrowthItemGroup.SetGroupStyle = function(self, bIsUnlocked, bIsHighlight)
  if hasdestroy(self) then
    return
  end
  if bIsUnlocked then
    if bIsHighlight then
      self:SetType(2)
    else
      self:SetType(0)
    end
  elseif bIsHighlight then
    self:SetType(3)
  else
    self:SetType(1)
  end
end

-- Original source @PathOfGrowthItemGroup.lua, lines 66-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItemGroup][string:SetItemStyle]
PathOfGrowthItemGroup.SetItemStyle = function(self, bIsUnlocked)
  for index, instanceId in ipairs(self._instanceIds) do
    local weakItemUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.PathOfGrowthItem, instanceId)
    local itemWidget = getfromweak(weakItemUIIns)
    if itemWidget then
      itemWidget:SetIsUnLock(bIsUnlocked)
    end
  end
end

-- Original source @PathOfGrowthItemGroup.lua, lines 77-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItemGroup][string:PlayHightLight]
PathOfGrowthItemGroup.PlayHightLight = function(self)
  self:SetItemStyle(true)
  self:SetGroupStyle(true, true)
  Timer.DelayCall(0.2, function()
    self:SetGroupStyle(true, false)
  end)
end

-- Original source @PathOfGrowthItemGroup.lua, lines 88-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItemGroup][string:CreateItemWidgets]
PathOfGrowthItemGroup.CreateItemWidgets = function(self, bIsUnlocked)
  self._instanceIds = {}
  Facade.UIManager:RemoveSubUIByParent(self, self._wtItemsBox)
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  if #self._items > 0 then
    for index, item in ipairs(self._items) do
      local function fAddTask(self)
        local weakItemUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.PathOfGrowthItem, self._wtItemsBox, nil, item, bIsUnlocked)
        
        local itemWidget = getfromweak(weakItemUIIns)
        if itemWidget then
          table.insert(self._instanceIds, instanceId)
          itemWidget:IsVis(index < #self._items)
        end
      end
      
      Facade.LuaFramingManager:RegisterFrameTask(fAddTask, self)
    end
  else
    local function fAddTask(self)
      local weakItemUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.PathOfGrowthItem, self._wtItemsBox, nil, nil, bIsUnlocked)
      
      local itemWidget = getfromweak(weakItemUIIns)
      if itemWidget then
        table.insert(self._instanceIds, instanceId)
        itemWidget:IsVis(false)
      end
    end
    
    Facade.LuaFramingManager:RegisterFrameTask(fAddTask, self)
  end
end

return PathOfGrowthItemGroup
