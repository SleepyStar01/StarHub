local itYVXI=(function()
local pool={
"\252\192\192\196\231\209\198\194\221\215\209",
"\228\216\213\205\209\198\199",
"\224\195\209\209\218\231\209\198\194\221\215\209",
"\225\199\209\198\253\218\196\193\192\231\209\198\194\221\215\209",
"\230\214\204\245\218\213\216\205\192\221\215\199\231\209\198\194\221\215\209",
"\231\216\209\209\196\205\225\253",
"\231\216\209\209\196\205\225\253\155\199\213\194\209\208\235\223\209\205\154\192\204\192",
"\210\193\218\215\192\221\219\218",
"\199\192\198\221\218\211",
"",
"\192\213\214\216\209",
"\193\218\223\218\219\195\218\153\220\195\221\208",
"\234\145\199\159",
"\145\199\159\144",
"\243\213\211\213\216\148\217\209\218\211\220\193\214\193\218\211\221\148\199\209\198\194\209\198\148\213\193\192\209\218\192\221\223\213\199\221\154",
"\243\213\211\213\216\148\217\209\218\211\220\193\214\193\218\211\221\148\199\209\198\194\209\198\148\213\193\192\209\218\192\221\223\213\199\221\148\156\252\192\192\196\231\209\198\194\221\215\209\157\154",
"\247\219\218\210\221\211\148\220\213\198\193\199\148\214\209\198\193\196\213\148\192\213\214\216\209",
"\214\213\199\209\225\198\216\148\195\213\222\221\214\148\208\221\221\199\221",
"\196\198\219\208\193\215\192\148\199\216\193\211\148\195\213\222\221\214\148\208\221\221\199\221",
"\155\159\144",
"\231\192\213\198\252\193\214",
"\245\193\192\220\209\218\192\221\215\213\192\219\198",
"\224\221\208\213\223\148\208\213\196\213\192\148\192\209\198\220\193\214\193\218\211\148\223\209\148\199\209\198\194\209\198\154\148\228\209\198\221\223\199\213\148\223\219\218\209\223\199\221\148\221\218\192\209\198\218\209\192\148\245\218\208\213\154",
"\255\209\205\148\192\221\208\213\223\148\194\213\216\221\208\152\148\223\209\208\213\216\193\195\213\198\199\213\152\148\208\221\215\213\214\193\192\152\148\213\192\213\193\148\196\198\219\208\193\223\148\192\221\208\213\223\148\213\223\192\221\210\154",
"\220\195\221\208\235\216\221\217\221\192\235\198\209\213\215\220\209\208",
"\246\213\192\213\199\148\196\209\198\213\218\211\223\213\192\148\156\252\227\253\240\157\148\193\218\192\193\223\148\223\209\205\148\221\218\221\148\199\193\208\213\220\148\196\209\218\193\220\154",
"\246\213\192\213\199\148\213\223\192\221\210\148\193\218\192\193\223\148\223\209\205\148\221\218\221\148\199\193\208\213\220\148\196\209\218\193\220\154",
"\198\209\192\198\205\153\213\210\192\209\198",
"\230\209\192\198\205\153\245\210\192\209\198",
"\224\209\198\216\213\216\193\148\214\213\218\205\213\223\148\196\209\198\215\219\214\213\213\218\154\148\247\219\214\213\148\216\213\211\221\148\208\213\216\213\217\148\145\208\148\208\209\192\221\223\154",
"\248\213\205\213\218\213\218\148\213\193\192\209\218\192\221\223\213\199\221\148\215\216\221\209\218\192\148\214\209\216\193\217\148\213\223\192\221\210\148\213\192\213\193\148\209\218\208\196\219\221\218\192\148\192\221\208\213\223\148\208\221\192\209\217\193\223\213\218\154",
"\242\219\198\217\213\192\148\196\209\198\217\221\218\192\213\213\218\148\192\221\208\213\223\148\194\213\216\221\208\154",
"\231\209\198\194\209\198\148\213\193\192\209\218\192\221\223\213\199\221\148\199\209\208\213\218\211\148\217\209\218\211\213\216\213\217\221\148\211\213\218\211\211\193\213\218\154\148\247\219\214\213\148\216\213\211\221\148\218\213\218\192\221\154",
"\245\193\192\209\218\192\221\223\213\199\221\148\211\213\211\213\216\148\156",
"\157\154",
"\245\193\192\209\218\192\221\223\213\199\221\148\211\213\211\213\216\148\156\252\224\224\228\148",
"\245\193\192\220\209\218\192\221\215\213\192\219\198\148\199\193\208\213\220\148\208\221\220\209\218\192\221\223\213\218\154",
"\252\213\198\213\196\148\192\193\218\211\211\193\148\145\208\148\208\209\192\221\223\148\199\209\214\209\216\193\217\148\217\209\218\215\219\214\213\148\216\213\211\221\154",
"\249\213\199\193\223\223\213\218\148\216\221\215\209\218\199\209\148\223\209\205\148\192\209\198\216\209\214\221\220\148\208\213\220\193\216\193\154",
"\155\213\196\221\155\215\216\221\209\218\192\155\194\133\155\194\209\198\221\210\205",
"\228\251\231\224",
"\247\219\218\192\209\218\192\153\224\205\196\209",
"\213\196\196\216\221\215\213\192\221\219\218\155\222\199\219\218",
"\224\221\208\213\223\148\213\208\213\148\199\209\199\221\148\213\223\192\221\210\154",
"\155\213\196\221\155\215\216\221\209\218\192\155\194\133\155\199\209\199\199\221\219\218\199\155\215\220\209\215\223",
"\155\213\196\221\155\215\216\221\209\218\192\155\194\133\155\199\209\199\199\221\219\218\199\155\216\219\211\219\193\192",
"\243\213\211\213\216\148\216\219\211\219\193\192\148\208\213\198\221\148\199\209\198\194\209\198\154",
"\231\209\199\221\148\214\209\198\213\223\220\221\198\154",
"\247\219\198\209\243\193\221",
"\228\216\213\205\209\198\243\193\221",
"\224\221\208\213\223\148\208\213\196\213\192\148\217\209\218\209\217\193\223\213\218\148\196\213\198\209\218\192\148\225\253\154",
"\231\215\198\209\209\218\243\193\221",
"\231\192\213\198\252\193\214\245\193\192\220\209\218\192\221\215\213\192\219\198",
"\242\198\213\217\209",
"\249\213\221\218\242\198\213\217\209",
"\225\253\247\219\198\218\209\198",
"\225\253\231\192\198\219\223\209",
"\224\209\204\192\248\213\214\209\216",
"\148\086\052\022\148",
"\224\209\204\192\246\193\192\192\219\218",
"\236",
"\248\221\215\209\218\199\209\148\255\209\205",
"\224\209\204\192\246\219\204",
"\199\220\223\235\154\154\154",
"\249\213\199\193\223\223\213\218\148\223\209\205\148\193\218\192\193\223\148\217\209\216\213\218\222\193\192\223\213\218\154",
"\226\209\198\221\210\205\148\255\209\205",
"\249\209\217\194\209\198\221\210\221\223\213\199\221\154\154\154",
"\249\209\218\211\220\193\214\193\218\211\221\148\199\209\198\194\209\198\148\213\193\192\209\218\192\221\223\213\199\221\154\154\154",
"\245\193\192\209\218\192\221\223\213\199\221\148\214\209\198\220\213\199\221\216\149\148\249\209\217\193\213\192\148\199\215\198\221\196\192\154\154\154",
}
local cache={}
local byte,char,concat,bxor=string.byte,string.char,table.concat,bit32.bxor
return function(i)
local v=cache[i]
if v~=nil then return v end
local data=pool[i]
local parts={}
for j=1,#data do
parts[j]=char(bxor(byte(data,j),180))
end
v=concat(parts)
cache[i]=v
return v
end
end)()
local Na5DO6Es=game:GetService((itYVXI(1)))
local izs7fBWv=game:GetService((itYVXI(2)))
local p1VXo0XDxaGM=game:GetService((itYVXI(3)))
local EHbJXvAI=game:GetService((itYVXI(4)))
local YacmCUWjR=game:GetService((itYVXI(5)))
local HgkXXYt3Z7=(itYVXI(6))
local tjqTB10T1J0=(itYVXI(7))
local function jYcLqMQwFn()
if typeof(gethwid)==(itYVXI(8))then
local LcrqZcYBOgnS,iFUGL11xBJ=pcall(gethwid)
if LcrqZcYBOgnS and type(iFUGL11xBJ)==(itYVXI(9))and iFUGL11xBJ~=(itYVXI(10))then return iFUGL11xBJ end
end
if typeof(syn)==(itYVXI(11))and typeof(syn.get_hwid)==(itYVXI(8))then
local sJcsXP,qmCOyvKCX=pcall(syn.get_hwid)
if sJcsXP and type(qmCOyvKCX)==(itYVXI(9))and qmCOyvKCX~=(itYVXI(10))then return qmCOyvKCX end
end
local IXxknUrM,NvgdlEdz9=pcall(function()return YacmCUWjR:GetClientId()end)
if IXxknUrM and type(NvgdlEdz9)==(itYVXI(9))and NvgdlEdz9~=(itYVXI(10))then return NvgdlEdz9 end
return(itYVXI(12))
end
local function kVT9mlI()
if typeof(isfile)==(itYVXI(8))and typeof(readfile)==(itYVXI(8))then
local tcNaIdb,TMfCbX3O=pcall(isfile,tjqTB10T1J0)
if tcNaIdb and TMfCbX3O then
local f5o3LFOH,MJbiWuvVwrOv=pcall(readfile,tjqTB10T1J0)
if f5o3LFOH and type(MJbiWuvVwrOv)==(itYVXI(9))then
local D7buSDsX8KBp=MJbiWuvVwrOv:gsub((itYVXI(13)),(itYVXI(10))):gsub((itYVXI(14)),(itYVXI(10)))
if D7buSDsX8KBp~=(itYVXI(10))then return D7buSDsX8KBp end
end
end
end
return nil
end
local function bzLPnAWNwrqN(KdhGGAjcPDqq)
if typeof(writefile)==(itYVXI(8))then
if typeof(isfolder)==(itYVXI(8))and typeof(makefolder)==(itYVXI(8))then
local bW3wY04wACU,Pgxj01UTjCoE=pcall(isfolder,HgkXXYt3Z7)
if bW3wY04wACU and not Pgxj01UTjCoE then pcall(makefolder,HgkXXYt3Z7)end
end
pcall(writefile,tjqTB10T1J0,KdhGGAjcPDqq)
end
end
local ACUtVIMr={}
ACUtVIMr.__index=ACUtVIMr
local function gngMXa(CtY2mcnp,eH5wmdecX,LawKWNA,CzchYhUY2i)
local AHo6rLi=(typeof(request)==(itYVXI(8))and request)
or(typeof(http_request)==(itYVXI(8))and http_request)
or(typeof(http)==(itYVXI(11))and typeof(http.request)==(itYVXI(8))and http.request)
or(typeof(syn)==(itYVXI(11))and typeof(syn.request)==(itYVXI(8))and syn.request)
if AHo6rLi then
local SnKp8pNIevyL,xaY7Vu2gHsk=pcall(AHo6rLi,{
Url=CtY2mcnp,
Method=eH5wmdecX,
Headers=LawKWNA,
Body=CzchYhUY2i,
})
if not SnKp8pNIevyL or type(xaY7Vu2gHsk)~=(itYVXI(11))then
return false,(21850-21850),nil,(itYVXI(15))
end
local KsbGop0ijTq=tonumber(xaY7Vu2gHsk.StatusCode or xaY7Vu2gHsk.Status)or(50176-50176)
local otpbNZVPgvGt=xaY7Vu2gHsk.Headers or{}
return true,KsbGop0ijTq,otpbNZVPgvGt,xaY7Vu2gHsk.Body
end
local cPpKdA,iGhHMr3IB=pcall(function()
return Na5DO6Es:RequestAsync({
Url=CtY2mcnp,
Method=eH5wmdecX,
Headers=LawKWNA,
Body=CzchYhUY2i,
})
end)
if not cPpKdA or type(iGhHMr3IB)~=(itYVXI(11))then
return false,(1101-1101),nil,(itYVXI(16))
end
return true,tonumber(iGhHMr3IB.StatusCode)or(61338-61338),iGhHMr3IB.Headers or{},iGhHMr3IB.Body
end
local function s9POoEMV(P7Pf8CB)
if type(P7Pf8CB)~=(itYVXI(9))or P7Pf8CB==(itYVXI(10))then
return nil
end
local hCzCnVaNt,dJEHMB=pcall(function()
return Na5DO6Es:JSONDecode(P7Pf8CB)
end)
if hCzCnVaNt and type(dJEHMB)==(itYVXI(11))then
return dJEHMB
end
return nil
end
function ACUtVIMr.new(Y0oG9sblyBO)
assert(type(Y0oG9sblyBO)==(itYVXI(11)),(itYVXI(17)))
assert(type(Y0oG9sblyBO.baseUrl)==(itYVXI(9))and Y0oG9sblyBO.baseUrl~=(itYVXI(10)),(itYVXI(18)))
assert(type(Y0oG9sblyBO.product)==(itYVXI(9))and Y0oG9sblyBO.product~=(itYVXI(10)),(itYVXI(19)))
local apnzWlOMq=setmetatable({},ACUtVIMr)
apnzWlOMq.baseUrl=Y0oG9sblyBO.baseUrl:gsub((itYVXI(20)),(itYVXI(10)))
apnzWlOMq.product=Y0oG9sblyBO.product
apnzWlOMq.title=Y0oG9sblyBO.title or(itYVXI(21))
apnzWlOMq.subtitle=Y0oG9sblyBO.subtitle or(itYVXI(22))
apnzWlOMq.checkInterval=tonumber(Y0oG9sblyBO.checkInterval)or(31769-31709)
apnzWlOMq.onAuthenticated=Y0oG9sblyBO.onAuthenticated
apnzWlOMq.onSessionInvalid=Y0oG9sblyBO.onSessionInvalid
apnzWlOMq._session=nil
apnzWlOMq._expiresAt=nil
apnzWlOMq._active=false
apnzWlOMq._checking=false
apnzWlOMq._rateLimitUntil=(43458-43458)
apnzWlOMq._gui=nil
apnzWlOMq._destroyed=false
return apnzWlOMq
end
function ACUtVIMr:_mapError(hiFdTK,CZLvxKid7,qmTeZvZufyzm)
if hiFdTK==(28070-28070)then
return(itYVXI(23))
elseif hiFdTK==(62657-62254)then
return(itYVXI(24))
elseif hiFdTK==(32815-32406)then
if type(CZLvxKid7)==(itYVXI(11))and CZLvxKid7.error==(itYVXI(25))then
return(itYVXI(26))
end
return(itYVXI(27))
elseif hiFdTK==(20467-20038)then
local SIX89zumo=(23863-23803)
if type(qmTeZvZufyzm)==(itYVXI(11))then
local JSn1KlZTCQM=qmTeZvZufyzm[(itYVXI(28))]or qmTeZvZufyzm[(itYVXI(29))]
if tonumber(JSn1KlZTCQM)then
SIX89zumo=tonumber(JSn1KlZTCQM)
end
end
self._rateLimitUntil=os.clock()+SIX89zumo
return string.format((itYVXI(30)),SIX89zumo)
elseif hiFdTK==(11353-10949)then
return(itYVXI(31))
elseif hiFdTK==(27641-27241)or hiFdTK==(20320-19907)or hiFdTK==(63072-62657)then
return(itYVXI(32))
elseif hiFdTK>=(7016-6516)then
return(itYVXI(33))
end
if type(CZLvxKid7)==(itYVXI(11))and type(CZLvxKid7.error)==(itYVXI(9))then
return(itYVXI(34))..CZLvxKid7.error..(itYVXI(35))
end
return(itYVXI(36))..tostring(hiFdTK)..(itYVXI(35))
end
function ACUtVIMr:Login(eYQeNh0C4MB)
if self._destroyed then
return false,(itYVXI(37))
end
if os.clock()<self._rateLimitUntil then
local t6j6eHV4=math.ceil(self._rateLimitUntil-os.clock())
return false,string.format((itYVXI(38)),t6j6eHV4)
end
local HBJS1X7iqn=tostring(eYQeNh0C4MB or(itYVXI(10))):gsub((itYVXI(13)),(itYVXI(10))):gsub((itYVXI(14)),(itYVXI(10)))
if HBJS1X7iqn==(itYVXI(10))then
return false,(itYVXI(39))
end
local Emcg8W5DlkO=Na5DO6Es:JSONEncode({
key=HBJS1X7iqn,
product=self.product,
hwid=jYcLqMQwFn(),
})
local Idlhp8Q7Uow0,o7BbXhg,cSG3G0Sf8qDs,Eb8cHwJxTS1=gngMXa(
self.baseUrl..(itYVXI(40)),
(itYVXI(41)),
{[(itYVXI(42))]=(itYVXI(43))},
Emcg8W5DlkO
)
if not Idlhp8Q7Uow0 then
return false,Eb8cHwJxTS1
end
local Q8YJf2=s9POoEMV(Eb8cHwJxTS1)
if o7BbXhg==(30083-29883)and type(Q8YJf2)==(itYVXI(11))and Q8YJf2.valid==true then
self._active=true
self._expiresAt=Q8YJf2.expires_at
bzLPnAWNwrqN(HBJS1X7iqn)
return true,{
product=Q8YJf2.product or self.product,
expires_at=Q8YJf2.expires_at,
execution_count=Q8YJf2.execution_count,
}
end
return false,self:_mapError(o7BbXhg,Q8YJf2,cSG3G0Sf8qDs)
end
function ACUtVIMr:CheckSession()
if not self._active or not self._session then
return false,(itYVXI(44))
end
local vlrRT0dG7PZS=Na5DO6Es:JSONEncode({
session=self._session,
product=self.product,
})
local ippz2MIdX,QMvNnjGAh,mgcEuJ4,i3nBRhd46k0=gngMXa(
self.baseUrl..(itYVXI(45)),
(itYVXI(41)),
{[(itYVXI(42))]=(itYVXI(43))},
vlrRT0dG7PZS
)
if not ippz2MIdX then
return false,i3nBRhd46k0
end
local rkro2TRFrwKg=s9POoEMV(i3nBRhd46k0)
if QMvNnjGAh==(51226-51026)and type(rkro2TRFrwKg)==(itYVXI(11))and rkro2TRFrwKg.valid==true then
self._expiresAt=rkro2TRFrwKg.expires_at
return true,rkro2TRFrwKg
end
if QMvNnjGAh==(23337-22934)or QMvNnjGAh==(60237-59833)then
self:_invalidateLocalSession()
end
return false,self:_mapError(QMvNnjGAh,rkro2TRFrwKg,mgcEuJ4)
end
function ACUtVIMr:Logout()
local dYOv7DuimFV=self._session
self:_invalidateLocalSession()
if not dYOv7DuimFV then
return true
end
local Z3Ad3e0bVbU=Na5DO6Es:JSONEncode({
session=dYOv7DuimFV,
product=self.product,
})
local tebWogqPWtgp,ZZYsijYN,YJwKyaRU,vZYHGF8vf=gngMXa(
self.baseUrl..(itYVXI(46)),
(itYVXI(41)),
{[(itYVXI(42))]=(itYVXI(43))},
Z3Ad3e0bVbU
)
if not tebWogqPWtgp then
return false,vZYHGF8vf
end
local NCbxi4GKlJ=s9POoEMV(vZYHGF8vf)
if ZZYsijYN==(60658-60458)and type(NCbxi4GKlJ)==(itYVXI(11))and NCbxi4GKlJ.revoked==true then
return true
end
return false,(itYVXI(47))
end
function ACUtVIMr:_invalidateLocalSession()
self._session=nil
self._expiresAt=nil
self._active=false
end
function ACUtVIMr:_startSessionWatcher()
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
local crfTBRC3J2o,eUVDd4Ks=self:CheckSession()
if not crfTBRC3J2o and not self._active then
if type(self.onSessionInvalid)==(itYVXI(8))then
pcall(self.onSessionInvalid,eUVDd4Ks or(itYVXI(48)))
end
break
end
end
self._checking=false
end)
end
function ACUtVIMr:Destroy()
self._destroyed=true
self:_invalidateLocalSession()
if self._gui then
pcall(function()
self._gui:Destroy()
end)
self._gui=nil
end
end
local function afNhjMAjZtJn()
if typeof(gethui)==(itYVXI(8))then
local S0ABiYp7z5LD,UEHphQ7fRL=pcall(gethui)
if S0ABiYp7z5LD and UEHphQ7fRL then
return UEHphQ7fRL
end
end
local CO7drLgwz,qV4xCao=pcall(function()
return game:GetService((itYVXI(49)))
end)
if CO7drLgwz and qV4xCao then
return qV4xCao
end
local oAK2r0Mx=izs7fBWv.LocalPlayer
if oAK2r0Mx then
return oAK2r0Mx:WaitForChild((itYVXI(50)))
end
return nil
end
function ACUtVIMr:ShowUI(GqU1sUgAvh)
if self._gui then
self._gui:Destroy()
self._gui=nil
end
local Bw1SKWeEh=afNhjMAjZtJn()
if not Bw1SKWeEh then
return false,(itYVXI(51))
end
local IlmWepKZ4w=Instance.new((itYVXI(52)))
IlmWepKZ4w.Name=(itYVXI(53))
IlmWepKZ4w.ResetOnSpawn=false
IlmWepKZ4w.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
IlmWepKZ4w.Parent=Bw1SKWeEh
self._gui=IlmWepKZ4w
local bYl4j0=Color3.fromRGB((26947-26932),(20611-20595),(56803-56779))
local b3h2M9kzP=Color3.fromRGB((50445-50423),(52886-52862),(16255-16219))
local ea8rger8IHo=Color3.fromRGB((55968-55956),(52583-52570),(31962-31942))
local iCOP4gNMM8=Color3.fromRGB((25611-25487),(1554-1462),(34705-34450))
local Z6yq3ivjc35=Color3.fromRGB((41514-41369),(25386-25268),(39332-39077))
local MeeCnAo=Color3.fromRGB((35804-35759),(2256-2208),(37652-37580))
local LdvtspQeu4=Color3.fromRGB((53085-52845),(23638-23396),(29117-28867))
local ZKq7cbzG=Color3.fromRGB((37183-37033),(31569-31414),(63697-63517))
local VCl1SKso=Color3.fromRGB((1823-1568),(3961-3856),(14176-14061))
local hz9sbTaSYH6=Color3.fromRGB((30650-30540),(49661-49430),(51427-51267))
local ulhfRC6xSnlW=Instance.new((itYVXI(54)))
ulhfRC6xSnlW.Name=(itYVXI(55))
ulhfRC6xSnlW.Size=UDim2.new((11035-11035),(46729-46349),(39051-39051),(43038-42798))
ulhfRC6xSnlW.Position=UDim2.new(0.5,-(8059-7869),0.5,-(12060-11940))
ulhfRC6xSnlW.BackgroundColor3=bYl4j0
ulhfRC6xSnlW.BorderSizePixel=(52661-52661)
ulhfRC6xSnlW.Parent=IlmWepKZ4w
local maANMgQSI=Instance.new((itYVXI(56)))
maANMgQSI.CornerRadius=UDim.new((52329-52329),(53359-53349))
maANMgQSI.Parent=ulhfRC6xSnlW
local ZvWCdH8QXKq=Instance.new((itYVXI(57)))
ZvWCdH8QXKq.Color=MeeCnAo
ZvWCdH8QXKq.Thickness=1.5
ZvWCdH8QXKq.Parent=ulhfRC6xSnlW
local y7PluBKZ4RT=Instance.new((itYVXI(54)))
y7PluBKZ4RT.Size=UDim2.new((21284-21283),(54380-54380),(62886-62886),(48618-48570))
y7PluBKZ4RT.BackgroundColor3=b3h2M9kzP
y7PluBKZ4RT.BorderSizePixel=(25372-25372)
y7PluBKZ4RT.Parent=ulhfRC6xSnlW
local wBjcBTn6W=Instance.new((itYVXI(56)))
wBjcBTn6W.CornerRadius=UDim.new((11288-11288),(17738-17728))
wBjcBTn6W.Parent=y7PluBKZ4RT
local CUPlDFylCCEe=Instance.new((itYVXI(58)))
CUPlDFylCCEe.Size=UDim2.new((47869-47868),-(29378-29318),(57073-57073),(55993-55971))
CUPlDFylCCEe.Position=UDim2.new((48403-48403),(17658-17642),(56384-56384),(37598-37592))
CUPlDFylCCEe.BackgroundTransparency=(55341-55340)
CUPlDFylCCEe.Font=Enum.Font.GothamBold
CUPlDFylCCEe.Text=self.title
CUPlDFylCCEe.TextColor3=LdvtspQeu4
CUPlDFylCCEe.TextSize=(45194-45178)
CUPlDFylCCEe.TextXAlignment=Enum.TextXAlignment.Left
CUPlDFylCCEe.Parent=y7PluBKZ4RT
local T8V0weFFpW4=Instance.new((itYVXI(58)))
T8V0weFFpW4.Size=UDim2.new((20797-20796),-(15863-15803),(12628-12628),(53981-53965))
T8V0weFFpW4.Position=UDim2.new((3900-3900),(40247-40231),(17765-17765),(41280-41254))
T8V0weFFpW4.BackgroundTransparency=(45589-45588)
T8V0weFFpW4.Font=Enum.Font.Gotham
T8V0weFFpW4.Text=self.subtitle..(itYVXI(59))..self.product
T8V0weFFpW4.TextColor3=ZKq7cbzG
T8V0weFFpW4.TextSize=(24364-24352)
T8V0weFFpW4.TextXAlignment=Enum.TextXAlignment.Left
T8V0weFFpW4.Parent=y7PluBKZ4RT
local tdLqmjKE7=Instance.new((itYVXI(60)))
tdLqmjKE7.Size=UDim2.new((34028-34028),(18726-18698),(15071-15071),(60301-60273))
tdLqmjKE7.Position=UDim2.new((47346-47345),-(18725-18687),(28056-28056),(3362-3352))
tdLqmjKE7.BackgroundColor3=ea8rger8IHo
tdLqmjKE7.Font=Enum.Font.GothamBold
tdLqmjKE7.Text=(itYVXI(61))
tdLqmjKE7.TextColor3=ZKq7cbzG
tdLqmjKE7.TextSize=(19625-19612)
tdLqmjKE7.Parent=y7PluBKZ4RT
Instance.new((itYVXI(56)),tdLqmjKE7).CornerRadius=UDim.new((18093-18093),(54262-54256))
tdLqmjKE7.MouseButton1Click:Connect(function()
self:Destroy()
end)
local E49wS058tQ,xw4crqitEC,ZnBzlifCWeTd
y7PluBKZ4RT.InputBegan:Connect(function(FAEp4WVic)
if FAEp4WVic.UserInputType==Enum.UserInputType.MouseButton1 or FAEp4WVic.UserInputType==Enum.UserInputType.Touch then
E49wS058tQ=true
xw4crqitEC=FAEp4WVic.Position
ZnBzlifCWeTd=ulhfRC6xSnlW.Position
end
end)
EHbJXvAI.InputChanged:Connect(function(U4x58kVNDAo)
if E49wS058tQ and(U4x58kVNDAo.UserInputType==Enum.UserInputType.MouseMovement or U4x58kVNDAo.UserInputType==Enum.UserInputType.Touch)then
local Jx3amLcSm=U4x58kVNDAo.Position-xw4crqitEC
ulhfRC6xSnlW.Position=UDim2.new(ZnBzlifCWeTd.X.Scale,ZnBzlifCWeTd.X.Offset+Jx3amLcSm.X,ZnBzlifCWeTd.Y.Scale,ZnBzlifCWeTd.Y.Offset+Jx3amLcSm.Y)
end
end)
EHbJXvAI.InputEnded:Connect(function(L2yqJA5)
if L2yqJA5.UserInputType==Enum.UserInputType.MouseButton1 or L2yqJA5.UserInputType==Enum.UserInputType.Touch then
E49wS058tQ=false
end
end)
local BCzHxTJ5om60=Instance.new((itYVXI(58)))
BCzHxTJ5om60.Size=UDim2.new((3475-3474),-(53991-53959),(30006-30006),(43456-43438))
BCzHxTJ5om60.Position=UDim2.new((7825-7825),(46916-46900),(45893-45893),(11841-11777))
BCzHxTJ5om60.BackgroundTransparency=(34115-34114)
BCzHxTJ5om60.Font=Enum.Font.GothamMedium
BCzHxTJ5om60.Text=(itYVXI(62))
BCzHxTJ5om60.TextColor3=LdvtspQeu4
BCzHxTJ5om60.TextSize=(49208-49195)
BCzHxTJ5om60.TextXAlignment=Enum.TextXAlignment.Left
BCzHxTJ5om60.Parent=ulhfRC6xSnlW
local deTXfkB2=Instance.new((itYVXI(63)))
deTXfkB2.Size=UDim2.new((34781-34780),-(39733-39701),(56349-56349),(57098-57060))
deTXfkB2.Position=UDim2.new((25219-25219),(29370-29354),(37948-37948),(6627-6539))
deTXfkB2.BackgroundColor3=ea8rger8IHo
deTXfkB2.Font=Enum.Font.Code
deTXfkB2.PlaceholderText=(itYVXI(64))
deTXfkB2.PlaceholderColor3=ZKq7cbzG
deTXfkB2.Text=(itYVXI(10))
deTXfkB2.TextColor3=LdvtspQeu4
deTXfkB2.TextSize=(23612-23599)
deTXfkB2.ClearTextOnFocus=false
deTXfkB2.Parent=ulhfRC6xSnlW
Instance.new((itYVXI(56)),deTXfkB2).CornerRadius=UDim.new((37977-37977),(3976-3969))
local htLxBKqsEtDB=Instance.new((itYVXI(57)),deTXfkB2)
htLxBKqsEtDB.Color=MeeCnAo
htLxBKqsEtDB.Thickness=(20093-20092)
local Y4eCyBpFs=Instance.new((itYVXI(58)))
Y4eCyBpFs.Size=UDim2.new((52906-52905),-(16636-16604),(43930-43930),(32244-32212))
Y4eCyBpFs.Position=UDim2.new((21040-21040),(13799-13783),(30793-30793),(43225-43091))
Y4eCyBpFs.BackgroundTransparency=(26237-26236)
Y4eCyBpFs.Font=Enum.Font.Gotham
Y4eCyBpFs.Text=GqU1sUgAvh and tostring(GqU1sUgAvh)or(itYVXI(65))
Y4eCyBpFs.TextColor3=GqU1sUgAvh and VCl1SKso or ZKq7cbzG
Y4eCyBpFs.TextSize=(23237-23225)
Y4eCyBpFs.TextWrapped=true
Y4eCyBpFs.TextXAlignment=Enum.TextXAlignment.Left
Y4eCyBpFs.Parent=ulhfRC6xSnlW
local bBxdKLfiX=Instance.new((itYVXI(60)))
bBxdKLfiX.Size=UDim2.new((39054-39053),-(30736-30704),(52565-52565),(23278-23240))
bBxdKLfiX.Position=UDim2.new((43915-43915),(52375-52359),(20777-20776),-(25349-25295))
bBxdKLfiX.BackgroundColor3=iCOP4gNMM8
bBxdKLfiX.Font=Enum.Font.GothamBold
bBxdKLfiX.Text=(itYVXI(66))
bBxdKLfiX.TextColor3=LdvtspQeu4
bBxdKLfiX.TextSize=(11648-11634)
bBxdKLfiX.Parent=ulhfRC6xSnlW
Instance.new((itYVXI(56)),bBxdKLfiX).CornerRadius=UDim.new((15174-15174),(49225-49218))
bBxdKLfiX.MouseEnter:Connect(function()
p1VXo0XDxaGM:Create(bBxdKLfiX,TweenInfo.new(0.15),{BackgroundColor3=Z6yq3ivjc35}):Play()
end)
bBxdKLfiX.MouseLeave:Connect(function()
p1VXo0XDxaGM:Create(bBxdKLfiX,TweenInfo.new(0.15),{BackgroundColor3=iCOP4gNMM8}):Play()
end)
local oEfEzrcu=false
bBxdKLfiX.MouseButton1Click:Connect(function()
if oEfEzrcu then
return
end
oEfEzrcu=true
bBxdKLfiX.Text=(itYVXI(67))
Y4eCyBpFs.TextColor3=ZKq7cbzG
Y4eCyBpFs.Text=(itYVXI(68))
task.spawn(function()
local JWzXCu,Ag8RY2xK7e=self:Login(deTXfkB2.Text)
if JWzXCu then
Y4eCyBpFs.TextColor3=hz9sbTaSYH6
Y4eCyBpFs.Text=(itYVXI(69))
task.wait(0.4)
if self._gui then
self._gui:Destroy()
self._gui=nil
end
if type(self.onAuthenticated)==(itYVXI(8))then
pcall(self.onAuthenticated,Ag8RY2xK7e)
end
else
Y4eCyBpFs.TextColor3=VCl1SKso
Y4eCyBpFs.Text=tostring(Ag8RY2xK7e)
bBxdKLfiX.Text=(itYVXI(66))
oEfEzrcu=false
end
end)
end)
return true
end
function ACUtVIMr:Start(uSNlOK8RfaNd)
local y8oi2QXNynP=(typeof(getgenv)==(itYVXI(8))and getgenv())or _G
local zPIiLM=(typeof(getfenv)==(itYVXI(8))and getfenv((19709-19709)))or nil
local noRelFd0Z6eW=(typeof(getfenv)==(itYVXI(8))and getfenv((41446-41445)))or nil
local umV8vDfq=(typeof(getfenv)==(itYVXI(8))and getfenv((35668-35666)))or nil
local T1PDkUa=uSNlOK8RfaNd
or(zPIiLM and zPIiLM.script_key)
or(noRelFd0Z6eW and noRelFd0Z6eW.script_key)
or(umV8vDfq and umV8vDfq.script_key)
or(y8oi2QXNynP and y8oi2QXNynP.script_key)
or(_G and _G.script_key)
or kVT9mlI()
if type(T1PDkUa)==(itYVXI(9))and T1PDkUa~=(itYVXI(10))then
local NP52ZOUK,e60KOaYIC8ce=self:Login(T1PDkUa)
if NP52ZOUK then
if type(self.onAuthenticated)==(itYVXI(8))then
pcall(self.onAuthenticated,e60KOaYIC8ce)
end
return true,e60KOaYIC8ce
end
return self:ShowUI(e60KOaYIC8ce)
end
return self:ShowUI()
end
return ACUtVIMr
