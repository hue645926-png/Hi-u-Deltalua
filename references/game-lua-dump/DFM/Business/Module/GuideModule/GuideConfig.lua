-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideConfig
-- Debug sources: @GuideConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideConfig = {}

-- Original source @GuideConfig.lua, lines 549-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig][string:fReloadTable]
GuideConfig.fReloadTable = function(self)
  local function fTableKey2Names()
    return {
      TableGuideConfig = IsHD() and TableNames.GuideConfigForHD or TableNames.GuideConfigForMobile,
      
      TableGuideStageClientAndServerConfig = TableNames.TableGuideStageClientAndServerConfig,
      TableGuideStageConfig = TableNames.GuideStageClientOnlyConfig,
      TableGuideDialogConfig = TableNames.GuideDialogConfig,
      TableGuideClickConfig = TableNames.GuideClickConfig,
      TableGuideWidgetConfig = TableNames.GuideWidgetConfig,
      TableGuideVisibilityConfig = TableNames.GuideVisibilityConfig,
      TableGuideItemConfig = TableNames.GuideItemConfig,
      TableGuidePopWindowConfig = TableNames.GuidePopWindowConfig,
      TableGuidePopTipsConfig = TableNames.GuidePopTipsConfig,
      TableGuideExplainConfig = TableNames.GuideExplainConfig,
      TableGuideMovieTypeConfig = TableNames.GuideMovieTypeConfig,
      TableGuideCustomConfig = TableNames.GuideCustomConfig,
      TableGuideVideoConfig = TableNames.GuideVideoConfig,
      TableGuidePopFunctionDescConfig = TableNames.GuidePopFunctionDescConfig,
      TableGuideWBPConfig = TableNames.GuideWBPConfig,
      TableGuideStructuredConfig = TableNames.GuideStructuredConfig,
      TableGuideControlConfig = TableNames.GuideControlConfig
    }
  end

  local tableKey2Names = fTableKey2Names()
  for key, value in pairs(tableKey2Names) do
    self[key] = nil
  end
  for key, value in pairs(tableKey2Names) do
    self[key] = Facade.TableManager:GetTable(value)
  end
end

return GuideConfig
