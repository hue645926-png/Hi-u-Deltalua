-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic
-- Debug sources: @ReddotTrieViewLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotTrieViewLogic = {}

-- Original source @ReddotTrieViewLogic.lua, lines 12-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:GetReddotTypeName]
ReddotTrieViewLogic.GetReddotTypeName = function(reddotType)
  if reddotType == EReddotType.None then
    return "ReddotType.None"
  end
  if reddotType == EReddotType.Normal then
    return "ReddotType.Normal"
  end
  if reddotType == EReddotType.New then
    return "ReddotType.New"
  end
  if reddotType == EReddotType.Number then
    return "ReddotType.Number"
  end
  if reddotType == EReddotType.Strong then
    return "ReddotType.Strong"
  end
  if reddotType == EReddotType.Reward then
    return "ReddotType.Reward"
  end
  if reddotType == EReddotType.Todo then
    return "ReddotType.Todo"
  end
  return ""
end

-- Original source @ReddotTrieViewLogic.lua, lines 23-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:GetReddotViewID]
ReddotTrieViewLogic.GetReddotViewID = function(reddotType)
  if reddotType == EReddotType.Normal then
    return UIName2ID.ReddotDotNormal
  end
  if reddotType == EReddotType.New then
    return UIName2ID.ReddotDotNew
  end
  if reddotType == EReddotType.Number then
    return UIName2ID.ReddotDotNumber
  end
  if reddotType == EReddotType.Strong then
    return UIName2ID.ReddotDotStrong
  end
  if reddotType == EReddotType.Reward then
    return UIName2ID.ReddotDotReward
  end
  if reddotType == EReddotType.Todo then
    return UIName2ID.ReddotDotTodo
  end
  return -1
end

-- Original source @ReddotTrieViewLogic.lua, lines 34-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:CreateReddot]
ReddotTrieViewLogic.CreateReddot = function(reddotCreationParams, weakReddotWidgt)
  if ReddotTrieViewLogic.IsTargetWidgetValid(reddotCreationParams.targetWidget) then
    local reddotViewID = ReddotTrieViewLogic.GetReddotViewID(reddotCreationParams.reddotType)
    if reddotViewID ~= -1 then
      reddotCreationParams.reddotViewID = reddotViewID
      if Module.ReddotTrie.Field:GetReddotTrieMainPanelHandle() then
        local mainPanel = Module.ReddotTrie.Field:GetReddotTrieMainPanelHandle():GetUIIns()
        if mainPanel then
          mainPanel:AddReddot(reddotCreationParams, weakReddotWidgt)
        else
          local createTask = {reddotCreationParams = reddotCreationParams, weakReddotWidgt = weakReddotWidgt}
          Module.ReddotTrie.Field:PushMainPanelStackTasks(createTask)
          loginfo("Module.ReddotTrie.Field:PushMainPanelStackTasks(reddotCreationParams)")
        end
      else
        local createTask = {reddotCreationParams = reddotCreationParams, weakReddotWidgt = weakReddotWidgt}
        Module.ReddotTrie.Field:PushMainPanelStackTasks(createTask)
        loginfo("ReddotTrieViewLogic.CreateReddot CreateReddotTrieMainPanel Module.ReddotTrie.Field:PushMainPanelStackTasks(reddotCreationParams)")
        ReddotTrieViewLogic.CreateReddotTrieMainPanel()
      end
    end
  else
    logerror("ReddotTrieViewLogic.CreateReddot reddotCreationParams.targetWidget not valid or not Placeable")
    logtable(reddotCreationParams)
  end
end

-- Original source @ReddotTrieViewLogic.lua, lines 67-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:ReturnReddotIns]
ReddotTrieViewLogic.ReturnReddotIns = function(reddotIns)
  if Module.ReddotTrie.Field:GetReddotTrieMainPanelHandle() then
    local mainPanel = Module.ReddotTrie.Field:GetReddotTrieMainPanelHandle():GetUIIns()
    if mainPanel then
      mainPanel:ReturnReddot(reddotIns)
    else
      logerror("ReddotTrieViewLogic.ReturnReddotIns Handle中的uiIns无效")
    end
  else
    logerror("ReddotTrieViewLogic.ReturnReddotIns 没有ReddotMainPanelHandle")
  end
