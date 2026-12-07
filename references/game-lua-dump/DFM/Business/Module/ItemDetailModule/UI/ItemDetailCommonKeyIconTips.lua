-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommonKeyIconTips
-- Debug sources: @ItemDetailCommonKeyIconTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailCommonKeyIconTips = {}

-- Original source @ItemDetailCommonKeyIconTips.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommonKeyIconTips][string:Ctor]
ItemDetailCommonKeyIconTips.Ctor = function(self)
  self._wtDFVerticalBox = self:Wnd("DFVerticalBox_44", UIWidgetBase)
end

-- Original source @ItemDetailCommonKeyIconTips.lua, lines 17-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommonKeyIconTips][string:SetTipsData]
ItemDetailCommonKeyIconTips.SetTipsData = function(self, tipsData)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtDFVerticalBox)
  tipsData = tipsData or {}
  for _, data in ipairs(tipsData) do
    local weakIns, _ = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailCommonKeyIconTipsItem, self._wtDFVerticalBox)
    local uiIns = getfromweak(weakIns)
    if uiIns then
      uiIns:SetData(data.actionName, data.tipsText)
    end
  end
end

-- Original source @ItemDetailCommonKeyIconTips.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommonKeyIconTips][string:SetItemText]
ItemDetailCommonKeyIconTips.SetItemText = function(self)
  self._wtDescriptionText:SetText(self._descriptiontext)
end

-- Original source @ItemDetailCommonKeyIconTips.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommonKeyIconTips][string:PlayRefreshAnimation]
ItemDetailCommonKeyIconTips.PlayRefreshAnimation = function(self)
  self:PlayAnimation(self.WBP_ItemDetailContent_MedicineEffect_suaxin, 0, 1, EUMGSequencePlayMode.Forward, 1, true)
end

-- Original source @ItemDetailCommonKeyIconTips.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailCommonKeyIconTips][string:OnClose]
ItemDetailCommonKeyIconTips.OnClose = function(self)
  Facade.UIManager:RemoveAllSubUI(self)
end

return ItemDetailCommonKeyIconTips
