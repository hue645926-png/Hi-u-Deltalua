-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LiveRadioModule.Logic.LiveRadioLogic
-- Debug sources: @LiveRadioLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LiveRadioLogic = {}

-- Original source @LiveRadioLogic.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.LiveRadioLogic][string:DoSomeThingProcess]
LiveRadioLogic.DoSomeThingProcess = function(...)
end

-- Original source @LiveRadioLogic.lua, lines 22-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.LiveRadioLogic][string:ShowMainPanelProcess]
LiveRadioLogic.ShowMainPanelProcess = function(...)
  Facade.UIManager:AsyncShowUI(UIName2ID.LiveRadioMainPanel, LiveRadioLogic.OnMainPanelCreateFinished, nil, ...)
end

-- Original source @LiveRadioLogic.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.LiveRadioLogic][string:OnMainPanelCreateFinished]
LiveRadioLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.LiveRadio.Field:SetMainPanel(uiIns)
end

-- Original source @LiveRadioLogic.lua, lines 36-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.LiveRadioLogic][string:CloseMainPanelProcess]
LiveRadioLogic.CloseMainPanelProcess = function()
  local mainPanel = Module.LiveRadio.Field:GetMainPanel()
  if mainPanel then
    Facade.UIManager:CloseUI(mainPanel)
  end
end

-- Original source @LiveRadioLogic.lua, lines 158-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.LiveRadioLogic][string:AddLiveRadioActionBind]
LiveRadioLogic.AddLiveRadioActionBind = function()
  _hActionLiveRadio = Facade.UIManager:GetInputMonitor():AddDisplayActionBinding("LiveRadio", EInputEvent.IE_Pressed, LiveRadioLogic._OnActionLiveRadio, nil, EDisplayInputActionPriority.UI_HUD)
end

-- Original source @LiveRadioLogic.lua, lines 169-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.LiveRadioLogic][string:RemoveLiveRadioActionBind]
LiveRadioLogic.RemoveLiveRadioActionBind = function()
  if _hActionLiveRadio then
    Facade.UIManager:GetInputMonitor():RemoveDisplayActoinBingingForHandle(_hActionLiveRadio)
    _hActionLiveRadio = nil
  end
end

-- Original source @LiveRadioLogic.lua, lines 177-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.Logic.LiveRadioLogic][string:_OnActionLiveRadio]
LiveRadioLogic.OnActionLiveRadio = function()
  if Facade.UIManager:GetStackUICount() > 0 or 0 < Facade.UIManager:GetInputMonitor().inputDisCount then
    return
  end
  Module.LiveRadio:ShowMainPanel()
end

return LiveRadioLogic