end

-- Original source @ReddotTrieViewLogic.lua, lines 80-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:IsTargetWidgetValid]
ReddotTrieViewLogic.IsTargetWidgetValid = function(weakTargetWidget)
  local targetWidget = getfromweak(weakTargetWidget)
  if targetWidget and ReddotTrieViewLogic.IsValidWidget(targetWidget) and ReddotTrieViewLogic._IsReddotPlaceable(targetWidget) then
    return true
  end
  return false
end

-- Original source @ReddotTrieViewLogic.lua, lines 88-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:IsReddotWidgetValid]
ReddotTrieViewLogic.IsReddotWidgetValid = function(weakReddotWidget)
  local reddotWidget = getfromweak(weakReddotWidget)
  if reddotWidget and reddotWidget.GetIsValid and reddotWidget:GetIsValid() then
    return true
  end
  return false
end

-- Original source @ReddotTrieViewLogic.lua, lines 96-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:IsValidWidget]
ReddotTrieViewLogic.IsValidWidget = function(widget)
  if not widget or not isvalid(widget) then
    return false
  end
  if type(widget) == "table" and not widget.__cppinst then
    return false
  end
  if type(widget) == "table" and widget.__cppinst and not slua.isValid(widget.__cppinst) then
    return false
  end
  if hasdestroy(widget) then
    return false
  end
  return true
end

-- Original source @ReddotTrieViewLogic.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:_IsReddotPlaceable]
ReddotTrieViewLogic.IsReddotPlaceable = function(obj)
  return ReddotTrieViewLogic._IsWidget(obj)
end

-- Original source @ReddotTrieViewLogic.lua, lines 114-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:_IsWidget]
ReddotTrieViewLogic.IsWidget = function(obj)
  if isvalid(obj) and obj.GetClass then
    local objClass = obj:GetClass()
    if issubclass(objClass, UWidget) then
      return true
    end
  end
  return false
end

-- Original source @ReddotTrieViewLogic.lua, lines 124-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:PlaceReddot]
ReddotTrieViewLogic.PlaceReddot = function(targetWidget, reddot, placeMode, placePos, bIsEmbedded, fPlaceOperation)
  if not reddot then
    return
  end
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(reddot)
  local anchors = FAnchors()
  anchors.Minimum = FVector2D(0, 0)
  anchors.Maximum = FVector2D(1, 1)
  if canvasSlot then
    canvasSlot:SetAnchors(anchors)
    canvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
  else
    logwarning("当前红点所在槽位非CanvasSlot,请重新设置", reddotType)
  end
  if placeMode == EReddotPlaceMode.Custom and fPlaceOperation then
    fPlaceOperation(reddot)
  end
  if placePos ~= nil then
    reddot:SetAbsPos(placePos)
  end
end

-- Original source @ReddotTrieViewLogic.lua, lines 149-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:ResizeReddot]
ReddotTrieViewLogic.ResizeReddot = function(reddot, customSize)
  if reddot then
    reddot:SetSize(customSize)
  end
end

-- Original source @ReddotTrieViewLogic.lua, lines 155-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:SetZOrder]
ReddotTrieViewLogic.SetZOrder = function(reddot, zorder)
  if not reddot then
    return
  end
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(reddot)
  if canvasSlot and canvasSlot.SetZOrder then
    canvasSlot:SetZOrder(zorder)
  else
    logerror("ReddotTrieViewLogic.SetZOrder 没有canvasSlot or canvasSlot.SetZOrder")
  end
end

-- Original source @ReddotTrieViewLogic.lua, lines 168-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieViewLogic][string:CreateReddotTrieMainPanel]
ReddotTrieViewLogic.CreateReddotTrieMainPanel = function()
  local preHandle = Module.ReddotTrie.Field:GetReddotTrieMainPanelHandle()
  if not preHandle then
    local mainPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.ReddotTrieMainPanel)
    Module.ReddotTrie.Field:SetReddotTrieMainPanelHandle(mainPanelHandle)
  end
end

return ReddotTrieViewLogic
