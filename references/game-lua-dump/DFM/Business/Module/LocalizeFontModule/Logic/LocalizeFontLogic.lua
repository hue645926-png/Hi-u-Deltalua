-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LocalizeFontModule.Logic.LocalizeFontLogic
-- Debug sources: @LocalizeFontLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LocalizeFontLogic = {}

-- Original source @LocalizeFontLogic.lua, lines 5-7.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.Logic.LocalizeFontLogic][string:StopTick].<upvalue:log>
LocalizeFontLogic.StopTick = function(...)
  loginfo("[LocalizeFontLogic]", ...)
end

-- Original source @LocalizeFontLogic.lua, lines 12-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.Logic.LocalizeFontLogic][string:CallLocalizeFontFunc]
LocalizeFontLogic.CallLocalizeFontFunc = function(funcName, ...)
  local serverFontIns = ULocalizationFontManager.Get(GetGameInstance())
  if serverFontIns then
    local func = serverFontIns[funcName]
    if func then
      return func(serverFontIns, ...)
    else
      log(funcName, "找不到方法")
    end
  else
    log("LocalizeFontModule:ServerFontIns Error NoServerFontIns")
  end
end

-- Original source @LocalizeFontLogic.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.Logic.LocalizeFontLogic][string:StartTick]
LocalizeFontLogic.StartTick = function()
  LocalizeFontLogic.StopTick()
  LocalizeFontLogic.TimeHandleTick = Timer:NewIns(0.5, 0)
  LocalizeFontLogic.TimeHandleTick:AddListener(LocalizeFontLogic.Tick, self)
  LocalizeFontLogic.TimeHandleTick:Start()
end

-- Original source @LocalizeFontLogic.lua, lines 35-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.Logic.LocalizeFontLogic][string:StopTick]
LocalizeFontLogic.StopTick__L35_41 = function()
  log("LocalizeFontLogic:StopTick()")
  if LocalizeFontLogic.TimeHandleTick then
    LocalizeFontLogic.TimeHandleTick:Release()
    LocalizeFontLogic.TimeHandleTick = nil
  end
end

-- Original source @LocalizeFontLogic.lua, lines 44-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.Logic.LocalizeFontLogic][string:InitDelegate]
LocalizeFontLogic.InitDelegate = function()
  local serverFontIns = ULocalizationFontManager.Get(GetGameInstance())
  if serverFontIns then
    serverFontIns.OnServerFontRequestDelegate:Clear()
    serverFontIns.OnServerFontRequestDelegate:Add(LocalizeFontLogic.SendCharRenderReq)
  end
end

-- Original source @LocalizeFontLogic.lua, lines 52-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.Logic.LocalizeFontLogic][string:SendCharRenderReq]
LocalizeFontLogic.SendCharRenderReq = function(char_list)
  local render_list = char_list
  LocalizeFontLogic.CallLocalizeFontFunc("ClearList")
  for k, v in pairs(render_list) do
    log(v)
  end
end

-- Original source @LocalizeFontLogic.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.Logic.LocalizeFontLogic][string:Tick]
LocalizeFontLogic.Tick = function()
  LocalizeFontLogic.CallLocalizeFontFunc("CheckCharNeedRender")
end

-- Original source @LocalizeFontLogic.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.Logic.LocalizeFontLogic][string:AddCharRenderData2FontAtlas]
LocalizeFontLogic.AddCharRenderData2FontAtlas = function(rawPixels, sizeX, sizeY, char_code)
  LocalizeFontLogic.CallLocalizeFontFunc("OnServerFontResponse", rawPixels, sizeX, sizeY, char_code)
end

-- Original source @LocalizeFontLogic.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.Logic.LocalizeFontLogic][string:CheckCharInFont]
LocalizeFontLogic.CheckCharInFont = function(font, check_str)
  return LocalizeFontLogic.CallLocalizeFontFunc("CharacterIsExistInFont", font, check_str)
end

return LocalizeFontLogic
