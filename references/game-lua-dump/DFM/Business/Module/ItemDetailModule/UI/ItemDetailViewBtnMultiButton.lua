-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnMultiButton
-- Debug sources: @ItemDetailViewBtnMultiButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailViewBtnMultiButton = {}

-- Original source @ItemDetailViewBtnMultiButton.lua, lines 10-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnMultiButton][string:Ctor]
ItemDetailViewBtnMultiButton.Ctor = function(self)
  self._wtExtendBtnOverlay = self:Wnd("wExtendBtnOverlay", UIWidgetBase)
  self._wtExtendBtnOverlay:SetVisibility(ESlateVisibility.Collapsed)
  self._wtExtendButtonBox = self:Wnd("wExtendButtonBox", UIScrollBox)
  self._wtBtn0 = self:Wnd("wBtn0", UIButton)
  self._wtBtn0:BindClickEvent(self._OnExtendBtnClicked, self)
  self._wtAddtionPanelSlot = self:Wnd("wAddtionPanelSlot", UIWidgetBase)
  self._bBtnExtend = false
end

-- Original source @ItemDetailViewBtnMultiButton.lua, lines 20-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnMultiButton][string:OnInitExtraData]
ItemDetailViewBtnMultiButton.OnInitExtraData = function(self, itemStruct, btnTypeList, addtionPanelSlot)
  self._itemStruct = itemStruct
  Facade.UIManager:RemoveSubUIByParent(self, self._wtExtendButtonBox)
  self._btnInsts = {}
  if addtionPanelSlot then
    self._wtAddtionPanelSlot = addtionPanelSlot
  end
  for idx, btnType in ipairs(btnTypeList) do
    if 2 < idx then
      local function fLoadFinCallback(mapPath2ResIns)
        local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.CommonTransparenceButton, self._wtExtendButtonBox, nil, true)
        
        if weakUiIns and getfromweak(weakUiIns) then
          local uiIns = getfromweak(weakUiIns)
          if uiIns then
            self:_InitBtn(uiIns, btnType)
            uiIns:SetSize(139, 48)
            uiIns.Slot:SetPadding(FMargin(0, 0, 0, 18))
          end
        else
          logerror("ItemDetailViewBtnMultiButton:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
        end
      end
      
      if Facade.UIManager:CheckUIHasBeenLoaded(UIName2ID.CommonTransparenceButton) then
        local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.CommonTransparenceButton, self._wtExtendButtonBox, nil, true)
        if weakUiIns and getfromweak(weakUiIns) then
          local uiIns = getfromweak(weakUiIns)
          if uiIns then
            self:_InitBtn(uiIns, btnType)
            uiIns:SetSize(139, 48)
            uiIns.Slot:SetPadding(FMargin(0, 0, 0, 18))
          end
        else
          logerror("ItemDetailViewBtnMultiButton:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
        end
      else
        Facade.UIManager:AsyncLoadUIResOnly(UIName2ID.CommonTransparenceButton, fLoadFinCallback, nil)
      end
    else
      local btn = self["wtBtn" .. idx]
      self:_InitBtn(btn, btnType)
    end
  end
end

-- Original source @ItemDetailViewBtnMultiButton.lua, lines 66-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnMultiButton][string:OnClose]
ItemDetailViewBtnMultiButton.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtExtendButtonBox)
  Facade.UIManager:ClearSubUIByParent(self, self._wtAddtionPanelSlot)
end

-- Original source @ItemDetailViewBtnMultiButton.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnMultiButton][string:ReInit]
ItemDetailViewBtnMultiButton.ReInit = function(self, itemStruct, btnTypeList, addtionPanelSlot)
  self:OnInitExtraData(itemStruct, btnTypeList, addtionPanelSlot)
end

-- Original source @ItemDetailViewBtnMultiButton.lua, lines 75-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnMultiButton][string:_OnExtendBtnClicked]
ItemDetailViewBtnMultiButton.OnExtendBtnClicked = function(self)
  self._bBtnExtend = not self._bBtnExtend
  if self._bBtnExtend then
    self._wtExtendBtnOverlay:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtExtendBtnOverlay:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailViewBtnMultiButton.lua, lines 84-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnMultiButton][string:_InitBtn]
ItemDetailViewBtnMultiButton.InitBtn = function(self, btn, btnType)
  if type(btnType.txt) == GlobalStr.FUNCTION then
    local btnText = btnType.txt(self._itemStruct)
    if btnType.txtStyle then
      btnText = string.format(btnType.txtStyle, btnText)
    end
    btn:SetText(btnText)
  elseif btnType.txt and btnType.txt ~= "" then
    local btnText = btnType.txt
    if btnType.txtStyle then
      btnText = string.format(btnType.txtStyle, btnText)
    end
    btn:SetText(btnText)
  end
  if btnType.bEnable == false or type(btnType.bEnable) == GlobalStr.FUNCTION and not btnType.bEnable(self._itemStruct) then
    btn:SetBtnEnable(false)
  else
    btn:SetBtnEnable(true)
  end
  if btnType.styleIndex then
    btn:SetBtnStyle(btnType.styleIndex)
  else
    btn:SetBtnStyle(0)
  end
  if btnType.fOnClick then
    local function OnBtnClicked(itemStruct)
      if self._bBtnExtend then
        self:_OnExtendBtnClicked()
      end
      btnType.fOnClick(itemStruct, self, self._wtAddtionPanelSlot)
    end
    
    btn:BindClickEvent(OnBtnClicked, self._itemStruct)
  end
end

return ItemDetailViewBtnMultiButton
