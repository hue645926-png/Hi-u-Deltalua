-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.MicUnderageCompliancePop
-- Debug sources: @MicUnderageCompliancePop.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MicUnderageCompliancePop = {}

-- Original source @MicUnderageCompliancePop.lua, lines 11-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MicUnderageCompliancePop][string:Ctor]
MicUnderageCompliancePop.Ctor = function(self)
  self._wtRootWindow = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnClosePanelBtnClicked, self)
  self._wtRootWindow:BindCloseCallBack(fCallbackIns)
  self.dfCommonButtons = self._wtRootWindow:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterCancelConfirm, {
    {
      btnText = Module.GVoice.Config.Loc.MicComplianceDecline,
      fClickCallback = self._OnDeclineBtnClicked,
      caller = self
    },
    {
      btnText = Module.GVoice.Config.Loc.MicComplianceAgree,
      fClickCallback = self._OnConfirmBtnClicked,
      caller = self
    }
  })
end

-- Original source @MicUnderageCompliancePop.lua, lines 24-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MicUnderageCompliancePop][string:OnInitExtraData]
MicUnderageCompliancePop.OnInitExtraData = function(self, data, inviteType)
end

-- Original source @MicUnderageCompliancePop.lua, lines 37-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MicUnderageCompliancePop][string:OnOpen]
MicUnderageCompliancePop.OnOpen = function(self)
  loginfo("MicUnderageCompliancePop:OnOpen()")
  self._wtRootWindow:SetTitle(Module.GVoice.Config.Loc.MicComplianceTitle)
  self._wtComplianceLinkText = self:Wnd("RichTextBlock_39", UITextBlock)
  local decoratorIns = self._wtComplianceLinkText:GetDecoratorByClass(self.BpTextBlockDecorator)
  if decoratorIns then
    loginfo("decoratorIns.OnClicked:Add")
    decoratorIns.OnClicked:Add(self._OnRichTextClicked, self)
  end
  self._wtComplianceLinkText:SetText(Module.GVoice.Config.Loc.MicCompliance)
end

-- Original source @MicUnderageCompliancePop.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MicUnderageCompliancePop][string:OnHideBegin]
MicUnderageCompliancePop.OnHideBegin = function(self)
  self:StopWidgetAnim(self.WBP_Useragreement_out, 1, EUMGSequencePlayMode.Forward)
end

-- Original source @MicUnderageCompliancePop.lua, lines 58-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MicUnderageCompliancePop][string:_OnRichTextClicked]
MicUnderageCompliancePop.OnRichTextClicked = function(self, metadataStruct)
  loginfo("MicUnderageCompliancePop:_OnRichTextClicked()")
  for key, value in pairs(metadataStruct.Metadata) do
    if key == "link" then
      loginfo("link address " .. value)
      if PLATFORM_WINDOWS then
        Module.GCloudSDK:LaunchURL(value)
      else
        Module.GCloudSDK:OpenUrl(value, 3, false, false, "", false)
      end
    end
  end
end

-- Original source @MicUnderageCompliancePop.lua, lines 73-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MicUnderageCompliancePop][string:_OnClosePanelBtnClicked]
MicUnderageCompliancePop.OnClosePanelBtnClicked = function(self)
  Facade.UIManager:CloseUIByHandle(Module.Chat.Field._wtCompliancePopHandle)
  Module.Chat.Field._wtCompliancePopHandle = nil
end

-- Original source @MicUnderageCompliancePop.lua, lines 78-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MicUnderageCompliancePop][string:_OnDeclineBtnClicked]
MicUnderageCompliancePop.OnDeclineBtnClicked = function(self)
  loginfo("MicUnderageCompliancePop:_OnDeclineBtnClicked()")
  Facade.UIManager:CloseUIByHandle(Module.Chat.Field._wtCompliancePopHandle)
  Module.Chat.Field._wtCompliancePopHandle = nil
end

-- Original source @MicUnderageCompliancePop.lua, lines 84-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MicUnderageCompliancePop][string:_OnConfirmBtnClicked]
MicUnderageCompliancePop.OnConfirmBtnClicked = function(self)
  loginfo("MicUnderageCompliancePop:OnConfirmBtnClicked()")
  Facade.ConfigManager:SetBoolean("IsChatUnderageComplianceAgreed", true)
  Facade.ConfigManager:Flush()
  Facade.UIManager:CloseUIByHandle(Module.Chat.Field._wtCompliancePopHandle)
  Module.Chat.Field._wtCompliancePopHandle = nil
end

return MicUnderageCompliancePop
