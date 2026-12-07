-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CustomerServicesModule.CustomerServicesField
-- Debug sources: @CustomerServicesField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomerServicesField = {}

-- Original source @CustomerServicesField.lua, lines 15-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesField][string:Ctor]
CustomerServicesField.Ctor = function(self)
  if ECustomerServicesPlatformType then
    if PLATFORM_WINDOWS then
      self._curPlatform = ECustomerServicesPlatformType.Windows
    elseif PLATFORM_ANDROID then
      self._curPlatform = ECustomerServicesPlatformType.Android
    elseif PLATFORM_OPENHARMONY then
      self._curPlatform = ECustomerServicesPlatformType.OpenHarmony
    elseif PLATFORM_IOS then
      self._curPlatform = ECustomerServicesPlatformType.iOS
    elseif IsXboxSeries() then
      self._curPlatform = ECustomerServicesPlatformType.XSX
    elseif IsPS5Family() then
      self._curPlatform = ECustomerServicesPlatformType.PS5
    else
      self._curPlatform = ECustomerServicesPlatformType.Invalid
    end
  end
  self._customerServicesConfig = Facade.TableManager:GetTable("DFCustomerServicesConfig")
end

-- Original source @CustomerServicesField.lua, lines 42-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesField][string:GetCustomerServicesConfig]
CustomerServicesField.GetCustomerServicesConfig = function(self, entranceType)
  if self._customerServicesConfig then
    local Name = DFCustomerServiceLibrary.GetEntranceName(entranceType)
    logwarning("GetCustomerServicesConfig name " .. Name)
    return self._customerServicesConfig[Name:sub(32)]
  end
  return nil
end

-- Original source @CustomerServicesField.lua, lines 54-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesField][string:GetCustomerServicesSupportPlatforms]
CustomerServicesField.GetCustomerServicesSupportPlatforms = function(self, entranceType)
  local Row = self:GetCustomerServicesConfig(entranceType)
  if Row then
    return DFCustomerServiceLibrary.GetSupportPlatforms(Row.SupportPlatform)
  end
  return 0
end

-- Original source @CustomerServicesField.lua, lines 65-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesField][string:GetCustomerServicesDisplayType]
CustomerServicesField.GetCustomerServicesDisplayType = function(self, entranceType)
  local Row = self:GetCustomerServicesConfig(entranceType)
  if Row then
    return Row.DisplayType
  end
  return 0
end

-- Original source @CustomerServicesField.lua, lines 76-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesField][string:GetCustomerServicesWebParams]
CustomerServicesField.GetCustomerServicesWebParams = function(self, entranceType)
  local Row = self:GetCustomerServicesConfig(entranceType)
  if Row then
    return tostring(Row.WebviewHtml)
  end
  return ""
end

-- Original source @CustomerServicesField.lua, lines 85-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesField][string:SetIsCustomerServicesVar]
CustomerServicesField.SetIsCustomerServicesVar = function(self, bCustomerServicesVar)
end

-- Original source @CustomerServicesField.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesField][string:SetMainPanel]
CustomerServicesField.SetMainPanel = function(self, mainPanel)
end

-- Original source @CustomerServicesField.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesField][string:GetMainPanel]
CustomerServicesField.GetMainPanel = function(self)
end

return CustomerServicesField
