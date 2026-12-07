-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemBuffDescPanel
-- Debug sources: @ItemBuffDescPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemBuffDescPanel = {}

-- Original source @ItemBuffDescPanel.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBuffDescPanel][string:Ctor]
ItemBuffDescPanel.Ctor = function(self)
  self:Wnd("wtCloseBtn", UIButton):Event("OnClicked", self._OnCloseBtnClick, self)
  self:Wnd("G_Common_PopWindows_02", UIWidgetBase):Wnd("G_Common_PopWindows_Bg", UIWidgetBase):Wnd("Button_0", UIButton):Event("OnClicked", self._OnCloseBtnClick, self)
end

-- Original source @ItemBuffDescPanel.lua, lines 17-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBuffDescPanel][string:OnInitExtraData]
ItemBuffDescPanel.OnInitExtraData = function(self, buffIds)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBuffScrollBox)
  for _, buffId in ipairs(buffIds) do
    local buffCfg = ItemConfigTool.GetBuffById(buffId)
    if buffCfg then
      local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemBuffDescItem, self._wtBuffScrollBox, nil, buffCfg)
      if weakUiIns and getfromweak(weakUiIns) then
      else
        logerror("ItemBuffDescPanel:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
      end
    end
  end
end

-- Original source @ItemBuffDescPanel.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBuffDescPanel][string:_OnCloseBtnClick]
ItemBuffDescPanel.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ItemBuffDescPanel.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBuffDescPanel][string:OnClose]
ItemBuffDescPanel.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBuffScrollBox)
end

return ItemBuffDescPanel
