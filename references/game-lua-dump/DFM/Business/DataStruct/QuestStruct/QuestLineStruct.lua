-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.QuestStruct.QuestLineStruct
-- Debug source: @QuestLineStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/QuestStruct/QuestLineStruct.lua
-- Native chunk: module_bytecode/000096_QuestLineStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local QuestLineStruct = class("QuestLineStruct", LuaObject)

function QuestLineStruct:Ctor(lineCfg)
  self.questLineId = lineCfg.QuestLineID
  self.questType = lineCfg.QuestType
  self.lineName = lineCfg.LineName
  self.lineCover = lineCfg.LineCover
  self.lineTab = lineCfg.LineTab
  self.rootQuestId = lineCfg.RootQuestID
  self.openLimits = lineCfg.OpenLimits
  self.bUnopenShow = lineCfg.IsUnopenShow
  self.questPublishNPCId = lineCfg.QuestPublishNpcId
  self.merchantId = lineCfg.MerchantId
  self.openLevel = lineCfg.OpenLevel
  self.bLineOpened = #self.openLimits <= 0 and self.openLevel <= 0
  self._totalQuestNum = 0
  self._rebirthID = 0
end

function QuestLineStruct:HotFixQuestLine(lineCfg)
  self.questType = lineCfg.QuestType
  self.lineName = lineCfg.LineName
  self.lineCover = lineCfg.LineCover
  self.lineTab = lineCfg.LineTab
  self.questPublishNPCId = lineCfg.QuestPublishNpcId
  self.merchantId = lineCfg.MerchantId
  self.rootQuestId = lineCfg.RootQuestID
  self.openLevel = lineCfg.OpenLevel
  self.openLimits = lineCfg.OpenLimits
  self.bUnopenShow = lineCfg.IsUnopenShow
  self._totalQuestNum = 0
  self:IsLineOpend()
end

function QuestLineStruct:IsLineOpend()
  self.bLineOpened = Server.RoleInfoServer.seasonLevel >= self.openLevel and Server.QuestServer:IsQuestCompleted(self.openLimits)
  return self.bLineOpened
end

function QuestLineStruct:IsLineNeedShow()
  local ret = false
  if self:IsLineOpend() or self.bUnopenShow then
    ret = true
  end
  return ret
end

function QuestLineStruct:GetTotalQuestNum()
  if self._totalQuestNum == 0 then
    local stack = {
      self.rootQuestId
    }
    local cnt = 0
    while 0 < #stack do
      local node = table.remove(stack)
      cnt = cnt + 1
      local questInfo = Server.QuestServer:GetQuestInfoById(node)
      if questInfo then
        local children = questInfo._postQuestList
        if children then
          for i = 1, #children do
            table.insert(stack, children[i].id)
          end
        end
      end
    end
    self._totalQuestNum = cnt
  end
  return self._totalQuestNum
end

function QuestLineStruct:GetCompletedQuestNum()
  local stack = {
    self.rootQuestId
  }
  local cnt = 0
  while 0 < #stack do
    local node = table.remove(stack)
    local questInfo = Server.QuestServer:GetQuestInfoById(node)
    if questInfo then
      if questInfo.state == QuestState.Rewarded then
        cnt = cnt + 1
      end
      local children = questInfo._postQuestList
      if children then
        for i = 1, #children do
          table.insert(stack, children[i].id)
        end
      end
    end
  end
  return cnt
end

return QuestLineStruct
