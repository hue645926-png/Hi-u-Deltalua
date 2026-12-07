-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaDriver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaDriver = {}

-- Original source @LuaDriver.lua, lines 6-12.
-- First live path: PRIMARY._G[string:LuaDriver][string:Init]
LuaDriver.LuaDriver_Init = function(self)
  self:_InitLuaEnvironment()
  self:_InitRequire()
  self:_InitManagers()
  self:_PostInitPlugin()
end

-- Original source @LuaDriver.lua, lines 17-19.
-- First live path: PRIMARY._G[string:LuaDriver][string:_InitLuaEnvironment]
LuaDriver.LuaDriver_InitLuaEnvironment = function(self)
  driverHelper.PreInit()
end

-- Original source @LuaDriver.lua, lines 24-103.
-- First live path: PRIMARY._G[string:LuaDriver][string:_InitRequire]
LuaDriver.LuaDriver_InitRequire = function(self)
  UGameplayStatics = import("GameplayStatics")
  UKismetMaterialLibrary = import("KismetMaterialLibrary")
  UKismetMathLibrary = import("KismetMathLibrary")
  UKismetSystemLibrary = import("KismetSystemLibrary")
  UKismetRenderingLibrary = import("KismetRenderingLibrary")
  USlateBlueprintLibrary = import("SlateBlueprintLibrary")
  UWidgetLayoutLibrary = import("WidgetLayoutLibrary")
  UWidgetBlueprintLibrary = import("WidgetBlueprintLibrary")
  ULuaExtension = import("LuaExtension")
  LAI = import("LAI")
  AActor = import("Actor")
  UWidget = import("Widget")
  UUserWidget = import("UserWidget")
  ULuautils = import("Luautils")
  ULuaUIBaseView = import("LuaUIBaseView")
  ULuaUIHudBaseView = import("LuaUIHudBaseView")
  UDFMGameHudDelegates = import("DFMGameHudDelegates")
  ULuaHudHelperLibrary = import("LuaHudHelperLibrary")
  UWidgetUtil = import("WidgetUtil")
  UGPUINavigationUtils = import("GPUINavigationUtils")
  FSlateChildSize = import("SlateChildSize")
  ESlateSizeRule = import("ESlateSizeRule")
  EHorizontalAlignment = import("EHorizontalAlignment")
  EVerticalAlignment = import("EVerticalAlignment")
  EUINavigation = import("EUINavigation")
  require("DFM.YxFramework.Core.Library.LuaFunctions")
  require("DFM.YxFramework.Core.Library.LuaMarcos")
  require("DFM.YxFramework.Core.LuaClassCore")
  require("DFM.YxFramework.Core.Event.LuaEvent")
  require("DFM.YxFramework.Core.Event.LuaGameFlowEvent")
  require("DFM.YxFramework.Core.Event.LuaGlobalEvents")
  require("DFM.YxFramework.Core.LuaGlobalConst")
  require("DFM.YxFramework.Core.LuaTickController")
  require("DFM.YxFramework.Core.CoTask.CoTaskManager")
  require("DFM.YxFramework.Core.CoTask.CoTaskDemo")
  trycall(require, "DFM.YxFramework.Util.LogUtil")
  trycall(require, "DFM.YxFramework.Util.BinaryKeyUtil")
  trycall(require, "DFM.YxFramework.Util.ColorUtil")
  trycall(require, "DFM.YxFramework.Util.DownloadUtil")
  trycall(require, "DFM.YxFramework.Util.MathUtil")
  trycall(require, "DFM.YxFramework.Util.StringUtil")
  trycall(require, "DFM.YxFramework.Util.TimeUtil")
  trycall(require, "DFM.YxFramework.Util.DelegateUtil")
  trycall(require, "DFM.YxFramework.Util.VersionUtil")
  trycall(require, "DFM.YxFramework.Util.AppSettingUtil")
  trycall(require, "DFM.YxFramework.Util.LightUtil")
  trycall(require, "DFM.YxFramework.Util.FogUtil")
  trycall(require, "DFM.YxFramework.Util.SdkUtil")
  require("DFM.YxFramework.Managers.UI.UIWidget.UILightWidget")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIWidgetBase")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIButton")
  require("DFM.YxFramework.Managers.UI.UIWidget.UISizeBox")
  require("DFM.YxFramework.Managers.UI.UIWidget.UITextBlock")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIImage")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIListView")
  require("DFM.YxFramework.Managers.UI.UIWidget.UICheckBox")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIGroupBox")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIScrollBox")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIProgressBar")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIWidgetSwitcher")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIComboBoxString")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIMediaImage")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIVisionImage")
  require("DFM.YxFramework.Managers.UI.UIWidget.UINamedSlot")
  require("DFM.YxFramework.Managers.UI.UIWidget.UIScrollListView")
  trycall(require, "DFM.YxFramework.Managers.UI.Util.UIAnimationUtil")
