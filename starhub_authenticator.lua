local sbVdrTSphR=(function()
local pool={
"\141\177\177\181\150\160\183\179\172\166\160",
"\149\169\164\188\160\183\182",
"\145\178\160\160\171\150\160\183\179\172\166\160",
"\144\182\160\183\140\171\181\176\177\150\160\183\179\172\166\160",
"\151\167\189\132\171\164\169\188\177\172\166\182\150\160\183\179\172\166\160",
"\150\177\164\183\141\176\167",
"\150\177\164\183\141\176\167\234\182\164\179\160\161\154\174\160\188\235\177\189\177",
"\163\176\171\166\177\172\170\171",
"\182\177\183\172\171\162",
"",
"\177\164\167\169\160",
"\176\171\174\171\170\178\171\232\173\178\172\161",
"\155\224\182\238",
"\224\182\238\225",
"\130\164\162\164\169\229\168\160\171\162\173\176\167\176\171\162\172\229\182\160\183\179\160\183\229\164\176\177\160\171\177\172\174\164\182\172\235",
"\130\164\162\164\169\229\168\160\171\162\173\176\167\176\171\162\172\229\182\160\183\179\160\183\229\164\176\177\160\171\177\172\174\164\182\172\229\237\141\177\177\181\150\160\183\179\172\166\160\236\235",
"\134\170\171\163\172\162\229\173\164\183\176\182\229\167\160\183\176\181\164\229\177\164\167\169\160",
"\167\164\182\160\144\183\169\229\178\164\175\172\167\229\161\172\172\182\172",
"\181\183\170\161\176\166\177\229\182\169\176\162\229\178\164\175\172\167\229\161\172\172\182\172",
"\234\238\225",
"\132\176\177\173\160\171\177\172\166\164\177\170\183",
"\145\172\161\164\174\229\161\164\181\164\177\229\177\160\183\173\176\167\176\171\162\229\174\160\229\182\160\183\179\160\183\235\229\149\160\183\172\174\182\164\229\174\170\171\160\174\182\172\229\172\171\177\160\183\171\160\177\229\132\171\161\164\235",
"\142\160\188\229\177\172\161\164\174\229\179\164\169\172\161\233\229\174\160\161\164\169\176\178\164\183\182\164\233\229\161\172\166\164\167\176\177\233\229\164\177\164\176\229\181\183\170\161\176\174\229\177\172\161\164\174\229\164\174\177\172\163\235",
"\173\178\172\161\154\169\172\168\172\177\154\183\160\164\166\173\160\161",
"\135\164\177\164\182\229\181\160\183\164\171\162\174\164\177\229\237\141\146\140\129\236\229\176\171\177\176\174\229\174\160\188\229\172\171\172\229\182\176\161\164\173\229\181\160\171\176\173\235",
"\135\164\177\164\182\229\164\174\177\172\163\229\176\171\177\176\174\229\174\160\188\229\172\171\172\229\182\176\161\164\173\229\181\160\171\176\173\235",
"\183\160\177\183\188\232\164\163\177\160\183",
"\151\160\177\183\188\232\132\163\177\160\183",
"\145\160\183\169\164\169\176\229\167\164\171\188\164\174\229\181\160\183\166\170\167\164\164\171\235\229\134\170\167\164\229\169\164\162\172\229\161\164\169\164\168\229\224\161\229\161\160\177\172\174\235",
"\137\164\188\164\171\164\171\229\164\176\177\160\171\177\172\174\164\182\172\229\166\169\172\160\171\177\229\167\160\169\176\168\229\164\174\177\172\163\229\164\177\164\176\229\160\171\161\181\170\172\171\177\229\177\172\161\164\174\229\161\172\177\160\168\176\174\164\171\235",
"\131\170\183\168\164\177\229\181\160\183\168\172\171\177\164\164\171\229\177\172\161\164\174\229\179\164\169\172\161\235",
"\150\160\183\179\160\183\229\164\176\177\160\171\177\172\174\164\182\172\229\182\160\161\164\171\162\229\168\160\171\162\164\169\164\168\172\229\162\164\171\162\162\176\164\171\235\229\134\170\167\164\229\169\164\162\172\229\171\164\171\177\172\235",
"\132\176\177\160\171\177\172\174\164\182\172\229\162\164\162\164\169\229\237",
"\236\235",
"\132\176\177\160\171\177\172\174\164\182\172\229\162\164\162\164\169\229\237\141\145\145\149\229",
"\132\176\177\173\160\171\177\172\166\164\177\170\183\229\182\176\161\164\173\229\161\172\173\160\171\177\172\174\164\171\235",
"\141\164\183\164\181\229\177\176\171\162\162\176\229\224\161\229\161\160\177\172\174\229\182\160\167\160\169\176\168\229\168\160\171\166\170\167\164\229\169\164\162\172\235",
"\136\164\182\176\174\174\164\171\229\169\172\166\160\171\182\160\229\174\160\188\229\177\160\183\169\160\167\172\173\229\161\164\173\176\169\176\235",
"\234\164\181\172\234\166\169\172\160\171\177\234\179\244\234\179\160\183\172\163\188",
"\149\138\150\145",
"\134\170\171\177\160\171\177\232\145\188\181\160",
"\164\181\181\169\172\166\164\177\172\170\171\234\175\182\170\171",
"\145\172\161\164\174\229\164\161\164\229\182\160\182\172\229\164\174\177\172\163\235",
"\234\164\181\172\234\166\169\172\160\171\177\234\179\244\234\182\160\182\182\172\170\171\182\234\166\173\160\166\174",
"\234\164\181\172\234\166\169\172\160\171\177\234\179\244\234\182\160\182\182\172\170\171\182\234\169\170\162\170\176\177",
"\130\164\162\164\169\229\169\170\162\170\176\177\229\161\164\183\172\229\182\160\183\179\160\183\235",
"\150\160\182\172\229\167\160\183\164\174\173\172\183\235",
"\134\170\183\160\130\176\172",
"\149\169\164\188\160\183\130\176\172",
"\145\172\161\164\174\229\161\164\181\164\177\229\168\160\171\160\168\176\174\164\171\229\181\164\183\160\171\177\229\144\140\235",
"\150\166\183\160\160\171\130\176\172",
"\150\177\164\183\141\176\167\132\176\177\173\160\171\177\172\166\164\177\170\183",
"\131\183\164\168\160",
"\136\164\172\171\131\183\164\168\160",
"\144\140\134\170\183\171\160\183",
"\144\140\150\177\183\170\174\160",
"\145\160\189\177\137\164\167\160\169",
"\229\039\069\103\229",
"\145\160\189\177\135\176\177\177\170\171",
"\157",
"\137\172\166\160\171\182\160\229\142\160\188",
"\145\160\189\177\135\170\189",
"\182\173\174\154\235\235\235",
"\136\164\182\176\174\174\164\171\229\174\160\188\229\176\171\177\176\174\229\168\160\169\164\171\175\176\177\174\164\171\235",
"\147\160\183\172\163\188\229\142\160\188",
"\136\160\168\179\160\183\172\163\172\174\164\182\172\235\235\235",
"\136\160\171\162\173\176\167\176\171\162\172\229\182\160\183\179\160\183\229\164\176\177\160\171\177\172\174\164\182\172\235\235\235",
"\132\176\177\160\171\177\172\174\164\182\172\229\167\160\183\173\164\182\172\169\228\229\136\160\168\176\164\177\229\182\166\183\172\181\177\235\235\235",
}
local cache={}
local byte,char,concat,bxor=string.byte,string.char,table.concat,bit32.bxor
return function(i)
local v=cache[i]
if v~=nil then return v end
local data=pool[i]
local parts={}
for j=1,#data do
parts[j]=char(bxor(byte(data,j),197))
end
v=concat(parts)
cache[i]=v
return v
end
end)()
local L7Fl3ChM=game:GetService((sbVdrTSphR(1)))
local VXkoC5skNQY=game:GetService((sbVdrTSphR(2)))
local Do2SdKk4=game:GetService((sbVdrTSphR(3)))
local tR3iH2XPg1HX=game:GetService((sbVdrTSphR(4)))
local hY24mPQe=game:GetService((sbVdrTSphR(5)))
local k37JSPWY=(sbVdrTSphR(6))
local Q0W6eTPUpQ=(sbVdrTSphR(7))
local function mMM0mpr()
if typeof(gethwid)==(sbVdrTSphR(8))then
local u8cNaJI72JD,smimlxNyd2jH=pcall(gethwid)
if u8cNaJI72JD and type(smimlxNyd2jH)==(sbVdrTSphR(9))and smimlxNyd2jH~=(sbVdrTSphR(10))then return smimlxNyd2jH end
end
if typeof(syn)==(sbVdrTSphR(11))and typeof(syn.get_hwid)==(sbVdrTSphR(8))then
local n05po4W,TYXsjV=pcall(syn.get_hwid)
if n05po4W and type(TYXsjV)==(sbVdrTSphR(9))and TYXsjV~=(sbVdrTSphR(10))then return TYXsjV end
end
local AEtZFCfN5VUt,p4C5A2233U=pcall(function()return hY24mPQe:GetClientId()end)
if AEtZFCfN5VUt and type(p4C5A2233U)==(sbVdrTSphR(9))and p4C5A2233U~=(sbVdrTSphR(10))then return p4C5A2233U end
return(sbVdrTSphR(12))
end
local function elQUKh()
if typeof(isfile)==(sbVdrTSphR(8))and typeof(readfile)==(sbVdrTSphR(8))then
local GuhNTvHtZ,Td6wETEU3=pcall(isfile,Q0W6eTPUpQ)
if GuhNTvHtZ and Td6wETEU3 then
local syxky39aj,iTEsvnPjsp=pcall(readfile,Q0W6eTPUpQ)
if syxky39aj and type(iTEsvnPjsp)==(sbVdrTSphR(9))then
local mxLPCD=iTEsvnPjsp:gsub((sbVdrTSphR(13)),(sbVdrTSphR(10))):gsub((sbVdrTSphR(14)),(sbVdrTSphR(10)))
if mxLPCD~=(sbVdrTSphR(10))then return mxLPCD end
end
end
end
return nil
end
local function DgSelRIqhmn(yzG1T4)
if typeof(writefile)==(sbVdrTSphR(8))then
if typeof(isfolder)==(sbVdrTSphR(8))and typeof(makefolder)==(sbVdrTSphR(8))then
local k0szFNkN0UH,LAInlx4e6twC=pcall(isfolder,k37JSPWY)
if k0szFNkN0UH and not LAInlx4e6twC then pcall(makefolder,k37JSPWY)end
end
pcall(writefile,Q0W6eTPUpQ,yzG1T4)
end
end
local kMYUUa={}
kMYUUa.__index=kMYUUa
local function Tw7jYzT4gZK(O7w0VoZL2,TOM2MAxnqJQJ,nibJmpvhPR,Kfhph0Vtgped)
local YPSV3JSHU=(typeof(request)==(sbVdrTSphR(8))and request)
or(typeof(http_request)==(sbVdrTSphR(8))and http_request)
or(typeof(http)==(sbVdrTSphR(11))and typeof(http.request)==(sbVdrTSphR(8))and http.request)
or(typeof(syn)==(sbVdrTSphR(11))and typeof(syn.request)==(sbVdrTSphR(8))and syn.request)
if YPSV3JSHU then
local TmRTkDZZ,yxFRdWIy=pcall(YPSV3JSHU,{
Url=O7w0VoZL2,
Method=TOM2MAxnqJQJ,
Headers=nibJmpvhPR,
Body=Kfhph0Vtgped,
})
if not TmRTkDZZ or type(yxFRdWIy)~=(sbVdrTSphR(11))then
return false,(26293-26293),nil,(sbVdrTSphR(15))
end
local fr1i9fjyQ=tonumber(yxFRdWIy.StatusCode or yxFRdWIy.Status)or(47542-47542)
local ATQxKG=yxFRdWIy.Headers or{}
return true,fr1i9fjyQ,ATQxKG,yxFRdWIy.Body
end
local vwW3aZySB,Dj9OYF65EE=pcall(function()
return L7Fl3ChM:RequestAsync({
Url=O7w0VoZL2,
Method=TOM2MAxnqJQJ,
Headers=nibJmpvhPR,
Body=Kfhph0Vtgped,
})
end)
if not vwW3aZySB or type(Dj9OYF65EE)~=(sbVdrTSphR(11))then
return false,(62942-62942),nil,(sbVdrTSphR(16))
end
return true,tonumber(Dj9OYF65EE.StatusCode)or(33456-33456),Dj9OYF65EE.Headers or{},Dj9OYF65EE.Body
end
local function eezaNmK(WfD9Jz1l)
if type(WfD9Jz1l)~=(sbVdrTSphR(9))or WfD9Jz1l==(sbVdrTSphR(10))then
return nil
end
local T6xyrJ5,bGJHwqGD=pcall(function()
return L7Fl3ChM:JSONDecode(WfD9Jz1l)
end)
if T6xyrJ5 and type(bGJHwqGD)==(sbVdrTSphR(11))then
return bGJHwqGD
end
return nil
end
function kMYUUa.new(EGMojgGeF9C4)
assert(type(EGMojgGeF9C4)==(sbVdrTSphR(11)),(sbVdrTSphR(17)))
assert(type(EGMojgGeF9C4.baseUrl)==(sbVdrTSphR(9))and EGMojgGeF9C4.baseUrl~=(sbVdrTSphR(10)),(sbVdrTSphR(18)))
assert(type(EGMojgGeF9C4.product)==(sbVdrTSphR(9))and EGMojgGeF9C4.product~=(sbVdrTSphR(10)),(sbVdrTSphR(19)))
local xvy6QgUHbZ=setmetatable({},kMYUUa)
xvy6QgUHbZ.baseUrl=EGMojgGeF9C4.baseUrl:gsub((sbVdrTSphR(20)),(sbVdrTSphR(10)))
xvy6QgUHbZ.product=EGMojgGeF9C4.product
xvy6QgUHbZ.title=EGMojgGeF9C4.title or(sbVdrTSphR(6))
xvy6QgUHbZ.subtitle=EGMojgGeF9C4.subtitle or(sbVdrTSphR(21))
xvy6QgUHbZ.checkInterval=tonumber(EGMojgGeF9C4.checkInterval)or(12632-12572)
xvy6QgUHbZ.onAuthenticated=EGMojgGeF9C4.onAuthenticated
xvy6QgUHbZ.onSessionInvalid=EGMojgGeF9C4.onSessionInvalid
xvy6QgUHbZ._session=nil
xvy6QgUHbZ._expiresAt=nil
xvy6QgUHbZ._active=false
xvy6QgUHbZ._checking=false
xvy6QgUHbZ._rateLimitUntil=(59028-59028)
xvy6QgUHbZ._gui=nil
xvy6QgUHbZ._destroyed=false
return xvy6QgUHbZ
end
function kMYUUa:_mapError(FLUoIVVdO2eg,OOScB709Lg0,ZS8CZAKE)
if FLUoIVVdO2eg==(31137-31137)then
return(sbVdrTSphR(22))
elseif FLUoIVVdO2eg==(8991-8588)then
return(sbVdrTSphR(23))
elseif FLUoIVVdO2eg==(41181-40772)then
if type(OOScB709Lg0)==(sbVdrTSphR(11))and OOScB709Lg0.error==(sbVdrTSphR(24))then
return(sbVdrTSphR(25))
end
return(sbVdrTSphR(26))
elseif FLUoIVVdO2eg==(50017-49588)then
local o417tHZ7iIL5=(59872-59812)
if type(ZS8CZAKE)==(sbVdrTSphR(11))then
local CvOvnZSwital=ZS8CZAKE[(sbVdrTSphR(27))]or ZS8CZAKE[(sbVdrTSphR(28))]
if tonumber(CvOvnZSwital)then
o417tHZ7iIL5=tonumber(CvOvnZSwital)
end
end
self._rateLimitUntil=os.clock()+o417tHZ7iIL5
return string.format((sbVdrTSphR(29)),o417tHZ7iIL5)
elseif FLUoIVVdO2eg==(53028-52624)then
return(sbVdrTSphR(30))
elseif FLUoIVVdO2eg==(12812-12412)or FLUoIVVdO2eg==(16477-16064)or FLUoIVVdO2eg==(31462-31047)then
return(sbVdrTSphR(31))
elseif FLUoIVVdO2eg>=(61025-60525)then
return(sbVdrTSphR(32))
end
if type(OOScB709Lg0)==(sbVdrTSphR(11))and type(OOScB709Lg0.error)==(sbVdrTSphR(9))then
return(sbVdrTSphR(33))..OOScB709Lg0.error..(sbVdrTSphR(34))
end
return(sbVdrTSphR(35))..tostring(FLUoIVVdO2eg)..(sbVdrTSphR(34))
end
function kMYUUa:Login(xrLW8a8)
if self._destroyed then
return false,(sbVdrTSphR(36))
end
if os.clock()<self._rateLimitUntil then
local upA6aiUcB=math.ceil(self._rateLimitUntil-os.clock())
return false,string.format((sbVdrTSphR(37)),upA6aiUcB)
end
local SyGDcMWZlVSg=tostring(xrLW8a8 or(sbVdrTSphR(10))):gsub((sbVdrTSphR(13)),(sbVdrTSphR(10))):gsub((sbVdrTSphR(14)),(sbVdrTSphR(10)))
if SyGDcMWZlVSg==(sbVdrTSphR(10))then
return false,(sbVdrTSphR(38))
end
local vOurBX=L7Fl3ChM:JSONEncode({
key=SyGDcMWZlVSg,
product=self.product,
hwid=mMM0mpr(),
})
local EpyvTsO7NY,Tx7pyE,tvFilrZ,VGONnx=Tw7jYzT4gZK(
self.baseUrl..(sbVdrTSphR(39)),
(sbVdrTSphR(40)),
{[(sbVdrTSphR(41))]=(sbVdrTSphR(42))},
vOurBX
)
if not EpyvTsO7NY then
return false,VGONnx
end
local B5bBnag7yW=eezaNmK(VGONnx)
if Tx7pyE==(20808-20608)and type(B5bBnag7yW)==(sbVdrTSphR(11))and B5bBnag7yW.valid==true then
self._active=true
self._expiresAt=B5bBnag7yW.expires_at
DgSelRIqhmn(SyGDcMWZlVSg)
return true,{
product=B5bBnag7yW.product or self.product,
expires_at=B5bBnag7yW.expires_at,
execution_count=B5bBnag7yW.execution_count,
}
end
return false,self:_mapError(Tx7pyE,B5bBnag7yW,tvFilrZ)
end
function kMYUUa:CheckSession()
if not self._active or not self._session then
return false,(sbVdrTSphR(43))
end
local X0y1o3L=L7Fl3ChM:JSONEncode({
session=self._session,
product=self.product,
})
local tJgnFtORu9,IaCFMePS,bOHGHQ,yq57SP7wSy=Tw7jYzT4gZK(
self.baseUrl..(sbVdrTSphR(44)),
(sbVdrTSphR(40)),
{[(sbVdrTSphR(41))]=(sbVdrTSphR(42))},
X0y1o3L
)
if not tJgnFtORu9 then
return false,yq57SP7wSy
end
local LIgEDryP1a1=eezaNmK(yq57SP7wSy)
if IaCFMePS==(11669-11469)and type(LIgEDryP1a1)==(sbVdrTSphR(11))and LIgEDryP1a1.valid==true then
self._expiresAt=LIgEDryP1a1.expires_at
return true,LIgEDryP1a1
end
if IaCFMePS==(42708-42305)or IaCFMePS==(45929-45525)then
self:_invalidateLocalSession()
end
return false,self:_mapError(IaCFMePS,LIgEDryP1a1,bOHGHQ)
end
function kMYUUa:Logout()
local J5J6wsBXQthm=self._session
self:_invalidateLocalSession()
if not J5J6wsBXQthm then
return true
end
local KO1NXk8=L7Fl3ChM:JSONEncode({
session=J5J6wsBXQthm,
product=self.product,
})
local Sqx1JDfAa,V1d9V9,mkO8Y87QkL,nzpwwCN=Tw7jYzT4gZK(
self.baseUrl..(sbVdrTSphR(45)),
(sbVdrTSphR(40)),
{[(sbVdrTSphR(41))]=(sbVdrTSphR(42))},
KO1NXk8
)
if not Sqx1JDfAa then
return false,nzpwwCN
end
local np3D64=eezaNmK(nzpwwCN)
if V1d9V9==(20973-20773)and type(np3D64)==(sbVdrTSphR(11))and np3D64.revoked==true then
return true
end
return false,(sbVdrTSphR(46))
end
function kMYUUa:_invalidateLocalSession()
self._session=nil
self._expiresAt=nil
self._active=false
end
function kMYUUa:_startSessionWatcher()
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
local nMQWW3,uVUYnEv2r=self:CheckSession()
if not nMQWW3 and not self._active then
if type(self.onSessionInvalid)==(sbVdrTSphR(8))then
pcall(self.onSessionInvalid,uVUYnEv2r or(sbVdrTSphR(47)))
end
break
end
end
self._checking=false
end)
end
function kMYUUa:Destroy()
self._destroyed=true
self:_invalidateLocalSession()
if self._gui then
pcall(function()
self._gui:Destroy()
end)
self._gui=nil
end
end
local function FslLpo9()
if typeof(gethui)==(sbVdrTSphR(8))then
local dqWlCvs4,Z2pUDrbVOr=pcall(gethui)
if dqWlCvs4 and Z2pUDrbVOr then
return Z2pUDrbVOr
end
end
local jblYU8Bjj,qtpid9aRD=pcall(function()
return game:GetService((sbVdrTSphR(48)))
end)
if jblYU8Bjj and qtpid9aRD then
return qtpid9aRD
end
local SHTpHpf=VXkoC5skNQY.LocalPlayer
if SHTpHpf then
return SHTpHpf:WaitForChild((sbVdrTSphR(49)))
end
return nil
end
function kMYUUa:ShowUI()
if self._gui then
self._gui:Destroy()
self._gui=nil
end
local JhNgJfcv=FslLpo9()
if not JhNgJfcv then
return false,(sbVdrTSphR(50))
end
local aF1tDe=Instance.new((sbVdrTSphR(51)))
aF1tDe.Name=(sbVdrTSphR(52))
aF1tDe.ResetOnSpawn=false
aF1tDe.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
aF1tDe.Parent=JhNgJfcv
self._gui=aF1tDe
local cc5xJcGfZ9=Color3.fromRGB((53161-53146),(25849-25833),(37144-37120))
local pAzjziZuCtm=Color3.fromRGB((15904-15882),(57820-57796),(47183-47147))
local A1zIWUA1Hko=Color3.fromRGB((5002-4990),(39066-39053),(11583-11563))
local CpPfRVGmuKW=Color3.fromRGB((44837-44713),(59630-59538),(57243-56988))
local vj7mPbgevk=Color3.fromRGB((25344-25199),(46013-45895),(59024-58769))
local Leq3BRT2=Color3.fromRGB((9750-9705),(35913-35865),(57553-57481))
local Dozq0cU=Color3.fromRGB((53063-52823),(44900-44658),(8311-8061))
local MMedeMQBAk=Color3.fromRGB((56893-56743),(36343-36188),(52366-52186))
local u3tCJJ=Color3.fromRGB((55601-55346),(24059-23954),(10534-10419))
local GE9iWEVDmw=Color3.fromRGB((53689-53579),(57462-57231),(60027-59867))
local rGvJNatrRikg=Instance.new((sbVdrTSphR(53)))
rGvJNatrRikg.Name=(sbVdrTSphR(54))
rGvJNatrRikg.Size=UDim2.new((14053-14053),(44391-44011),(45418-45418),(5852-5612))
rGvJNatrRikg.Position=UDim2.new(0.5,-(20853-20663),0.5,-(59079-58959))
rGvJNatrRikg.BackgroundColor3=cc5xJcGfZ9
rGvJNatrRikg.BorderSizePixel=(62707-62707)
rGvJNatrRikg.Parent=aF1tDe
local dQBxiz=Instance.new((sbVdrTSphR(55)))
dQBxiz.CornerRadius=UDim.new((38152-38152),(47663-47653))
dQBxiz.Parent=rGvJNatrRikg
local JKnqVU=Instance.new((sbVdrTSphR(56)))
JKnqVU.Color=Leq3BRT2
JKnqVU.Thickness=1.5
JKnqVU.Parent=rGvJNatrRikg
local WZx96KF2=Instance.new((sbVdrTSphR(53)))
WZx96KF2.Size=UDim2.new((44357-44356),(51442-51442),(43669-43669),(53957-53909))
WZx96KF2.BackgroundColor3=pAzjziZuCtm
WZx96KF2.BorderSizePixel=(45110-45110)
WZx96KF2.Parent=rGvJNatrRikg
local MGWAbSidmJI=Instance.new((sbVdrTSphR(55)))
MGWAbSidmJI.CornerRadius=UDim.new((53941-53941),(55936-55926))
MGWAbSidmJI.Parent=WZx96KF2
local Wpkaw8X31XZX=Instance.new((sbVdrTSphR(57)))
Wpkaw8X31XZX.Size=UDim2.new((51880-51879),-(61555-61495),(6049-6049),(48740-48718))
Wpkaw8X31XZX.Position=UDim2.new((44036-44036),(49684-49668),(16656-16656),(45022-45016))
Wpkaw8X31XZX.BackgroundTransparency=(14559-14558)
Wpkaw8X31XZX.Font=Enum.Font.GothamBold
Wpkaw8X31XZX.Text=self.title
Wpkaw8X31XZX.TextColor3=Dozq0cU
Wpkaw8X31XZX.TextSize=(16557-16541)
Wpkaw8X31XZX.TextXAlignment=Enum.TextXAlignment.Left
Wpkaw8X31XZX.Parent=WZx96KF2
local CFYtRoXdl=Instance.new((sbVdrTSphR(57)))
CFYtRoXdl.Size=UDim2.new((41166-41165),-(41231-41171),(55633-55633),(52011-51995))
CFYtRoXdl.Position=UDim2.new((14374-14374),(17319-17303),(19406-19406),(47459-47433))
CFYtRoXdl.BackgroundTransparency=(36843-36842)
CFYtRoXdl.Font=Enum.Font.Gotham
CFYtRoXdl.Text=self.subtitle..(sbVdrTSphR(58))..self.product
CFYtRoXdl.TextColor3=MMedeMQBAk
CFYtRoXdl.TextSize=(26530-26518)
CFYtRoXdl.TextXAlignment=Enum.TextXAlignment.Left
CFYtRoXdl.Parent=WZx96KF2
local NKc0R84=Instance.new((sbVdrTSphR(59)))
NKc0R84.Size=UDim2.new((16622-16622),(3206-3178),(42552-42552),(1098-1070))
NKc0R84.Position=UDim2.new((38047-38046),-(37195-37157),(62925-62925),(57804-57794))
NKc0R84.BackgroundColor3=A1zIWUA1Hko
NKc0R84.Font=Enum.Font.GothamBold
NKc0R84.Text=(sbVdrTSphR(60))
NKc0R84.TextColor3=MMedeMQBAk
NKc0R84.TextSize=(38138-38125)
NKc0R84.Parent=WZx96KF2
Instance.new((sbVdrTSphR(55)),NKc0R84).CornerRadius=UDim.new((31799-31799),(62790-62784))
NKc0R84.MouseButton1Click:Connect(function()
self:Destroy()
end)
local c1B7Nde,GtuqZUOv,vjAs8P
WZx96KF2.InputBegan:Connect(function(jPwz59FR)
if jPwz59FR.UserInputType==Enum.UserInputType.MouseButton1 or jPwz59FR.UserInputType==Enum.UserInputType.Touch then
c1B7Nde=true
GtuqZUOv=jPwz59FR.Position
vjAs8P=rGvJNatrRikg.Position
end
end)
tR3iH2XPg1HX.InputChanged:Connect(function(VDuMzxUNXm)
if c1B7Nde and(VDuMzxUNXm.UserInputType==Enum.UserInputType.MouseMovement or VDuMzxUNXm.UserInputType==Enum.UserInputType.Touch)then
local nRRPDj5=VDuMzxUNXm.Position-GtuqZUOv
rGvJNatrRikg.Position=UDim2.new(vjAs8P.X.Scale,vjAs8P.X.Offset+nRRPDj5.X,vjAs8P.Y.Scale,vjAs8P.Y.Offset+nRRPDj5.Y)
end
end)
tR3iH2XPg1HX.InputEnded:Connect(function(LPbZMCqhtTMd)
if LPbZMCqhtTMd.UserInputType==Enum.UserInputType.MouseButton1 or LPbZMCqhtTMd.UserInputType==Enum.UserInputType.Touch then
c1B7Nde=false
end
end)
local UQly5QG=Instance.new((sbVdrTSphR(57)))
UQly5QG.Size=UDim2.new((24057-24056),-(14457-14425),(10273-10273),(46800-46782))
UQly5QG.Position=UDim2.new((14290-14290),(13244-13228),(25035-25035),(42301-42237))
UQly5QG.BackgroundTransparency=(26641-26640)
UQly5QG.Font=Enum.Font.GothamMedium
UQly5QG.Text=(sbVdrTSphR(61))
UQly5QG.TextColor3=Dozq0cU
UQly5QG.TextSize=(4175-4162)
UQly5QG.TextXAlignment=Enum.TextXAlignment.Left
UQly5QG.Parent=rGvJNatrRikg
local r778vEni8Pj2=Instance.new((sbVdrTSphR(62)))
r778vEni8Pj2.Size=UDim2.new((57477-57476),-(10511-10479),(35626-35626),(12680-12642))
r778vEni8Pj2.Position=UDim2.new((17225-17225),(55504-55488),(60912-60912),(19816-19728))
r778vEni8Pj2.BackgroundColor3=A1zIWUA1Hko
r778vEni8Pj2.Font=Enum.Font.Code
r778vEni8Pj2.PlaceholderText=(sbVdrTSphR(63))
r778vEni8Pj2.PlaceholderColor3=MMedeMQBAk
r778vEni8Pj2.Text=(sbVdrTSphR(10))
r778vEni8Pj2.TextColor3=Dozq0cU
r778vEni8Pj2.TextSize=(16669-16656)
r778vEni8Pj2.ClearTextOnFocus=false
r778vEni8Pj2.Parent=rGvJNatrRikg
Instance.new((sbVdrTSphR(55)),r778vEni8Pj2).CornerRadius=UDim.new((16527-16527),(59918-59911))
local qRpkJpY01UmD=Instance.new((sbVdrTSphR(56)),r778vEni8Pj2)
qRpkJpY01UmD.Color=Leq3BRT2
qRpkJpY01UmD.Thickness=(51855-51854)
local nVTXUFvQeJ=Instance.new((sbVdrTSphR(57)))
nVTXUFvQeJ.Size=UDim2.new((9781-9780),-(27743-27711),(7285-7285),(65455-65423))
nVTXUFvQeJ.Position=UDim2.new((57410-57410),(53791-53775),(52183-52183),(20280-20146))
nVTXUFvQeJ.BackgroundTransparency=(11256-11255)
nVTXUFvQeJ.Font=Enum.Font.Gotham
nVTXUFvQeJ.Text=(sbVdrTSphR(64))
nVTXUFvQeJ.TextColor3=MMedeMQBAk
nVTXUFvQeJ.TextSize=(59521-59509)
nVTXUFvQeJ.TextWrapped=true
nVTXUFvQeJ.TextXAlignment=Enum.TextXAlignment.Left
nVTXUFvQeJ.Parent=rGvJNatrRikg
local BR9UIejSJhNU=Instance.new((sbVdrTSphR(59)))
BR9UIejSJhNU.Size=UDim2.new((33826-33825),-(33086-33054),(21717-21717),(54627-54589))
BR9UIejSJhNU.Position=UDim2.new((34033-34033),(31039-31023),(6477-6476),-(42244-42190))
BR9UIejSJhNU.BackgroundColor3=CpPfRVGmuKW
BR9UIejSJhNU.Font=Enum.Font.GothamBold
BR9UIejSJhNU.Text=(sbVdrTSphR(65))
BR9UIejSJhNU.TextColor3=Dozq0cU
BR9UIejSJhNU.TextSize=(60557-60543)
BR9UIejSJhNU.Parent=rGvJNatrRikg
Instance.new((sbVdrTSphR(55)),BR9UIejSJhNU).CornerRadius=UDim.new((50872-50872),(48942-48935))
BR9UIejSJhNU.MouseEnter:Connect(function()
Do2SdKk4:Create(BR9UIejSJhNU,TweenInfo.new(0.15),{BackgroundColor3=vj7mPbgevk}):Play()
end)
BR9UIejSJhNU.MouseLeave:Connect(function()
Do2SdKk4:Create(BR9UIejSJhNU,TweenInfo.new(0.15),{BackgroundColor3=CpPfRVGmuKW}):Play()
end)
local lcsRqZms=false
BR9UIejSJhNU.MouseButton1Click:Connect(function()
if lcsRqZms then
return
end
lcsRqZms=true
BR9UIejSJhNU.Text=(sbVdrTSphR(66))
nVTXUFvQeJ.TextColor3=MMedeMQBAk
nVTXUFvQeJ.Text=(sbVdrTSphR(67))
task.spawn(function()
local oxibDUdKe,B3Y4TEQ=self:Login(r778vEni8Pj2.Text)
if oxibDUdKe then
nVTXUFvQeJ.TextColor3=GE9iWEVDmw
nVTXUFvQeJ.Text=(sbVdrTSphR(68))
task.wait(0.4)
if self._gui then
self._gui:Destroy()
self._gui=nil
end
if type(self.onAuthenticated)==(sbVdrTSphR(8))then
pcall(self.onAuthenticated,B3Y4TEQ)
end
else
nVTXUFvQeJ.TextColor3=u3tCJJ
nVTXUFvQeJ.Text=tostring(B3Y4TEQ)
BR9UIejSJhNU.Text=(sbVdrTSphR(65))
lcsRqZms=false
end
end)
end)
return true
end
function kMYUUa:Start(om17fxNlA4)
local xt3HyjLmsKZ=(typeof(getgenv)==(sbVdrTSphR(8))and getgenv())or _G
local kPSjweeRoh=(typeof(getfenv)==(sbVdrTSphR(8))and getfenv((21591-21589)))or nil
local g635ljgEXkND=om17fxNlA4
or(xt3HyjLmsKZ and xt3HyjLmsKZ.script_key)
or(_G and _G.script_key)
or(kPSjweeRoh and kPSjweeRoh.script_key)
or elQUKh()
if type(g635ljgEXkND)==(sbVdrTSphR(9))and g635ljgEXkND~=(sbVdrTSphR(10))then
local v4Pxm7ZziE,ymOd9TJLvOmj=self:Login(g635ljgEXkND)
if v4Pxm7ZziE then
if type(self.onAuthenticated)==(sbVdrTSphR(8))then
pcall(self.onAuthenticated,ymOd9TJLvOmj)
end
return true,ymOd9TJLvOmj
end
end
return self:ShowUI()
end
return kMYUUa
