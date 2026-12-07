-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel
-- Debug sources: @SystemSettingComminicatePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingComminicatePanel = {}

-- Original source @SystemSettingComminicatePanel.lua, lines 13-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:Ctor]
SystemSettingComminicatePanel.Ctor = function(self)
  self._clientComminicateSetting = ClientComminicateSetting.Get(GetWorld())
  self._battleTable = Facade.TableManager:GetTable("PresetChatBattle")
  self._raidTable = Facade.TableManager:GetTable("PresetChatRaid")
  self._solTable = Facade.TableManager:GetTable("PresetChatSOL")
  self._wtSceneOption = self:Wnd("SceneOption", UIWidgetBase)
  self._wtFlagColorA = self:Wnd("FlagColorAOption", UIWidgetBase)
  self._wtComNumTxt = self:Wnd("DFTextBlock_0", UITextBlock)
  self._chatWidgetTbl = {}
  self._useWidgetTbl = {}
  self._datable = nil
  self._wtCanUseChatList = self:Wnd("wtCanUseChatList", UIWidgetBase)
  self._wtUseChatList = self:Wnd("wtUseChatList", UIWidgetBase)
  self._wtRootScrollBox = self:Wnd("wtRootScrollBox", UIWidgetBase)
  self._wtLanguagePreferTitle = self:Wnd("WBP_SetUp_BtnListTitle", UIWidgetBase)
  self._wtSecondLanguageForPeakGame = self:Wnd("SecondLanguageForPeakGame", UIWidgetBase)
  self._wtSecondLanguageForPeakGame:Wnd("DFButton_0", UIButton):Event("Onclicked", self._OpenSecondLanguage, self)
  self._wtSecondLanguageDFTipsAnchor = UIUtil.WndTipsAnchor(self._wtSecondLanguageForPeakGame, "DFTipsAnchor_58", self.ShowTips, self.CloseTips, self)
  self.__wtSecondLanguageTxt = self._wtSecondLanguageForPeakGame:Wnd("CultureText", UITextBlock)
  self._txtNum = 0
  self._modeTable = {
    [0] = EDFMGamePlayMode.GamePlayMode_SOL,
    [1] = EDFMGamePlayMode.GamePlayMode_Breakthrough
  }
  self._mode = self._modeTable[0]
  self._index = 0
  self._chatTbl = {
    [EDFMGamePlayMode.GamePlayMode_SOL] = self._solTable,
    [EDFMGamePlayMode.GamePlayMode_Breakthrough] = self._battleTable
  }
  self.chatIndexTbl = {
    [EDFMGamePlayMode.GamePlayMode_SOL] = self._clientComminicateSetting.SolChatArray,
    [EDFMGamePlayMode.GamePlayMode_Breakthrough] = self._clientComminicateSetting.BattleChatArray
  }
  self._chatAddFuncTbl = {
    [EDFMGamePlayMode.GamePlayMode_SOL] = ComminicateSettingLogic.ProcessAddSolChat,
    [EDFMGamePlayMode.GamePlayMode_Breakthrough] = ComminicateSettingLogic.ProcessAddBattleChat
  }
  self._chatMinusFuncTbl = {
    [EDFMGamePlayMode.GamePlayMode_SOL] = ComminicateSettingLogic.ProcessMinusSolChat,
    [EDFMGamePlayMode.GamePlayMode_Breakthrough] = ComminicateSettingLogic.ProcessMinusBattleChat
  }
  self._wtFlagPanel = self:Wnd("wtFlagPanel", UIWidgetBase)
  self._wtQuickChatPanel = self:Wnd("wtQuickChatPanel", UIWidgetBase)
  self._wtGroupTab = self:Wnd("wtGroupBox", UIWidgetBase)
  self._wtGroupTab:Event("OnTabIndexChanged", self._SetCheckByIndex, self)
  self:BindBtnEvent()
end

-- Original source @SystemSettingComminicatePanel.lua, lines 77-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:OnOpen]
SystemSettingComminicatePanel.OnOpen = function(self)
  self:InitSecondLanguageTxt()
  if Module.Guide.Config then
    self:AddLuaEvent(Module.Guide.Config.EGuideEvent.evtGuidePubMsg, self._OnGuideMsg, self)
  end
end

-- Original source @SystemSettingComminicatePanel.lua, lines 84-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:OnShowBegin]
SystemSettingComminicatePanel.OnShowBegin = function(self)
  self:_InitCanUseChatList(self._chatTbl[self._mode])
  self:_InitUseChatList()
  self:_InitSetting()
  self._wtRootScrollBox:ScrollToStart()
  self._wtRootScrollBox:EndInertialscrolling()
  Module.Chat:SetPresetChatIschanged(false)
end

-- Original source @SystemSettingComminicatePanel.lua, lines 94-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:OnHide]
SystemSettingComminicatePanel.OnHide = function(self)
  if self._reorderableListComponent then
    self._reorderableListComponent:Reset()
  end
