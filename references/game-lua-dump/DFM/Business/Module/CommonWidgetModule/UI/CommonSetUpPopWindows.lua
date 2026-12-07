-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonSetUpPopWindows
-- Debug sources: @CommonSetUpPopWindows.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonSetUpPopWindows = {}

-- Original source @CommonSetUpPopWindows.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSetUpPopWindows][string:Ctor]
CommonSetUpPopWindows.Ctor = function(self)
  self.wtContent = self:Wnd("Text_LogoTitle1_1", UITextBlock)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2_1", CommonPopWindows)
end

-- Original source @CommonSetUpPopWindows.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSetUpPopWindows][string:OnInitExtraData]
CommonSetUpPopWindows.OnInitExtraData = function(self, param)
  self._param = param
end

-- Original source @CommonSetUpPopWindows.lua, lines 20-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSetUpPopWindows][string:OnOpen]
CommonSetUpPopWindows.OnOpen = function(self)
  logwarning("CommonSetUpPopWindows:OnInitExtraData")
  if not self._param then
    return
  end
  if self._param.title then
    self._wtCommonPopWinV2:SetTitle(self._param.title)
  end
  if self._param.content then
    self.wtContent:SetText(self._param.content)
  end
  if self._param.hideCloseBtn then
    self._wtCommonPopWinV2:CollapseCloseBtn()
  end
  if self._param.backgroudUnableClick then
    self._wtCommonPopWinV2:SetBackgroudClickable(false)
    self._wtCommonPopWinV2:SetPopIsOnClose(false)
  end
  if self._param.hideEscBtn then
    self._wtCommonPopWinV2:CollapseESCBtn()
    self.OnNavBack = nil
  else
    self.OnNavBack = self._OnNavBack
  end
  if not self._param.btnStyle or self._param.btnStyle == 0 then
  elseif self._param.btnStyle == 1 then
    if self._param.btnText and self._param.btnText[1] and self._param.btnClick and self._param.btnClick[1] then
      local btnText = self._param.btnText[1]
      local btnOnClick = self:GetClickHandler(self._param.btnClick[1])
      self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
        {
          btnText = btnText,
          fClickCallback = btnOnClick,
          caller = self
        }
      })
    else
      logwarning("CommonSetUpPopWindows 参数异常请检查")
    end
  elseif self._param.btnStyle == 2 then
    local btnText1 = self._param.btnText[1]
    local OnClick1 = self._param.btnClick[1]
    local btnText2 = self._param.btnText[2]
    local OnClick2 = self._param.btnClick[2]
    if btnText1 and btnText2 and OnClick1 and OnClick2 then
      local handler1 = self:GetClickHandler(OnClick1)
      local handler2 = self:GetClickHandler(OnClick2)
      self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterCancelConfirm, {
        {
          btnText = btnText1,
          fClickCallback = handler1,
          caller = self
        },
        {
          btnText = btnText2,
          fClickCallback = handler2,
          caller = self
        }
      })
    else
      logwarning("CommonSetUpPopWindows 参数异常请检查")
    end
  end
end

-- Original source @CommonSetUpPopWindows.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSetUpPopWindows][string:_ExitGame]
CommonSetUpPopWindows.ExitGame = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonSetUpPopWindows.lua, lines 102-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSetUpPopWindows][string:_OnCloseBtnClick]
CommonSetUpPopWindows.OnCloseBtnClick = function(self)
  if self._param.btnClick[1] then
    self._param.btnClick[1]()
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonSetUpPopWindows.lua, lines 109-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSetUpPopWindows][string:GetClickHandler]
CommonSetUpPopWindows.GetClickHandler = function(self, onClick)
  local function handler()
    if onClick then
      onClick()
    end
    Facade.UIManager:CloseUI(self)
  end

  return handler
end

-- Original source @CommonSetUpPopWindows.lua, lines 119-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonSetUpPopWindows][string:_OnNavBack]
CommonSetUpPopWindows.OnNavBack = function(self)
  return true
end

return CommonSetUpPopWindows
