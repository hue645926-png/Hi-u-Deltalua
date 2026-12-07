-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.StructTool.ItemSpaceAlgorithm
-- Debug sources: @ItemSpaceAlgorithm.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemSpaceAlgorithm = {}

-- Original source @ItemSpaceAlgorithm.lua, lines 5-8.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemSpaceAlgorithm][string:MultiFit].<upvalue:fObtainNode>.<upvalue:nodePool>[string:_fCreateFunc]
ItemSpaceAlgorithm.MultiFit_fCreateFunc = function()
  local node = table.create(8)
  return node
end

-- Original source @ItemSpaceAlgorithm.lua, lines 12-21.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemSpaceAlgorithm][string:MultiFit].<upvalue:fObtainNode>
ItemSpaceAlgorithm.MultiFit = function(x, y, w, h, index)
  local node = nodePool:Obtain()
  node.x = x
  node.y = y
  node.w = w
  node.h = h
  node.index = index
  node.used = false
  return node
end

-- Original source @ItemSpaceAlgorithm.lua, lines 23-33.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemSpaceAlgorithm][string:MultiFit].<upvalue:fFreeNode>
ItemSpaceAlgorithm.MultiFit__L23_33 = function(node)
  if node.down then
    nodePool:Free(node.down)
    node.down = nil
  end
  if node.right then
    nodePool:Free(node.right)
    node.right = nil
  end
  nodePool:Free(node)
end

-- Original source @ItemSpaceAlgorithm.lua, lines 35-42.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemSpaceAlgorithm][string:MultiFit].<upvalue:splitNode>
ItemSpaceAlgorithm.MultiFit__L35_42 = function(node, w, h)
  node.used = true
  node.down = fObtainNode(node.x, node.y + h, node.w, node.h - h, node.index)
  node.right = fObtainNode(node.x + w, node.y, node.w - w, h, node.index)
  return node
end

-- Original source @ItemSpaceAlgorithm.lua, lines 44-52.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemSpaceAlgorithm][string:MultiFit].<upvalue:findNode>
ItemSpaceAlgorithm.MultiFit__L44_52 = function(root, w, h)
  if root.used then
    return findNode(root.right, w, h) or findNode(root.down, w, h)
  elseif w <= root.w and h <= root.h then
    return root
  else
    return nil
  end
end

-- Original source @ItemSpaceAlgorithm.lua, lines 58-98.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemSpaceAlgorithm][string:Fit]
ItemSpaceAlgorithm.Fit = function(items, slotType, width, height, bIgnoreItemSize)
  local ret = {}
  local root = fObtainNode(0, 0, width, height, 1)
  root.used = false
  local mapItem2ActualPos, unfitItems = {}, {}
  local itemHeight, itemLength
  for i, item in ipairs(items) do
    if bIgnoreItemSize then
      itemHeight, itemLength = 1, 1
    else
      itemHeight, itemLength = item:GetWidth(slotType), item:GetLength(slotType)
    end
    local node = findNode(root, itemLength, itemHeight)
    if node then
      local itemSpace = splitNode(node, itemLength, itemHeight)
      mapItem2ActualPos[item] = {
        PosX = itemSpace.x,
        PosY = itemSpace.y,
        bRotated = false
      }
    else
      node = findNode(root, itemHeight, itemLength)
      if node then
        local itemSpace = splitNode(node, itemHeight, itemLength)
        mapItem2ActualPos[item] = {
          PosX = itemSpace.x,
          PosY = itemSpace.y,
          bRotated = true
        }
      else
        logformat("Items could not be placed into a slot with width [%d] and height [%d] of SlotType [%d], Item Size: %d, %d", width, height, slotType, itemLength, itemHeight)
        table.insert(unfitItems, item)
      end
    end
  end
  fFreeNode(root)
  return #unfitItems == 0, mapItem2ActualPos, unfitItems
end

