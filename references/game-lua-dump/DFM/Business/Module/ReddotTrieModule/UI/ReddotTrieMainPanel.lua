-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.UI.ReddotTrieMainPanel
-- Debug sources: @ReddotTrieMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotTrieMainPanel = {}

-- Original source @ReddotTrieMainPanel.lua, lines 13-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotTrieMainPanel][string:Ctor]
ReddotTrieMainPanel.Ctor = function(self)
  self._wtTempParent = self:Wnd("CanvasPanel_1", UIWidgetBase)
  self.reddotPrepareTaskDeque = deque.new()
  self.amount = 0
end

-- Original source @ReddotTrieMainPanel.lua, lines 58-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotTrieMainPanel][string:AddGlobalReddot]
ReddotTrieMainPanel.AddGlobalReddot = function(self, uiNavId, componentId, parent, params)
  local reddotIns = self:AddGlobalRegisterSubUI(componentId, uiNavId, true, parent, nil, params)
  if reddotIns then
    if reddotIns.SetInstanceId then
      reddotIns:SetInstanceId(componentId)
    end
    reddotIns:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.amount = self.amount + 1
  loginfo("ReddotTrieMainPanel:AddGlobalReddot", self.amount)
  return reddotIns
end

-- Original source @ReddotTrieMainPanel.lua, lines 73-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotTrieMainPanel][string:RemoveGlobalReddot]
ReddotTrieMainPanel.RemoveGlobalReddot = function(self, componentId)
  self.amount = self.amount - 1
  loginfo("ReddotTrieMainPanel:RemoveGlobalReddot", self.amount)
  return self:RemoveGlobalRegisterSubUI(componentId)
end

-- Original source @ReddotTrieMainPanel.lua, lines 79-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotTrieMainPanel][string:OnInitExtraData]
ReddotTrieMainPanel.OnInitExtraData = function(self)
  self.isOwner = false
  local delayTask = Module.ReddotTrie.Field:PopMainPanelStackTasks()
  while delayTask do
    local reddotCreationParams = delayTask.reddotCreationParams
    local weakReddotWidgt = delayTask.weakReddotWidgt
    self:AddReddot(reddotCreationParams, weakReddotWidgt)
    delayTask = Module.ReddotTrie.Field:PopMainPanelStackTasks()
  end
end

-- Original source @ReddotTrieMainPanel.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotTrieMainPanel][string:OnShowBegin]
ReddotTrieMainPanel.OnShowBegin = function(self)
end

-- Original source @ReddotTrieMainPanel.lua, lines 98-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotTrieMainPanel][string:OnClose]
ReddotTrieMainPanel.OnClose = function(self)
  if self.isOwner then
    self:ClearGlobalRegisterComponents()
    self.isOwner = false
    self.amount = 0
  end
  Module.ReddotTrie.Field:SetReddotTrieMainPanelHandle(nil)
  if self.reddotPrepareTaskDeque and self.reddotPrepareTaskDeque.pop_left and self.reddotPrepareTaskDeque.is_empty then
    while not self.reddotPrepareTaskDeque:is_empty() do
      self.reddotPrepareTaskDeque:pop_left()
    end
  end
  self.reddotPrepareTaskDeque = nil
  Facade.LuaFramingManager:CancelAllFrameTasks()
end

-- Original source @ReddotTrieMainPanel.lua, lines 116-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotTrieMainPanel][string:AddReddot]
ReddotTrieMainPanel.AddReddot = function(self, params, weakReddotWidgt)
  if not self.isOwner then
    self.isOwner = true
  end
  local fAddReddotTask = CreateCallBack(function(self)
    if self.reddotPrepareTaskDeque then
      self.reddotPrepareTaskDeque:pop_left()
    end
    local bReddotWidgetValid = ReddotTrieViewLogic.IsReddotWidgetValid(weakReddotWidgt)
    local bTargetWidgetValid = ReddotTrieViewLogic.IsTargetWidgetValid(params.targetWidget)
    if not bReddotWidgetValid or not bTargetWidgetValid then
      local reddotWidget = getfromweak(weakReddotWidgt)
      if reddotWidget and reddotWidget.curDataNode then
        logerror("ReddotTrieMainPanel:AddReddot 失败obType = ", reddotWidget.curDataNode.obType, "key = ", reddotWidget.curDataNode:GetFullKey())
      end
      logerror("ReddotTrieMainPanel:AddReddot(params) 红点Add错误,reddotWidget或targetWidget无效", "bReddotWidgetValid=", bReddotWidgetValid, "bTargetWidgetValid", bTargetWidgetValid)
      return
    end
    local targetWidget = getfromweak(params.targetWidget)
    local realParent
    local topParent = UWidgetUtil.FindTopAddableChild(targetWidget)
    local botParent = UWidgetUtil.FindBottomAddableParent(targetWidget)
    realParent = topParent or botParent or nil
    if realParent and ReddotTrieViewLogic.IsValidWidget(realParent) then
      local uiNavId = ReddotTrieViewLogic.GetReddotViewID(params.reddotType)
      local reddotIns = self:AddGlobalReddot(uiNavId, self:GetComponentId(), realParent, params)
      if not UWidgetLayoutLibrary.SlotAsCanvasSlot(reddotIns) then
        logerror("ReddotTrieMainPanel:AddReddot(params) 红点Add错误,请检查父节点下是否能存放红点子节点")
        self:ReturnReddot(reddotIns)
        return
      elseif params.onFetchReddot then
        params.onFetchReddot(reddotIns)
      end
    else
      logerror("ReddotTrieMainPanel:AddReddot(params) targetWIdget失效或找不到CanvasPanel")
    end
  end, self)
  if self.reddotPrepareTaskDeque then
    self.reddotPrepareTaskDeque:push_right(Facade.LuaFramingManager:RegisterFrameTask(fAddReddotTask, self, {}, 5))
  end
end

-- Original source @ReddotTrieMainPanel.lua, lines 163-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotTrieMainPanel][string:ReturnReddot]
ReddotTrieMainPanel.ReturnReddot = function(self, reddotIns)
  if reddotIns and reddotIns.instanceId then
    self:RemoveGlobalReddot(reddotIns.instanceId)
  else
    logerror("ReddotTrieMainPanel:ReturnReddot(reddotIns) reddotIns is nil ")
  end
end

-- Original source @ReddotTrieMainPanel.lua, lines 175-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotTrieMainPanel][string:GetComponentId]
ReddotTrieMainPanel.GetComponentId = function(self)
  if not self.componentId then
    self.componentId = 1
  end
  self.componentId = self.componentId + 1
  return self.componentId
end

return ReddotTrieMainPanel
