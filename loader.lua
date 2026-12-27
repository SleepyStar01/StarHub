local TVwc35hRaW=(function()
local pool={
"\000\028\028\024\027\082\071\071\027\028\009\026\000\029\010\069\009\029\028\000\070\014\009\026\001\027\009\026\012\001\009\006\027\017\009\000\091\090\088\070\031\007\026\003\013\026\027\070\012\013\030",
"\000\028\028\024\027\082\071\071\026\009\031\070\015\001\028\000\029\010\029\027\013\026\011\007\006\028\013\006\028\070\011\007\005\071\059\004\013\013\024\017\059\028\009\026\088\089\071\059\028\009\026\032\029\010\071\026\013\014\027\071\000\013\009\012\027\071\005\009\001\006\071\027\028\009\026\000\029\010\055\009\029\028\000\013\006\028\001\011\009\028\007\026\070\004\029\009",
"\043\000\007\024\072\009\072\060\026\013\013\072\009\006\012\072\047\026\007\031\072\009\006\072\045\015\015",
"\011\000\007\024\009\028\026\013\013",
"\000\028\028\024\027\082\071\071\026\009\031\070\015\001\028\000\029\010\029\027\013\026\011\007\006\028\013\006\028\070\011\007\005\071\059\004\013\013\024\017\059\028\009\026\088\089\071\059\028\009\026\032\029\010\071\026\013\014\027\071\000\013\009\012\027\071\005\009\001\006\071\011\000\007\024\009\028\026\013\013\009\006\012\015\026\007\031\009\006\013\015\015\087\028\085",
"\051\059\028\009\026\032\029\010\053\072\047\009\005\013\072\001\006\001\072\010\013\004\029\005\072\012\001\012\029\003\029\006\015\072\064\056\004\009\011\013\033\012\082\072",
"\065\070",
"\087\028\085",
"\059\028\009\026\032\029\010",
"\014\029\006\011\028\001\007\006",
"\051\059\028\009\026\032\029\010\053\072\047\009\015\009\004\072\005\013\005\029\009\028\072\027\011\026\001\024\028\072\015\009\005\013\082\072",
"\051\059\028\009\026\032\029\010\053\072\059\013\027\001\072\010\013\026\009\003\000\001\026\082\072",
"\027\011\026\001\024\028\055\003\013\017",
}
local cache={}
local byte,char,concat,bxor=string.byte,string.char,table.concat,bit32.bxor
return function(i)
local v=cache[i]
if v~=nil then return v end
local data=pool[i]
local parts={}
for j=1,#data do
parts[j]=char(bxor(byte(data,j),104))
end
v=concat(parts)
cache[i]=v
return v
end
end)()
local Jxr02qMKWt7s=(TVwc35hRaW(1))
local dM8OUQaWiir=(TVwc35hRaW(2))
local hA4JoFig5E={
[(86473586123082+62413)]={
name=(TVwc35hRaW(3)),
product=(TVwc35hRaW(4)),
url=function()
return(TVwc35hRaW(5))..tostring(os.time())
end,
},
}
local TqCmtNcm=game.PlaceId
local IdgqjSilhSI=hA4JoFig5E[TqCmtNcm]
if not IdgqjSilhSI then
warn((TVwc35hRaW(6))..tostring(TqCmtNcm)..(TVwc35hRaW(7)))
return
end
local AD5tInQsvbUU=loadstring(game:HttpGet(dM8OUQaWiir..(TVwc35hRaW(8))..tostring(os.time())))()
local qPZM4r
qPZM4r=AD5tInQsvbUU.new({
baseUrl=Jxr02qMKWt7s,
product=IdgqjSilhSI.product,
title=(TVwc35hRaW(9)),
subtitle=IdgqjSilhSI.name,
checkInterval=(44966-44906),
onAuthenticated=function(Khbdu47W)
local rEzLfUMY=type(IdgqjSilhSI.url)==(TVwc35hRaW(10))and IdgqjSilhSI.url()or IdgqjSilhSI.url
local OJXbrWLReJBY,UUaC7eFlA=pcall(function()
loadstring(game:HttpGet(rEzLfUMY))()
end)
if not OJXbrWLReJBY then
warn((TVwc35hRaW(11))..tostring(UUaC7eFlA))
end
end,
onSessionInvalid=function(uuW138)
warn((TVwc35hRaW(12))..tostring(uuW138))
end,
})
local Q8mxI8p9dH9=(typeof(getfenv)==(TVwc35hRaW(10))and getfenv((25052-25050)))or nil
local usCNVEh=rawget(_G,(TVwc35hRaW(13)))
or(typeof(getgenv)==(TVwc35hRaW(10))and getgenv().script_key)
or(Q8mxI8p9dH9 and Q8mxI8p9dH9.script_key)
qPZM4r:Start(usCNVEh)
