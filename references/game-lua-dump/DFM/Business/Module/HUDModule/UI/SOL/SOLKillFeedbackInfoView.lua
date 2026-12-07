-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView
-- Debug sources: @SOLKillFeedbackInfoView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLKillFeedbackInfoView = {}

-- Original source @SOLKillFeedbackInfoView.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:SetShowKeepTime]
SOLKillFeedbackInfoView.SetShowKeepTime = function(self, showKeepTime)
  Config.ShowKeepTime = showKeepTime
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 66-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:Ctor]
SOLKillFeedbackInfoView.Ctor = function(self)
  self.CurrentBehavior = Behavior.Idle
  self.BehaviorTimeRecord = {}
  self.Desc = self:Wnd("DFTextBlock_119", UITextBlock)
  self.PlayerName = self:Wnd("ScoreDesc", UITextBlock)
  self:Hidden()
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 81-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:SetContent]
SOLKillFeedbackInfoView.SetContent = function(self, cateGory, desc, descColor, playerName, playerNameColor, weaponName, bIsFlicker)
  bIsFlicker = false
  self.IsFlicker = bIsFlicker
  if not self.IsFlicker then
    self:Hidden()
  end
  if self.Desc then
    self.Desc:SetText(desc)
    self.Desc:SetColorAndOpacity(FSlateColor(descColor))
  end
  if self.PlayerName then
    self.PlayerName:SetText(playerName)
    self.PlayerName:SetDefaultColorAndOpacity(FSlateColor(playerNameColor))
  end
  self:ResetData()
  self.CurrentBehavior = Behavior.Init
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 106-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:ResetData]
SOLKillFeedbackInfoView.ResetData = function(self)
  for _, behavior in pairs(Behavior) do
    self.BehaviorTimeRecord[behavior] = 0
  end
  self:PlayAnimation_FadeIn(false)
  self:PlayAnimation_FadeOut(false)
  self:PlayAnimation_Flicker(false)
  self.DFVerticalBox_3:SetRenderOpacity(1)
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 119-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:Play]
SOLKillFeedbackInfoView.Play = function(self, animation, bPlay)
  if bPlay then
    self:PlayAnimation(animation, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:StopAnimation(animation)
  end
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:PlayAnimation_FadeIn]
SOLKillFeedbackInfoView.PlayAnimation_FadeIn = function(self, bPlay)
  self:Play(self.Anima_SolAutoIn, bPlay)
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:PlayAnimation_FadeOut]
SOLKillFeedbackInfoView.PlayAnimation_FadeOut = function(self, bPlay)
  self:Play(self.Anima_SolAutoOut, bPlay)
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:PlayAnimation_Flicker]
SOLKillFeedbackInfoView.PlayAnimation_Flicker = function(self, bPlay)
  self:Play(self.Anima_SolFlicker, bPlay)
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 139-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:Update]
SOLKillFeedbackInfoView.Update = function(self, dt)
  self.BehaviorTimeRecord[self.CurrentBehavior] = (self.BehaviorTimeRecord[self.CurrentBehavior] or 0) + dt
  if self.CurrentBehavior == Behavior.Idle then
  end
  if self.CurrentBehavior == Behavior.Init then
    self.CurrentBehavior = Behavior.Wait
  end
  if self.CurrentBehavior == Behavior.Wait and self.BehaviorTimeRecord[Behavior.Wait] >= Config.WaitIconViewTime then
    self.CurrentBehavior = Behavior.FadeIn
  end
  if self.CurrentBehavior == Behavior.FadeIn then
    self:Visible()
    if self.IsFlicker then
      self:PlayAnimation_Flicker(true)
    else
      self:PlayAnimation_FadeIn(true)
    end
    self.CurrentBehavior = Behavior.FadeInKeep
  end
  if self.CurrentBehavior == Behavior.FadeInKeep then
    local fadeinKeepTime = Config.FadeInKeepTime
    if self.IsFlicker then
      fadeinKeepTime = Config.FlickerFadeInKeepTime
    end
    if fadeinKeepTime <= self.BehaviorTimeRecord[Behavior.FadeInKeep] then
      self.CurrentBehavior = Behavior.Show
    end
  end
  if self.CurrentBehavior == Behavior.Show and self.BehaviorTimeRecord[Behavior.Show] >= Config.ShowKeepTime then
    self.CurrentBehavior = Behavior.FadeOut
  end
  if self.CurrentBehavior == Behavior.FadeOut then
    self:PlayAnimation_FadeOut(true)
    self.CurrentBehavior = Behavior.FadeOutKeep
  end
  if self.CurrentBehavior == Behavior.FadeOutKeep and self.BehaviorTimeRecord[Behavior.FadeOutKeep] >= Config.FadeOutKeepTime then
    self.CurrentBehavior = Behavior.Exit
  end
  if self.CurrentBehavior == Behavior.Exit then
    self:Hidden()
    self.CurrentBehavior = Behavior.Idle
  end
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:IsInIdleState]
SOLKillFeedbackInfoView.IsInIdleState = function(self)
  return self.CurrentBehavior == Behavior.Idle
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:IsInFadeInState]
SOLKillFeedbackInfoView.IsInFadeInState = function(self)
  return self.CurrentBehavior == Behavior.FadeIn or self.CurrentBehavior == Behavior.FadeInKeep
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:IsInFadeOutState]
SOLKillFeedbackInfoView.IsInFadeOutState = function(self)
  return self.CurrentBehavior == Behavior.FadeOut or self.CurrentBehavior == Behavior.FadeOutKeep
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:IsInShowState]
SOLKillFeedbackInfoView.IsInShowState = function(self)
  return self.CurrentBehavior == Behavior.Show
end

-- Original source @SOLKillFeedbackInfoView.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackInfoView][string:GetShowingTime]
SOLKillFeedbackInfoView.GetShowingTime = function(self)
  return self.BehaviorTimeRecord[Behavior.Show] + self.BehaviorTimeRecord[Behavior.FadeOut] + self.BehaviorTimeRecord[Behavior.FadeOutKeep]
end

return SOLKillFeedbackInfoView