end

-- Original source @SystemSettingComminicatePanel.lua, lines 100-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:BindBtnEvent]
SystemSettingComminicatePanel.BindBtnEvent = function(self)
  self._wtSceneOption:SetBtnClickByIndex(1, function()
    ComminicateSettingLogic.ProcessSceneOption(true)
  end)
  self._wtSceneOption:SetBtnClickByIndex(2, function()
    ComminicateSettingLogic.ProcessSceneOption(false)
  end)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSetSecondLanguage, self.OnSetSecondLanguage, self)
end

-- Original source @SystemSettingComminicatePanel.lua, lines 112-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:_InitSetting]
SystemSettingComminicatePanel.InitSetting = function(self)
  if self._mode == EDFMGamePlayMode.GamePlayMode_SOL then
    self._wtLanguagePreferTitle:Collapsed()
    self._wtSceneOption:Collapsed()
    self._wtSecondLanguageForPeakGame:Collapsed()
  else
    self._wtLanguagePreferTitle:SelfHitTestInvisible()
    self._wtSceneOption:SelfHitTestInvisible()
    self._wtSecondLanguageForPeakGame:SelfHitTestInvisible()
  end
  self._wtSceneOption:InitSettingBtnByBool(self._clientComminicateSetting.bMPSingleClickCreateLocMark)
  self._wtFlagColorA:InitSettingSlider(self._clientComminicateSetting.FlagColorAMin, self._clientComminicateSetting.FlagColorAMax, math.ceil(self._clientComminicateSetting.FlagColorA:Get(self._mode)), function(value)
    ComminicateSettingLogic.ProcessFlagColorA(self._mode, value)
  end, nil, nil, 10)
  if IsBuildRegionCN() then
    self._wtLanguagePreferTitle:Collapsed()
    self._wtSecondLanguageForPeakGame:Collapsed()
  end
end

-- Original source @SystemSettingComminicatePanel.lua, lines 142-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:_SetCheckByIndex]
SystemSettingComminicatePanel.SetCheckByIndex = function(self, index)
  Module.Guide:SendMsg(EGuideMsgSig.SystemSettingCommunicatePanelTabChanged, index, self._index)
  self._index = index
  self._mode = self._modeTable[index]
  self._wtRootScrollBox:ScrollToStart()
  self._wtRootScrollBox:EndInertialscrolling()
  self:_InitCanUseChatList(self._chatTbl[self._mode])
  self:_InitUseChatList()
  self:_InitSetting()
  self:PlayAnimation(self.WBP_SetUp_Comminicate_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SystemSettingComminicatePanel.lua, lines 154-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:_InitCanUseChatList]
SystemSettingComminicatePanel.InitCanUseChatList = function(self, dataTable)
  self._datable = dataTable
  self._chatWidgetTbl = {}
  Facade.UIManager:RemoveSubUIByParent(self, self._wtCanUseChatList)
  for i, info in ipairs(dataTable) do
    local chatWidget, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.SettingQuickChatBtn, self._wtCanUseChatList, nil, self, info.PresetChat, i)
    self._chatWidgetTbl[i] = instanceID
    local uiIns = getfromweak(chatWidget)
    if uiIns then
      uiIns:SetType(0, false)
    end
  end
end

-- Original source @SystemSettingComminicatePanel.lua, lines 169-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:_UpdateChatList]
SystemSettingComminicatePanel.UpdateChatList = function(self)
  local allChildren = self._wtUseChatList:GetAllChildren()
  for index, child in pairs(allChildren) do
    child:SetIndex(index)
    Module.Chat:SetPresetChatIschanged(true)
  end
end

-- Original source @SystemSettingComminicatePanel.lua, lines 177-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:_InitUseChatList]
SystemSettingComminicatePanel.InitUseChatList = function(self)
  self._txtNum = 0
  self._indexTbl = self.chatIndexTbl[self._mode]
  self._useWidgetTbl = {}
  Facade.UIManager:RemoveSubUIByParent(self, self._wtUseChatList)
  for i = 0, 7 do
    local txt
    if i < self._indexTbl:Num() and 0 < self._indexTbl:Get(i) then
      self._txtNum = self._txtNum + 1
      txt = self._datable[self._indexTbl:Get(i)].PresetChat
      local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SettingQuickChatBtn, self._chatWidgetTbl[self._indexTbl:Get(i)])
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:SetType(0, true)
      end
    end
    local useWidget, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.UseChatBtn, self._wtUseChatList, nil, self, txt, i)
    self._useWidgetTbl[i] = instanceID
  end
  self._wtComNumTxt:SetText(string.format(Module.SystemSetting.Config.Loc.CommincateNumTxt, self._indexTbl:Num()))

  local function fOnDragStart(cell)
    cell:SetSelected(true)
  end

  local function fOnDragStop(cell)
    cell:SetSelected(false)
  end

  local function fOnShiftPosFinally(lastIndex, newIndex)
    if lastIndex > self._indexTbl:Num() then
      return
    end
    local tableNum = self._indexTbl:Get(lastIndex - 1)
    self._chatMinusFuncTbl[self._mode](lastIndex - 1)
    if newIndex <= self._txtNum - 1 then
      self._chatAddFuncTbl[self._mode](tableNum, newIndex - 1)
    else
      self._chatAddFuncTbl[self._mode](tableNum)
    end
    self:_UpdateChatList()
  end

  local params = {
    verticalBox = self._wtUseChatList,
    rootScrollBox = self._wtRootScrollBox,
    fOnDragStart = fOnDragStart,
    fOnDragStop = fOnDragStop,
    fOnShiftPosFinally = fOnShiftPosFinally
  }
  if self._reorderableListComponent then
    self._reorderableListComponent:Release()
    self._reorderableListComponent = nil
  end
  self._reorderableListComponent = Module.CommonWidget:InitReorderableList(params)
  self._reorderableListComponent:SetLimit(1, self._txtNum)
