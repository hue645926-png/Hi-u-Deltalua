-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplayItem
-- Debug sources: @AssemblyCardDisplayItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyCardDisplayItem = {}

-- Original source @AssemblyCardDisplayItem.lua, lines 12-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplayItem][string:Ctor]
AssemblyCardDisplayItem.Ctor = function(self)
  loginfo("AssemblyCardDisplayItem:Ctor")
  self._wtHeroIcon = self:Wnd("DFImage_Icon", UIImage)
  self._wtPlayName = self:Wnd("DFTextBlock_112", UITextBlock)
  self._wtHeroTitle = self:Wnd("DFTextBlock", UITextBlock)
  self._wtHeroBadge1 = self:Wnd("DFImage_84", UIImage)
  self._wtHeroBadge2 = self:Wnd("DFImage_1", UIImage)
  self._wtHeroBadge3 = self:Wnd("DFImage_2", UIImage)
  self._badgeList = {
    self._wtHeroBadge1,
    self._wtHeroBadge2,
    self._wtHeroBadge3
  }
  for k, v in pairs(self._badgeList) do
    v:Collapsed()
  end
  self._wtHeroTitle:Collapsed()
  self:SetCppValue("bHandleHover", true)
  self:Event("OnHovered", self._OnHovered, self)
  self:Event("OnUnHovered", self._OnUnHovered, self)
end

-- Original source @AssemblyCardDisplayItem.lua, lines 38-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplayItem][string:OnInitExtraData]
AssemblyCardDisplayItem.OnInitExtraData = function(self)
  loginfo("AssemblyCardDisplayItem:OnInitExtraData")
end

-- Original source @AssemblyCardDisplayItem.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplayItem][string:OnOpen]
AssemblyCardDisplayItem.OnOpen = function(self)
  loginfo("AssemblyCardDisplayItem:OnOpen")
end

-- Original source @AssemblyCardDisplayItem.lua, lines 49-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplayItem][string:OnClose]
AssemblyCardDisplayItem.OnClose = function(self)
  loginfo("AssemblyCardDisplayItem:OnClose")
end

-- Original source @AssemblyCardDisplayItem.lua, lines 55-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplayItem][string:SetInfo]
AssemblyCardDisplayItem.SetInfo = function(self, info)
  loginfo("AssemblyCardDisplayItem:SetInfo")
  local heroTitleId
  local heroBadges = {}
  for k, v in pairs(info.accessories) do
    if v.is_unlock and v.is_selected then
      if self:CheckIdByPrefix(v.item.prop_id, heroTitlePrefix) then
        heroTitleId = v.item.prop_id
      elseif self:CheckIdByPrefix(v.item.prop_id, heroBadgePrefix) then
        table.insert(heroBadges, v.item)
      end
    end
  end
  table.sort(heroBadges, function(a, b)
    return a.slot < b.slot
  end)
  if heroTitleId then
    local heroTitleData = Facade.TableManager:GetTable("HeroTitleData")
    local heroTitleInfo = heroTitleData[tostring(heroTitleId)]
    if heroTitleInfo then
      self._wtHeroTitle:SetText(heroTitleInfo.HeroTitleName)
      self._wtHeroTitle:SelfHitTestInvisible()
    end
  end
  local heroBadgeData = Facade.TableManager:GetTable("HeroBadgeData")
  for k, v in pairs(heroBadges) do
    local heroBadgeInfo = heroBadgeData[tostring(v.prop_id)]
    if heroBadgeInfo then
      local badgeIcon = self._badgeList[k]
      if badgeIcon then
        badgeIcon:AsyncSetImagePath(heroBadgeInfo.BadgeImage)
        badgeIcon:SelfHitTestInvisible()
      end
    end
  end
  local heroCardData = Facade.TableManager:GetTable("HeroCardData")
  local cardPath
  if heroCardData then
    for _, data in pairs(heroCardData) do
      if table.contains(data.BelongedHeroIDs, tostring(info.hero_id)) then
        cardPath = data.CardPath
        break
      end
    end
  end
  self._wtHeroIcon:AsyncSetImagePath(cardPath)
  self._wtPlayName:SetText(info.nick_name)
end

-- Original source @AssemblyCardDisplayItem.lua, lines 104-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplayItem][string:CheckIdByPrefix]
AssemblyCardDisplayItem.CheckIdByPrefix = function(self, id, prefix)
  loginfo("AssemblyCardDisplayItem:CheckIdByPrefix", "id", id, "prefix", prefix)
  local startPos = string.find(id, prefix)
  if startPos and startPos == 1 then
    return true
  else
    return false
  end
end

-- Original source @AssemblyCardDisplayItem.lua, lines 114-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplayItem][string:_OnHovered]
AssemblyCardDisplayItem.OnHovered = function(self)
  loginfo("AssemblyCardDisplayItem:_OnHovered", self)
  self:PlayWidgetAnim(self.WBP_Assembly_CardDisplay_Item_HoverAni)
end

-- Original source @AssemblyCardDisplayItem.lua, lines 119-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplayItem][string:_OnUnHovered]
AssemblyCardDisplayItem.OnUnHovered = function(self)
  loginfo("AssemblyCardDisplayItem:_OnUnHovered", self)
  self:StopWidgetAnim(self.WBP_Assembly_CardDisplay_Item_HoverAni)
end

return AssemblyCardDisplayItem
