local bFOF8X=(function()
local pool={
"\057\005\005\001\034\020\003\007\024\018\020",
"\033\029\016\008\020\003\002",
"\037\006\020\020\031\034\020\003\007\024\018\020",
"\036\002\020\003\056\031\001\004\005\034\020\003\007\024\018\020",
"\023\004\031\018\005\024\030\031",
"\005\016\019\029\020",
"\054\016\022\016\029\081\028\020\031\022\025\004\019\004\031\022\024\081\002\020\003\007\020\003\081\016\004\005\020\031\005\024\026\016\002\024\095",
"\054\016\022\016\029\081\028\020\031\022\025\004\019\004\031\022\024\081\002\020\003\007\020\003\081\016\004\005\020\031\005\024\026\016\002\024\081\089\057\005\005\001\034\020\003\007\024\018\020\088\095",
"\002\005\003\024\031\022",
"",
"\050\030\031\023\024\022\081\025\016\003\004\002\081\019\020\003\004\001\016\081\005\016\019\029\020",
"\019\016\002\020\036\003\029\081\006\016\027\024\019\081\021\024\024\002\024",
"\001\003\030\021\004\018\005\081\002\029\004\022\081\006\016\027\024\019\081\021\024\024\002\024",
"\094\090\085",
"\034\005\016\003\057\004\019",
"\048\004\005\025\020\031\005\024\018\016\005\030\003",
"\037\024\021\016\026\081\021\016\001\016\005\081\005\020\003\025\004\019\004\031\022\081\026\020\081\002\020\003\007\020\003\095\081\033\020\003\024\026\002\016\081\026\030\031\020\026\002\024\081\024\031\005\020\003\031\020\005\081\048\031\021\016\095",
"\058\020\008\081\005\024\021\016\026\081\007\016\029\024\021\093\081\026\020\021\016\029\004\006\016\003\002\016\093\081\021\024\018\016\019\004\005\093\081\016\005\016\004\081\001\003\030\021\004\026\081\005\024\021\016\026\081\016\026\005\024\023\095",
"\051\016\005\016\002\081\002\020\002\024\081\016\026\005\024\023\081\004\031\005\004\026\081\026\020\008\081\024\031\024\081\002\004\021\016\025\081\001\020\031\004\025\095\081\037\004\005\004\001\081\002\020\002\024\081\029\016\024\031\081\016\005\016\004\081\005\004\031\022\022\004\095",
"\003\020\005\003\008\092\016\023\005\020\003",
"\035\020\005\003\008\092\048\023\005\020\003",
"\037\020\003\029\016\029\004\081\019\016\031\008\016\026\081\001\020\003\018\030\019\016\016\031\095\081\050\030\019\016\081\029\016\022\024\081\021\016\029\016\028\081\084\021\081\021\020\005\024\026\095",
"\061\016\008\016\031\016\031\081\016\004\005\020\031\005\024\026\016\002\024\081\018\029\024\020\031\005\081\019\020\029\004\028\081\016\026\005\024\023\081\016\005\016\004\081\020\031\021\001\030\024\031\005\081\005\024\021\016\026\081\021\024\005\020\028\004\026\016\031\095",
"\055\030\003\028\016\005\081\001\020\003\028\024\031\005\016\016\031\081\005\024\021\016\026\081\007\016\029\024\021\095",
"\034\020\003\007\020\003\081\016\004\005\020\031\005\024\026\016\002\024\081\002\020\021\016\031\022\081\028\020\031\022\016\029\016\028\024\081\022\016\031\022\022\004\016\031\095\081\050\030\019\016\081\029\016\022\024\081\031\016\031\005\024\095",
"\048\004\005\020\031\005\024\026\016\002\024\081\022\016\022\016\029\081\089",
"\088\095",
"\048\004\005\020\031\005\024\026\016\002\024\081\022\016\022\016\029\081\089\057\037\037\033\081",
"\048\004\005\025\020\031\005\024\018\016\005\030\003\081\002\004\021\016\025\081\021\024\025\020\031\005\024\026\016\031\095",
"\057\016\003\016\001\081\005\004\031\022\022\004\081\084\021\081\021\020\005\024\026\081\002\020\019\020\029\004\028\081\028\020\031\018\030\019\016\081\029\016\022\024\095",
"\047\084\002\090",
"\084\002\090\085",
"\060\016\002\004\026\026\016\031\081\029\024\018\020\031\002\020\081\026\020\008\081\005\020\003\029\020\019\024\025\081\021\016\025\004\029\004\095",
"\094\016\001\024\094\018\029\024\020\031\005\094\007\064\094\002\020\002\002\024\030\031\002",
"\033\062\034\037",
"\050\030\031\005\020\031\005\092\037\008\001\020",
"\016\001\001\029\024\018\016\005\024\030\031\094\027\002\030\031",
"\037\024\021\016\026\081\016\021\016\081\002\020\002\024\081\016\026\005\024\023\095",
"\094\016\001\024\094\018\029\024\020\031\005\094\007\064\094\002\020\002\002\024\030\031\002\094\018\025\020\018\026",
"\094\016\001\024\094\018\029\024\020\031\005\094\007\064\094\002\020\002\002\024\030\031\002\094\029\030\022\030\004\005",
"\054\016\022\016\029\081\029\030\022\030\004\005\081\021\016\003\024\081\002\020\003\007\020\003\095",
"\034\020\002\024\081\019\020\003\016\026\025\024\003\095",
"\050\030\003\020\054\004\024",
"\033\029\016\008\020\003\054\004\024",
"\037\024\021\016\026\081\021\016\001\016\005\081\028\020\031\020\028\004\026\016\031\081\001\016\003\020\031\005\081\036\056\095",
"\034\018\003\020\020\031\054\004\024",
"\034\005\016\003\057\004\019\048\004\005\025\020\031\005\024\018\016\005\030\003",
"\055\003\016\028\020",
"\060\016\024\031\055\003\016\028\020",
"\036\056\050\030\003\031\020\003",
"\036\056\034\005\003\030\026\020",
"\037\020\009\005\061\016\019\020\029",
"\081\147\241\211\081",
"\037\020\009\005\051\004\005\005\030\031",
"\041",
"\061\024\018\020\031\002\020\081\058\020\008",
"\037\020\009\005\051\030\009",
"\002\025\026\046\095\095\095",
"\060\016\002\004\026\026\016\031\081\026\020\008\081\004\031\005\004\026\081\028\020\029\016\031\027\004\005\026\016\031\095",
"\039\020\003\024\023\008\081\058\020\008",
"\060\020\028\007\020\003\024\023\024\026\016\002\024\095\095\095",
"\060\020\031\022\025\004\019\004\031\022\024\081\002\020\003\007\020\003\081\016\004\005\020\031\005\024\026\016\002\024\095\095\095",
"\048\004\005\020\031\005\024\026\016\002\024\081\019\020\003\025\016\002\024\029\080\081\060\020\028\004\016\005\081\002\018\003\024\001\005\095\095\095",
}
local cache={}
local byte,char,concat,bxor=string.byte,string.char,table.concat,bit32.bxor
return function(i)
local v=cache[i]
if v~=nil then return v end
local data=pool[i]
local parts={}
for j=1,#data do
parts[j]=char(bxor(byte(data,j),113))
end
v=concat(parts)
cache[i]=v
return v
end
end)()
local BwTYyEBc=game:GetService((bFOF8X(1)))
local HTfJUVFqXDvS=game:GetService((bFOF8X(2)))
local KOxk6Dcadb=game:GetService((bFOF8X(3)))
local iIb57y=game:GetService((bFOF8X(4)))
local Fon98JK={}
Fon98JK.__index=Fon98JK
local function DMHQVSN(aEnAMUaNO,RMngaWgrd6f,RYGRmMZN,iyqtBdN)
local TVQ2QW1=(typeof(request)==(bFOF8X(5))and request)
or(typeof(http_request)==(bFOF8X(5))and http_request)
or(typeof(http)==(bFOF8X(6))and typeof(http.request)==(bFOF8X(5))and http.request)
or(typeof(syn)==(bFOF8X(6))and typeof(syn.request)==(bFOF8X(5))and syn.request)
if TVQ2QW1 then
local K25yzyb9XUkf,ofJt2961CiWs=pcall(TVQ2QW1,{
Url=aEnAMUaNO,
Method=RMngaWgrd6f,
Headers=RYGRmMZN,
Body=iyqtBdN,
})
if not K25yzyb9XUkf or type(ofJt2961CiWs)~=(bFOF8X(6))then
return false,(19508-19508),nil,(bFOF8X(7))
end
local HQdsijrV=tonumber(ofJt2961CiWs.StatusCode or ofJt2961CiWs.Status)or(35269-35269)
local zhcldlt=ofJt2961CiWs.Headers or{}
return true,HQdsijrV,zhcldlt,ofJt2961CiWs.Body
end
local CkZoEhQo,atIcbL6Ut=pcall(function()
return BwTYyEBc:RequestAsync({
Url=aEnAMUaNO,
Method=RMngaWgrd6f,
Headers=RYGRmMZN,
Body=iyqtBdN,
})
end)
if not CkZoEhQo or type(atIcbL6Ut)~=(bFOF8X(6))then
return false,(24088-24088),nil,(bFOF8X(8))
end
return true,tonumber(atIcbL6Ut.StatusCode)or(47944-47944),atIcbL6Ut.Headers or{},atIcbL6Ut.Body
end
local function h0QWQAl(cFDk6W86cgok)
if type(cFDk6W86cgok)~=(bFOF8X(9))or cFDk6W86cgok==(bFOF8X(10))then
return nil
end
local wMLNSeiDV6a,fLMasYo0o9p=pcall(function()
return BwTYyEBc:JSONDecode(cFDk6W86cgok)
end)
if wMLNSeiDV6a and type(fLMasYo0o9p)==(bFOF8X(6))then
return fLMasYo0o9p
end
return nil
end
function Fon98JK.new(uHnX7U)
assert(type(uHnX7U)==(bFOF8X(6)),(bFOF8X(11)))
assert(type(uHnX7U.baseUrl)==(bFOF8X(9))and uHnX7U.baseUrl~=(bFOF8X(10)),(bFOF8X(12)))
assert(type(uHnX7U.product)==(bFOF8X(9))and uHnX7U.product~=(bFOF8X(10)),(bFOF8X(13)))
local r6ln4cstHuPl=setmetatable({},Fon98JK)
r6ln4cstHuPl.baseUrl=uHnX7U.baseUrl:gsub((bFOF8X(14)),(bFOF8X(10)))
r6ln4cstHuPl.product=uHnX7U.product
r6ln4cstHuPl.title=uHnX7U.title or(bFOF8X(15))
r6ln4cstHuPl.subtitle=uHnX7U.subtitle or(bFOF8X(16))
r6ln4cstHuPl.checkInterval=tonumber(uHnX7U.checkInterval)or(53228-53168)
r6ln4cstHuPl.onAuthenticated=uHnX7U.onAuthenticated
r6ln4cstHuPl.onSessionInvalid=uHnX7U.onSessionInvalid
r6ln4cstHuPl._session=nil
r6ln4cstHuPl._expiresAt=nil
r6ln4cstHuPl._active=false
r6ln4cstHuPl._checking=false
r6ln4cstHuPl._rateLimitUntil=(26946-26946)
r6ln4cstHuPl._gui=nil
r6ln4cstHuPl._destroyed=false
return r6ln4cstHuPl
end
function Fon98JK:_mapError(BrpfA4Rtti,GhbUgXt08Dnl,WHBwVy5k)
if BrpfA4Rtti==(33153-33153)then
return(bFOF8X(17))
elseif BrpfA4Rtti==(30187-29784)then
return(bFOF8X(18))
elseif BrpfA4Rtti==(4265-3856)then
return(bFOF8X(19))
elseif BrpfA4Rtti==(61143-60714)then
local HyeQlA=(42788-42728)
if type(WHBwVy5k)==(bFOF8X(6))then
local WnNXOo=WHBwVy5k[(bFOF8X(20))]or WHBwVy5k[(bFOF8X(21))]
if tonumber(WnNXOo)then
HyeQlA=tonumber(WnNXOo)
end
end
self._rateLimitUntil=os.clock()+HyeQlA
return string.format((bFOF8X(22)),HyeQlA)
elseif BrpfA4Rtti==(49146-48742)then
return(bFOF8X(23))
elseif BrpfA4Rtti==(7258-6858)or BrpfA4Rtti==(38637-38224)or BrpfA4Rtti==(50133-49718)then
return(bFOF8X(24))
elseif BrpfA4Rtti>=(30647-30147)then
return(bFOF8X(25))
end
if type(GhbUgXt08Dnl)==(bFOF8X(6))and type(GhbUgXt08Dnl.error)==(bFOF8X(9))then
return(bFOF8X(26))..GhbUgXt08Dnl.error..(bFOF8X(27))
end
return(bFOF8X(28))..tostring(BrpfA4Rtti)..(bFOF8X(27))
end
function Fon98JK:Login(aCohakcC6)
if self._destroyed then
return false,(bFOF8X(29))
end
if os.clock()<self._rateLimitUntil then
local aRQ7sw4=math.ceil(self._rateLimitUntil-os.clock())
return false,string.format((bFOF8X(30)),aRQ7sw4)
end
local XI1LbMzKVi=tostring(aCohakcC6 or(bFOF8X(10))):gsub((bFOF8X(31)),(bFOF8X(10))):gsub((bFOF8X(32)),(bFOF8X(10)))
if XI1LbMzKVi==(bFOF8X(10))then
return false,(bFOF8X(33))
end
local TYtL85W=BwTYyEBc:JSONEncode({
key=XI1LbMzKVi,
product=self.product,
})
local ob2bLwn4OYY,jXonIBCZa,PIfiUk9,lZBAdvcZs1a9=DMHQVSN(
self.baseUrl..(bFOF8X(34)),
(bFOF8X(35)),
{[(bFOF8X(36))]=(bFOF8X(37))},
TYtL85W
)
if not ob2bLwn4OYY then
return false,lZBAdvcZs1a9
end
local l8VE7yhZto=h0QWQAl(lZBAdvcZs1a9)
if jXonIBCZa==(50171-49970)and type(l8VE7yhZto)==(bFOF8X(6))and l8VE7yhZto.valid==true and type(l8VE7yhZto.session)==(bFOF8X(9))then
self._session=l8VE7yhZto.session
self._expiresAt=l8VE7yhZto.expires_at
self._active=true
self:_startSessionWatcher()
return true,{
product=l8VE7yhZto.product or self.product,
expires_at=l8VE7yhZto.expires_at,
}
end
return false,self:_mapError(jXonIBCZa,l8VE7yhZto,PIfiUk9)
end
function Fon98JK:CheckSession()
if not self._active or not self._session then
return false,(bFOF8X(38))
end
local A8cuYW6hLjQA=BwTYyEBc:JSONEncode({
session=self._session,
product=self.product,
})
local MlrAQW6L,fHTB72,BF1Akwmst,bM5vRG3Sw6=DMHQVSN(
self.baseUrl..(bFOF8X(39)),
(bFOF8X(35)),
{[(bFOF8X(36))]=(bFOF8X(37))},
A8cuYW6hLjQA
)
if not MlrAQW6L then
return false,bM5vRG3Sw6
end
local xxNMO7TXA8=h0QWQAl(bM5vRG3Sw6)
if fHTB72==(34216-34016)and type(xxNMO7TXA8)==(bFOF8X(6))and xxNMO7TXA8.valid==true then
self._expiresAt=xxNMO7TXA8.expires_at
return true,xxNMO7TXA8
end
if fHTB72==(18408-18005)or fHTB72==(52604-52200)then
self:_invalidateLocalSession()
end
return false,self:_mapError(fHTB72,xxNMO7TXA8,BF1Akwmst)
end
function Fon98JK:Logout()
local PfGARRm39UPT=self._session
self:_invalidateLocalSession()
if not PfGARRm39UPT then
return true
end
local jgIXCf0h5=BwTYyEBc:JSONEncode({
session=PfGARRm39UPT,
product=self.product,
})
local ncnxF3l,wZ9xiSAy8x,ZO8gP8kTL,GpoOqL=DMHQVSN(
self.baseUrl..(bFOF8X(40)),
(bFOF8X(35)),
{[(bFOF8X(36))]=(bFOF8X(37))},
jgIXCf0h5
)
if not ncnxF3l then
return false,GpoOqL
end
local FzftJOGg6qtA=h0QWQAl(GpoOqL)
if wZ9xiSAy8x==(31406-31206)and type(FzftJOGg6qtA)==(bFOF8X(6))and FzftJOGg6qtA.revoked==true then
return true
end
return false,(bFOF8X(41))
end
function Fon98JK:_invalidateLocalSession()
self._session=nil
self._expiresAt=nil
self._active=false
end
function Fon98JK:_startSessionWatcher()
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
local sLDQ1hBBMO,jS32sG0sidlC=self:CheckSession()
if not sLDQ1hBBMO and not self._active then
if type(self.onSessionInvalid)==(bFOF8X(5))then
pcall(self.onSessionInvalid,jS32sG0sidlC or(bFOF8X(42)))
end
break
end
end
self._checking=false
end)
end
function Fon98JK:Destroy()
self._destroyed=true
self:_invalidateLocalSession()
if self._gui then
pcall(function()
self._gui:Destroy()
end)
self._gui=nil
end
end
local function Hh2KR9kSn()
if typeof(gethui)==(bFOF8X(5))then
local Clr1hj,JGkMHkgQMH=pcall(gethui)
if Clr1hj and JGkMHkgQMH then
return JGkMHkgQMH
end
end
local XTLMjyxC,hwuadUg8Vup=pcall(function()
return game:GetService((bFOF8X(43)))
end)
if XTLMjyxC and hwuadUg8Vup then
return hwuadUg8Vup
end
local RFfmwTD=HTfJUVFqXDvS.LocalPlayer
if RFfmwTD then
return RFfmwTD:WaitForChild((bFOF8X(44)))
end
return nil
end
function Fon98JK:ShowUI()
if self._gui then
self._gui:Destroy()
self._gui=nil
end
local CGNDPasjYgT=Hh2KR9kSn()
if not CGNDPasjYgT then
return false,(bFOF8X(45))
end
local wKBapZmAjx=Instance.new((bFOF8X(46)))
wKBapZmAjx.Name=(bFOF8X(47))
wKBapZmAjx.ResetOnSpawn=false
wKBapZmAjx.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
wKBapZmAjx.Parent=CGNDPasjYgT
self._gui=wKBapZmAjx
local PbU3q6ET=Color3.fromRGB((23547-23532),(47794-47778),(45849-45825))
local GdoLGJJBNjPA=Color3.fromRGB((48137-48115),(46135-46111),(43419-43383))
local LzOcNCEaTYNC=Color3.fromRGB((25915-25903),(11634-11621),(61785-61765))
local JlkqL7sfeS=Color3.fromRGB((31888-31764),(3231-3139),(1727-1472))
local msRZkefLWpg=Color3.fromRGB((4789-4644),(2408-2290),(7964-7709))
local vDxTqVsG=Color3.fromRGB((11403-11358),(36519-36471),(2823-2751))
local CEP5WdWlo7=Color3.fromRGB((60973-60733),(63013-62771),(27034-26784))
local aG8fBtkI=Color3.fromRGB((11304-11154),(39772-39617),(16268-16088))
local F3jkuu=Color3.fromRGB((15434-15179),(64850-64745),(64323-64208))
local dPFi8ql=Color3.fromRGB((37800-37690),(38845-38614),(16787-16627))
local geOxn7B=Instance.new((bFOF8X(48)))
geOxn7B.Name=(bFOF8X(49))
geOxn7B.Size=UDim2.new((37623-37623),(41849-41469),(35857-35857),(44973-44733))
geOxn7B.Position=UDim2.new(0.5,-(50621-50431),0.5,-(47341-47221))
geOxn7B.BackgroundColor3=PbU3q6ET
geOxn7B.BorderSizePixel=(42119-42119)
geOxn7B.Parent=wKBapZmAjx
local CxJFQDl0tLn=Instance.new((bFOF8X(50)))
CxJFQDl0tLn.CornerRadius=UDim.new((34294-34294),(1179-1169))
CxJFQDl0tLn.Parent=geOxn7B
local vi58vQDH=Instance.new((bFOF8X(51)))
vi58vQDH.Color=vDxTqVsG
vi58vQDH.Thickness=1.5
vi58vQDH.Parent=geOxn7B
local QXS4ZHv=Instance.new((bFOF8X(48)))
QXS4ZHv.Size=UDim2.new((32745-32744),(14857-14857),(28616-28616),(41035-40987))
QXS4ZHv.BackgroundColor3=GdoLGJJBNjPA
QXS4ZHv.BorderSizePixel=(49258-49258)
QXS4ZHv.Parent=geOxn7B
local K7ejPQhO=Instance.new((bFOF8X(50)))
K7ejPQhO.CornerRadius=UDim.new((2022-2022),(41621-41611))
K7ejPQhO.Parent=QXS4ZHv
local hFHLO1WH3g5=Instance.new((bFOF8X(52)))
hFHLO1WH3g5.Size=UDim2.new((43032-43031),-(52154-52094),(43086-43086),(55356-55334))
hFHLO1WH3g5.Position=UDim2.new((41040-41040),(15072-15056),(7871-7871),(1602-1596))
hFHLO1WH3g5.BackgroundTransparency=(51976-51975)
hFHLO1WH3g5.Font=Enum.Font.GothamBold
hFHLO1WH3g5.Text=self.title
hFHLO1WH3g5.TextColor3=CEP5WdWlo7
hFHLO1WH3g5.TextSize=(7731-7715)
hFHLO1WH3g5.TextXAlignment=Enum.TextXAlignment.Left
hFHLO1WH3g5.Parent=QXS4ZHv
local mvbqm1UtfGm=Instance.new((bFOF8X(52)))
mvbqm1UtfGm.Size=UDim2.new((19378-19377),-(5046-4986),(62109-62109),(7188-7172))
mvbqm1UtfGm.Position=UDim2.new((24458-24458),(55147-55131),(53246-53246),(34735-34709))
mvbqm1UtfGm.BackgroundTransparency=(46708-46707)
mvbqm1UtfGm.Font=Enum.Font.Gotham
mvbqm1UtfGm.Text=self.subtitle..(bFOF8X(53))..self.product
mvbqm1UtfGm.TextColor3=aG8fBtkI
mvbqm1UtfGm.TextSize=(13993-13981)
mvbqm1UtfGm.TextXAlignment=Enum.TextXAlignment.Left
mvbqm1UtfGm.Parent=QXS4ZHv
local KW5c3yJ76=Instance.new((bFOF8X(54)))
KW5c3yJ76.Size=UDim2.new((41081-41081),(5209-5181),(41741-41741),(10294-10266))
KW5c3yJ76.Position=UDim2.new((11818-11817),-(26123-26085),(18076-18076),(20998-20988))
KW5c3yJ76.BackgroundColor3=LzOcNCEaTYNC
KW5c3yJ76.Font=Enum.Font.GothamBold
KW5c3yJ76.Text=(bFOF8X(55))
KW5c3yJ76.TextColor3=aG8fBtkI
KW5c3yJ76.TextSize=(29241-29228)
KW5c3yJ76.Parent=QXS4ZHv
Instance.new((bFOF8X(50)),KW5c3yJ76).CornerRadius=UDim.new((4205-4205),(42127-42121))
KW5c3yJ76.MouseButton1Click:Connect(function()
self:Destroy()
end)
local lovb2ck,brMNTsktch,UdugFRGc
QXS4ZHv.InputBegan:Connect(function(HJtuctnu)
if HJtuctnu.UserInputType==Enum.UserInputType.MouseButton1 or HJtuctnu.UserInputType==Enum.UserInputType.Touch then
lovb2ck=true
brMNTsktch=HJtuctnu.Position
UdugFRGc=geOxn7B.Position
end
end)
iIb57y.InputChanged:Connect(function(oDfWCcnM)
if lovb2ck and(oDfWCcnM.UserInputType==Enum.UserInputType.MouseMovement or oDfWCcnM.UserInputType==Enum.UserInputType.Touch)then
local hUzAVDSt2h=oDfWCcnM.Position-brMNTsktch
geOxn7B.Position=UDim2.new(UdugFRGc.X.Scale,UdugFRGc.X.Offset+hUzAVDSt2h.X,UdugFRGc.Y.Scale,UdugFRGc.Y.Offset+hUzAVDSt2h.Y)
end
end)
iIb57y.InputEnded:Connect(function(kaFJeE7TKsIZ)
if kaFJeE7TKsIZ.UserInputType==Enum.UserInputType.MouseButton1 or kaFJeE7TKsIZ.UserInputType==Enum.UserInputType.Touch then
lovb2ck=false
end
end)
local g4oWibB0t0=Instance.new((bFOF8X(52)))
g4oWibB0t0.Size=UDim2.new((46610-46609),-(18204-18172),(45536-45536),(54277-54259))
g4oWibB0t0.Position=UDim2.new((59240-59240),(43196-43180),(35656-35656),(57231-57167))
g4oWibB0t0.BackgroundTransparency=(50325-50324)
g4oWibB0t0.Font=Enum.Font.GothamMedium
g4oWibB0t0.Text=(bFOF8X(56))
g4oWibB0t0.TextColor3=CEP5WdWlo7
g4oWibB0t0.TextSize=(45680-45667)
g4oWibB0t0.TextXAlignment=Enum.TextXAlignment.Left
g4oWibB0t0.Parent=geOxn7B
local SAOOMlPqVYSD=Instance.new((bFOF8X(57)))
SAOOMlPqVYSD.Size=UDim2.new((57921-57920),-(45599-45567),(51715-51715),(56770-56732))
SAOOMlPqVYSD.Position=UDim2.new((62573-62573),(46582-46566),(57892-57892),(61386-61298))
SAOOMlPqVYSD.BackgroundColor3=LzOcNCEaTYNC
SAOOMlPqVYSD.Font=Enum.Font.Code
SAOOMlPqVYSD.PlaceholderText=(bFOF8X(58))
SAOOMlPqVYSD.PlaceholderColor3=aG8fBtkI
SAOOMlPqVYSD.Text=(bFOF8X(10))
SAOOMlPqVYSD.TextColor3=CEP5WdWlo7
SAOOMlPqVYSD.TextSize=(26552-26539)
SAOOMlPqVYSD.ClearTextOnFocus=false
SAOOMlPqVYSD.Parent=geOxn7B
Instance.new((bFOF8X(50)),SAOOMlPqVYSD).CornerRadius=UDim.new((27680-27680),(26923-26916))
local OAPLzlrnJVO=Instance.new((bFOF8X(51)),SAOOMlPqVYSD)
OAPLzlrnJVO.Color=vDxTqVsG
OAPLzlrnJVO.Thickness=(2378-2377)
local fopGqlI=Instance.new((bFOF8X(52)))
fopGqlI.Size=UDim2.new((65179-65178),-(52894-52862),(49127-49127),(11984-11952))
fopGqlI.Position=UDim2.new((6301-6301),(58971-58955),(19298-19298),(6616-6482))
fopGqlI.BackgroundTransparency=(37946-37945)
fopGqlI.Font=Enum.Font.Gotham
fopGqlI.Text=(bFOF8X(59))
fopGqlI.TextColor3=aG8fBtkI
fopGqlI.TextSize=(21247-21235)
fopGqlI.TextWrapped=true
fopGqlI.TextXAlignment=Enum.TextXAlignment.Left
fopGqlI.Parent=geOxn7B
local n0VzC3ES3G=Instance.new((bFOF8X(54)))
n0VzC3ES3G.Size=UDim2.new((16631-16630),-(58097-58065),(65329-65329),(62256-62218))
n0VzC3ES3G.Position=UDim2.new((56528-56528),(30943-30927),(10281-10280),-(51689-51635))
n0VzC3ES3G.BackgroundColor3=JlkqL7sfeS
n0VzC3ES3G.Font=Enum.Font.GothamBold
n0VzC3ES3G.Text=(bFOF8X(60))
n0VzC3ES3G.TextColor3=CEP5WdWlo7
n0VzC3ES3G.TextSize=(19876-19862)
n0VzC3ES3G.Parent=geOxn7B
Instance.new((bFOF8X(50)),n0VzC3ES3G).CornerRadius=UDim.new((24900-24900),(42776-42769))
n0VzC3ES3G.MouseEnter:Connect(function()
KOxk6Dcadb:Create(n0VzC3ES3G,TweenInfo.new(0.15),{BackgroundColor3=msRZkefLWpg}):Play()
end)
n0VzC3ES3G.MouseLeave:Connect(function()
KOxk6Dcadb:Create(n0VzC3ES3G,TweenInfo.new(0.15),{BackgroundColor3=JlkqL7sfeS}):Play()
end)
local owuvmtFhXi=false
n0VzC3ES3G.MouseButton1Click:Connect(function()
if owuvmtFhXi then
return
end
owuvmtFhXi=true
n0VzC3ES3G.Text=(bFOF8X(61))
fopGqlI.TextColor3=aG8fBtkI
fopGqlI.Text=(bFOF8X(62))
task.spawn(function()
local IWXrN6cllrLV,UTVWHNjTJPy=self:Login(SAOOMlPqVYSD.Text)
if IWXrN6cllrLV then
fopGqlI.TextColor3=dPFi8ql
fopGqlI.Text=(bFOF8X(63))
task.wait(0.4)
if self._gui then
self._gui:Destroy()
self._gui=nil
end
if type(self.onAuthenticated)==(bFOF8X(5))then
pcall(self.onAuthenticated,UTVWHNjTJPy)
end
else
fopGqlI.TextColor3=F3jkuu
fopGqlI.Text=tostring(UTVWHNjTJPy)
n0VzC3ES3G.Text=(bFOF8X(60))
owuvmtFhXi=false
end
end)
end)
return true
end
function Fon98JK:Start()
local EOSkvZhCn5J=(typeof(getgenv)==(bFOF8X(5))and getgenv())or _G
local Bu0WsoPQ=EOSkvZhCn5J and EOSkvZhCn5J.script_key
if type(Bu0WsoPQ)==(bFOF8X(9))and Bu0WsoPQ~=(bFOF8X(10))then
local VPi5OgF36,mYs0oPNA5=self:Login(Bu0WsoPQ)
if VPi5OgF36 then
if type(self.onAuthenticated)==(bFOF8X(5))then
pcall(self.onAuthenticated,mYs0oPNA5)
end
return true,mYs0oPNA5
end
end
return self:ShowUI()
end
return Fon98JK
