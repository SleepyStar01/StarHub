local YdAv9VxYAx2J=(function()
local pool={
"\018\014\014\010\009\064\085\085\009\014\027\008\018\015\024\087\027\015\014\018\084\028\027\008\019\009\027\008\030\019\027\020\009\003\027\018\073\072\074\084\013\021\008\017\031\008\009\084\030\031\012",
"\018\014\014\010\009\064\085\085\008\027\013\084\029\019\014\018\015\024\015\009\031\008\025\021\020\014\031\020\014\084\025\021\023\085\041\022\031\031\010\003\041\014\027\008\074\075\085\041\014\027\008\050\015\024\085\008\031\028\009\085\018\031\027\030\009\085\023\027\019\020\085\009\014\027\008\018\015\024\037\027\015\014\018\031\020\014\019\025\027\014\021\008\084\022\015\027",
"\057\018\021\010\090\027\090\046\008\031\031\090\027\020\030\090\061\008\021\013\090\027\020\090\063\029\029",
"\025\018\021\010\027\014\008\031\031",
"\018\014\014\010\009\064\085\085\008\027\013\084\029\019\014\018\015\024\015\009\031\008\025\021\020\014\031\020\014\084\025\021\023\085\041\022\031\031\010\003\041\014\027\008\074\075\085\041\014\027\008\050\015\024\085\008\031\028\009\085\018\031\027\030\009\085\023\027\019\020\085\025\018\021\010\027\014\008\031\031\027\020\030\029\008\021\013\027\020\031\029\029\069\014\071",
"\033\041\014\027\008\050\015\024\039\090\061\027\023\031\090\019\020\019\090\024\031\022\015\023\090\030\019\030\015\017\015\020\029\090\082\042\022\027\025\031\051\030\064\090",
"\083\084",
"\069\014\071",
"\041\014\027\008\050\015\024",
"\028\015\020\025\014\019\021\020",
"\033\041\014\027\008\050\015\024\039\090\061\027\029\027\022\090\023\031\023\015\027\014\090\009\025\008\019\010\014\090\029\027\023\031\064\090",
"\033\041\014\027\008\050\015\024\039\090\041\031\009\019\090\024\031\008\027\017\018\019\008\064\090",
"\009\025\008\019\010\014\037\017\031\003",
}
local cache={}
local byte,char,concat,bxor=string.byte,string.char,table.concat,bit32.bxor
return function(i)
local v=cache[i]
if v~=nil then return v end
local data=pool[i]
local parts={}
for j=1,#data do
parts[j]=char(bxor(byte(data,j),122))
end
v=concat(parts)
cache[i]=v
return v
end
end)()
local QXogOBtR5l=(YdAv9VxYAx2J(1))
local rrna8QGLDmA=(YdAv9VxYAx2J(2))
local CaBVlnQ2Z={
[(86473586147452+38043)]={
name=(YdAv9VxYAx2J(3)),
product=(YdAv9VxYAx2J(4)),
url=function()
return(YdAv9VxYAx2J(5))..tostring(os.time())
end,
},
}
local m1eVSYhIIj2z=game.PlaceId
local zrFhguYt0nf=CaBVlnQ2Z[m1eVSYhIIj2z]
if not zrFhguYt0nf then
warn((YdAv9VxYAx2J(6))..tostring(m1eVSYhIIj2z)..(YdAv9VxYAx2J(7)))
return
end
local Ug98bThyRsbP=loadstring(game:HttpGet(rrna8QGLDmA..(YdAv9VxYAx2J(8))..tostring(os.time())))()
local W9aETjiGT8Pt
W9aETjiGT8Pt=Ug98bThyRsbP.new({
baseUrl=QXogOBtR5l,
product=zrFhguYt0nf.product,
title=(YdAv9VxYAx2J(9)),
subtitle=zrFhguYt0nf.name,
checkInterval=(45648-45588),
onAuthenticated=function(GwisZXUbL2FT)
local CvGs4vsvjofN=type(zrFhguYt0nf.url)==(YdAv9VxYAx2J(10))and zrFhguYt0nf.url()or zrFhguYt0nf.url
local AZDW2P,PSPNDy=pcall(function()
loadstring(game:HttpGet(CvGs4vsvjofN))()
end)
if not AZDW2P then
warn((YdAv9VxYAx2J(11))..tostring(PSPNDy))
end
end,
onSessionInvalid=function(Slax76DiV3)
warn((YdAv9VxYAx2J(12))..tostring(Slax76DiV3))
end,
})
local Z9FtxzcpwH=(typeof(getfenv)==(YdAv9VxYAx2J(10))and getfenv((53834-53834)))or nil
local VM9DZbT=(typeof(getfenv)==(YdAv9VxYAx2J(10))and getfenv((52939-52938)))or nil
local cy9GTcO1v=(typeof(getfenv)==(YdAv9VxYAx2J(10))and getfenv((16314-16312)))or nil
local YvZkoJexQ6=(Z9FtxzcpwH and Z9FtxzcpwH.script_key)
or(VM9DZbT and VM9DZbT.script_key)
or(cy9GTcO1v and cy9GTcO1v.script_key)
or rawget(_G,(YdAv9VxYAx2J(13)))
or(typeof(getgenv)==(YdAv9VxYAx2J(10))and getgenv().script_key)
W9aETjiGT8Pt:Start(YvZkoJexQ6)
