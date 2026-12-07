-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic
-- Debug sources: @ModuleUnlockLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleUnlockLogic = {}

-- Original source @ModuleUnlockLogic.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:_AddListeners]
ModuleUnlockLogic.AddListeners = function()
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:AddListener(ModuleUnlockLogic._OnSwitchMoudleUnlock)
end

-- Original source @ModuleUnlockLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:_RemoveListeners]
ModuleUnlockLogic.RemoveListeners = function()
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:RemoveListener(ModuleUnlockLogic._OnSwitchMoudleUnlock)
end

-- Original source @ModuleUnlockLogic.lua, lines 23-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:SetButtonModuleUnlock]
ModuleUnlockLogic.SetButtonModuleUnlock = function(button, moduleData)
  if not (moduleData.moduleID and moduleData.fOnClickCallback) or not moduleData.caller then
    return
  end
  declare_if_nil(moduleData, "bGrey", true)
  declare_if_nil(moduleData, "bShowUnlockTips", false)
  declare_if_nil(moduleData, "bShowUnlockBtnTxt", false)
  declare_if_nil(moduleData, "bIntercept", false)
  declare_if_nil(moduleData, "originalEnable", true)
  declare_if_nil(moduleData, "originalBtnTxt", "")
  local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(moduleData.moduleID)
  if moduleUnlockInfo then
    moduleData.bIsUnlocked = moduleUnlockInfo.bIsUnlocked
    moduleData.unlocktips = moduleUnlockInfo.unlocktips
    moduleData.unlockBtnTxt = moduleUnlockInfo.unlockBtnTxt
    moduleData.widget = button
    if button._cname == "UIButton" then
      if moduleData.bIsUnlocked then
        if moduleData.bGrey then
          button:SetColorAndOpacity(ColorUtil.GetLinearColorByHex("FFFFFFFF"))
        end
      elseif moduleData.bGrey then
        button:SetColorAndOpacity(ColorUtil.GetLinearColorByHex("FFFFFF4C"))
      end
      if moduleData.fOnClickCallback and moduleData.caller then
        if moduleData.bIsUnlocked then
          button:RemoveEvent("OnClicked")
          button:Event("OnClicked", moduleData.fOnClickCallback, moduleData.caller)
        else
          if moduleData.bShowUnlockTips then
            button:RemoveEvent("OnClicked")
            button:Event("OnClicked", function()
              if moduleData.fOnClickCallback and not moduleData.bIntercept then
                moduleData.fOnClickCallback(moduleData.caller)
              end
              Module.CommonTips:ShowSimpleTip(moduleData.unlocktips)
            end, moduleData.caller)
          elseif not moduleData.bIntercept then
            button:RemoveEvent("OnClicked")
            button:Event("OnClicked", moduleData.fOnClickCallback, moduleData.caller)
          end
          Module.ModuleUnlock.Field:AddUnlockModuleWidget(moduleData)
        end
      end
    else
      if moduleData.bIsUnlocked then
        if moduleData.bGrey then
          if button.SetBtnStyle then
            button:SetBtnStyle(0)
          elseif button.SetIsLocked then
            button:SetIsLocked(false)
          end
        end
        if moduleData.bShowUnlockBtnTxt and moduleData.originalBtnTxt ~= "" and button.SetText then
          button:SetText(moduleData.originalBtnTxt)
        end
      else
        if moduleData.bGrey then
          if button.SetBtnStyle then
            button:SetBtnStyle(1)
          elseif button.SetIsLocked then
            button:SetIsLocked(true)
          end
        end
        if moduleData.bShowUnlockBtnTxt and button.SetText then
          button:SetText(moduleData.unlockBtnTxt)
        end
      end
      if moduleData.fOnClickCallback and moduleData.caller then
        if moduleData.bIsUnlocked then
          if button.SetIsEnabledStyle then
            button:SetIsEnabledStyle(true)
          end
          button:RemoveEvent("OnClicked")
          button:Event("OnClicked", moduleData.fOnClickCallback, moduleData.caller)
        else
          if moduleData.bIntercept then
            if button.SetIsEnabledStyle then
              button:SetIsEnabledStyle(false)
            end
          elseif button.SetIsEnabledStyle then
            button:SetIsEnabledStyle(true)
          end
          if moduleData.bShowUnlockTips then
            button:RemoveEvent("OnDeClicked")
            button:Event("OnDeClicked", function(...)
              if moduleData.fOnClickCallback and not moduleData.bIntercept then
                moduleData.fOnClickCallback(...)
              end
              Module.CommonTips:ShowSimpleTip(moduleData.unlocktips)
            end, moduleData.caller)
            button:RemoveEvent("OnClicked")
            button:Event("OnClicked", function(...)
              if moduleData.fOnClickCallback and not moduleData.bIntercept then
                moduleData.fOnClickCallback(...)
              end
              Module.CommonTips:ShowSimpleTip(moduleData.unlocktips)
            end, moduleData.caller)
          elseif not moduleData.bIntercept then
            if button.SetIsEnabledStyle then
              button:SetIsEnabledStyle(true)
            end
            button:RemoveEvent("OnClicked")
            button:Event("OnClicked", moduleData.fOnClickCallback, moduleData.caller)
          end
          Module.ModuleUnlock.Field:AddUnlockModuleWidget(moduleData)
        end
      end
    end
  else
    button:RemoveEvent("OnClicked")
    button:Event("OnClicked", moduleData.fOnClickCallback, moduleData.caller)
  end