end

-- Original source @LuaDriver.lua, lines 108-164.
-- First live path: PRIMARY._G[string:LuaDriver][string:_InitManagers]
LuaDriver.LuaDriver_InitManagers = function(self)
  ManagerFacade = require("DFM.YxFramework.Managers.ManagerFacade"):Get()
  trycall(ManagerFacade.InitManager, ManagerFacade, "LocalTObjectAllocer")
  trycall(ManagerFacade.InitManager, ManagerFacade, "GameFlow")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Timer")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Coroutine")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Tween")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Clock")
  trycall(ManagerFacade.InitManager, ManagerFacade, "DataTableHotfix")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Resource")
  trycall(ManagerFacade.InitManager, ManagerFacade, "LevelLoad")
  trycall(ManagerFacade.InitManager, ManagerFacade, "HallScene")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Table")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Sound")
  trycall(ManagerFacade.InitManager, ManagerFacade, "SaveGame")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Config")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Proto")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Actor")
  trycall(ManagerFacade.InitManager, ManagerFacade, "LuaCreateUI")
  trycall(ManagerFacade.InitManager, ManagerFacade, "UI")
  trycall(ManagerFacade.InitManager, ManagerFacade, "UIStateStack")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Server")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Module")
  trycall(ManagerFacade.InitManager, ManagerFacade, "LuaFraming")
  trycall(ManagerFacade.InitManager, ManagerFacade, "Color")
  trycall(ManagerFacade.InitManager, ManagerFacade, "UIRegister")
  trycall(ManagerFacade.InitManager, ManagerFacade, "LuaPreload")
  trycall(ManagerFacade.InitManager, ManagerFacade, "LuaMemory")
end

-- Original source @LuaDriver.lua, lines 176-198.
-- First live path: PRIMARY._G[string:LuaDriver][string:_PostInitPlugin]
LuaDriver.LuaDriver_PostInitPlugin = function(self)
  trycall(require, "DFM.YxFramework.Plugin.Promise.Promise")
  trycall(require, "DFM.YxFramework.Plugin.Promise.PromiseUtil")
  if _WITH_EDITOR == 1 then
    require("DFM.YxFramework.Plugin.Promise.PromiseTest")
  end
  trycall(require, "DFM.YxFramework.Plugin.PluginGlobal")
  trycall(require, "DFM.YxFramework.Plugin.Memory.MemTool")
  LuaPerfBenchmark = trycall(require, "DFM.YxFramework.Plugin.Performance.LuaPerfBenchmark")
  trycall(require, "DFM.YxFramework.Plugin.GPTools.GPToolManager")
  InitGPTools()
  trycall(require, "DFM.YxFramework.Plugin.Performance.LuaDebugTool")
  trycall(require, "DFM.YxFramework.Plugin.Performance.LuaMemTool")
  driverHelper.PostInit()
end

-- Original source @LuaDriver.lua, lines 201-213.
-- First live path: PRIMARY._G[string:LuaDriver][string:ReleaseAll]
LuaDriver.LuaDriver_ReleaseAll = function(self)
  LuaGlobalEvents.evtLuaShutDown:Invoke()
  ReObject.ReleaseAllPool()
  ManagerFacade:Release()
  releaseevts(LuaGlobalEvents)
  collectgarbage("collect")
  collectgarbage("collect")
  driverHelper.PostRelease()
end

return LuaDriver