end

-- Original source @SystemSettingComminicatePanel.lua, lines 235-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:AddUseChat]
SystemSettingComminicatePanel.AddUseChat = function(self, index)
  if self._txtNum < 8 then
    self._chatAddFuncTbl[self._mode](index)
    self._txtNum = self._txtNum + 1
    self:_InitUseChatList()
    self:_UpdateChatList()
  else
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.UseCommunicateMax)
  end
end

-- Original source @SystemSettingComminicatePanel.lua, lines 246-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:MinusUseChat]
SystemSettingComminicatePanel.MinusUseChat = function(self, index)
  local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SettingQuickChatBtn, self._chatWidgetTbl[self._indexTbl:Get(index)])
  local uiIns = getfromweak(weakUIIns)
  if uiIns then
    uiIns:SetType(0, false)
  end
  self._chatMinusFuncTbl[self._mode](index)
  self:_InitUseChatList()
  self:_UpdateChatList()
end

-- Original source @SystemSettingComminicatePanel.lua, lines 258-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:InitSecondLanguageTxt]
SystemSettingComminicatePanel.InitSecondLanguageTxt = function(self)
  if IsBuildRegionCN() then
    return
  end
  if self._clientComminicateSetting then
    local cultureSign = self._clientComminicateSetting.SecondLanguage
    local displayLanguageText = ""
    if cultureSign and cultureSign ~= "" then
      displayLanguageText = string.format("<dfmrichtext type=\"img\" id=\"SetUpText_%s\"/>", cultureSign)
    else
      displayLanguageText = Module.SystemSetting.Config.Loc.NotSelect
    end
    if cultureSign == "zh-Hans" then
      displayLanguageText = "<dfmrichtext type=\"img\" id=\"SetUpText_zh\"/>"
    end
    self.__wtSecondLanguageTxt:SetText(displayLanguageText)
  end
end

-- Original source @SystemSettingComminicatePanel.lua, lines 279-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:_OpenSecondLanguage]
SystemSettingComminicatePanel.OpenSecondLanguage = function(self)
  Module.Guide:SendMsg(EGuideMsgSig.SystemSettingSecondLanguageClicked)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingSecondLanguagePopView)
end

-- Original source @SystemSettingComminicatePanel.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:OnSetSecondLanguage]
SystemSettingComminicatePanel.OnSetSecondLanguage = function(self, txt)
  self.__wtSecondLanguageTxt:SetText(txt)
end

-- Original source @SystemSettingComminicatePanel.lua, lines 288-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:_OnGuideMsg]
SystemSettingComminicatePanel.OnGuideMsg = function(self, sig, index)
  if sig == EGuideMsgSig.ChangeSettingCommunicatePanelTabIndex and not hasdestroy(self) and not hasdestroy(self._wtGroupTab) then
    self._wtGroupTab:SetTabIndex(index, true)
  end
end

-- Original source @SystemSettingComminicatePanel.lua, lines 295-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:ShowTips]
SystemSettingComminicatePanel.ShowTips = function(self)
  if self._wtSecondLanguageForPeakGame.DescStr and self._wtSecondLanguageForPeakGame.DescStr ~= "" then
    self._desc = Module.SystemSetting.Field:GetDetailDesc(tostring(self._wtSecondLanguageForPeakGame.DescStr))
  end
  if not self._desc then
    return
  end
  local datas = {}
  if self._desc.Desc ~= "" then
    table.insert(datas, {
      textContent = self._desc
    })
  end
  self._tipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(self._desc.Desc, self._wtSecondLanguageDFTipsAnchor)
end

-- Original source @SystemSettingComminicatePanel.lua, lines 311-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingComminicatePanel][string:CloseTips]
SystemSettingComminicatePanel.CloseTips = function(self)
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtSecondLanguageDFTipsAnchor)
    self._tipHandle = nil
  end
end

return SystemSettingComminicatePanel
