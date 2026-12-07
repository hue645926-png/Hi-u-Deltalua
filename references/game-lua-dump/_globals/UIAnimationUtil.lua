-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIAnimationUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIAnimationUtil = {}

-- Original source @UIAnimationUtil.lua, lines 30-43.
-- First live path: PRIMARY._G[string:UIAnimationUtil][string:OnWidegetStateChanged]
UIAnimationUtil.UIAnimationUtil_OnWidegetStateChanged = function(userWidget)
  local uiState = userWidget._curUIState
  if uiState == LuaUIBaseView.EUIState.Show then
    UIAnimationUtil.PlayDefaultListInAnimation(userWidget)
  elseif uiState == LuaUIBaseView.EUIState.ShowBegin then
    UIAnimationUtil.PlayDefaultFadeInAnimation(userWidget)
  elseif uiState == LuaUIBaseView.EUIState.Hide then
    UIAnimationUtil.PauseAllAnimations(userWidget)
  elseif uiState == LuaUIBaseView.EUIState.HideBegin then
    UIAnimationUtil.PlayDefaultFadeOutAnimation(userWidget)
  end
end

-- Original source @UIAnimationUtil.lua, lines 49-62.
-- First live path: PRIMARY._G[string:UIAnimationUtil][string:WidgetHasAnimation]
UIAnimationUtil.UIAnimationUtil_WidgetHasAnimation = function(userWidget, animType)
  if not userWidget or not isvalid(userWidget) then
    return false
  end
  if not userWidget.AnimationUtilHasTag then
    userWidget.AnimationUtilHasTag = {}
  end
  if not userWidget.AnimationUtilHasTag[animType] then
    local animations = UIAnimationUtil.GetWidgetAnimations(userWidget, AnimationSuffix[animType])
    userWidget.AnimationUtilHasTag[animType] = animations and 0 < #animations
  end
  return userWidget.AnimationUtilHasTag[animType]
end

-- Original source @UIAnimationUtil.lua, lines 66-79.
-- First live path: PRIMARY._G[string:UIAnimationUtil][string:EnablePlayDefaultWidgetAnimation]
UIAnimationUtil.UIAnimationUtil_EnablePlayDefaultWidgetAnimation = function(userWidget, animationType)
  if not (userWidget and isvalid(userWidget)) or userWidget._curUIState == nil or not userWidget.UISettings then
    return false
  end
  if userWidget._curUIState ~= LuaUIBaseView.EUIState.Show then
    return false
  end
  if userWidget.UISettings.UILayer ~= EUILayer.Stack and userWidget.UISettings.UILayer ~= EUILayer.Pop then
    return false
  end
  return true
end

-- Original source @UIAnimationUtil.lua, lines 83-98.
-- First live path: PRIMARY._G[string:UIAnimationUtil][string:PlayDefaultFadeInAnimation]
UIAnimationUtil.UIAnimationUtil_PlayDefaultFadeInAnimation = function(userWidget)
  if not UIAnimationUtil.EnablePlayDefaultWidgetAnimation(userWidget, UIAnimationUtil.EAnimationType.AutoIn) then
    return
  end
  local playingAnim = UIAnimationUtil.PlayWidgetAnimationsWithSuffix(userWidget, AnimationSuffix[UIAnimationUtil.EAnimationType.AutoIn], 1, true)
  if UIAnimationUtil.WidgetHasAnimation(userWidget, UIAnimationUtil.EAnimationType.AutoLoop) then
    if playingAnim then
      local delaySeconds = playingAnim:GetEndTime() - playingAnim:GetStartTime()
      Timer.DelayCall(delaySeconds, UIAnimationUtil.OnAutoInAnimationFinish, userWidget)
    else
      UIAnimationUtil.OnAutoInAnimationFinish(userWidget)
    end
  end
end

-- Original source @UIAnimationUtil.lua, lines 102-107.
-- First live path: PRIMARY._G[string:UIAnimationUtil][string:OnAutoInAnimationFinish]
UIAnimationUtil.UIAnimationUtil_OnAutoInAnimationFinish = function(userWidget)
  if not UIAnimationUtil.EnablePlayDefaultWidgetAnimation(userWidget, UIAnimationUtil.EAnimationType.AutoLoop) then
    return
  end
  UIAnimationUtil.PlayWidgetAnimationsWithSuffix(userWidget, AnimationSuffix[UIAnimationUtil.EAnimationType.AutoLoop], 0, false)
