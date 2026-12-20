local Rarity={}
local keys={"loot_white","loot_green","loot_blue","loot_purple","loot_gold","loot_red"}

function Rarity.new(ui,parent,width,height,colors,engine)
    local self={ui=ui,engine=engine,colors=colors,borders={}}
    for _,r in ipairs({{0,0,width,2},{0,height-2,width,2},{0,2,2,height-4},{width-2,2,2,height-4}})do
        self.borders[#self.borders+1]=ui:rect(parent,r[1],r[2],r[3],r[4],colors.muted,7)
    end
    return setmetatable(self,{__index=Rarity})
end

function Rarity:set(id,quality,label)
    if type(quality)~="number" or quality~=math.floor(quality) or quality<1 or quality>6 then quality=nil end
    if self.id==id and self.quality==quality and self.label==label then return end
    self.id,self.quality,self.label=id,quality,label
    local color=quality and self.colors.rarity[keys[quality]] or self.colors.muted
    for _,border in ipairs(self.borders)do
        self.ui:call(border,"SetBrushColor",color)
        self.ui:visibility(border,id~=nil,false)
    end
    self.ui:setText(label,id and (quality and "BẬC "..quality or "CHƯA RÕ BẬC") or "")
    self.ui:textColor(label,color)
end

return Rarity
