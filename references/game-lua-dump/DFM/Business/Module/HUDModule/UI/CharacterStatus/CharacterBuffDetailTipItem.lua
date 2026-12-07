-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTipItem
-- Debug sources: @CharacterBuffDetailTipItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CharacterBuffDetailTipItem = {}

-- Original source @CharacterBuffDetailTipItem.lua, lines 12-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTipItem][string:Ctor]
CharacterBuffDetailTipItem.Ctor = function(self, Ins)
  if Ins then
    if Ins.wtBuffItem01 then
      self._wtBuffItem = CharacterBuffItem:NewIns(Ins.wtBuffItem01)
    end
    self._TxtDesc = Ins.wtDescText
    self._cppIns = Ins
  end
end

-- Original source @CharacterBuffDetailTipItem.lua, lines 23-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTipItem][string:RefreshData]
CharacterBuffDetailTipItem.RefreshData = function(self, buffData, num)
  if self._wtBuffItem then
    self._wtBuffItem:BindBuffData(buffData, num)
  end
  local buffRow = ItemConfigTool.GetBuffById(buffData.BuffID)
  if self.cacheBuffId ~= buffData.BuffID then
    local formatStr = ""
    if buffRow then
      if buffRow.BuffDebuffType == ECharacterBuffDebuffType.Debuff then
        formatStr = HUDConfig.Loc.BuffDetailTipDesc01
      elseif buffRow.BuffDebuffType == ECharacterBuffDebuffType.Buff then
        formatStr = HUDConfig.Loc.BuffDetailTipDesc02
      else
        formatStr = HUDConfig.Loc.BuffDetailTipDesc03
      end
      local finalStr = string.format(formatStr, buffRow.DisplayName, buffRow.Description)
      if self._TxtDesc then
        self._TxtDesc:SetText(finalStr)
      end
    end
  end
  self.cacheBuffId = buffData.BuffID
  self._cppIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @CharacterBuffDetailTipItem.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTipItem][string:Hide]
CharacterBuffDetailTipItem.Hide = function(self)
  self._cppIns:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @CharacterBuffDetailTipItem.lua, lines 59-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTipItem][string:Tick]
CharacterBuffDetailTipItem.Tick = function(self, t)
  if self._wtBuffItem then
    self._wtBuffItem:Tick(t)
  end
end

-- Original source @CharacterBuffDetailTipItem.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffDetailTipItem][string:SetLineVisibility]
CharacterBuffDetailTipItem.SetLineVisibility = function(self, InVisibility)
  self._cppIns:SetLineVisibility(InVisibility)
end

return CharacterBuffDetailTipItem
