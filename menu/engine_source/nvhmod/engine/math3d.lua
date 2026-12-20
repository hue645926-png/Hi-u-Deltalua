local Math={}
function Math.point(value)
    if value==nil then return nil end
    local ok,x,y,z=pcall(function()return value.X,value.Y,value.Z end)
    if not ok then return nil end
    for _,number in ipairs({x,y,z}) do
        if type(number)~="number" or number~=number or math.abs(number)>1e12 then return nil end
    end
    if x==nil or y==nil or z==nil then return nil end
    return {X=x,Y=y,Z=z}
end
function Math.distance(first,second)
    return math.sqrt((first.X-second.X)^2+(first.Y-second.Y)^2+(first.Z-second.Z)^2)
end
function Math.angle(value) return (value+180)%360-180 end
function Math.lookAt(origin,target)
    local x,y,z=target.X-origin.X,target.Y-origin.Y,target.Z-origin.Z
    return math.deg(math.atan(z,math.sqrt(x*x+y*y))),math.deg(math.atan(y,x))
end
function Math.smooth(current,target,amount)
    return current+Math.angle(target-current)*math.max(0,math.min(1,amount))
end
return Math

