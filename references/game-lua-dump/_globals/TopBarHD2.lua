-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @TopBarHD2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TopBarHD2 = {}

-- Original source @TopBarHD2.lua, lines 150-152.
-- First live path: PRIMARY.debug.registry[number:23338].<upvalue:callback>
TopBarHD2.callback = function()
  return self:_OnGetTabItemCount(1)
end

-- Original source @TopBarHD2.lua, lines 153-155.
-- First live path: PRIMARY.debug.registry[number:23340].<upvalue:callback>
TopBarHD2.callback__L153_155 = function(_, position, itemWidget)
  return self:_OnProcessTabItem(position, itemWidget, 1)
end

-- Original source @TopBarHD2.lua, lines 156-158.
-- First live path: PRIMARY.debug.registry[number:23342].<upvalue:callback>
TopBarHD2.callback__L156_158 = function(_, tabIndex, lastTabIndex)
  return self:_OnTabIndexChanged(tabIndex, lastTabIndex, 1)
end

-- Original source @TopBarHD2.lua, lines 167-169.
-- First live path: PRIMARY.debug.registry[number:23345].<upvalue:callback>
TopBarHD2.callback__L167_169 = function()
  return self:_OnGetTabItemCount(2)
end

-- Original source @TopBarHD2.lua, lines 170-172.
-- First live path: PRIMARY.debug.registry[number:23347].<upvalue:callback>
TopBarHD2.callback__L170_172 = function(_, position, itemWidget)
  return self:_OnProcessTabItem(position, itemWidget, 2)
end

-- Original source @TopBarHD2.lua, lines 173-175.
-- First live path: PRIMARY.debug.registry[number:23349].<upvalue:callback>
TopBarHD2.callback__L173_175 = function(_, tabIndex, lastTabIndex)
  return self:_OnTabIndexChanged(tabIndex, lastTabIndex, 2)
end

-- Original source @TopBarHD2.lua, lines 202-204.
-- First live path: PRIMARY.debug.registry[number:23358].<upvalue:callback>
TopBarHD2.callback__L202_204 = function()
  return self:_OnGetTabItemCount(3)
end

-- Original source @TopBarHD2.lua, lines 205-207.
-- First live path: PRIMARY.debug.registry[number:23360].<upvalue:callback>
TopBarHD2.callback__L205_207 = function(_, position, itemWidget)
  return self:_OnProcessTabItem(position, itemWidget, 3)
end

-- Original source @TopBarHD2.lua, lines 208-210.
-- First live path: PRIMARY.debug.registry[number:23362].<upvalue:callback>
TopBarHD2.callback__L208_210 = function(_, tabIndex, lastTabIndex)
  return self:_OnTabIndexChanged(tabIndex, lastTabIndex, 3)
end

-- Original source @TopBarHD2.lua, lines 666-677.
-- First live path: PRIMARY.debug.registry[number:23312]
TopBarHD2.TopBarHD2 = function(self, reason)
  self:_OnHideCurrencyTips()

  local function onTipLoaded(uiIns)
    local currencyData = self._preIDForShowList or {}
    uiIns:SetCurrencyData(currencyData)
    self._wtTipsAnchor_Currency:BindTipsWidget(uiIns)
  end

  self._currencyTipHandle = Facade.UIManager:AsyncShowUI(UIName2ID.CurrencyTipsHD, onTipLoaded)
end

-- Original source @TopBarHD2.lua, lines 679-686.
-- First live path: PRIMARY.debug.registry[number:23314]
TopBarHD2.TopBarHD2__L679_686 = function(self, reason)
  self._wtTipsAnchor_Currency:UnBindTipsWidget()
  if self._currencyTipHandle then
    Facade.UIManager:CloseUIByHandle(self._currencyTipHandle)
    self._currencyTipHandle = nil
  end
end

return TopBarHD2