end

-- Original source @UIAnimationUtil.lua, lines 111-124.
-- First live path: PRIMARY._G[string:UIAnimationUtil][string:PlayDefaultFadeOutAnimation]
UIAnimationUtil.UIAnimationUtil_PlayDefaultFadeOutAnimation = function(userWidget)
  if not UIAnimationUtil.EnablePlayDefaultWidgetAnimation(userWidget, UIAnimationUtil.EAnimationType.AutoOut) then
    UIAnimationUtil.PauseAllAnimations(userWidget)
    return
  end
  UIAnimationUtil.PauseAllAnimations(userWidget)
  local playingAnim = UIAnimationUtil.PlayWidgetAnimationsWithSuffix(userWidget, AnimationSuffix[UIAnimationUtil.EAnimationType.AutoOut], 1, true)
  if playingAnim and not userWidget.lifeAnimHandle then
    userWidget.lifeAnimHandle = Timer.DelayCall(playingAnim:GetEndTime(), userWidget._OnLifeAniFinished, userWidget, userWidget._curUIState)
  end
end

-- Original source @UIAnimationUtil.lua, lines 129-136.
-- First live path: PRIMARY._G[string:UIAnimationUtil][string:PauseAllAnimations]
UIAnimationUtil.UIAnimationUtil_PauseAllAnimations = function(userWidget)
  if not userWidget then
    return
  end
  UWidgetAnimationUtil.StopAllWidgetAnimations(userWidget)
  Timer.CancelDelay(userWidget.lifeAnimHandle)
  userWidget.lifeAnimHandle = nil
end

-- Original source @UIAnimationUtil.lua, lines 140-145.
-- First live path: PRIMARY._G[string:UIAnimationUtil][string:PlayDefaultListInAnimation]
UIAnimationUtil.UIAnimationUtil_PlayDefaultListInAnimation = function(userWidget)
  if not UIAnimationUtil.EnablePlayDefaultWidgetAnimation(userWidget, UIAnimationUtil.EAnimationType.AutoListIn) then
    return
  end
  UWidgetAnimationUtil.PlayWidgetAnimationsListIn(userWidget, AnimationSuffix[UIAnimationUtil.EAnimationType.AutoListIn])
end

-- Original source @UIAnimationUtil.lua, lines 149-155.
-- First live path: PRIMARY._G[string:UIAnimationUtil][string:PlayDefaultButtonClickAnimation]
UIAnimationUtil.UIAnimationUtil_PlayDefaultButtonClickAnimation = function(userWidget)
  if not userWidget then
    return
  end
  UIAnimationUtil.PlayWidgetAnimationsWithSuffix(userWidget, AnimationSuffix[UIAnimationUtil.EAnimationType.ButtonClick], 1, false)
end

-- Original source @UIAnimationUtil.lua, lines 160-165.
-- First live path: PRIMARY._G[string:UIAnimationUtil][string:GetWidgetAnimations]
UIAnimationUtil.UIAnimationUtil_GetWidgetAnimations = function(userWidget, nameSuffix)
  if not userWidget then
    return nil
  end
  return UWidgetAnimationUtil.GetWidgetAnimations(userWidget, nameSuffix)
end

-- Original source @UIAnimationUtil.lua, lines 170-176.
-- First live path: PRIMARY._G[string:UIAnimationUtil][string:PlayWidgetAnimationsWithSuffix]
UIAnimationUtil.UIAnimationUtil_PlayWidgetAnimationsWithSuffix = function(userWidget, nameSuffix, loopNum, bRestoreState)
  if not userWidget then
    return nil
  end
  local playAnim = UWidgetAnimationUtil.PlayWidgetAnimationsWithSuffix(userWidget, nameSuffix, 0.0, loopNum, EUMGSequencePlayMode.Forward, 1.0, bRestoreState)
  return playAnim
end

return UIAnimationUtil
