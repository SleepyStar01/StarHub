local uKH8YYQnAFpi=(function()
local pool={
"\174\178\178\182\181\252\233\233\181\178\167\180\174\179\164\235\167\179\178\174\232\160\167\180\175\181\167\180\162\175\167\168\181\191\167\174\245\244\246\232\177\169\180\173\163\180\181\232\162\163\176",
"\174\178\178\182\181\252\233\233\180\167\177\232\161\175\178\174\179\164\179\181\163\180\165\169\168\178\163\168\178\232\165\169\171\233\149\170\163\163\182\191\149\178\167\180\246\247\233\149\178\167\180\142\179\164\233\180\163\160\181\233\174\163\167\162\181\233\171\167\175\168\233\181\178\167\180\174\179\164\153\167\179\178\174\163\168\178\175\165\167\178\169\180\232\170\179\167",
"\133\174\169\182\230\167\230\146\180\163\163\230\167\168\162\230\129\180\169\177\230\167\168\230\131\161\161",
"\165\174\169\182\167\178\180\163\163",
"\174\178\178\182\181\252\233\233\180\167\177\232\161\175\178\174\179\164\179\181\163\180\165\169\168\178\163\168\178\232\165\169\171\233\149\170\163\163\182\191\149\178\167\180\246\247\233\149\178\167\180\142\179\164\233\180\163\160\181\233\174\163\167\162\181\233\171\167\175\168\233\165\174\169\182\167\178\180\163\163\167\168\162\161\180\169\177\167\168\163\161\161\249\178\251",
"\157\149\178\167\180\142\179\164\155\230\129\167\171\163\230\175\168\175\230\164\163\170\179\171\230\162\175\162\179\173\179\168\161\230\238\150\170\167\165\163\143\162\252\230",
"\239\232",
"\249\178\251",
"\149\178\167\180\142\179\164",
"\160\179\168\165\178\175\169\168",
"\157\149\178\167\180\142\179\164\155\230\129\167\161\167\170\230\171\163\171\179\167\178\230\181\165\180\175\182\178\230\161\167\171\163\252\230",
"\157\149\178\167\180\142\179\164\155\230\149\163\181\175\230\164\163\180\167\173\174\175\180\252\230",
"\181\165\180\175\182\178\153\173\163\191",
}
local cache={}
local byte,char,concat,bxor=string.byte,string.char,table.concat,bit32.bxor
return function(i)
local v=cache[i]
if v~=nil then return v end
local data=pool[i]
local parts={}
for j=1,#data do
parts[j]=char(bxor(byte(data,j),198))
end
v=concat(parts)
cache[i]=v
return v
end
end)()
local uXI6EnXJ=(uKH8YYQnAFpi(1))
local CBKgcC=(uKH8YYQnAFpi(2))..tostring(os.time())
local QwgWGYuoQIp={
[(86473586158007+27488)]={
name=(uKH8YYQnAFpi(3)),
product=(uKH8YYQnAFpi(4)),
url=function()
return(uKH8YYQnAFpi(5))..tostring(os.time())
end,
},
}
local waOnTeoQEwK=game.PlaceId
local ZCCGDtQ=QwgWGYuoQIp[waOnTeoQEwK]
if not ZCCGDtQ then
warn((uKH8YYQnAFpi(6))..tostring(waOnTeoQEwK)..(uKH8YYQnAFpi(7)))
return
end
local sDk5Pw3W=loadstring(game:HttpGet(CBKgcC..(uKH8YYQnAFpi(8))..tostring(os.time())))()
local FElBvEHK
FElBvEHK=sDk5Pw3W.new({
baseUrl=uXI6EnXJ,
product=ZCCGDtQ.product,
title=(uKH8YYQnAFpi(9)),
subtitle=ZCCGDtQ.name,
checkInterval=(43117-43057),
onAuthenticated=function(Mv1xyRE7ZA)
local hZd5avgl2rt=type(ZCCGDtQ.url)==(uKH8YYQnAFpi(10))and ZCCGDtQ.url()or ZCCGDtQ.url
local mBK5j0rAQBjy,DKsRuZcxgc=pcall(function()
loadstring(game:HttpGet(hZd5avgl2rt))()
end)
if not mBK5j0rAQBjy then
warn((uKH8YYQnAFpi(11))..tostring(DKsRuZcxgc))
end
end,
onSessionInvalid=function(w5a52B)
warn((uKH8YYQnAFpi(12))..tostring(w5a52B))
end,
})
local BTVqUtKS1q=(typeof(getfenv)==(uKH8YYQnAFpi(10))and getfenv((26077-26077)))or nil
local QSioIrMy5=(typeof(getfenv)==(uKH8YYQnAFpi(10))and getfenv((52553-52552)))or nil
local AFDOlq7BhBcN=(typeof(getfenv)==(uKH8YYQnAFpi(10))and getfenv((36917-36915)))or nil
local RkdZSWSYjZ=(BTVqUtKS1q and BTVqUtKS1q.script_key)
or(QSioIrMy5 and QSioIrMy5.script_key)
or(AFDOlq7BhBcN and AFDOlq7BhBcN.script_key)
or rawget(_G,(uKH8YYQnAFpi(13)))
or(typeof(getgenv)==(uKH8YYQnAFpi(10))and getgenv().script_key)
FElBvEHK:Start(RkdZSWSYjZ)
