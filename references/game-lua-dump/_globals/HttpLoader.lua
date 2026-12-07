-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @HttpLoader.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HttpLoader = {}

-- Original source @HttpLoader.lua, lines 16-22.
-- First live path: PRIMARY._G[string:HttpLoader][string:Ctor]
HttpLoader.HttpLoader_Ctor = function(self)
  self._GenBatchId = 0
  self._BatchHelpers = {}
  self.evtOnBatchComplete = LuaEvent:NewIns("evtOnBatchComplete", false)
end

-- Original source @HttpLoader.lua, lines 27-31.
-- First live path: PRIMARY._G[string:HttpLoader][string:RequestUrl]
HttpLoader.HttpLoader_RequestUrl = function(self, Url, type)
  local Urls = {}
  table.insert(Urls, Url)
  return self:RequestUrls(Urls, type)
end

-- Original source @HttpLoader.lua, lines 34-65.
-- First live path: PRIMARY._G[string:HttpLoader][string:RequestUrls]
HttpLoader.HttpLoader_RequestUrls = function(self, Urls, type)
  loginfo("HttpLoader:RequestUrls", type)
  self._GenBatchId = self._GenBatchId + 1
  local BatchId = self._GenBatchId
  logframe("RequestUrls() Begin, BatchId =", BatchId)
  local helper = {}
  self._BatchHelpers[BatchId] = helper
  helper.Requests = {}
  helper.CompleteCount = 0
  helper.TotalCount = 0
  for index, url in pairs(Urls) do
    if helper.Requests[url] == nil then
      helper.TotalCount = helper.TotalCount + 1
      local info = {}
      helper.Requests[url] = info
      info.BeginTime = os.clock()
      info.CostTime = 0
      info.bSucceeded = false
      info.HttpRequest = self:_RequestInternal(BatchId, url, type)
      info.Content = nil
    end
  end
  return BatchId
end

-- Original source @HttpLoader.lua, lines 69-83.
-- First live path: PRIMARY._G[string:HttpLoader][string:_RequestInternal]
HttpLoader.HttpLoader_RequestInternal = function(self, BatchId, Url, type)
  loginfo("HttpLoader:_RequestInternal", type)
  local HttpModule = FHttpModule.Get()
  local NewHttpRequest = HttpModule:CreateRequest()
  local HttpBindDelegate = NewHttpRequest:OnProcessRequestComplete()

  local function f(HttpRequest, HttpResponse, bSucceeded)
    self:OnBatchHttpRequest(BatchId, HttpRequest, HttpResponse, bSucceeded, type)
  end

  HttpBindDelegate:Bind(f)
  NewHttpRequest:SetURL(Url)
  NewHttpRequest:SetVerb("Get")
  NewHttpRequest:ProcessRequest()
  logframe("Begin Http Request:", "Batch:", BatchId, "Url:", Url)
  return NewHttpRequest
end

-- Original source @HttpLoader.lua, lines 89-123.
-- First live path: PRIMARY._G[string:HttpLoader][string:OnBatchHttpRequest]
HttpLoader.HttpLoader_OnBatchHttpRequest = function(self, BatchId, HttpRequest, HttpResponse, bSucceeded, type)
  loginfo("HttpLoader:OnBatchHttpRequest", type)
  local url = HttpResponse:GetURL()
  local helper = self._BatchHelpers[BatchId]
  if helper == nil then
    logframe("End Http Request (Unkown Batch):", "Batch:", BatchId, "Url:", url, bSucceeded)
    return
  end
  local info = helper.Requests[url]
  if info then
    info.bSucceeded = bSucceeded
    info.CostTime = os.clock() - info.BeginTime
    info.Content = self:_GetContentByType(HttpResponse, type)
    info.ContentAsString = HttpResponse:GetContentAsString()
    logframe("End Http Request:", "Batch:", BatchId, "Url:", url, bSucceeded, "Cost:", info.CostTime, "Content:", info.Content, "ContentAsString:", info.ContentAsString, "type:", type)
  else
    logframe("End Http Request (Unkown Url):", "Batch:", BatchId, "Url:", url, bSucceeded)
  end
  helper.CompleteCount = helper.CompleteCount + 1
  if helper.CompleteCount >= helper.TotalCount then
    local Result = {}
    for key, value in pairs(helper.Requests) do
      Result[key] = value.Content
    end
    logframe("RequestUrls() End, BatchId =", BatchId)
    self.evtOnBatchComplete:Invoke(BatchId, Result)
    self._BatchHelpers[BatchId] = nil
  end
end

-- Original source @HttpLoader.lua, lines 125-132.
-- First live path: PRIMARY._G[string:HttpLoader][string:_GetContentByType]
HttpLoader.HttpLoader_GetContentByType = function(self, HttpResponse, type)
  type = setdefault(type, EHttpContentType.Normal)
  if type == EHttpContentType.String then
    return HttpResponse:GetContentAsString()
  else
    return HttpResponse:GetContent()
  end
end

-- Original source @HttpLoader.lua, lines 134-139.
-- First live path: PRIMARY._G[string:HttpLoader][string:Destroy]
HttpLoader.HttpLoader_Destroy = function(self)
  if not hasdestroy(self.evtOnBatchComplete) and self.evtOnBatchComplete:IsOwnerAlive() then
    self.evtOnBatchComplete:RemoveAllListener()
  end
  self.evtOnBatchComplete:Release()
end

return HttpLoader