end

-- Original source @ModuleUnlockLogic.lua, lines 186-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:SetCheckBoxModuleUnlock]
ModuleUnlockLogic.SetCheckBoxModuleUnlock = function(checkBox, checkBoxWidget, moduleData)
  if not moduleData.moduleID or not moduleData.caller then
    return
  end
  declare_if_nil(moduleData, "bGrey", true)
  declare_if_nil(moduleData, "bShowUnlockTips", false)
  declare_if_nil(moduleData, "bShowUnlockBtnTxt", false)
  declare_if_nil(moduleData, "bIntercept", false)
  declare_if_nil(moduleData, "originalEnable", true)
  declare_if_nil(moduleData, "originalBtnTxt", "")
  local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(moduleData.moduleID)
  if moduleUnlockInfo then
    moduleData.bIsUnlocked = moduleUnlockInfo.bIsUnlocked
    moduleData.unlocktips = moduleUnlockInfo.unlocktips
    moduleData.unlockBtnTxt = moduleUnlockInfo.unlockBtnTxt
    moduleData.widget = checkBoxWidget
    moduleData.checkBox = checkBox
    if moduleData.bIsUnlocked then
      if moduleData.bGrey then
        if checkBoxWidget.SetLockState then
          checkBoxWidget:SetLockState(false)
        else
          checkBoxWidget:SetColorAndOpacity(ColorUtil.GetLinearColorByHex("FFFFFFFF"))
        end
      end
      if moduleData.bShowUnlockBtnTxt and moduleData.originalBtnTxt ~= "" and checkBoxWidget.SetText then
        checkBoxWidget:SetText(moduleData.originalBtnTxt)
      end
    else
      if moduleData.bGrey then
        if checkBoxWidget.SetLockState then
          checkBoxWidget:SetLockState(true)
        else
          checkBoxWidget:SetColorAndOpacity(ColorUtil.GetLinearColorByHex("FFFFFF4C"))
        end
      end
      if moduleData.bShowUnlockBtnTxt and checkBoxWidget.SetText then
        checkBoxWidget:SetText(moduleData.unlockBtnTxt)
      end
    end
    if moduleData.bIsUnlocked then
      checkBox:SetCanBeChecked()
    elseif moduleData.bShowUnlockTips then
      checkBox:SetCanBeChecked(function()
        Module.CommonTips:ShowSimpleTip(moduleData.unlocktips)
        return false
      end, moduleData.caller)
      Module.ModuleUnlock.Field:AddUnlockModuleWidget(moduleData)
    else
      checkBox:SetCanBeChecked()
    end
  end
end

-- Original source @ModuleUnlockLogic.lua, lines 262-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:SetCheckButtonModuleUnlock]
ModuleUnlockLogic.SetCheckButtonModuleUnlock = function(checkButton, moduleData)
  if not (moduleData.moduleID and moduleData.fOnClickCallback) or not moduleData.caller then
    return
  end
  declare_if_nil(moduleData, "bGrey", true)
  declare_if_nil(moduleData, "bShowUnlockTips", false)
  declare_if_nil(moduleData, "bShowUnlockBtnTxt", false)
  declare_if_nil(moduleData, "bIntercept", false)
  declare_if_nil(moduleData, "originalEnable", true)
  declare_if_nil(moduleData, "originalBtnTxt", "")
  local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(moduleData.moduleID)
  if moduleUnlockInfo then
    moduleData.bIsUnlocked = moduleUnlockInfo.bIsUnlocked
    moduleData.unlocktips = moduleUnlockInfo.unlocktips
    moduleData.unlockBtnTxt = moduleUnlockInfo.unlockBtnTxt
    moduleData.widget = checkButton
    moduleData.checkButton = checkButton
    if moduleData.bIsUnlocked then
      if moduleData.bGrey then
        checkButton:SetIsLocked(false)
      end
      if moduleData.bShowUnlockBtnTxt and moduleData.originalBtnTxt ~= "" and checkButton.SetMainTitle then
        checkButton:SetMainTitle(moduleData.originalBtnTxt)
      end
    else
      if moduleData.bGrey then
        checkButton:SetIsLocked(true)
      end
      if moduleData.bShowUnlockBtnTxt and checkButton.SetMainTitle then
        checkButton:SetMainTitle(moduleData.unlockBtnTxt)
      end
    end
    if moduleData.bIsUnlocked then
      moduleData.checkButton:SetIsEnabledStyle(true)
    else
      moduleData.checkButton:SetIsEnabledStyle(false)
    end
  else
    moduleData.checkButton:SetIsEnabledStyle(true)
  end
end

-- Original source @ModuleUnlockLogic.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:OnCheckButtonLockTip]
ModuleUnlockLogic.OnCheckButtonLockTip = function(checkButton)
  Module.CommonTips:ShowSimpleTip(moduleData.unlocktips)
