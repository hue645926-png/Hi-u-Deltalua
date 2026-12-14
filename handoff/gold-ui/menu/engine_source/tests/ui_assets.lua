local function bytes(path)
    local f=assert(io.open(path,"rb"))
    local data=f:read("*a")
    f:close()
    return data
end
local art={}
for _,name in ipairs({"logo","cosmic_hex","cosmic_hud_pill"})do art[name]=bytes("assets/"..name..".png") end
local names=assert(dofile("../../lua/json.lua").decode(bytes("assets/gold/manifest.json")))
for _,name in ipairs(names)do art[name]=bytes("assets/gold/"..name..".png")end
return art
