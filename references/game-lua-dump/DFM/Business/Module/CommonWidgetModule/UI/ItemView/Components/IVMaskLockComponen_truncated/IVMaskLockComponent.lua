-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMaskLockComponen<truncated>
-- Debug sources: @IVMaskLockComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVMaskLockComponen_truncated = {}

-- Original source @IVMaskLockComponent.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMaskLockComponen<truncated>][string:Ctor]
IVMaskLockComponen_truncated.Ctor = function(self)
  self._wtDesc = self:Wnd("RichTextBlock_35", UITextBlock)
  self._wtIcon = self:Wnd("DFCanvasPanel_59", UIWidgetBase)
  self.shopItem = nil
  self.goods = nil
end

-- Original source @IVMaskLockComponent.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMaskLockComponen<truncated>][string:RefreshComponent]
IVMaskLockComponen_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
end

-- Original source @IVMaskLockComponent.lua, lines 23-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMaskLockComponen<truncated>][string:BindShopItem]
IVMaskLockComponen_truncated.BindShopItem = function(self, shopItem)
  if not shopItem then
    return
  end
  self.shopItem = shopItem
  if shopItem:GetIsUnlock() then
    self:EnableComponent(false)
  else
    self._wtDesc:SelfHitTestInvisible()
    self:EnableComponent(true)
    self._wtDesc:SetText(shopItem:GetUnlockLvRichText())
  end
end

-- Original source @IVMaskLockComponent.lua, lines 38-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMaskLockComponen<truncated>][string:BindGoods]
IVMaskLockComponen_truncated.BindGoods = function(self, goods)
  if not goods then
    return
  end
  self.goods = goods
  if goods:GetIsUnlock() then
    if goods:GetIsSufficient() then
      self:EnableComponent(false)
    else
      local txt = ""
      if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
        txt = Module.CommonWidget.Config.Loc.TheLimitHasBeenReached
      else
        txt = Module.CommonWidget.Config.Loc.SoldOut
      end
      self:EnableComponent(true)
      self._wtIcon:Collapsed()
      self._wtDesc:SelfHitTestInvisible()
      self:SetDescText(txt)
    end
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    local unlockInfos = goods:GetUnlockInfos()
    self:EnableComponent(true)
    self._wtIcon:SelfHitTestInvisible()
    if unlockInfos and unlockInfos.shopInfo and not unlockInfos.shopInfo.bUnlock then
      self._wtDesc:SelfHitTestInvisible()
      self:SetDescText(unlockInfos.shopInfo.unlockTips)
    else
      self._wtDesc:Collapsed()
    end
  else
    self:EnableComponent(true)
    self._wtDesc:Collapsed()
    self._wtIcon:SelfHitTestInvisible()
  end
end

-- Original source @IVMaskLockComponent.lua, lines 88-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMaskLockComponen<truncated>][string:BindProduct]
IVMaskLockComponen_truncated.BindProduct = function(self, product)
  if not product then
    return
  end
  if Module.BlackSite:CheckItemUnlockByID(product.id) then
    self:EnableComponent(false)
  else
    self:EnableComponent(true)
    self._wtIcon:SelfHitTestInvisible()
    self._wtDesc:SelfHitTestInvisible()
    self:SetDescText("")
  end
end

-- Original source @IVMaskLockComponent.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMaskLockComponen<truncated>][string:SetTextActive]
IVMaskLockComponen_truncated.SetTextActive = function(self, bActive)
  self._wtDesc:SetActive(bActive)
end

-- Original source @IVMaskLockComponent.lua, lines 106-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMaskLockComponen<truncated>][string:SetDescText]
IVMaskLockComponen_truncated.SetDescText = function(self, text)
  if text == nil then
    text = ""
  end
  self._wtDesc:SetText(text)
end

-- Original source @IVMaskLockComponent.lua, lines 114-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMaskLockComponen<truncated>][string:SetShowDesc]
IVMaskLockComponen_truncated.SetShowDesc = function(self, bShow)
  if bShow then
    self._wtDesc:SelfHitTestInvisible()
  else
    self._wtDesc:Collapsed()
  end
end

-- Original source @IVMaskLockComponent.lua, lines 122-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMaskLockComponen<truncated>][string:IsShowLockIcon]
IVMaskLockComponen_truncated.IsShowLockIcon = function(self, bShow)
  if bShow then
    self._wtIcon:SelfHitTestInvisible()
  else
    self._wtIcon:Collapsed()
  end
end

return IVMaskLockComponen_truncated