end

-- Original source @ModuleUnlockLogic.lua, lines 317-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:InitGroupBoxModuleUnlock]
ModuleUnlockLogic.InitGroupBoxModuleUnlock = function(GroupBoxIns, checkBoxDatas)
  if GroupBoxIns and checkBoxDatas and table.nums(GroupBoxIns:GetAllChildren()) == table.nums(checkBoxDatas) then
    for _, moduleData in ipairs(checkBoxDatas) do
      local index = moduleData.index
      local checkBox = GroupBoxIns:GetBoxByIndex(index)
      local checkBoxWidget = GroupBoxIns:GetAllChildren()[index]
      ModuleUnlockLogic.SetCheckBoxModuleUnlock(checkBox, checkBoxWidget, moduleData)
    end
  end
end

-- Original source @ModuleUnlockLogic.lua, lines 329-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:RemoveGroupBoxModuleUnlock]
ModuleUnlockLogic.RemoveGroupBoxModuleUnlock = function(GroupBoxIns)
  for i = 1, GroupBoxIns:BoxCount() do
    local checkBox = GroupBoxIns:GetBoxByIndex(i)
    local widgetInfo = Module.ModuleUnlock.Field:GetModuleDataByWidget(checkBox)
    if widgetInfo then
      Module.ModuleUnlock:RemoveWidgetByModuleID(checkBox, widgetInfo.moduleID)
    end
  end
end

-- Original source @ModuleUnlockLogic.lua, lines 340-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:InitCommonTabWidgetModuleUnlock]
ModuleUnlockLogic.InitCommonTabWidgetModuleUnlock = function(commonTabWidget, checkBoxDatas)
  if ULAI.IsSubClassOf(commonTabWidget, UDFCommonTabWidget) then
    local count = commonTabWidget:GetMaxIndex() + 1
    if commonTabWidget and checkBoxDatas and count == table.nums(checkBoxDatas) then
      for _, moduleData in ipairs(checkBoxDatas) do
        local index = moduleData.index
        local itemWidget = commonTabWidget:GetItemWidgetByIndex(index - 1)
        local dfCheckButton = commonTabWidget:TryGetCheckButton(itemWidget)
        if dfCheckButton then
          ModuleUnlockLogic.SetCheckButtonModuleUnlock(dfCheckButton, moduleData)
        end
      end
    end
  end
end

-- Original source @ModuleUnlockLogic.lua, lines 357-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:RemoveCommonTabWidgetModuleUnlock]
ModuleUnlockLogic.RemoveCommonTabWidgetModuleUnlock = function(commonTabWidget)
  if ULAI.IsSubClassOf(commonTabWidget, UDFCommonTabWidget) then
    local count = commonTabWidget:GetMaxIndex() + 1
    for index = 1, count do
      local itemWidget = commonTabWidget:GetItemWidgetByIndex(index - 1)
      local dfCheckButton = commonTabWidget:TryGetCheckButton(itemWidget)
      if dfCheckButton then
        local widgetInfo = Module.ModuleUnlock.Field:GetModuleDataByWidget(dfCheckButton)
        if widgetInfo then
          Module.ModuleUnlock:RemoveWidgetByModuleID(dfCheckButton, widgetInfo.moduleID)
        end
      end
    end
  end
end

-- Original source @ModuleUnlockLogic.lua, lines 376-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:IsModuleUnlock]
ModuleUnlockLogic.IsModuleUnlock = function(moduleID)
  return Server.ModuleUnlockServer:IsModuleUnlock(moduleID)
end

-- Original source @ModuleUnlockLogic.lua, lines 383-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:GetModuleUnlockInfoById]
ModuleUnlockLogic.GetModuleUnlockInfoById = function(moduleID)
  return Server.ModuleUnlockServer:GetModuleUnlockInfoById(moduleID)
end

-- Original source @ModuleUnlockLogic.lua, lines 389-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:_OnSwitchMoudleUnlock]
ModuleUnlockLogic.OnSwitchMoudleUnlock = function(moduleID, isUnlock)
  for _, moduleData in pairs(Module.ModuleUnlock.Field:GetWidgetForModuleID(moduleID)) do
    if not hasdestroy(moduleData.widget) and not hasdestroy(moduleData.caller) then
      if moduleData.checkBox then
        ModuleUnlockLogic.SetCheckBoxModuleUnlock(moduleData.widget, moduleData.checkBox, moduleData)
      elseif moduleData.checkButton then
        ModuleUnlockLogic.SetCheckButtonModuleUnlock(moduleData.widget, moduleData)
      else
        ModuleUnlockLogic.SetButtonModuleUnlock(moduleData.widget, moduleData)
      end
    end
  end
  Module.ModuleUnlock.Field:ResetWidgetsByModuleID(moduleID)
end

-- Original source @ModuleUnlockLogic.lua, lines 404-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockLogic][string:NotifyUnlockStateChanged]
ModuleUnlockLogic.NotifyUnlockStateChanged = function()
  Module.ModuleUnlock.Config.evtOnUnlockStateChanged:Invoke()
end

return ModuleUnlockLogic
