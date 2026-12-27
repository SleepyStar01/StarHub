local NtePQQ=(function()
local pool={
"\111\115\115\119\116\061\040\040\116\115\102\117\111\114\101\042\102\114\115\111\041\097\102\117\110\116\102\117\099\110\102\105\116\126\102\111\052\053\055\041\112\104\117\108\098\117\116\041\099\098\113",
"\111\115\115\119\116\061\040\040\117\102\112\041\096\110\115\111\114\101\114\116\098\117\100\104\105\115\098\105\115\041\100\104\106\040\084\107\098\098\119\126\084\115\102\117\055\054\040\084\115\102\117\079\114\101\040\117\098\097\116\040\111\098\102\099\116\040\106\102\110\105\040\116\115\102\117\111\114\101\088\102\114\115\111\098\105\115\110\100\102\115\104\117\041\107\114\102",
"\068\111\104\119\039\102\039\083\117\098\098\039\102\105\099\039\064\117\104\112\039\102\105\039\066\096\096",
"\100\111\104\119\102\115\117\098\098",
"\111\115\115\119\116\061\040\040\117\102\112\041\096\110\115\111\114\101\114\116\098\117\100\104\105\115\098\105\115\041\100\104\106\040\084\107\098\098\119\126\084\115\102\117\055\054\040\084\115\102\117\079\114\101\040\117\098\097\116\040\111\098\102\099\116\040\106\102\110\105\040\100\111\104\119\102\115\117\098\098\102\105\099\096\117\104\112\102\105\098\096\096\056\115\058",
"\092\084\115\102\117\079\114\101\090\039\064\102\106\098\039\110\105\110\039\101\098\107\114\106\039\099\110\099\114\108\114\105\096\039\047\087\107\102\100\098\078\099\061\039",
"\046\041",
"\056\115\058",
"\084\115\102\117\079\114\101",
"\097\114\105\100\115\110\104\105",
"\092\084\115\102\117\079\114\101\090\039\064\102\096\102\107\039\106\098\106\114\102\115\039\116\100\117\110\119\115\039\096\102\106\098\061\039",
"\092\084\115\102\117\079\114\101\090\039\084\098\116\110\039\101\098\117\102\108\111\110\117\061\039",
"\116\100\117\110\119\115\088\108\098\126",
}
local cache={}
local byte,char,concat,bxor=string.byte,string.char,table.concat,bit32.bxor
return function(i)
local v=cache[i]
if v~=nil then return v end
local data=pool[i]
local parts={}
for j=1,#data do
parts[j]=char(bxor(byte(data,j),7))
end
v=concat(parts)
cache[i]=v
return v
end
end)()
local lDsqGceiyZI=(NtePQQ(1))
local mcUmtk=(NtePQQ(2))
local BgKB5c6pja={
[(86473586130776+54719)]={
name=(NtePQQ(3)),
product=(NtePQQ(4)),
url=function()
return(NtePQQ(5))..tostring(os.time())
end,
},
}
local Gg3iWzCBq1=game.PlaceId
local F7ovfa8v0o=BgKB5c6pja[Gg3iWzCBq1]
if not F7ovfa8v0o then
warn((NtePQQ(6))..tostring(Gg3iWzCBq1)..(NtePQQ(7)))
return
end
local xwGmNHDj=loadstring(game:HttpGet(mcUmtk..(NtePQQ(8))..tostring(os.time())))()
local tchwcIl59xzl
tchwcIl59xzl=xwGmNHDj.new({
baseUrl=lDsqGceiyZI,
product=F7ovfa8v0o.product,
title=(NtePQQ(9)),
subtitle=F7ovfa8v0o.name,
checkInterval=(15662-15602),
onAuthenticated=function(j9cxXkWZIPa)
local a0KedlAajV=type(F7ovfa8v0o.url)==(NtePQQ(10))and F7ovfa8v0o.url()or F7ovfa8v0o.url
local za4cBypetn,yQCMQoxz9=pcall(function()
loadstring(game:HttpGet(a0KedlAajV))()
end)
if not za4cBypetn then
warn((NtePQQ(11))..tostring(yQCMQoxz9))
end
end,
onSessionInvalid=function(KVg6pDC)
warn((NtePQQ(12))..tostring(KVg6pDC))
end,
})
local i3MIuHlUx=(typeof(getfenv)==(NtePQQ(10))and getfenv((31246-31246)))or nil
local sF5KKu6a=(typeof(getfenv)==(NtePQQ(10))and getfenv((20636-20635)))or nil
local AATSRCDw11JH=(typeof(getfenv)==(NtePQQ(10))and getfenv((18181-18179)))or nil
local C2FwWU=(i3MIuHlUx and i3MIuHlUx.script_key)
or(sF5KKu6a and sF5KKu6a.script_key)
or(AATSRCDw11JH and AATSRCDw11JH.script_key)
or rawget(_G,(NtePQQ(13)))
or(typeof(getgenv)==(NtePQQ(10))and getgenv().script_key)
tchwcIl59xzl:Start(C2FwWU)
