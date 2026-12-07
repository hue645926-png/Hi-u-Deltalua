-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.Data.TranslationModel
-- Debug sources: @TranslationModel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TranslationModel = {}

-- Original source @TranslationModel.lua, lines 11-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.TranslationModel][string:Ctor]
TranslationModel.Ctor = function(self)
  self._TranslatedMsgList = {}
  self._MsgCnt = 0
  self._LimitMsgCnt = 1200
  loginfo("TranslationModel:Ctor")
end

-- Original source @TranslationModel.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.TranslationModel][string:AddListenersIfNotAdded]
TranslationModel.AddListenersIfNotAdded = function(self)
  if self._isListenerAdded == nil then
    self:AddLuaEvent(Module.Chat.Config.evtChatTranslateText, self.CallTextTranslate, self)
    self:AddLuaEvent(Module.GVoice.Config.Events.evtOnTextTranslated, self.OnTextTranslated, self)
    self._isListenerAdded = true
  end
end

-- Original source @TranslationModel.lua, lines 27-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.TranslationModel][string:CallTextTranslate]
TranslationModel.CallTextTranslate = function(self, content)
  local cutltureCode = LocalizeTool.GetCurrentCulture()
  local targetLang = Module.Chat.Config.GVoiceLangCodeMap[cutltureCode]
  if targetLang == nil then
    targetLang = 1
  end
  GVoiceLogic.TextTranslate(content, -1, targetLang, 20000)
end

-- Original source @TranslationModel.lua, lines 37-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.TranslationModel][string:OnTextTranslated]
TranslationModel.OnTextTranslated = function(self, code, srcLang, srcText, targetLang, targetText)
  if code == 40961 then
    if self._MsgCnt > self._LimitMsgCnt then
      self._MsgCnt = 0
      self._TranslatedMsgList = nil
      self._TranslatedMsgList = {}
      logerror(string.format("self._TranslatedMsgList is full, more than %d,clean it all.", self._LimitMsgCnt))
    end
    self._MsgCnt = self._MsgCnt + 1
    self._TranslatedMsgList[srcText] = targetText
    Module.Chat.Config.evtTextTranslateSucceed:Invoke(srcText, targetText)
  else
    logerror(string.format("OnTextTranslated, code:%d", code))
    Module.Chat.Config.evtTextTranslateFailed:Invoke(srcText)
  end
end

-- Original source @TranslationModel.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.TranslationModel][string:GetTranslation]
TranslationModel.GetTranslation = function(self, srcText)
  return self._TranslatedMsgList[srcText]
end

return TranslationModel
