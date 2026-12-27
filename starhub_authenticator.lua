local rl9LoXa=(function()
local pool={
"\179\143\143\139\168\158\137\141\146\152\158",
"\171\151\154\130\158\137\136",
"\175\140\158\158\149\168\158\137\141\146\152\158",
"\174\136\158\137\178\149\139\142\143\168\158\137\141\146\152\158",
"\169\153\131\186\149\154\151\130\143\146\152\136\168\158\137\141\146\152\158",
"\168\143\154\137\179\142\153",
"\168\143\154\137\179\142\153\212\136\154\141\158\159\164\144\158\130\213\143\131\143",
"\157\142\149\152\143\146\148\149",
"\136\143\137\146\149\156",
"",
"\143\154\153\151\158",
"\142\149\144\149\148\140\149\214\147\140\146\159",
"\165\222\136\208",
"\222\136\208\223",
"\188\154\156\154\151\219\150\158\149\156\147\142\153\142\149\156\146\219\136\158\137\141\158\137\219\154\142\143\158\149\143\146\144\154\136\146\213",
"\188\154\156\154\151\219\150\158\149\156\147\142\153\142\149\156\146\219\136\158\137\141\158\137\219\154\142\143\158\149\143\146\144\154\136\146\219\211\179\143\143\139\168\158\137\141\146\152\158\210\213",
"\184\148\149\157\146\156\219\147\154\137\142\136\219\153\158\137\142\139\154\219\143\154\153\151\158",
"\153\154\136\158\174\137\151\219\140\154\145\146\153\219\159\146\146\136\146",
"\139\137\148\159\142\152\143\219\136\151\142\156\219\140\154\145\146\153\219\159\146\146\136\146",
"\212\208\223",
"\186\142\143\147\158\149\143\146\152\154\143\148\137",
"\175\146\159\154\144\219\159\154\139\154\143\219\143\158\137\147\142\153\142\149\156\219\144\158\219\136\158\137\141\158\137\213\219\171\158\137\146\144\136\154\219\144\148\149\158\144\136\146\219\146\149\143\158\137\149\158\143\219\186\149\159\154\213",
"\176\158\130\219\143\146\159\154\144\219\141\154\151\146\159\215\219\144\158\159\154\151\142\140\154\137\136\154\215\219\159\146\152\154\153\142\143\215\219\154\143\154\142\219\139\137\148\159\142\144\219\143\146\159\154\144\219\154\144\143\146\157\213",
"\147\140\146\159\164\151\146\150\146\143\164\137\158\154\152\147\158\159",
"\185\154\143\154\136\219\139\158\137\154\149\156\144\154\143\219\211\179\172\178\191\210\219\142\149\143\142\144\219\144\158\130\219\146\149\146\219\136\142\159\154\147\219\139\158\149\142\147\213",
"\185\154\143\154\136\219\154\144\143\146\157\219\142\149\143\142\144\219\144\158\130\219\146\149\146\219\136\142\159\154\147\219\139\158\149\142\147\213",
"\137\158\143\137\130\214\154\157\143\158\137",
"\169\158\143\137\130\214\186\157\143\158\137",
"\175\158\137\151\154\151\142\219\153\154\149\130\154\144\219\139\158\137\152\148\153\154\154\149\213\219\184\148\153\154\219\151\154\156\146\219\159\154\151\154\150\219\222\159\219\159\158\143\146\144\213",
"\183\154\130\154\149\154\149\219\154\142\143\158\149\143\146\144\154\136\146\219\152\151\146\158\149\143\219\153\158\151\142\150\219\154\144\143\146\157\219\154\143\154\142\219\158\149\159\139\148\146\149\143\219\143\146\159\154\144\219\159\146\143\158\150\142\144\154\149\213",
"\189\148\137\150\154\143\219\139\158\137\150\146\149\143\154\154\149\219\143\146\159\154\144\219\141\154\151\146\159\213",
"\168\158\137\141\158\137\219\154\142\143\158\149\143\146\144\154\136\146\219\136\158\159\154\149\156\219\150\158\149\156\154\151\154\150\146\219\156\154\149\156\156\142\154\149\213\219\184\148\153\154\219\151\154\156\146\219\149\154\149\143\146\213",
"\186\142\143\158\149\143\146\144\154\136\146\219\156\154\156\154\151\219\211",
"\210\213",
"\186\142\143\158\149\143\146\144\154\136\146\219\156\154\156\154\151\219\211\179\175\175\171\219",
"\186\142\143\147\158\149\143\146\152\154\143\148\137\219\136\142\159\154\147\219\159\146\147\158\149\143\146\144\154\149\213",
"\179\154\137\154\139\219\143\142\149\156\156\142\219\222\159\219\159\158\143\146\144\219\136\158\153\158\151\142\150\219\150\158\149\152\148\153\154\219\151\154\156\146\213",
"\182\154\136\142\144\144\154\149\219\151\146\152\158\149\136\158\219\144\158\130\219\143\158\137\151\158\153\146\147\219\159\154\147\142\151\142\213",
"\212\154\139\146\212\152\151\146\158\149\143\212\141\202\212\141\158\137\146\157\130",
"\171\180\168\175",
"\184\148\149\143\158\149\143\214\175\130\139\158",
"\154\139\139\151\146\152\154\143\146\148\149\212\145\136\148\149",
"\175\146\159\154\144\219\154\159\154\219\136\158\136\146\219\154\144\143\146\157\213",
"\212\154\139\146\212\152\151\146\158\149\143\212\141\202\212\136\158\136\136\146\148\149\136\212\152\147\158\152\144",
"\212\154\139\146\212\152\151\146\158\149\143\212\141\202\212\136\158\136\136\146\148\149\136\212\151\148\156\148\142\143",
"\188\154\156\154\151\219\151\148\156\148\142\143\219\159\154\137\146\219\136\158\137\141\158\137\213",
"\168\158\136\146\219\153\158\137\154\144\147\146\137\213",
"\184\148\137\158\188\142\146",
"\171\151\154\130\158\137\188\142\146",
"\175\146\159\154\144\219\159\154\139\154\143\219\150\158\149\158\150\142\144\154\149\219\139\154\137\158\149\143\219\174\178\213",
"\168\152\137\158\158\149\188\142\146",
"\168\143\154\137\179\142\153\186\142\143\147\158\149\143\146\152\154\143\148\137",
"\189\137\154\150\158",
"\182\154\146\149\189\137\154\150\158",
"\174\178\184\148\137\149\158\137",
"\174\178\168\143\137\148\144\158",
"\175\158\131\143\183\154\153\158\151",
"\219\025\123\089\219",
"\175\158\131\143\185\142\143\143\148\149",
"\163",
"\183\146\152\158\149\136\158\219\176\158\130",
"\175\158\131\143\185\148\131",
"\136\147\144\164\213\213\213",
"\182\154\136\142\144\144\154\149\219\144\158\130\219\142\149\143\142\144\219\150\158\151\154\149\145\142\143\144\154\149\213",
"\173\158\137\146\157\130\219\176\158\130",
"\182\158\150\141\158\137\146\157\146\144\154\136\146\213\213\213",
"\182\158\149\156\147\142\153\142\149\156\146\219\136\158\137\141\158\137\219\154\142\143\158\149\143\146\144\154\136\146\213\213\213",
"\186\142\143\158\149\143\146\144\154\136\146\219\153\158\137\147\154\136\146\151\218\219\182\158\150\142\154\143\219\136\152\137\146\139\143\213\213\213",
}
local cache={}
local byte,char,concat,bxor=string.byte,string.char,table.concat,bit32.bxor
return function(i)
local v=cache[i]
if v~=nil then return v end
local data=pool[i]
local parts={}
for j=1,#data do
parts[j]=char(bxor(byte(data,j),251))
end
v=concat(parts)
cache[i]=v
return v
end
end)()
local WxiNLVkmQ=game:GetService((rl9LoXa(1)))
local phtAEpVh=game:GetService((rl9LoXa(2)))
local V6twnNF=game:GetService((rl9LoXa(3)))
local GE7pJRGXda=game:GetService((rl9LoXa(4)))
local JNj6qI29RS=game:GetService((rl9LoXa(5)))
local hsBpl82uCKV=(rl9LoXa(6))
local jjpY264zIy=(rl9LoXa(7))
local function KkoyFt8()
if typeof(gethwid)==(rl9LoXa(8))then
local nPMsApAeL8Sm,oDTqLQ4E=pcall(gethwid)
if nPMsApAeL8Sm and type(oDTqLQ4E)==(rl9LoXa(9))and oDTqLQ4E~=(rl9LoXa(10))then return oDTqLQ4E end
end
if typeof(syn)==(rl9LoXa(11))and typeof(syn.get_hwid)==(rl9LoXa(8))then
local fRJyBG0,rc6ANIhko=pcall(syn.get_hwid)
if fRJyBG0 and type(rc6ANIhko)==(rl9LoXa(9))and rc6ANIhko~=(rl9LoXa(10))then return rc6ANIhko end
end
local akDoHQkAYBUg,DrJRFhoag=pcall(function()return JNj6qI29RS:GetClientId()end)
if akDoHQkAYBUg and type(DrJRFhoag)==(rl9LoXa(9))and DrJRFhoag~=(rl9LoXa(10))then return DrJRFhoag end
return(rl9LoXa(12))
end
local function R26kcx5dP()
if typeof(isfile)==(rl9LoXa(8))and typeof(readfile)==(rl9LoXa(8))then
local OmOl1w2,xSmd5TtMk7UW=pcall(isfile,jjpY264zIy)
if OmOl1w2 and xSmd5TtMk7UW then
local dsHIZF4Jz,KdR8leXax=pcall(readfile,jjpY264zIy)
if dsHIZF4Jz and type(KdR8leXax)==(rl9LoXa(9))then
local g9YdUeHL=KdR8leXax:gsub((rl9LoXa(13)),(rl9LoXa(10))):gsub((rl9LoXa(14)),(rl9LoXa(10)))
if g9YdUeHL~=(rl9LoXa(10))then return g9YdUeHL end
end
end
end
return nil
end
local function OYFWLMncowD(sPDZTYjx6e)
if typeof(writefile)==(rl9LoXa(8))then
if typeof(isfolder)==(rl9LoXa(8))and typeof(makefolder)==(rl9LoXa(8))then
local MBqLh6khHvtu,RmY8XSWREeIb=pcall(isfolder,hsBpl82uCKV)
if MBqLh6khHvtu and not RmY8XSWREeIb then pcall(makefolder,hsBpl82uCKV)end
end
pcall(writefile,jjpY264zIy,sPDZTYjx6e)
end
end
local bXLpKdscuPxF={}
bXLpKdscuPxF.__index=bXLpKdscuPxF
local function vh30LaFmAfum(clHExxq27E,nq3ABzCzozQd,OvEKgZywP,Bg6Phwiv)
local k0bKa7=(typeof(request)==(rl9LoXa(8))and request)
or(typeof(http_request)==(rl9LoXa(8))and http_request)
or(typeof(http)==(rl9LoXa(11))and typeof(http.request)==(rl9LoXa(8))and http.request)
or(typeof(syn)==(rl9LoXa(11))and typeof(syn.request)==(rl9LoXa(8))and syn.request)
if k0bKa7 then
local Y8qUVqaUt,p2WOBRHrgq=pcall(k0bKa7,{
Url=clHExxq27E,
Method=nq3ABzCzozQd,
Headers=OvEKgZywP,
Body=Bg6Phwiv,
})
if not Y8qUVqaUt or type(p2WOBRHrgq)~=(rl9LoXa(11))then
return false,(34905-34905),nil,(rl9LoXa(15))
end
local Vt5XzI6THk=tonumber(p2WOBRHrgq.StatusCode or p2WOBRHrgq.Status)or(61135-61135)
local up2eMP=p2WOBRHrgq.Headers or{}
return true,Vt5XzI6THk,up2eMP,p2WOBRHrgq.Body
end
local guZkFoIMu,yblyzPd3=pcall(function()
return WxiNLVkmQ:RequestAsync({
Url=clHExxq27E,
Method=nq3ABzCzozQd,
Headers=OvEKgZywP,
Body=Bg6Phwiv,
})
end)
if not guZkFoIMu or type(yblyzPd3)~=(rl9LoXa(11))then
return false,(25895-25895),nil,(rl9LoXa(16))
end
return true,tonumber(yblyzPd3.StatusCode)or(9816-9816),yblyzPd3.Headers or{},yblyzPd3.Body
end
local function dqRl2TyGaIh(V1KyYU38l)
if type(V1KyYU38l)~=(rl9LoXa(9))or V1KyYU38l==(rl9LoXa(10))then
return nil
end
local kvgrH0,JBwYxTDnv=pcall(function()
return WxiNLVkmQ:JSONDecode(V1KyYU38l)
end)
if kvgrH0 and type(JBwYxTDnv)==(rl9LoXa(11))then
return JBwYxTDnv
end
return nil
end
function bXLpKdscuPxF.new(C57Msg86NgU)
assert(type(C57Msg86NgU)==(rl9LoXa(11)),(rl9LoXa(17)))
assert(type(C57Msg86NgU.baseUrl)==(rl9LoXa(9))and C57Msg86NgU.baseUrl~=(rl9LoXa(10)),(rl9LoXa(18)))
assert(type(C57Msg86NgU.product)==(rl9LoXa(9))and C57Msg86NgU.product~=(rl9LoXa(10)),(rl9LoXa(19)))
local zZyR2Vdf=setmetatable({},bXLpKdscuPxF)
zZyR2Vdf.baseUrl=C57Msg86NgU.baseUrl:gsub((rl9LoXa(20)),(rl9LoXa(10)))
zZyR2Vdf.product=C57Msg86NgU.product
zZyR2Vdf.title=C57Msg86NgU.title or(rl9LoXa(6))
zZyR2Vdf.subtitle=C57Msg86NgU.subtitle or(rl9LoXa(21))
zZyR2Vdf.checkInterval=tonumber(C57Msg86NgU.checkInterval)or(42063-42003)
zZyR2Vdf.onAuthenticated=C57Msg86NgU.onAuthenticated
zZyR2Vdf.onSessionInvalid=C57Msg86NgU.onSessionInvalid
zZyR2Vdf._session=nil
zZyR2Vdf._expiresAt=nil
zZyR2Vdf._active=false
zZyR2Vdf._checking=false
zZyR2Vdf._rateLimitUntil=(39566-39566)
zZyR2Vdf._gui=nil
zZyR2Vdf._destroyed=false
return zZyR2Vdf
end
function bXLpKdscuPxF:_mapError(zMiogAboOlje,tejurrYi7I6,duHQX11)
if zMiogAboOlje==(50860-50860)then
return(rl9LoXa(22))
elseif zMiogAboOlje==(12574-12171)then
return(rl9LoXa(23))
elseif zMiogAboOlje==(14057-13648)then
if type(tejurrYi7I6)==(rl9LoXa(11))and tejurrYi7I6.error==(rl9LoXa(24))then
return(rl9LoXa(25))
end
return(rl9LoXa(26))
elseif zMiogAboOlje==(45249-44820)then
local tI91YF9=(22547-22487)
if type(duHQX11)==(rl9LoXa(11))then
local AW2xk1b=duHQX11[(rl9LoXa(27))]or duHQX11[(rl9LoXa(28))]
if tonumber(AW2xk1b)then
tI91YF9=tonumber(AW2xk1b)
end
end
self._rateLimitUntil=os.clock()+tI91YF9
return string.format((rl9LoXa(29)),tI91YF9)
elseif zMiogAboOlje==(3830-3426)then
return(rl9LoXa(30))
elseif zMiogAboOlje==(20644-20244)or zMiogAboOlje==(9522-9109)or zMiogAboOlje==(22173-21758)then
return(rl9LoXa(31))
elseif zMiogAboOlje>=(17109-16609)then
return(rl9LoXa(32))
end
if type(tejurrYi7I6)==(rl9LoXa(11))and type(tejurrYi7I6.error)==(rl9LoXa(9))then
return(rl9LoXa(33))..tejurrYi7I6.error..(rl9LoXa(34))
end
return(rl9LoXa(35))..tostring(zMiogAboOlje)..(rl9LoXa(34))
end
function bXLpKdscuPxF:Login(vwqdYvzozD)
if self._destroyed then
return false,(rl9LoXa(36))
end
if os.clock()<self._rateLimitUntil then
local T8DhMx8MEM=math.ceil(self._rateLimitUntil-os.clock())
return false,string.format((rl9LoXa(37)),T8DhMx8MEM)
end
local XChB8o=tostring(vwqdYvzozD or(rl9LoXa(10))):gsub((rl9LoXa(13)),(rl9LoXa(10))):gsub((rl9LoXa(14)),(rl9LoXa(10)))
if XChB8o==(rl9LoXa(10))then
return false,(rl9LoXa(38))
end
local RK7arQJKzGin=WxiNLVkmQ:JSONEncode({
key=XChB8o,
product=self.product,
hwid=KkoyFt8(),
})
local Pkejh7T0ol,cIsvTw3qmgH,SZdt0n63Uv,os2Jxo2=vh30LaFmAfum(
self.baseUrl..(rl9LoXa(39)),
(rl9LoXa(40)),
{[(rl9LoXa(41))]=(rl9LoXa(42))},
RK7arQJKzGin
)
if not Pkejh7T0ol then
return false,os2Jxo2
end
local IOBBLc0ZIO=dqRl2TyGaIh(os2Jxo2)
if cIsvTw3qmgH==(29164-28964)and type(IOBBLc0ZIO)==(rl9LoXa(11))and IOBBLc0ZIO.valid==true then
self._active=true
self._expiresAt=IOBBLc0ZIO.expires_at
OYFWLMncowD(XChB8o)
return true,{
product=IOBBLc0ZIO.product or self.product,
expires_at=IOBBLc0ZIO.expires_at,
execution_count=IOBBLc0ZIO.execution_count,
}
end
return false,self:_mapError(cIsvTw3qmgH,IOBBLc0ZIO,SZdt0n63Uv)
end
function bXLpKdscuPxF:CheckSession()
if not self._active or not self._session then
return false,(rl9LoXa(43))
end
local pLzaSvq=WxiNLVkmQ:JSONEncode({
session=self._session,
product=self.product,
})
local umoSp4fn,DtafMdUF,CHcq4RXsqLrG,a5SVB0Sb=vh30LaFmAfum(
self.baseUrl..(rl9LoXa(44)),
(rl9LoXa(40)),
{[(rl9LoXa(41))]=(rl9LoXa(42))},
pLzaSvq
)
if not umoSp4fn then
return false,a5SVB0Sb
end
local DFk0YoK8=dqRl2TyGaIh(a5SVB0Sb)
if DtafMdUF==(33078-32878)and type(DFk0YoK8)==(rl9LoXa(11))and DFk0YoK8.valid==true then
self._expiresAt=DFk0YoK8.expires_at
return true,DFk0YoK8
end
if DtafMdUF==(17120-16717)or DtafMdUF==(51118-50714)then
self:_invalidateLocalSession()
end
return false,self:_mapError(DtafMdUF,DFk0YoK8,CHcq4RXsqLrG)
end
function bXLpKdscuPxF:Logout()
local kHi36BReEvG=self._session
self:_invalidateLocalSession()
if not kHi36BReEvG then
return true
end
local hUluwHQZ=WxiNLVkmQ:JSONEncode({
session=kHi36BReEvG,
product=self.product,
})
local TunLwzG,PgxOnN,golkiXOlxOM,cBTPuVoQBJj=vh30LaFmAfum(
self.baseUrl..(rl9LoXa(45)),
(rl9LoXa(40)),
{[(rl9LoXa(41))]=(rl9LoXa(42))},
hUluwHQZ
)
if not TunLwzG then
return false,cBTPuVoQBJj
end
local XIH21uEq=dqRl2TyGaIh(cBTPuVoQBJj)
if PgxOnN==(8615-8415)and type(XIH21uEq)==(rl9LoXa(11))and XIH21uEq.revoked==true then
return true
end
return false,(rl9LoXa(46))
end
function bXLpKdscuPxF:_invalidateLocalSession()
self._session=nil
self._expiresAt=nil
self._active=false
end
function bXLpKdscuPxF:_startSessionWatcher()
if self._checking then
return
end
self._checking=true
task.spawn(function()
while self._active and not self._destroyed do
task.wait(self.checkInterval)
if not self._active or self._destroyed then
break
end
local dbUvaSUeiI7,LvktJGZbls=self:CheckSession()
if not dbUvaSUeiI7 and not self._active then
if type(self.onSessionInvalid)==(rl9LoXa(8))then
pcall(self.onSessionInvalid,LvktJGZbls or(rl9LoXa(47)))
end
break
end
end
self._checking=false
end)
end
function bXLpKdscuPxF:Destroy()
self._destroyed=true
self:_invalidateLocalSession()
if self._gui then
pcall(function()
self._gui:Destroy()
end)
self._gui=nil
end
end
local function dsq0wNZfg()
if typeof(gethui)==(rl9LoXa(8))then
local WA1ZGIILYx,wXl5g1e=pcall(gethui)
if WA1ZGIILYx and wXl5g1e then
return wXl5g1e
end
end
local OFSaqi,N87pJmHA=pcall(function()
return game:GetService((rl9LoXa(48)))
end)
if OFSaqi and N87pJmHA then
return N87pJmHA
end
local BDaXVT=phtAEpVh.LocalPlayer
if BDaXVT then
return BDaXVT:WaitForChild((rl9LoXa(49)))
end
return nil
end
function bXLpKdscuPxF:ShowUI()
if self._gui then
self._gui:Destroy()
self._gui=nil
end
local oGpYxks=dsq0wNZfg()
if not oGpYxks then
return false,(rl9LoXa(50))
end
local R5AvILFe=Instance.new((rl9LoXa(51)))
R5AvILFe.Name=(rl9LoXa(52))
R5AvILFe.ResetOnSpawn=false
R5AvILFe.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
R5AvILFe.Parent=oGpYxks
self._gui=R5AvILFe
local qfJjxEDMMPx=Color3.fromRGB((10982-10967),(59746-59730),(61988-61964))
local K3LH27T5Z=Color3.fromRGB((20857-20835),(24151-24127),(15531-15495))
local xsOZeI=Color3.fromRGB((42258-42246),(33459-33446),(44126-44106))
local gl0lwNm9JbYi=Color3.fromRGB((24604-24480),(41389-41297),(33078-32823))
local VtAhD6BQsSXX=Color3.fromRGB((63266-63121),(17626-17508),(38588-38333))
local wSKTIw5l7=Color3.fromRGB((46300-46255),(34880-34832),(53037-52965))
local ZRYgZoirbzoq=Color3.fromRGB((5258-5018),(1545-1303),(45989-45739))
local RSWhTczfCREU=Color3.fromRGB((45572-45422),(41876-41721),(10729-10549))
local f0kO7vBxt9=Color3.fromRGB((61900-61645),(18348-18243),(36763-36648))
local Qykb69Jwbg=Color3.fromRGB((58232-58122),(65330-65099),(46693-46533))
local D8hCNRCqwfb=Instance.new((rl9LoXa(53)))
D8hCNRCqwfb.Name=(rl9LoXa(54))
D8hCNRCqwfb.Size=UDim2.new((47142-47142),(47343-46963),(54666-54666),(10271-10031))
D8hCNRCqwfb.Position=UDim2.new(0.5,-(20787-20597),0.5,-(29423-29303))
D8hCNRCqwfb.BackgroundColor3=qfJjxEDMMPx
D8hCNRCqwfb.BorderSizePixel=(17495-17495)
D8hCNRCqwfb.Parent=R5AvILFe
local U47nMZv=Instance.new((rl9LoXa(55)))
U47nMZv.CornerRadius=UDim.new((12469-12469),(63937-63927))
U47nMZv.Parent=D8hCNRCqwfb
local MlyVehlHyV=Instance.new((rl9LoXa(56)))
MlyVehlHyV.Color=wSKTIw5l7
MlyVehlHyV.Thickness=1.5
MlyVehlHyV.Parent=D8hCNRCqwfb
local ORoxTER7=Instance.new((rl9LoXa(53)))
ORoxTER7.Size=UDim2.new((57624-57623),(21852-21852),(31063-31063),(39216-39168))
ORoxTER7.BackgroundColor3=K3LH27T5Z
ORoxTER7.BorderSizePixel=(50671-50671)
ORoxTER7.Parent=D8hCNRCqwfb
local Oj1K9xUFd=Instance.new((rl9LoXa(55)))
Oj1K9xUFd.CornerRadius=UDim.new((40883-40883),(12476-12466))
Oj1K9xUFd.Parent=ORoxTER7
local MfXelBeY=Instance.new((rl9LoXa(57)))
MfXelBeY.Size=UDim2.new((11206-11205),-(17430-17370),(53822-53822),(57643-57621))
MfXelBeY.Position=UDim2.new((62214-62214),(60023-60007),(27269-27269),(37290-37284))
MfXelBeY.BackgroundTransparency=(26892-26891)
MfXelBeY.Font=Enum.Font.GothamBold
MfXelBeY.Text=self.title
MfXelBeY.TextColor3=ZRYgZoirbzoq
MfXelBeY.TextSize=(17301-17285)
MfXelBeY.TextXAlignment=Enum.TextXAlignment.Left
MfXelBeY.Parent=ORoxTER7
local EfPMCGnNxg=Instance.new((rl9LoXa(57)))
EfPMCGnNxg.Size=UDim2.new((45878-45877),-(12228-12168),(50965-50965),(15677-15661))
EfPMCGnNxg.Position=UDim2.new((26953-26953),(33916-33900),(21754-21754),(63490-63464))
EfPMCGnNxg.BackgroundTransparency=(63381-63380)
EfPMCGnNxg.Font=Enum.Font.Gotham
EfPMCGnNxg.Text=self.subtitle..(rl9LoXa(58))..self.product
EfPMCGnNxg.TextColor3=RSWhTczfCREU
EfPMCGnNxg.TextSize=(57993-57981)
EfPMCGnNxg.TextXAlignment=Enum.TextXAlignment.Left
EfPMCGnNxg.Parent=ORoxTER7
local IUHo6VI=Instance.new((rl9LoXa(59)))
IUHo6VI.Size=UDim2.new((17389-17389),(44255-44227),(41342-41342),(20646-20618))
IUHo6VI.Position=UDim2.new((28204-28203),-(17647-17609),(28441-28441),(5373-5363))
IUHo6VI.BackgroundColor3=xsOZeI
IUHo6VI.Font=Enum.Font.GothamBold
IUHo6VI.Text=(rl9LoXa(60))
IUHo6VI.TextColor3=RSWhTczfCREU
IUHo6VI.TextSize=(40279-40266)
IUHo6VI.Parent=ORoxTER7
Instance.new((rl9LoXa(55)),IUHo6VI).CornerRadius=UDim.new((64430-64430),(47236-47230))
IUHo6VI.MouseButton1Click:Connect(function()
self:Destroy()
end)
local oHdwXz6dkRhh,Z8Jmos4WU,EnV1KV
ORoxTER7.InputBegan:Connect(function(a6ewSW929dza)
if a6ewSW929dza.UserInputType==Enum.UserInputType.MouseButton1 or a6ewSW929dza.UserInputType==Enum.UserInputType.Touch then
oHdwXz6dkRhh=true
Z8Jmos4WU=a6ewSW929dza.Position
EnV1KV=D8hCNRCqwfb.Position
end
end)
GE7pJRGXda.InputChanged:Connect(function(XFr1A4PtXWmC)
if oHdwXz6dkRhh and(XFr1A4PtXWmC.UserInputType==Enum.UserInputType.MouseMovement or XFr1A4PtXWmC.UserInputType==Enum.UserInputType.Touch)then
local m2pIpJBkbtid=XFr1A4PtXWmC.Position-Z8Jmos4WU
D8hCNRCqwfb.Position=UDim2.new(EnV1KV.X.Scale,EnV1KV.X.Offset+m2pIpJBkbtid.X,EnV1KV.Y.Scale,EnV1KV.Y.Offset+m2pIpJBkbtid.Y)
end
end)
GE7pJRGXda.InputEnded:Connect(function(iUYlsrId8xeH)
if iUYlsrId8xeH.UserInputType==Enum.UserInputType.MouseButton1 or iUYlsrId8xeH.UserInputType==Enum.UserInputType.Touch then
oHdwXz6dkRhh=false
end
end)
local y9dU6t=Instance.new((rl9LoXa(57)))
y9dU6t.Size=UDim2.new((13560-13559),-(20593-20561),(18765-18765),(21837-21819))
y9dU6t.Position=UDim2.new((32165-32165),(48843-48827),(18405-18405),(40139-40075))
y9dU6t.BackgroundTransparency=(45163-45162)
y9dU6t.Font=Enum.Font.GothamMedium
y9dU6t.Text=(rl9LoXa(61))
y9dU6t.TextColor3=ZRYgZoirbzoq
y9dU6t.TextSize=(60245-60232)
y9dU6t.TextXAlignment=Enum.TextXAlignment.Left
y9dU6t.Parent=D8hCNRCqwfb
local CrBtAr=Instance.new((rl9LoXa(62)))
CrBtAr.Size=UDim2.new((33179-33178),-(17728-17696),(7235-7235),(46079-46041))
CrBtAr.Position=UDim2.new((38063-38063),(26629-26613),(29809-29809),(34431-34343))
CrBtAr.BackgroundColor3=xsOZeI
CrBtAr.Font=Enum.Font.Code
CrBtAr.PlaceholderText=(rl9LoXa(63))
CrBtAr.PlaceholderColor3=RSWhTczfCREU
CrBtAr.Text=(rl9LoXa(10))
CrBtAr.TextColor3=ZRYgZoirbzoq
CrBtAr.TextSize=(55167-55154)
CrBtAr.ClearTextOnFocus=false
CrBtAr.Parent=D8hCNRCqwfb
Instance.new((rl9LoXa(55)),CrBtAr).CornerRadius=UDim.new((31823-31823),(22929-22922))
local uoXPu7T2v=Instance.new((rl9LoXa(56)),CrBtAr)
uoXPu7T2v.Color=wSKTIw5l7
uoXPu7T2v.Thickness=(3295-3294)
local NyAU1kl=Instance.new((rl9LoXa(57)))
NyAU1kl.Size=UDim2.new((61724-61723),-(28151-28119),(42466-42466),(36783-36751))
NyAU1kl.Position=UDim2.new((8790-8790),(11780-11764),(15975-15975),(64656-64522))
NyAU1kl.BackgroundTransparency=(9093-9092)
NyAU1kl.Font=Enum.Font.Gotham
NyAU1kl.Text=(rl9LoXa(64))
NyAU1kl.TextColor3=RSWhTczfCREU
NyAU1kl.TextSize=(46408-46396)
NyAU1kl.TextWrapped=true
NyAU1kl.TextXAlignment=Enum.TextXAlignment.Left
NyAU1kl.Parent=D8hCNRCqwfb
local raL2uvZy5=Instance.new((rl9LoXa(59)))
raL2uvZy5.Size=UDim2.new((60269-60268),-(1066-1034),(59263-59263),(12256-12218))
raL2uvZy5.Position=UDim2.new((31900-31900),(16198-16182),(36108-36107),-(45340-45286))
raL2uvZy5.BackgroundColor3=gl0lwNm9JbYi
raL2uvZy5.Font=Enum.Font.GothamBold
raL2uvZy5.Text=(rl9LoXa(65))
raL2uvZy5.TextColor3=ZRYgZoirbzoq
raL2uvZy5.TextSize=(11522-11508)
raL2uvZy5.Parent=D8hCNRCqwfb
Instance.new((rl9LoXa(55)),raL2uvZy5).CornerRadius=UDim.new((29021-29021),(45748-45741))
raL2uvZy5.MouseEnter:Connect(function()
V6twnNF:Create(raL2uvZy5,TweenInfo.new(0.15),{BackgroundColor3=VtAhD6BQsSXX}):Play()
end)
raL2uvZy5.MouseLeave:Connect(function()
V6twnNF:Create(raL2uvZy5,TweenInfo.new(0.15),{BackgroundColor3=gl0lwNm9JbYi}):Play()
end)
local h43yD6of=false
raL2uvZy5.MouseButton1Click:Connect(function()
if h43yD6of then
return
end
h43yD6of=true
raL2uvZy5.Text=(rl9LoXa(66))
NyAU1kl.TextColor3=RSWhTczfCREU
NyAU1kl.Text=(rl9LoXa(67))
task.spawn(function()
local vgOlCy,bxjwVwlOZGXc=self:Login(CrBtAr.Text)
if vgOlCy then
NyAU1kl.TextColor3=Qykb69Jwbg
NyAU1kl.Text=(rl9LoXa(68))
task.wait(0.4)
if self._gui then
self._gui:Destroy()
self._gui=nil
end
if type(self.onAuthenticated)==(rl9LoXa(8))then
pcall(self.onAuthenticated,bxjwVwlOZGXc)
end
else
NyAU1kl.TextColor3=f0kO7vBxt9
NyAU1kl.Text=tostring(bxjwVwlOZGXc)
raL2uvZy5.Text=(rl9LoXa(65))
h43yD6of=false
end
end)
end)
return true
end
function bXLpKdscuPxF:Start(C7eE3k)
local Vvlkx82eu=(typeof(getgenv)==(rl9LoXa(8))and getgenv())or _G
local g8YccoECK=(typeof(getfenv)==(rl9LoXa(8))and getfenv((53611-53611)))or nil
local UacxRvlY03dK=(typeof(getfenv)==(rl9LoXa(8))and getfenv((30009-30008)))or nil
local MZquQhfgRdGM=(typeof(getfenv)==(rl9LoXa(8))and getfenv((44722-44720)))or nil
local XGlHbqpuB=C7eE3k
or(g8YccoECK and g8YccoECK.script_key)
or(UacxRvlY03dK and UacxRvlY03dK.script_key)
or(MZquQhfgRdGM and MZquQhfgRdGM.script_key)
or(Vvlkx82eu and Vvlkx82eu.script_key)
or(_G and _G.script_key)
or R26kcx5dP()
if type(XGlHbqpuB)==(rl9LoXa(9))and XGlHbqpuB~=(rl9LoXa(10))then
local nzNNofRLSVju,WHICNxk=self:Login(XGlHbqpuB)
if nzNNofRLSVju then
if type(self.onAuthenticated)==(rl9LoXa(8))then
pcall(self.onAuthenticated,WHICNxk)
end
return true,WHICNxk
end
end
return self:ShowUI()
end
return bXLpKdscuPxF
