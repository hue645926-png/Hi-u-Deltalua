-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelTopTips
-- Debug sources: @ItemDetailPanelTopTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailPanelTopTips = {}

-- Original source @ItemDetailPanelTopTips.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelTopTips][string:Ctor]
ItemDetailPanelTopTips.Ctor = function(self)
  self._wtCloseBtn = self:Wnd("wCloseBtn", UIButton)
  self._wtCloseBtn:SetActive(true)
  self._wtCloseBtn:Event("OnClicked", self._OnCloseBtnClick, self)
end

-- Original source @ItemDetailPanelTopTips.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelTopTips][string:OnInitExtraData]
ItemDetailPanelTopTips.OnInitExtraData = function(self, fCloseCallback)
  self._fCloseCallback = fCloseCallback
end

-- Original source @ItemDetailPanelTopTips.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelTopTips][string:Destroy]
ItemDetailPanelTopTips.Destroy = function(self)
  self._fCloseCallback = nil
end

-- Original source @ItemDetailPanelTopTips.lua, lines 24-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelTopTips][string:OnShowBegin]
ItemDetailPanelTopTips.OnShowBegin = function(self)
end

-- Original source @ItemDetailPanelTopTips.lua, lines 27-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelTopTips][string:_OnCloseBtnClick]
ItemDetailPanelTopTips.OnCloseBtnClick = function(self)
  if self._fCloseCallback then
    self:_fCloseCallback()
  end
end

-- Original source @ItemDetailPanelTopTips.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelTopTips][string:PlayTipsAnimation]
ItemDetailPanelTopTips.PlayTipsAnimation = function(self)
  self:_InternalCheckInAnimation()
  self:_InternalPlayAnimation()
end

-- Original source @ItemDetailPanelTopTips.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelTopTips][string:_InternalPlayAnimation]
ItemDetailPanelTopTips.InternalPlayAnimation = function(self)
  local animation = self.WBP_ItemDetailPanel_TopTips_in
  local playMode = EUMGSequencePlayMode.Forward
  self:PlayAnimation(animation, 0, 1, playMode, 1, false)
end

-- Original source @ItemDetailPanelTopTips.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelTopTips][string:_InternalCheckInAnimation]
ItemDetailPanelTopTips.InternalCheckInAnimation = function(self)
  self:_InternalCheckAnimation(self.WBP_ItemDetailPanel_TopTips_in)
end

-- Original source @ItemDetailPanelTopTips.lua, lines 48-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanelTopTips][string:_InternalCheckAnimation]
ItemDetailPanelTopTips.InternalCheckAnimation = function(self, animation)
  local bIsValid = isvalid(animation)
  if not bIsValid then
    return
  end
  local bInAniPlaying = self:IsAnimationPlaying(animation)
  if not bInAniPlaying then
    return
  end
  self:StopAnimation(animation)
end

return ItemDetailPanelTopTips
