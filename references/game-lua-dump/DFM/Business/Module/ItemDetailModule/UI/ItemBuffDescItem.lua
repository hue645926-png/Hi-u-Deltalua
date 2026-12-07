-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemBuffDescItem
-- Debug sources: @ItemBuffDescItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemBuffDescItem = {}

-- Original source @ItemBuffDescItem.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBuffDescItem][string:Ctor]
ItemBuffDescItem.Ctor = function(self)
  self._wBuffIcon = self:Wnd("wtBuffIconImg", UIImage)
end

-- Original source @ItemBuffDescItem.lua, lines 16-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBuffDescItem][string:OnInitExtraData]
ItemBuffDescItem.OnInitExtraData = function(self, buffCfg, bShowDesc, bShowStype)
  bShowDesc = setdefault(bShowDesc, true)
  bShowStype = setdefault(bShowStype, true)
  if buffCfg then
    if buffCfg.BuffIconPath then
      local BuffIconPath = FLuaHelper.SoftObjectPtrToString(buffCfg.BuffIconPath)
      self._wBuffIcon:AsyncSetImagePath(BuffIconPath, false)
    end
    if bShowDesc then
      self._wtBuffNameText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtBuffDescBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtBuffNameText:SetText(buffCfg.DisplayName)
      self._wtBuffDescText:SetText(buffCfg.Description)
      self:Bp_SetBuffNameColor(buffCfg.BuffDebuffType)
    else
      self._wtBuffNameText:SetVisibility(ESlateVisibility.Collapsed)
      self._wtBuffDescBox:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  if bShowStype then
    self._wtBuffStyleBp:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtBuffStyleBp:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return ItemBuffDescItem