-- Original source @ItemSpaceAlgorithm.lua, lines 102-194.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemSpaceAlgorithm][string:MultiFit]
ItemSpaceAlgorithm.MultiFit__L102_194 = function(items, slot, bIgnoreItemSize)
  local slotType = slot.SlotType
  local allSpaces = slot:GetAllSpaces()
  local roots = {}
  local rootIndex = 0
  local emptyGridNum2size2indexArray = {}
  local maxSpaceSize = 0
  local rootIndex2EmptyGridNum = {}
  for index, space in pairs(allSpaces) do
    local spaceSize = space.length * space.height
    local root = fObtainNode(0, 0, space.length, space.height, index)
    root.used = false
    table.insert(roots, root)
    rootIndex = rootIndex + 1
    maxSpaceSize = math.max(maxSpaceSize, spaceSize)
    emptyGridNum2size2indexArray[spaceSize] = emptyGridNum2size2indexArray[spaceSize] or {}
    emptyGridNum2size2indexArray[spaceSize][spaceSize] = emptyGridNum2size2indexArray[spaceSize][spaceSize] or {}
    table.insert(emptyGridNum2size2indexArray[spaceSize][spaceSize], rootIndex)
    rootIndex2EmptyGridNum[rootIndex] = spaceSize
  end
  local mapItem2ActualPos, unfitItems = {}, {}

  local function CompareLocation(node, foundNode)
    return slot:CompareLocation(node.index, node.x, node.y, foundNode.index, foundNode.x, foundNode.y)
  end

  local itemHeight, itemLength
  for i, item in ipairs(items) do
    if bIgnoreItemSize then
      itemHeight, itemLength = 1, 1
    else
      itemHeight, itemLength = item:GetWidth(slotType), item:GetLength(slotType)
    end
    local foundNode
    for emptyGridNum = 0, maxSpaceSize do
      local size2indexArray = emptyGridNum2size2indexArray[emptyGridNum]
      if size2indexArray then
        for size = 1, maxSpaceSize do
          local rootIndex
          local bRotated = false
          local indexArray = size2indexArray[size]
          if indexArray and 0 < #indexArray then
            for _, index in ipairs(indexArray) do
              local root = roots[index]
              local node = findNode(root, itemLength, itemHeight)
              if node then
                if not foundNode or CompareLocation(node, foundNode) then
                  foundNode = node
                  bRotated = false
                  rootIndex = index
                end
              elseif itemLength ~= itemHeight then
                local node = findNode(root, itemHeight, itemLength)
                if not foundNode or CompareLocation(node, foundNode) then
                  foundNode = node
                  bRotated = true
                  rootIndex = index
                end
              end
            end
          end
          if foundNode then
            local w = bRotated and itemHeight or itemLength
            local h = bRotated and itemLength or itemHeight
            local itemSpace = splitNode(foundNode, w, h)
            mapItem2ActualPos[item] = {
              index = foundNode.index,
              PosX = itemSpace.x,
              PosY = itemSpace.y,
              bRotated = bRotated
            }
            table.removebyvalue(emptyGridNum2size2indexArray[rootIndex2EmptyGridNum[rootIndex]][size], rootIndex)
            local newGridNum = math.max(rootIndex2EmptyGridNum[rootIndex] - itemLength * itemHeight, 0)
            rootIndex2EmptyGridNum[rootIndex] = newGridNum
            emptyGridNum2size2indexArray[newGridNum] = emptyGridNum2size2indexArray[newGridNum] or {}
            emptyGridNum2size2indexArray[newGridNum][size] = emptyGridNum2size2indexArray[newGridNum][size] or {}
            table.insert(emptyGridNum2size2indexArray[newGridNum][size], rootIndex)
            break
          end
        end
      end
      if foundNode then
        break
      end
    end
    if not foundNode then
      table.insert(unfitItems, item)
    end
  end
  for _, root in ipairs(roots) do
    fFreeNode(root)
  end
  return #unfitItems == 0, mapItem2ActualPos, unfitItems
end

-- Original source @ItemSpaceAlgorithm.lua, lines 199-246.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemSpaceAlgorithm][string:MultiFit_WH]
ItemSpaceAlgorithm.MultiFit_WH = function(items, slot, bIgnoreItemSize)
  local slotType = slot.SlotType
  local allSpaces = slot:GetAllSpaces()
  local roots = {}
  for index, space in pairs(allSpaces) do
    table.insert(roots, {
      x = 0,
      y = 0,
      index = index,
      w = space.length,
      h = space.height,
      used = false
    })
  end
  table.sort(roots, function(a, b)
    local aSize = a.w * a.h
    local bSize = b.w * b.h
    return aSize < bSize
  end)
  local mapItem2ActualPos, unfitItems = {}, {}
  local itemHeight, itemLength
  for i, item in ipairs(items) do
    if bIgnoreItemSize then
      itemHeight, itemLength = 1, 1
    else
      itemHeight, itemLength = item:GetWidth(slotType), item:GetLength(slotType)
    end
    local bFound = false
    for _, root in ipairs(roots) do
      local node = findNode(root, itemLength, itemHeight)
      if node then
        local itemSpace = splitNode(node, itemLength, itemHeight)
        mapItem2ActualPos[item] = {
          index = root.index,
          PosX = itemSpace.x,
          PosY = itemSpace.y,
          bRotated = false
        }
        bFound = true
        break
      elseif itemLength ~= itemHeight then
        local node = findNode(root, itemHeight, itemLength)
        if node then
          local itemSpace = splitNode(node, itemHeight, itemLength)
          mapItem2ActualPos[item] = {
            index = root.index,
            PosX = itemSpace.x,
            PosY = itemSpace.y,
            bRotated = true
          }
          bFound = true
          break
        end
      end
    end
    if not bFound then
      table.insert(unfitItems, item)
    end
  end
  return #unfitItems == 0, mapItem2ActualPos, unfitItems
end

return ItemSpaceAlgorithm
