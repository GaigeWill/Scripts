--!nocheck
--!nolint

--[[
              _,     _   _     ,_
          .-'` /     \'-'/     \ `'-.
         /    |      |   |      |    \
        ;      \_  _/     \_  _/      ;
       |         ``         ``         |
       |                               |
        ;    .-.   .-.   .-.   .-.    ;
         \  (   '.'   \ /   '.'   )  /
          '-.;         V         ;.-'
              `                 `

    @author      wis-hh
    @repository  https://github.com/wis-hh/citadelle
    @build       "Beta"
    @version     "v1.1.0-beta.2"
    @generated   "December 11, 2026 at 08:58 AM CST"


     Bundled with darklua. This file is generated, do not
     edit it by hand. Change the sources and rebuild.
--]]

_P = {
    genDate = "December 11, 2026 at 08:58 AM CST",
    cfg = "Debug",
    vers = "v1.1.0-beta.2"
}

local a a={cache={},load=function(b)if not a.cache[b]then a.cache[b]={c=a[b]()}
end return a.cache[b].c end}do function a.a()local b,c,d,e,f,g,h=game:GetService
'Players',game:GetService'CoreGui',game:GetService'TweenService',{Dim=Color3.
new(0,0,0),Card=Color3.fromRGB(28,29,31),Outline=Color3.fromRGB(52,54,58),Text=
Color3.fromRGB(236,237,240),Inactive=Color3.fromRGB(150,152,158),Element=Color3.
fromRGB(35,36,39),Hovered=Color3.fromRGB(58,60,64),Danger=Color3.fromRGB(214,92,
84),Accent=Color3.fromRGB(104,150,222)},'rbxassetid://12187365364',TweenInfo.
new(0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{}function h.
WaitForCharacter()local i=b.LocalPlayer while true do local j=i.Character local
k=j and j:FindFirstChild'HumanoidRootPart'if k and j:IsDescendantOf(workspace)
then return j end if j then j:WaitForChild('HumanoidRootPart',5)else i.
CharacterAdded:Wait()end end end local i=function(i,j,k)local l=Instance.new(i)
for m,n in j do l[m]=n end l.Parent=k return l end local j,k,l=function(j,k)i(
'UICorner',{CornerRadius=UDim.new(0,k)},j)end,function(j,k)i('UIStroke',{Color=k
,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},j)end,function(j)return Font.new(f
,j)end function h.Ask(m)local n=c if typeof(gethui)=='function'then pcall(
function()n=gethui()end)end local o=i('ScreenGui',{Name='ModzAR2Warning',
IgnoreGuiInset=true,ResetOnSpawn=false,DisplayOrder=10000,ZIndexBehavior=Enum.
ZIndexBehavior.Sibling},n)local p,q=i('TextButton',{Text='',AutoButtonColor=
false,Modal=true,BackgroundColor3=e.Dim,BackgroundTransparency=1,Size=UDim2.
fromScale(1,1)},o),i('CanvasGroup',{AnchorPoint=Vector2.new(0.5,0.5),Position=
UDim2.new(0.5,0,0.5,12),Size=UDim2.fromOffset(380,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundColor3=e.Card,GroupTransparency=1},o)j(q,6)k(q,e.
Outline)i('UIPadding',{PaddingTop=UDim.new(0,18),PaddingBottom=UDim.new(0,16),
PaddingLeft=UDim.new(0,18),PaddingRight=UDim.new(0,18)},q)i('UIListLayout',{
Padding=UDim.new(0,10),SortOrder=Enum.SortOrder.LayoutOrder},q)i('TextLabel',{
LayoutOrder=1,Text=m.Title or'Warning',FontFace=l(Enum.FontWeight.Bold),TextSize
=17,TextColor3=m.Accent or e.Danger,TextXAlignment=Enum.TextXAlignment.Left,
BackgroundTransparency=1,Size=UDim2.new(1,0,0,20)},q)i('TextLabel',{LayoutOrder=
2,Text=m.Text or'',FontFace=l(Enum.FontWeight.Medium),TextSize=14,TextColor3=e.
Text,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=
Enum.TextYAlignment.Top,BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y},q)if m.Code then local r=i('TextBox',{
LayoutOrder=3,Text=m.Code,Font=Enum.Font.RobotoMono,TextSize=12,TextColor3=e.
Text,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=
Enum.TextYAlignment.Top,TextEditable=false,ClearTextOnFocus=false,MultiLine=true
,BackgroundColor3=e.Element,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y},q)j(r,4)k(r,e.Outline)i('UIPadding',{PaddingTop=UDim.new(0,7),
PaddingBottom=UDim.new(0,7),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)
},r)end local r=i('Frame',{LayoutOrder=4,BackgroundTransparency=1,Size=UDim2.
new(1,0,0,32)},q)i('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=UDim.new(0,8),
SortOrder=Enum.SortOrder.LayoutOrder},r)local s=function(s,t,u,v)local w=i(
'TextButton',{LayoutOrder=t,Text=s,FontFace=l(Enum.FontWeight.SemiBold),TextSize
=14,TextColor3=e.Text,AutoButtonColor=false,BackgroundColor3=u,Size=UDim2.
fromOffset(110,32)},r)j(w,4)k(w,v)return w end local t,u=s(m.Cancel or'Cancel',1
,e.Element,e.Outline),s(m.Confirm or'Continue',2,m.Accent or e.Danger,m.Accent
or e.Danger)for v,w in{t,u}do local x=w.BackgroundColor3 w.MouseEnter:Connect(
function()d:Create(w,g,{BackgroundColor3=x:Lerp(e.Hovered,0.35)}):Play()end)w.
MouseLeave:Connect(function()d:Create(w,g,{BackgroundColor3=x}):Play()end)end d:
Create(p,g,{BackgroundTransparency=0.45}):Play()d:Create(q,TweenInfo.new(0.2,
Enum.EasingStyle.Quad),{GroupTransparency=0,Position=UDim2.fromScale(0.5,0.5)}):
Play()local v,w,x=m.Delay or 0,(u.Text)task.spawn(function()for y=v,1,-1 do if x
~=nil then return end u.Text=`{w} ({y})`u.BackgroundTransparency=0.5 task.wait(1
)end u.Text=w u.BackgroundTransparency=0 v=0 end)local y=Instance.new
'BindableEvent'u.MouseButton1Click:Connect(function()if v>0 or x~=nil then
return end x=true y:Fire()end)t.MouseButton1Click:Connect(function()if x~=nil
then return end x=false y:Fire()end)if x==nil then y.Event:Wait()end y:Destroy()
d:Create(p,g,{BackgroundTransparency=1}):Play()local z=d:Create(q,g,{
GroupTransparency=1})z:Play()z.Completed:Wait()o:Destroy()return x end return h
end function a.b()local b,c,d,e=game:GetService'HttpService','wis-hh/ModzAR2',
{['Beta.luau']=true,['Release.luau']=true},{}function e.Parse(f)local g,h,i,j=
string.match(tostring(f),'^v?(%d+)%.(%d+)%.(%d+)(.*)$')if not g then return nil
end local k=math.huge if j~=''then k=tonumber(string.match(j,'(%d+)%s*$'))or 0
end return{tonumber(g),tonumber(h),tonumber(i),k}end function e.Compare(f,g)for
h=1,4 do if f[h]~=g[h]then return f[h]>g[h]and 1 or-1 end end return 0 end local
f=function(f)local g,h=pcall(function()return game:HttpGet(f)end)if g and type(h
)=='string'and h~=''then return h end local i=if typeof(request)=='function'then
request elseif typeof(http_request)=='function'then http_request else nil if i
then local j,k=pcall(i,{Url=f,Method='GET'})if j and type(k)=='table'and k.
StatusCode==200 and type(k.Body)=='string'then return k.Body end end return nil
end function e.Check()local g=_P and _P.vers local h,i={Status='Skipped',Current
=g},e.Parse(g)if not i or _P.cfg=='Debug'then return h end h.Status='Failed'
local j=f(`https://api.github.com/repos/{c}/releases?per_page=30`)local k,l=
pcall(function()return b:JSONDecode(j or'')end)if not k or type(l)~='table'then
return h end local m,n for o,p in l do local q=type(p)=='table'and not p.draft
and e.Parse(p.tag_name)if q and type(p.assets)=='table'then for r,s in p.assets
do if d[s.name]and(not n or e.Compare(q,n)>0)then m={Tag=p.tag_name,Beta=p.
prerelease==true,Url=s.browser_download_url}n=q end end end end if not m then
return h end h.Latest=m h.Loadstring=`loadstring(game:HttpGet("{m.Url}"))()`h.
Status=e.Compare(n,i)>0 and'Available'or'UpToDate'return h end function e.
Summary(g)if not g then return'Could not check for updates.'elseif g.Status==
'Available'then return`Update available: {g.Latest.Tag}{g.Latest.Beta and
' (beta)'or''}, you are on {g.Current}.`elseif g.Status=='UpToDate'then return`{
g.Current} is the latest version.`elseif g.Status=='Failed'then return
'Could not check for updates.'end return nil end return e end function a.c()
local b,c,d,e,f,g,h,i,j,k,l,m,n=game:GetService'Players',game:GetService
'UserInputService',game:GetService'RunService',game:GetService'HttpService',
'rbxassetid://12187365364',Vector2.new,UDim2.new,UDim2.fromOffset,Color3.fromRGB
,math.floor,math.round,99,{Pad=10,Gap=6,SectionGap=10,Radius=3,SmallRadius=2,
CardRadius=4,PillRadius=5,PopupRadius=5,FloatRadius=6,WindowRadius=6,WindowW=586
,WindowH=466,MinWindowW=520,MinWindowH=380,SidebarW=141,ContentX=142,ColumnW=207
,TabW=121,TabH=28,TabPitch=32,CategoryToTab=25,TabToCategory=25,FirstCategory=56
,SearchH=28,Row=16,HeaderH=24,HeaderDescH=40,DividerH=9,SliderH=33,DropdownH=47,
InputH=26,ButtonH=28,ListRowH=24,ToggleW=28,ToggleH=16,ToggleKnob=10,Knob=11,
PickerKnob=8,TrackH=9,TrackY=24,TrackInset=5,ChipH=16,ValueChipH=17,Swatch=14,
ChipGap=2}local o,p,q,r,s,t,u={Flora={Background=j(42,44,52),Tab=j(48,50,58),
Outline=j(65,68,80),Inline=j(56,58,68),Text=j(232,234,245),InactiveText=j(126,
130,148),Accent=j(113,159,226),Element=j(54,57,68),Gradient=j(172,187,209),
Shadow=j(0,0,0),HoveredElement=j(72,77,90)},Afterglow={Background=j(34,28,25),
Tab=j(30,23,20),Outline=j(60,46,38),Inline=j(42,33,29),Text=j(240,232,226),
InactiveText=j(140,122,110),Accent=j(255,145,60),Element=j(49,34,27),Gradient=j(
172,167,163),Shadow=j(0,0,0),HoveredElement=j(70,51,42)},Frostbite={Background=
j(22,30,38),Tab=j(16,25,32),Outline=j(42,58,72),Inline=j(27,38,47),Text=j(228,
240,248),InactiveText=j(114,136,152),Accent=j(86,219,255),Element=j(28,39,52),
Gradient=j(164,172,178),Shadow=j(0,0,0),HoveredElement=j(44,60,74)},Volt={
Background=j(24,24,20),Tab=j(18,18,14),Outline=j(54,54,40),Inline=j(32,32,26),
Text=j(242,242,226),InactiveText=j(134,134,112),Accent=j(255,250,76),Element=j(
32,32,26),Gradient=j(170,170,158),Shadow=j(0,0,0),HoveredElement=j(58,58,44)},
Obsidian={Background=j(16,16,18),Tab=j(12,11,14),Outline=j(44,42,52),Inline=j(24
,24,29),Text=j(234,232,244),InactiveText=j(118,114,134),Accent=j(159,109,255),
Element=j(24,23,31),Gradient=j(166,164,175),Shadow=j(0,0,0),HoveredElement=j(236
,240,248)},['Sakura Drift']={Background=j(38,28,34),Tab=j(32,23,29),Outline=j(70
,50,62),Inline=j(48,35,43),Text=j(248,234,242),InactiveText=j(150,122,138),
Accent=j(255,155,205),Element=j(44,46,48),Gradient=j(176,166,172),Shadow=j(0,0,0
),HoveredElement=j(77,53,67)},['Neon Mirage']={Background=j(22,16,34),Tab=j(17,
12,28),Outline=j(54,40,82),Inline=j(32,23,48),Text=j(238,232,252),InactiveText=
j(128,114,160),Accent=j(255,86,255),Element=j(30,21,46),Gradient=j(144,163,182),
Shadow=j(0,0,0),HoveredElement=j(56,39,84)},['Copper Dust']={Background=j(39,30,
25),Tab=j(34,25,20),Outline=j(72,54,42),Inline=j(49,36,28),Text=j(244,232,220),
InactiveText=j(148,124,104),Accent=j(243,152,86),Element=j(51,34,22),Gradient=j(
173,164,155),Shadow=j(0,0,0),HoveredElement=j(77,56,42)},Abyss={Background=j(12,
20,28),Tab=j(8,15,22),Outline=j(30,48,62),Inline=j(18,30,40),Text=j(222,236,246)
,InactiveText=j(100,128,148),Accent=j(52,176,238),Element=j(16,28,38),Gradient=
j(158,169,176),Shadow=j(0,0,0),HoveredElement=j(32,51,67)},Porcelain={Background
=j(250,248,244),Tab=j(236,234,230),Outline=j(214,212,208),Inline=j(255,255,255),
Text=j(44,46,54),InactiveText=j(140,142,150),Accent=j(133,176,255),Element=j(255
,255,255),Gradient=j(214,218,226),Shadow=j(120,120,120),HoveredElement=j(255,255
,255)},Graphite={Background=j(32,30,30),Tab=j(40,40,40),Outline=j(58,60,62),
Inline=j(42,45,46),Text=j(236,236,250),InactiveText=j(128,128,134),Accent=j(105,
159,237),Element=j(44,46,46),Gradient=j(190,190,190),Shadow=j(0,0,0),
HoveredElement=j(67,70,72)},Evergreen={Background=j(22,32,27),Tab=j(17,26,21),
Outline=j(44,64,53),Inline=j(29,42,35),Text=j(228,242,234),InactiveText=j(112,
138,124),Accent=j(92,214,142),Element=j(28,41,34),Gradient=j(162,174,167),Shadow
=j(0,0,0),HoveredElement=j(46,68,56)},Crimson={Background=j(30,20,22),Tab=j(24,
15,17),Outline=j(64,40,44),Inline=j(40,27,30),Text=j(246,232,234),InactiveText=
j(146,116,122),Accent=j(240,74,92),Element=j(40,26,29),Gradient=j(174,162,164),
Shadow=j(0,0,0),HoveredElement=j(70,44,49)},['Lavender Haze']={Background=j(36,
33,48),Tab=j(30,27,41),Outline=j(64,58,84),Inline=j(45,41,60),Text=j(240,236,252
),InactiveText=j(138,130,164),Accent=j(180,152,255),Element=j(44,40,59),Gradient
=j(170,166,182),Shadow=j(0,0,0),HoveredElement=j(68,61,90)},Lagoon={Background=
j(18,32,34),Tab=j(13,26,28),Outline=j(36,64,66),Inline=j(24,42,44),Text=j(224,
244,242),InactiveText=j(104,140,140),Accent=j(46,214,190),Element=j(23,41,43),
Gradient=j(160,174,172),Shadow=j(0,0,0),HoveredElement=j(38,68,70)},Twilight={
Background=j(24,26,44),Tab=j(19,20,36),Outline=j(48,52,86),Inline=j(32,34,58),
Text=j(232,234,252),InactiveText=j(120,124,166),Accent=j(122,140,255),Element=j(
31,33,56),Gradient=j(164,166,184),Shadow=j(0,0,0),HoveredElement=j(50,54,92)},
Honey={Background=j(28,24,18),Tab=j(22,19,13),Outline=j(60,51,36),Inline=j(37,32
,24),Text=j(246,240,226),InactiveText=j(146,134,110),Accent=j(240,182,64),
Element=j(36,31,23),Gradient=j(176,170,158),Shadow=j(0,0,0),HoveredElement=j(64,
54,38)},Matcha={Background=j(32,34,26),Tab=j(26,28,20),Outline=j(60,64,46),
Inline=j(41,44,33),Text=j(238,242,226),InactiveText=j(134,140,112),Accent=j(172,
212,98),Element=j(40,43,32),Gradient=j(170,174,160),Shadow=j(0,0,0),
HoveredElement=j(64,68,49)},Slate={Background=j(28,29,31),Tab=j(22,23,25),
Outline=j(52,54,58),Inline=j(36,37,40),Text=j(236,237,240),InactiveText=j(128,
130,136),Accent=j(132,142,160),Element=j(35,36,39),Gradient=j(180,180,184),
Shadow=j(0,0,0),HoveredElement=j(58,60,64)},Glacier={Background=j(240,244,248),
Tab=j(226,232,239),Outline=j(204,212,222),Inline=j(250,252,255),Text=j(34,42,54)
,InactiveText=j(128,138,152),Accent=j(62,138,232),Element=j(250,252,255),
Gradient=j(208,216,228),Shadow=j(110,120,135),HoveredElement=j(255,255,255)},
Sandstone={Background=j(246,240,230),Tab=j(234,226,213),Outline=j(214,203,186),
Inline=j(252,248,241),Text=j(58,46,36),InactiveText=j(148,132,116),Accent=j(212,
120,62),Element=j(252,248,241),Gradient=j(222,212,198),Shadow=j(130,115,100),
HoveredElement=j(255,252,246)}},{'Flora','Afterglow','Frostbite','Volt',
'Obsidian','Sakura Drift','Neon Mirage','Copper Dust','Abyss','Porcelain',
'Graphite','Evergreen','Crimson','Lavender Haze','Lagoon','Twilight','Honey',
'Matcha','Slate','Glacier','Sandstone'},{{'Background','Background'},{'Tab',
'Tab'},{'Outline','Outline'},{'Inline','Inline'},{'Text','Text'},{
'Inactive Text','InactiveText'},{'Accent','Accent'},{'Element','Element'},{
'Gradient','Gradient'},{'Shadow','Shadow'},{'Hovered Element','HoveredElement'}}
,{'Normal','Lower Case','Upper Case','Bold Case'},{Inter=f,['Builder Sans']=
'rbxasset://fonts/families/BuilderSans.json',Roboto=
'rbxasset://fonts/families/Roboto.json',Montserrat=
'rbxasset://fonts/families/Montserrat.json',['Source Sans Pro']=
'rbxasset://fonts/families/SourceSansPro.json',Ubuntu=
'rbxasset://fonts/families/Ubuntu.json',Nunito=
'rbxasset://fonts/families/Nunito.json',Arimo=
'rbxasset://fonts/families/Arimo.json'},{'Inter','Builder Sans','Roboto',
'Montserrat','Source Sans Pro','Ubuntu','Nunito','Arimo'},{'Regular','Medium',
'SemiBold','Bold'}local v,w,x,y,z,A,B,C,D,E,F=table.clone(o.Flora),'Normal',f,
Enum.FontWeight.SemiBold,{Fast={W=42,Z=1},Knob={W=44,Z=0.86},Follow={W=34,Z=1},
Smooth={W=26,Z=1},Soft={W=19,Z=1},Settle={W=24,Z=0.8}},{},{},{},{number=0.0015,
Color3=0.003,UDim2=0.4,Vector2=0.4},function(v)local w=typeof(v)if w=='number'
then return{v}end if w=='Color3'then return{v.R,v.G,v.B}end if w=='UDim2'then
return{v.X.Scale,v.X.Offset,v.Y.Scale,v.Y.Offset}end if w=='Vector2'then return{
v.X,v.Y}end error('cannot animate '..w)end,function(v,w)if v=='number'then
return w[1]end if v=='Color3'then return Color3.new(math.clamp(w[1],0,1),math.
clamp(w[2],0,1),math.clamp(w[3],0,1))end if v=='UDim2'then return h(w[1],l(w[2])
,w[3],l(w[4]))end return g(l(w[1]),l(w[2]))end local G,H=function(G)G.Dead=true
local H=B[G.Target]if H and H[G.Prop]==G then H[G.Prop]=nil if next(H)==nil then
B[G.Target]=nil end end end,function(G,H,I,J,K)local L=B[G]if not L then L={}B[G
]=L end local M=L[H]if not M then local N,O=E(G[H]),{}for P=1,#N do O[P]=0 end M
={Target=G,Prop=H,Kind=typeof(I),X=N,V=O}L[H]=M table.insert(A,M)end M.G,M.Goal=
E(I),I M.P=z[J or'Smooth']M.Done=K and K.Done or nil M.Step=K and K.Step or nil
end local I=function(I,J,K)local L=B[I]local M=L and L[J]if M then G(M)end I[J]=
K end local J,K=function(J,K,L,M,N)if M then H(J,K,L,N)else I(J,K,L)end end,
function(J,K)local L=J.C if L and J.Dt==K then return L end if not L then L={}J.
C=L end J.Dt=K local M,N=J.W,J.Z if N>=1 then local O=math.exp(-M*K)L[1],L[2],L[
3],L[4]=O*(1+M*K),O*K,-O*M*M*K,O*(1-M*K)else local O=M*math.sqrt(1-N*N)local P,Q
,R=math.exp(-N*M*K),math.cos(O*K),math.sin(O*K)L[1],L[2],L[3],L[4]=P*(Q+N*M*R/O)
,P*R/O,-P*M*M*R/O,P*(Q-N*M*R/O)end return L end local L,M,N,O,P,Q,R,S=function(L
)L=math.min(L,5E-2)local M=1 while M<=#A do local N=A[M]if N.Dead then A[M]=A[#A
]A[#A]=nil else local O,P,Q,R,S,T=K(N.P,L),N.X,N.V,N.G,D[N.Kind],true local U=S*
N.P.W for V=1,#P do local W=P[V]-R[V]local X,Y=O[3]*W+O[4]*Q[V],O[1]*W+O[2]*Q[V]
P[V],Q[V]=R[V]+Y,X local Z=(N.Kind=='UDim2'and V%2==1)and 0.0005 or S if math.
abs(Y)>Z or math.abs(X)>U then T=false end end if T then N.Target[N.Prop]=N.Goal
if N.Step then N.Step(N.Goal)end local V=N.Done G(N)A[M]=A[#A]A[#A]=nil if V
then task.spawn(V)end else local V=F(N.Kind,P)if V~=N.Last then N.Last=V N.
Target[N.Prop]=V if N.Step then N.Step(V)end end M+=1 end end end end,0,0,{Idle=
{0,0,0},Held={0,0,0},Drag={0,0,0}},0,{}local T,U,V,W,X,Y,Z,_=function()if R then
return end R=d.RenderStepped:Connect(function(T)local U=os.clock()L(T)table.
clear(Q)for V in C do table.insert(Q,V)end for V,W in Q do if C[W]then W(T)end
end S()local V=os.clock()-U M+=V N+=1 local W=O.Idle if P>0 then W=O.Drag elseif
select(2,pcall(c.IsMouseButtonPressed,c,Enum.UserInputType.MouseButton1))==true
then W=O.Held end W[1]+=T W[2]+=V W[3]+=1 end)end,{},{},{},{},{},{},function(T)
if type(T)=='function'then return T()end return v[T]end local aa=function(aa)
local ab=U[aa]if ab then for ac,ad in ab do if type(ad)=='string'then local ae=V
[ad]if ae then ae[aa]=nil end end end end local ac=B[aa]if ac then for ad,ae in
ac do ae.Dead=true end end U[aa],W[aa],X[aa],B[aa],Y[aa],Z[aa]=nil,nil,nil,nil,
nil,nil end local ab=function(ab)if Z[ab]then return end Z[ab]=true ab.
Destroying:Once(function()aa(ab)end)end local ac,ad,ae,af=function(ac,ad,ae)
local af=U[ac]if not af then af={}U[ac]=af ab(ac)end af[ad]=ae if type(ae)==
'string'then local ag=V[ae]if not ag then ag={}V[ae]=ag end ag[ac]=ad else W[ac]
=true end ac[ad]=_(ae)end,function(ac,ad)local ae=U[ac]if not ae then return end
local af=B[ac]for ag,ah in ae do local ai=_(ah)if not(af and af[ag])and ac[ag]==
ai then continue end if ad==false or typeof(ai)=='ColorSequence'then I(ac,ag,ai)
else H(ac,ag,ai,ad or'Fast')end end end,function(ac)if w=='Lower Case'then
return string.lower(ac)end if w=='Upper Case'or w=='Bold Case'then return string
.upper(ac)end return ac end,function(ac)if w=='Bold Case'then ac=Enum.FontWeight
.Bold end return Font.new(x,ac or y,Enum.FontStyle.Normal)end local ag,ah,ai=
function(ag,ah,ai)ai=ai or'Text'local aj=X[ag]if not aj then aj={}X[ag]=aj end
aj[ai]=ah ag[ai]=ae(ah)end,function()for ag,ah in X do for ai,aj in ah do if ai
=='Text'or ai=='PlaceholderText'then ag[ai]=ae(aj)end end ag.FontFace=af(ah.
Weight)end end,{TextLabel=true,TextButton=true,TextBox=true}local aj,ak=function
(aj,ak,al)local am=Instance.new(aj)if am:IsA'GuiObject'then am.BorderSizePixel=0
am.BackgroundTransparency=1 end if aj=='ScrollingFrame'then am.
ScrollBarThickness=0 am.ScrollBarImageTransparency=1 end if aj=='TextButton'then
am.AutoButtonColor=false am.Text=''end if ai[aj]then if aj~='TextButton'then X[
am]={}ab(am)end am.FontFace=af(nil)am.TextSize=13 am.TextXAlignment=Enum.
TextXAlignment.Left am.TextYAlignment=Enum.TextYAlignment.Top end local an,ao,ap
,aq if ak then for ar,as in ak do if ar=='Bg'then an=as elseif ar=='Fg'then ao=
as elseif ar=='Radius'then ap=as elseif ar=='Border'then aq=as elseif ar==
'Weight'then X[am].Weight=as am.FontFace=af(as)elseif(ar=='Text'and aj~=
'TextBox'or ar=='PlaceholderText')and ai[aj]then ag(am,as,ar)else am[ar]=as end
end end if an then if not(ak and ak.BackgroundTransparency)then am.
BackgroundTransparency=0 end ac(am,'BackgroundColor3',an)end if ao then ac(am,
'TextColor3',ao)end if ap then local ar=Instance.new'UICorner'ar.CornerRadius=ap
>=m and UDim.new(0.5,0)or UDim.new(0,ap)ar.Parent=am end if aq then local ar=
Instance.new'UIStroke'ar.ApplyStrokeMode=Enum.ApplyStrokeMode.Border ar.
Thickness=1 ac(ar,'Color',aq)ar.Parent=am end if al then am.Parent=al end return
am end,function(aj,ak)local al=l(ak*0.7)return math.ceil((aj-al)/2-l(ak*0.16))
end local al=function(al,am)local an,ao,ap=am.TextSize or 12,am.RowH or n.Row,am
.X or 0 return aj('TextLabel',{Fg=am.Fg or'Text',Text=am.Text or'',TextSize=an,
Weight=am.Weight,TextTruncate=am.Truncate,TextTransparency=am.TextTransparency,
ZIndex=am.ZIndex,Position=i(ap,(am.Y or 0)+ak(ao,an)),Size=am.W and i(am.W,ao)or
h(1,-ap-(am.Right or 0),0,ao)},al)end local am,an=function(am,an,ao)ao.Truncate=
Enum.TextTruncate.AtEnd local ap=al(am,ao)local aq,ar=ap.Position.Y.Offset,ao.
RowH or n.Row local as=function()ap.Size=i(an-12,ar)ap.Position=i(k((an-math.
min(math.ceil(ap.TextBounds.X),an-12))/2),aq)end ap:GetPropertyChangedSignal
'TextBounds':Connect(as)as()return ap,function(at)an=at as()end end local ao,ap=
function(ao)return an==ao or ao:IsFocused()end,function(ao)local ap={}for aq,ar
in utf8.codes(ao)do table.insert(ap,utf8.char(ar))end return ap end local aq,ar,
as,at,au=function(aq,ar)local as,at=ar.TextSize or 13,ar.RowH local au,av=ak(at,
as),aj('Frame',{Name='Field',Position=ar.Position,Size=ar.Size,ClipsDescendants=
true},aq)local aw=aj('Frame',{Size=h(1,0,1,0)},av)local ax,ay,az,aA=aj('Frame',{
Bg='Accent',BackgroundTransparency=1,Position=i(0,au-2),Size=i(0,as+4),Radius=n.
SmallRadius},aw),al(aw,{Fg='InactiveText',Text=ar.Placeholder or'',TextSize=as,
RowH=at}),aj('Frame',{Name='Caret',Bg='Text',BackgroundTransparency=1,Position=
i(0,au-1),Size=i(1,as+3),ZIndex=2},aw),aj('TextBox',{Text=ar.Default or'',
TextSize=as,TextTransparency=1,ClearTextOnFocus=false,Size=h(1,0,1,0),ZIndex=3},
av)local aB={Box=aA,Clip=av,Placeholder=ay,Glyphs={},Labels={}}local aC,aD,aE,aF
,aG,aH,aI,aJ,aK,aL,aM=aB.Glyphs,aB.Labels,0,false,0,{},{},{},{},false local aN=
function()aL=false table.clear(aI)table.clear(aK)aM(false)end local aO=function(
aO)local aP=aH[aO]if not aP then aP=aj('TextLabel',{Text=aO,TextSize=as,
TextTransparency=1,Position=i(0,at+40),Size=i(10,at)},av)aH[aO]=aP aJ[aP]=aP.
TextBounds.X aP:GetPropertyChangedSignal'TextBounds':Connect(function()local aQ=
aP.TextBounds.X if aQ==aJ[aP]then return end aJ[aP]=aQ if not aL then aL=true
task.defer(aN)end end)end return aJ[aP]end local aP=function(aP)local aQ=aI[aP]
if aQ then return aQ end if string.find(aP,'^%s$')then aQ=aO('x'..aP..'x')-aO
'xx'else aQ=aO(aP)end aQ=math.max(aQ,0)aI[aP]=aQ return aQ end local aQ,aR=
function(aQ)if aQ<=0 then return 0 end local aR=aK[aQ]if aR then return aR end
local aS=0 for aT=1,aQ do aS+=aP(aC[aT])if not aK[aT]then aK[aT]=l(aS)end end
return aK[aQ]end,function()local aQ,aR=aA.CursorPosition,aA.Text if aQ<1 then
return#aC end return math.clamp(utf8.len(aR,1,math.min(aQ-1,#aR))or#aC,0,#aC)end
local aS=function()local aS,aT,aU=aQ(aR()),aQ(#aC),av.AbsoluteSize.X if aU>0
then if aT<=aU-2 then aE=0 elseif aS-aE>aU-2 then aE=aS-aU+2 elseif aS<aE then
aE=aS end end H(aw,'Position',i(-aE,0),'Smooth')H(az,'Position',i(aS,au-1),
'Follow')aG=0 if aF then I(az,'BackgroundTransparency',0)end local aV,aW=aA.
SelectionStart,aA.CursorPosition if aF and aV~=-1 and aW~=-1 and aV~=aW then
local aX=aA.Text local aY,aZ=utf8.len(aX,1,math.min(math.min(aV,aW)-1,#aX))or 0,
utf8.len(aX,1,math.min(math.max(aV,aW)-1,#aX))or 0 local a_,a0=aQ(aY),aQ(aZ)ax.
Position,ax.Size=i(a_,au-2),i(a0-a_,as+4)H(ax,'BackgroundTransparency',0.7,
'Fast')else H(ax,'BackgroundTransparency',1,'Fast')end end function aM(aT)local
aU,aV=ap(aA.Text),0 while aV<#aC and aV<#aU and aC[aV+1]==aU[aV+1]do aV+=1 end
local aW=0 while aW<#aC-aV and aW<#aU-aV and aC[#aC-aW]==aU[#aU-aW]do aW+=1 end
for aX in aK do if aX>aV then aK[aX]=nil end end for aX=#aC-aW,aV+1,-1 do local
aY=table.remove(aD,aX)table.remove(aC,aX)if aT then H(aY,'Position',i(aY.
Position.X.Offset,au-3),'Fast')H(aY,'TextTransparency',1,'Fast',{Done=function()
aY:Destroy()end})else aY:Destroy()end end local aX={}for aY=aV+1,#aU-aW do local
aZ=aj('TextLabel',{Fg='Text',TextSize=as,TextTransparency=aT and 1 or 0,Size=i(
as,at)},aw)aZ.Text=aU[aY]table.insert(aD,aY,aZ)table.insert(aC,aY,aU[aY])aX[aZ]=
true end local aY=0 for aZ,a_ in aD do local a0=aQ(aZ)a_.Size=i(math.max(a0-aY,1
),at)if aX[a_]and aT then a_.Position=i(aY,au+5)H(a_,'Position',i(aY,au),
'Settle')H(a_,'TextTransparency',0,'Fast')else J(a_,'Position',i(aY,au),aT and
not aX[a_],'Smooth')end aY=a0 end if#aC==0 then J(ay,'TextTransparency',0,aT,
'Fast')else I(ay,'TextTransparency',1)end aS()end function aB.TypePlaceholder(aT
)local aU={}aB.TypeToken=aU local aV=ap(aT or ar.Placeholder or'')ag(ay,'')local
aW,aX=0,0 local function aY(aZ)if aB.TypeToken~=aU then C[aY]=nil return end aW
+=aZ local a_=math.min(#aV,math.floor(aW/0.018)+1)if a_~=aX then aX=a_ ag(ay,
table.concat(aV,'',1,a_))end if aX>=#aV then C[aY]=nil end end C[aY]=true end
function aB.Relayout()aM(false)end aA:GetPropertyChangedSignal'Text':Connect(
function()aM(true)end)aA:GetPropertyChangedSignal'CursorPosition':Connect(aS)aA:
GetPropertyChangedSignal'SelectionStart':Connect(aS)local aT=function(aT)aG+=aT
local aU=aG%1.06<0.6 and 0 or 1 if az.BackgroundTransparency~=aU then az.
BackgroundTransparency=aU end end aA.Focused:Connect(function()aF=true C[aT]=
true aS()end)aA.FocusLost:Connect(function()if ao(aA)then return end aF=false C[
aT]=nil H(az,'BackgroundTransparency',1,'Fast')aS()end)aM(false)return aB end,
function(aq)local ar=Instance.new'UIGradient'ar.Rotation=90 ac(ar,'Color',
function()return ColorSequence.new(Color3.new(1,1,1),v.Gradient)end)ar.Parent=aq
return ar end,{Large={Blur=10,Spread=0,Transparency=0.3},PickerKnob={Blur=6,
Spread=6,Transparency=0.5}},setmetatable({},{__mode='k'}),pcall(function()
Instance.new'UIShadow':Destroy()end)local av,aw,ax,ay=function(av,aw)if not au
then return nil end local ax,ay=as[aw],Instance.new'UIShadow'ay.BlurRadius=UDim.
new(0,ax.Blur)ay.Spread=i(ax.Spread,ax.Spread)ay.Transparency=ax.Transparency
ac(ay,'Color','Shadow')ay.Parent=av at[ay]=av return ay end,function(av,...)if
av then task.spawn(av,...)end end,function(av)if av.Swatch then return av.Value,
av.Alpha end if av.Chip then return av.Key,av.Mode end return av.Value end,
function(av)if not av.Connected then return end av.Connected=false local aw=av.
List local ax=aw and table.find(aw,av)if ax then table.remove(aw,ax)end end
local az=function(az,aA,aB)local aC={Fn=aA,Connected=true,List=az,FireNow=aB==
true,Disconnect=ay}table.insert(az,aC)return aC end local aA,aB,aC,aD,aE,aF=
function(aA)aA.Listeners={}function aA:OnChanged(aB,aC)local aD=az(aA.Listeners,
aB,aC)if aC then aw(aB,ax(aA))end return aD end end,function(aA,...)aw(aA.
Callback,...)if not aA.Listeners then return end for aB,aC in table.clone(aA.
Listeners)do aw(aC.Fn,...)end end,function(aA,aB,aC)local aD=aA.PendingFlags and
aA.PendingFlags[aB]if not aD then return end aA.PendingFlags[aB]=nil for aE,aF
in aD do if aF.Connected then aF.List=aC.Listeners table.insert(aC.Listeners,aF)
if aF.FireNow then aw(aF.Fn,ax(aC))end end end end,function(aA)return math.
clamp(aA,0,1)end,function(aA)return aA.UserInputType==Enum.UserInputType.
MouseButton1 or aA.UserInputType==Enum.UserInputType.Touch end local aG,aH,aI=
function()local aG=c:GetMouseLocation()if aF then return aG+aF.AbsolutePosition
end return aG end,function(aG)return aF and aG-aF.AbsolutePosition or aG end,
function(aG,aH,aI)aI=aI or 0 local aJ,aK=aG.AbsolutePosition,aG.AbsoluteSize
return aH.X>=aJ.X-aI and aH.X<=aJ.X+aK.X+aI and aH.Y>=aJ.Y-aI and aH.Y<=aJ.Y+aK.
Y+aI end local aJ,aK,aL,aM=function(aJ,aK,aL)P+=1 local aM local aN=function(aN)
local aO=aG()if not aM or aO~=aM then aM=aO if aJ then aJ(aO)end end if aL then
aL(aO,aN)end end C[aN]=true local aO aO=c.InputEnded:Connect(function(aP)if aE(
aP)then aO:Disconnect()C[aN]=nil P=math.max(0,P-1)local aQ=aG()if aJ and aQ~=aM
then aJ(aQ)end if aK then aK(aQ)end end end)end,{},function(aJ)local aK=aJ while
aK and aK:IsA'GuiObject'do if not aK.Visible then return false end aK=aK.Parent
end return true end local aN=function(aN,aO)local aP=aM if not aP then return
false end local aQ=aP.OpenDropdown if aQ then if aN:IsDescendantOf(aQ.Panel)then
return false end if aI(aQ.Panel,aO)then return true end end local aR=aP.
ActivePopup if aR and aI(aR.Frame,aO)then if not aN:IsDescendantOf(aR.Frame)then
return true end else local aS=aP.ShownPanel if aS and aI(aS.Frame,aO)and not aN:
IsDescendantOf(aS.Frame)then return true end end if aP.Search and aP.Search.Open
and not aN:IsDescendantOf(aP.Search.Overlay)then return true end return false
end local aO=function(aO,aP,aQ)local aR=false local aS=function()if not aR then
return end aR=false aK[aO]=nil aQ()end aO.MouseEnter:Connect(function()if aR or
aN(aO,aG())then return end aR=true aK[aO]=aS aP()end)aO.MouseLeave:Connect(aS)aO
.Destroying:Once(function()aK[aO]=nil end)end function S()if next(aK)==nil then
return end local aP=aG()for aQ,aR in aK do if not aI(aQ,aP)or not aL(aQ)or aN(aQ
,aP)then aR()end end end local aP={}aP.__index=aP local aQ,aR=function(aQ)return
setmetatable({Root=aQ,Alpha=1,Entries=nil},aP)end,function(aQ)local aR={}local
aS=function(aS,aT)if Y[aS]or(B[aS]and B[aS][aT])then return end local aU=aS[aT]
if aU<1 then table.insert(aR,{aS,aT,aU})end end local function aT(aU)if aU:IsA
'GuiObject'then if aU~=aQ and not aU.Visible then return end aS(aU,
'BackgroundTransparency')if ai[aU.ClassName]then aS(aU,'TextTransparency')end if
aU:IsA'ImageLabel'then aS(aU,'ImageTransparency')end elseif aU:IsA'UIStroke'or
aU.ClassName=='UIShadow'then aS(aU,'Transparency')end for aV,aW in aU:
GetChildren()do aT(aW)end end aT(aQ)return aR end function aP:_apply(aS)local aT
=self.Entries if not aT then return end for aU,aV in aT do aV[1][aV[2] ]=1-(1-aV
[3])*aS end end function aP:Show(aS,aT)if not self.Entries then self.Entries=aR(
self.Root)self.Alpha=0 self:_apply(0)end self.Root.Visible=true H(self,'Alpha',1
,aT or'Smooth',{Step=function(aU)self:_apply(aU)end,Done=function()self.Entries=
nil if aS then aS()end end})end function aP:Hide(aS,aT)if not self.Entries then
self.Entries=aR(self.Root)self.Alpha=1 end H(self,'Alpha',0,aT or'Fast',{Step=
function(aU)self:_apply(aU)end,Done=function()self.Root.Visible=false self:
_apply(1)self.Entries=nil if aS then aS()end end})end local aS,aT=function(aS,aT
,aU)local aV=aj('CanvasGroup',{Name='FadeGroup',BackgroundTransparency=1,
GroupTransparency=1,Visible=false,Position=i(-aU,-aU),Size=h(1,aU*2,1,aU*2)},aS)
local aW,aX,aY,aZ={Group=aV,Content=aT,Host=aS},aT.Position,aT.Size,function(aW)
local aX=c:GetFocusedTextBox()if not(aX and aX:IsDescendantOf(aT))then aT.Parent
=aW return end local aY,aZ=aX.CursorPosition,aX.SelectionStart an=aX aT.Parent=
aW if not aX:IsFocused()then aX:CaptureFocus()aX.CursorPosition,aX.
SelectionStart=aY,aZ end an=nil end local a_,a0=function()if aT.Parent~=aV then
aT.Position=i(aU,aU)aT.Size=h(1,-aU*2,1,-aU*2)aZ(aV)end aV.Visible=true end,
false local a1=function()if a0 then return end if aT.Parent~=aS then aZ(aS)end
aT.Position,aT.Size=aX,aY aV.Visible=false end function aW:Show(a2,a3)aS.Visible
=true a_()a0=true H(aV,'GroupTransparency',0,a3 or'Smooth',{Done=function()a0=
false a1()if a2 then a2()end end})end function aW:Hide(a2,a3)a_()a0=true H(aV,
'GroupTransparency',1,a3 or'Fast',{Done=function()a0=false aS.Visible=false a1()
if a2 then a2()end end})end return aW end,{target={{'f',0.5,0.5,15,15,m},{'h',3,
3,10,10,m},{'f',4.8,4.8,6.4,6.4,m}},bullet={{'f',1,4,3,8,1},{'f',5,4,6,8,1},{'f'
,8.2,5.2,5.6,5.6,1,45}},smile={{'f',1,1,14,14,m},{'h',4.4,5,2.6,2.6,m},{'h',9,5,
2.6,2.6,m},{'h',4.6,9.8,6.8,2,m}},globe={{'f',1,1,14,14,m},{'h',3,3.2,4.4,3,m,-
20},{'h',8.2,8,4.6,3.8,m,20},{'h',9.8,2.8,2.6,2,m},{'h',3.4,9.6,2.6,2.6,m}},bomb
={{'f',1,4,11,11,m},{'f',9.2,2.8,4,3,0.5,45},{'f',12.8,0.8,2.4,2.4,m}},file={{
'f',3,1,10,14,1.5},{'h',10.6,-0.8,4.2,4.2,0,45},{'h',5.5,7.5,5,1.1,0},{'h',5.5,
10.3,5,1.1,0}},gear={{'f',6.5,0.8,3,14.4,0.6,0},{'f',6.5,0.8,3,14.4,0.6,45},{'f'
,6.5,0.8,3,14.4,0.6,90},{'f',6.5,0.8,3,14.4,0.6,135},{'f',2.6,2.6,10.8,10.8,m},{
'h',5.6,5.6,4.8,4.8,m}},robot={{'f',7.2,2,1.6,3.5,0},{'f',6.4,0.5,3.2,3.2,m},{
'f',2.2,5,11.6,9.4,2},{'f',0.2,8,1.4,4,0.5},{'f',14.4,8,1.4,4,0.5},{'h',4.6,7.6,
2.5,2.5,m},{'h',8.9,7.6,2.5,2.5,m},{'h',5.4,11.4,5.2,1.1,0}},wrench={{'f',5.6,
4.2,3.8,12.6,1.4,45},{'f',8.8,0.8,6.6,6.6,m},{'h',11.4,-1.2,3.2,5.8,0,45}},cube=
{{'f',4,1.1,8,13.8,0,0},{'f',4,1.1,8,13.8,0,60},{'f',4,1.1,8,13.8,0,120},{'h',
7.5,8,1,6.6,0,0},{'h',4.6,2.6,1,6.8,0,120},{'h',10.4,2.6,1,6.8,0,60}},search={{
'r',2,2,9,9,m,0,1.7},{'f',9.6,11.2,5.6,2,m,45}},user={{'f',5,1,6,6,m},{'f',2.5,
8.5,11,6.5,3}},key={{'f',1,8.5,7,7,m},{'f',6.2,5,9,2.2,0.6,-45},{'f',11.2,4.6,
3.4,2,0.4,45},{'h',3.1,10.6,2.8,2.8,m}},grip={{'f',5.5,11.3,11,1.5,m,-45},{'f',
10.2,12.7,5.6,1.5,m,-45}},check={{'f',2,8.4,6.2,2,m,45},{'f',5.2,6.8,10,2,m,-45}
},chevron={{'f',1.7,7.2,7.6,2,m,45},{'f',6.7,7.2,7.6,2,m,-45}},info={{'f',0.5,
0.5,15,15,m},{'h',7,6.8,2,5.6,m},{'h',7,3.6,2,2,m}},layout={{'f',0.5,1,15,4.5,1}
,{'f',0.5,6.5,7,8.5,1},{'f',8.5,6.5,7,8.5,1}},reset={{'r',2.6,2.6,10.8,10.8,m,0,
1.8},{'h',9.5,0.5,6,5.5,0},{'f',9.2,1.2,4.6,4.6,0.5,45}},logo=(function()local
aS={{'f',0.6,0.6,14.8,14.8,m}}for aT=0,2 do for aU=0,3 do local aV=aT*120+aU*42
local aW,aX=math.rad(aV),6.3-aU*1.45 local aY,aZ=8+math.cos(aW)*aX,8+math.sin(aW
)*aX table.insert(aS,{'h',aY-2,aZ-0.6,4,1.2,m,aV+118})end end table.insert(aS,{
'h',7,7,2,2,m})return aS end)()}local aU,aV,aW=function(aU,aV,aW,aX,aY,aZ)aZ=aZ
or{}local a_=aj('Frame',{Name='Icon',Size=i(aW,aW),Position=aZ.Position,
AnchorPoint=aZ.AnchorPoint,ZIndex=aZ.ZIndex},aU)local a0={Root=a_,Parts={}}if
type(aV)=='string'and string.match(aV,'^rbx%a+://')then local a1=aj('ImageLabel'
,{Size=h(1,0,1,0),Image=aV,ScaleType=Enum.ScaleType.Fit},a_)ac(a1,'ImageColor3',
aX)table.insert(a0.Parts,a1)else local a1=aW/16 for a2,a3 in aT[aV]or aT.cube do
local a4,a5,a6,a7,a8,a9,ba,bb=table.unpack(a3,1,8)local bc=aj('Frame',{Position=
UDim2.fromScale(a5/16,a6/16),Size=UDim2.fromScale(a7/16,a8/16),Rotation=ba or 0,
Radius=a9 and a9>0 and(a9>=m and m or math.max(1,l(a9*a1)))or nil},a_)if a4=='r'
then local bd=aj('UIStroke',{Thickness=(bb or 1.5)*a1},bc)ac(bd,'Color',aX)table
.insert(a0.Parts,bd)else bc.BackgroundTransparency=0 ac(bc,'BackgroundColor3',a4
=='h'and aY or aX)table.insert(a0.Parts,bc)end end end function a0.Update(a1)for
a2,a3 in a0.Parts do ad(a3,a1)end end return a0 end,Color3.new(1,1,1),function(
aU)if type(aU)=='number'or(type(aU)=='string'and string.match(aU,'^%d+$'))then
return'rbxassetid://'..aU end return aU or'logo'end local aX,aY,aZ,a_,a0,a1=
function(aX,aY,aZ,a_)local a0=aW(aX.Logo)local a1=string.match(a0,'^rbx%a+://')
~=nil if not a1 and not aT[a0]then if aX.WarnedLogo~=a0 then aX.WarnedLogo=a0
warn(('Flora: unknown logo "%s", using "logo".'):format(tostring(a0)))end a0=
'logo'end local a2=(a1 and not aX.TintLogo)and function()return aV end or
'Accent'return aU(aY,a0,aZ,a2,'Background',{Position=a_})end,function(aX,aY,aZ,
a_,a0)local a1,a2={Hover=false,Press=false},a0 or aX ac(aX,'BackgroundColor3',
function()if a1.Press and a_ then return v[a_]end if a1.Hover then return v[aZ
or'HoveredElement']end return v[aY]end)aO(a2,function()a1.Hover=true ad(aX)end,
function()a1.Hover,a1.Press=false,false ad(aX)end)if a2:IsA'GuiButton'then a2.
MouseButton1Down:Connect(function()a1.Press=true ad(aX)end)a2.MouseButton1Up:
Connect(function()a1.Press=false ad(aX)end)end return a1 end,{},{},{},{}aZ.
__index,a_.__index,a0.__index,a1.__index=aZ,a_,a0,a1 local a2,a3=function(a2,a3)
if a3 and a3>0 then return string.format('%.'..a3..'f',a2)end return tostring(k(
a2+0.5))end,{LeftShift='LS',RightShift='RS',LeftControl='LC',RightControl='RC',
LeftAlt='LA',RightAlt='RA',MouseButton1='M1',MouseButton2='M2',MouseButton3='M3'
,Return='Ent',Backspace='Bk',One='1',Two='2',Three='3',Four='4',Five='5',Six='6'
,Seven='7',Eight='8',Nine='9',Zero='0'}local a4,a5,a6,a7=function(a4)if a4==nil
then return'-'end return a3[a4.Name]or a4.Name end,function(a4,a5,a6,a7)local a8
=(a7 or n.ChipH)-2 local a9=aj('Frame',{Bg='Element',Radius=n.Radius,Border=
'Outline',Size=i(16,a8),AnchorPoint=a6 and g(1,0)or nil},a4)ar(a9)local ba=al(a9
,{Fg='InactiveText',Text=a5,TextSize=11,X=4,RowH=a8})return a9,ba end,function(
a4,a5,a6,a7)local a8=a4.Size.Y.Offset local a9=function(a9)local ba=math.max((a6
or 2)-2,a9+8)a4.Size=i(ba,a8)a5.Position=i(k((ba-a9)/2),a5.Position.Y.Offset)if
a7 then a7(ba+2)end return ba end local ba=function()a9(math.ceil(a5.TextBounds.
X))end a5:GetPropertyChangedSignal'TextBounds':Connect(ba)ba()return a9,ba end,
function(a4,a5,a6,a7,a8,a9)local ba,bb=a4.Size.Y.Offset,aj('TextButton',{Size=h(
1,0,1,0),ZIndex=2},a4)aY(a4,'Element',nil,nil,bb)local bc,bd=false,a4:
FindFirstChildOfClass'UIStroke'ac(bd,'Color',function()return bc and v.Accent or
v.Outline end)local be=aj('TextBox',{Fg='Text',TextSize=11,Visible=false,ZIndex=
3,ClearTextOnFocus=false,Position=i(4,ak(ba,11)),Size=h(1,-8,0,ba)},a4)be:
GetPropertyChangedSignal'Text':Connect(function()if bc then a8(math.ceil(be.
TextBounds.X))end end)bb.MouseButton1Click:Connect(function()bc=true ad(bd)be.
Text=a6()a5.Visible,be.Visible=false,true be:CaptureFocus()be.CursorPosition=#be
.Text+1 be.SelectionStart=1 end)be.FocusLost:Connect(function()if not bc or ao(
be)then return end bc=false ad(bd)local bf=tonumber(string.match(be.Text,
'%-?%d*%.?%d+')or'')be.Visible,a5.Visible=false,true if bf then a7(bf)end a9()
end)end function a1:Layout(a8)local a9=0 for ba,bb in self.Sections do bb.Y=a9
if not bb.Dragging and not bb.Dropping then J(bb.Root,'Position',i(0,a9),a8,
'Settle')end a9+=bb.TotalH+n.SectionGap end self.ContentH=math.max(0,a9-n.
SectionGap)self.Scroll.CanvasSize=i(0,self.ContentH)self:ClampScroll()end
function a1:ClampScroll()self.Target=math.clamp(self.Target,0,math.max(0,self.
ContentH-(self.Tab.Window.Height-n.Pad*2)))end function a1:ScrollTo(a8)self.
Target=a8 self:ClampScroll()H(self.Scroll,'CanvasPosition',g(0,self.Target),
'Soft')end function a0:Layout(a8)local a9,ba=n.Pad,false for bb,bc in self.Items
do if bc.Visible then bc.Y,ba=a9,true J(bc.Frame,'Position',i(0,a9),a8)a9+=bc.
Height+n.Gap end end if ba then a9-=n.Gap end self.CardH=a9+n.Pad if self.
Collapsed or(not ba and#self.Items>0)then self.TotalH=self.HeaderH-8 local bb=
self.Card if a8 then H(bb,'Size',h(1,-2,0,0),'Smooth',{Done=function()if self.
TotalH==self.HeaderH-8 then bb.Visible=false end end})else I(bb,'Size',h(1,-2,0,
0))bb.Visible=false end else self.TotalH=self.HeaderH+self.CardH self.Card.
Visible=true J(self.Card,'Size',h(1,-2,0,self.CardH-2),a8)end if not self.
Dragging then J(self.Root,'Size',h(1,0,0,self.TotalH),a8)end if self.Column then
self.Column:Layout(a8)end end local a8=function(a8,a9)local ba=math.rad(a9)local
bb,bc=math.cos(ba),math.sin(ba)for bd,be in a8.Parts do local bf=aT.chevron[bd]
local bg,bh=bf[4],bf[5]local bi,bj=bf[2]+bg/2-8,bf[3]+bh/2-8 local bk,bl=8+bi*bb
-bj*bc,8+bi*bc+bj*bb be.Position=UDim2.fromScale((bk-bg/2)/16,(bl-bh/2)/16)be.
Rotation=bf[7]+a9 end end function a0:SetCollapsed(a9,ba)a9=a9==true if a9==(
self.Collapsed==true)then return end self.Collapsed=a9 if self.CollapseFlag then
self.CollapseFlag.Value=a9 end if a9 then self.Window:CloseFloating()end local
bb=self.Chevron if bb then self.ChevronAngle=self.ChevronAngle or 0 local bc=a9
and-90 or 0 if ba==false then I(self,'ChevronAngle',bc)a8(bb,bc)else H(self,
'ChevronAngle',bc,'Smooth',{Step=function(bd)a8(bb,bd)end})end end self:Layout(
ba~=false)end function a0:_item(a9,ba,bb,bc)local bd=aj('Frame',{Size=h(1,0,0,a9
)},self.Body)local be={Frame=bd,Height=a9,Kind=ba,Name=bb,Section=self,Slots={},
Visible=true,Y=0}table.insert(self.Items,be)if bb and bc~=false then table.
insert(self.Window.Index,be)end self:Layout(false)return be end local a9=
function(a9)local ba=0 for bb,bc in a9.Slots do ba+=bc.Gap bc.Frame.Position=h(1
,-ba-1,0,k((n.Row-bc.Height)/2)+1)ba+=bc.Width end if a9.Label then a9.Label.
Size=h(1,-(ba+n.Gap),0,n.Row)end end local ba=function(ba,bb,bc,bd,be)local bf={
Frame=bb,Width=bc,Height=bd,Gap=#ba.Slots==0 and 0 or be}bb.AnchorPoint=g(1,0)
table.insert(ba.Slots,bf)a9(ba)return bf end local bb,bc=function(bb,bc,bd)local
be,bf=bb.Window,{Owner=bc,Key=bd.Key,Mode=bd.Mode or'Toggle',Listening=false,
OnPress=bd.OnPress,OnRelease=bd.OnRelease,Name=bd.Name}aA(bf)local bg,bh=a5(bc.
Frame,a4(bf.Key))local bi,bj=aj('TextButton',{Size=h(1,0,1,0),ZIndex=2},bg),ba(
bc,bg,18,n.ChipH,n.Gap)a6(bg,bh,18,function(bk)bj.Width=bk a9(bc)end)aY(bg,
'Element',nil,nil,bi)ac(bh,'TextColor3',function()if bf.Listening then return v.
Accent end return v.InactiveText end)function bf.Refresh()ag(bh,bf.Listening and
'...'or a4(bf.Key))ad(bh)if bf.OnKeyChanged then bf.OnKeyChanged()end end
function bf:Set(bk,bl)bf.Key=bk bf.Refresh()if not bl then aB(bf,bf.Key,bf.Mode)
end end bi.MouseButton1Click:Connect(function()bf.Listening=true be.Listening=bf
bf.Refresh()end)bi.MouseButton2Click:Connect(function()be:OpenKeybindMenu(bg,bf)
end)bf.Chip,bf.Label=bg,bh table.insert(be.Binds,bf)return bf end,function(bb,bc
,bd)local be,bf=bb.Window,{Value=bd.Default or Color3.new(1,1,1),Alpha=bd.Alpha
or 0,Animation='None',Callback=bd.Callback,Flag=bd.Flag}aA(bf)local bg=aj(
'TextButton',{Size=i(n.Swatch-2,n.Swatch-2),Radius=n.Radius,
BackgroundTransparency=0,BackgroundColor3=bf.Value,Border='Outline'},bc.Frame)
ba(bc,bg,n.Swatch,n.Swatch,n.Gap)bf.Swatch=bg function bf:Set(bh,bi,bj)bf.Value=
bh if bi~=nil then bf.Alpha=bi end bg.BackgroundColor3=bh if be.Picker.Target==
bf and not be.Picker.Dragging then be.Picker.Sync()end if not bj then aB(bf,bh,
bf.Alpha)end end bg.MouseButton1Click:Connect(function()be:OpenPicker(bg,bf)end)
table.insert(be.Colors,bf)return bf end local bd,be,bf,bg,bh,bi=function(bd,be,
bf,bg)local bh,bi if bf.Color then bi=bc(bd,be,{Default=bf.Color,Alpha=bf.
ColorAlpha,Callback=bf.ColorCallback})end if bf.Keybind~=nil then bh=bb(bd,be,{
Key=bf.Keybind or nil,Mode=bf.KeybindMode,Name=bf.KeybindName or bg})end return
bh,bi end,function(bd,be,bf,bg)local bh=bd.Window bh.FlagOwners[bg]=be if not be
.Listeners then aA(be)end if bf.NoSave then return nil end local bi=bd.
FlagPrefix or(bd.Tab.Name..'/'..bd.Name)local bj=bf.Flag or(bi..'/'..tostring(bf
.Name or bg.Kind))local bk,bl=bj,1 while bh.Flags[bk]do bl+=1 bk=bj..'#'..bl end
bh.Flags[bk]=be be.Flag=bk aC(bh,bk,be)return bk end,11,3,function(bd)local be=
aj('TextLabel',{TextSize=bd.TextSize,TextWrapped=true,TextTransparency=1,Text=''
,Position=bd.Position,Size=h(1,0,0,2000)},bd.Parent)be.FontFace=bd.FontFace Y[be
]=true local bf=X[bd]ag(be,bf and bf.Text or bd.Text)if bf and bf.Weight then X[
be].Weight=bf.Weight end return be end,function(bd,be,bf)ag(bd,bf)ag(be,bf)end
local bj,bk=function(bj,bk,bl,bm)if bm==nil or bm==''then return end local bn=bk
.Height local bo=aj('TextLabel',{Fg='InactiveText',TextSize=bf,TextWrapped=true,
Text=bm,Position=i(0,bn+bg),Size=h(1,0,0,bf+2)},bk.Frame)local bp=bh(bo)local bq
=function()local bq=math.max(math.ceil(bp.TextBounds.Y),bf+2)bo.Size=h(1,0,0,bq)
local br=bn+bg+bq if br~=bk.Height then bk.Height=br bk.Frame.Size=h(1,0,0,br)bj
:Layout(false)end end bp:GetPropertyChangedSignal'TextBounds':Connect(bq)table.
insert(bj.Window.ResizeJobs,bq)bq()bl.Description=bo function bl:SetDescription(
br)bi(bo,bp,br)bq()end end,220 local bl=function(bl,bm,bn,bo,bp)if bm.Panel then
return bm.Panel end if bl.IsPanel then error(
[[Flora: settings panels can't hold settings panels of their own]],3)end local
bq,br,bs,bt=bl.Window,false,type(bp)=='table'and bp.Width or bk local bu,bv=
function()return k(math.min(bq.ColumnW,bs))end,aj('TextButton',{Name='Settings',
Size=i(14,14),ZIndex=2},bn.Frame)local bw=aU(bv,'gear',14,function()if bt and bq
.ShownPanel==bt then return v.Accent end return br and v.Text or v.InactiveText
end,'Inline',{ZIndex=2})ba(bn,bv,14,14,n.Gap-2)local bx=aj('Frame',{Name=
'ElementSettings',Size=i(bu(),10),Visible=false,Active=true},bq.Panels)local by=
aj('Frame',{Size=h(1,0,1,0)},bx)local bz=aj('TextButton',{Bg='Background',
Position=i(1,1),Size=h(1,-2,0,0),Radius=n.PopupRadius,Border='Outline'},by)av(bz
,'Large')local bA,bB=aj('Frame',{Position=i(n.Pad-1,-1),Size=h(1,-(n.Pad-1)*2,1,
2)},bz),aj('Frame',{Name='Spare',Visible=false},bx)bt=setmetatable({Window=bq,
Tab=bl.Tab,Name=bl.Name,Root=bB,Card=bz,Body=bA,Items={},HeaderH=0,TotalH=0,
CardH=0,Y=0,Dragging=false,Dropping=false,IsPanel=true,Owner=bm,OwnerItem=bn,
OwnerSection=bl,Frame=bx,Cog=bv,Slide=0,FlagPrefix=bm.Flag or(bl.Tab.Name..'/'..
bl.Name..'/'..tostring(bo))},a0)bt.Column={Layout=function()bx.Size=i(bu(),bt.
TotalH)end}bt.Fader=aS(bx,by,16)function bt:_item(...)local bC=a0._item(self,...
)bC.Group=bo bC.CellWidth=bu()-n.Pad*2 return bC end function bt.Follow()local
bC,bD,bE,bF=bv.AbsolutePosition,bv.AbsoluteSize,bq.Screen.AbsoluteSize,bx.
AbsoluteSize local bG=aH(g(bC.X-8,bC.Y+bD.Y+n.Pad))local bH=bG.Y if bH+bF.Y>bE.Y
-8 then local bI=aH(g(bC.X,bC.Y-n.Pad)).Y-bF.Y if bI>=8 then bH=bI end end local
bI=math.clamp(k(bG.X),8,math.max(8,bE.X-bF.X-8))bH=math.clamp(k(bH),8,math.max(8
,bE.Y-bF.Y-8))local bJ=i(bI,bH+l(bt.Slide))if bx.Position~=bJ then bx.Position=
bJ end end function bt.InView()if not aL(bv)then return false end local bC=bl.
Column local bD=bC and bC.Scroll if not bD then return true end local bE,bF=bv.
AbsolutePosition.Y,bD.AbsolutePosition.Y return bE+bv.AbsoluteSize.Y>bF and bE<
bF+bD.AbsoluteSize.Y end function bt.Paint()bw.Update'Fast'end aO(bv,function()
br=true bt.Paint()end,function()br=false bt.Paint()end)bv.MouseButton1Click:
Connect(function()if bq.ShownPanel==bt then bq:CloseSettings()else bq:
OpenSettings(bt)end end)table.insert(bq.ResizeJobs,function()bx.Size=i(bu(),bt.
TotalH)for bC,bD in bt.Items do bD.CellWidth=bu()-n.Pad*2 end end)bt:Layout(
false)bm.Panel=bt return bt end function a0:Toggle(bm)local bn,bo,bp=self.Window
,bm.Name,self local bq=self:_item(n.Row,'Toggle',bo)local br,bs,bt={Value=bm.
Default==true,Item=bq,Callback=bm.Callback},aj('TextButton',{Position=i(0,-3),
Size=h(1,0,1,6)},bq.Frame),false local bu=al(bq.Frame,{Text=bo,Truncate=Enum.
TextTruncate.AtEnd,Fg=function()if br.Value then return v.Text end return bt and
v.InactiveText:Lerp(v.Text,0.45)or v.InactiveText end})bq.Label=bu local bv=aj(
'Frame',{Bg=function()return br.Value and v.Accent or v.Element end,Size=i(n.
ToggleW-2,n.ToggleH-2),Radius=m,Border='Outline'},bq.Frame)ar(bv)local bw=aj(
'Frame',{Bg=function()return br.Value and v.Text or v.InactiveText end,Size=i(n.
ToggleKnob,n.ToggleKnob),Radius=m},bv)ba(bq,bv,n.ToggleW,n.ToggleH,0)local bx,by
=function(bx)local by=br.Value and n.ToggleW-2-n.ToggleKnob-2 or 2 J(bw,
'Position',i(by,2),bx,'Knob')local bz=bx and'Fast'or false ad(bv,bz)ad(bw,bz)ad(
bu,bz)end,function()if br.Keybind then bn:SetHotkeyActive(br.Keybind,br.Value)
end end function br:Set(bz,bA)bz=bz==true if bz==br.Value then return end br.
Value=bz bx(true)by()if not bA then aB(br,bz)end end aO(bs,function()bt=true ad(
bu)end,function()bt=false ad(bu)end)bs.MouseButton1Click:Connect(function()br:
Set(not br.Value)end)local bz=bm.KeybindName or(bo=='Enabled'and self.Name)or bo
bm.KeybindName=bz br.Keybind,br.Color=bd(self,bq,bm,bz)if br.Keybind then br.
Keybind.OnPress=function()if br.Keybind.Mode=='Hold'then br:Set(true)else br:
Set(not br.Value)end end br.Keybind.OnRelease=function()if br.Keybind.Mode==
'Hold'then br:Set(false)end end br.Keybind.OnKeyChanged=by end bx(false)by()bj(
self,bq,br,bm.Description)local bA=be(self,br,bm,bq)if bA and br.Keybind then bn
.Flags[bA..'/Key']=br.Keybind aC(bn,bA..'/Key',br.Keybind)end if bA and br.Color
then bn.Flags[bA..'/Color']=br.Color aC(bn,bA..'/Color',br.Color)end function br
:Settings(bB)return bl(bp,br,bq,bo,bB)end if type(bm.Settings)=='function'then
bm.Settings(br:Settings())end return br end function a0:Label(bm)local bn=bm.
Name or bm.Text local bo=self:_item(n.Row,'Label',bn,false)local bp=al(bo.Frame,
{Text=bn,Truncate=Enum.TextTruncate.AtEnd})bo.Label=bp local bq={Item=bo,
Instance=bp}function bq:Set(br)ag(bp,br)end bq.Keybind,bq.Color=bd(self,bo,bm,bn
)bj(self,bo,bq,bm.Description)local br=self function bq:Settings(bs)return bl(br
,bq,bo,bn,bs)end if type(bm.Settings)=='function'then bm.Settings(bq:Settings())
end return bq end function a0:Divider(bm)if type(bm)=='string'then bm={Text=bm}
end local bn=bm and(bm.Text or bm.Name)if bn==''then bn=nil end local bo=bn and
n.Row or n.DividerH local bp,bq=self:_item(bo,'Divider',nil,false),k((bo-n.
DividerH)/2)local br=aj('Frame',{Bg='Element',Position=i(1,bq+1),Size=h(1,-2,0,n
.DividerH-2),Radius=m,Border='Outline'},bp.Frame)local bs={Item=bp,Bar=br}if bn
then local bt=al(bp.Frame,{Text=bn,Fg='InactiveText',Weight=Enum.FontWeight.
SemiBold})bs.Instance=bt local bu=function()local bu=math.ceil(bt.TextBounds.X)+
n.Gap+2 bt.Size=i(bu,n.Row)br.Position=i(bu+1,bq+1)br.Size=h(1,-bu-2,0,n.
DividerH-2)end bt:GetPropertyChangedSignal'TextBounds':Connect(bu)bu()function
bs:Set(bv)ag(bt,bv)bu()end end return bs end function a0:Keybind(bm)local bn=
self:_item(n.Row,'Keybind',bm.Name)bn.Label=al(bn.Frame,{Text=bm.Name,Truncate=
Enum.TextTruncate.AtEnd})local bo=bb(self,bn,{Key=bm.Default,Mode=bm.Mode,Name=
bm.Name,OnPress=bm.Callback})bo.Item=bn bj(self,bn,bo,bm.Description)be(self,bo,
bm,bn)return bo end function a0:Colorpicker(bm)local bn=self:_item(n.Row,
'Colorpicker',bm.Name,bm.Indexed)bn.Label=al(bn.Frame,{Text=bm.Name,Truncate=
Enum.TextTruncate.AtEnd})local bo=bc(self,bn,bm)bo.Item=bn bj(self,bn,bo,bm.
Description)be(self,bo,bm,bn)return bo end local bm,bn,bo,bp,bq,br=function(bm,
bn)if bn and bn.CellWidth then return bn.CellWidth-2 end return bm.ColumnW-n.Pad
*2-2 end,function(bm)local bn=aj('Frame',{Bg='Element',Position=i(1,n.TrackY+1),
Size=h(1,-2,0,n.TrackH-2),Radius=m,Border='Outline'},bm)ar(bn)local bo=aj(
'Frame',{Name='Fill',Bg='Accent',Radius=m,Size=h(0,0,1,0)},bn)ar(bo)local bp=aj(
'TextButton',{Position=i(-4,n.Row),Size=h(1,8,0,n.Row+1),ZIndex=4},bm)return bn,
bo,bp end,function(bm)return aj('Frame',{Name='Knob',Bg='Text',Size=i(n.Knob,n.
Knob),Radius=m,ZIndex=3},bm)end,function(bm,bn)return l(n.TrackInset+bm*(bn-n.
TrackInset*2))end,function(bm,bn,bo)J(bm,'Position',i(bn-k(n.Knob/2),k((n.TrackH
-2-n.Knob)/2)),bo,'Follow')end,function(bm,bn)local bo=n.TrackInset return aD((
bn.X-bm.AbsolutePosition.X-bo)/(bm.AbsoluteSize.X-bo*2))end function a0:Slider(
bs)local bt=self:_item(n.SliderH,'Slider',bs.Name)local bu,bv,bw,bx,by=al(bt.
Frame,{Text=bs.Name,Truncate=Enum.TextTruncate.AtEnd}),bs.Min or 0,bs.Max or 100
,bs.Decimals or 0,bs.Suffix or''local bz={Value=bv,Item=bt,Callback=bs.Callback}
function bz.Display()return a2(bz.Value,bx)..by end local bA,bB=a5(bt.Frame,'',
true,n.ValueChipH)bA.Position=h(1,-1,0,0)local bC,bD=a6(bA,bB,24,function(bC)bu.
Size=h(1,-(bC+n.Gap),0,n.Row)end)local bE,bF,bG=bn(bt.Frame)local bH=bo(bE)local
bI=function(bI)local bJ=bw==bv and 0 or(bz.Value-bv)/(bw-bv)local bK=bp(bJ,bm(
self.Window,bt))bq(bH,bK,bI)J(bF,'Size',h(0,bK,1,0),bI,'Follow')end function bz:
Set(bJ,bK,bL)local bM=10^-bx bJ=math.clamp(k(bJ/bM+0.5)*bM,bv,bw)local bN=bJ~=bz
.Value bz.Value=bJ ag(bB,a2(bJ,bx)..by)bI(bL~=false)if bN and not bK then aB(bz,
bJ)end end a7(bA,bB,function()return a2(bz.Value,bx)end,function(bJ)bz:Set(bJ)
end,bC,bD)local bJ=function(bJ)bz:Set(bv+(bw-bv)*br(bE,bJ))end bG.InputBegan:
Connect(function(bK)if not aE(bK)then return end bJ(aG())aJ(bJ)end)table.insert(
self.Window.ResizeJobs,function()bI(false)end)bz:Set(bs.Default or bv,true,false
)bj(self,bt,bz,bs.Description)be(self,bz,bs,bt)return bz end function a0:
RangeSlider(bs)local bt=self:_item(n.SliderH,'Range Slider',bs.Name)local bu,bv,
bw,bx,by=al(bt.Frame,{Text=bs.Name,Truncate=Enum.TextTruncate.AtEnd}),bs.Min or
0,bs.Max or 100,bs.Decimals or 0,bs.Suffix or''local bz=bs.Default or{bv,bw}
local bA={Value={bz[1],bz[2]},Item=bt,Callback=bs.Callback}function bA.Display()
return a2(bA.Value[1],bx)..' - '..a2(bA.Value[2],bx)..by end local bB,bC=a5(bt.
Frame,'',true,n.ValueChipH)local bD,bE=a5(bt.Frame,'',true,n.ValueChipH)bB.
Position=h(1,-1,0,0)local bF,bG=24,24 local bH=function()bD.Position=h(1,-(bF+n.
ChipGap+1),0,0)bu.Size=h(1,-(bF+bG+n.ChipGap+n.Gap),0,n.Row)end local bI,bJ=a6(
bB,bC,24,function(bI)bF=bI bH()end)local bK,bL=a6(bD,bE,24,function(bK)bG=bK bH(
)end)local bM,bN,bO=bn(bt.Frame)local bP,bQ,bR=bo(bM),bo(bM),function(bP)if bw==
bv then return 0 end return(bP-bv)/(bw-bv)end local bS=function(bS)local bT=bm(
self.Window,bt)local bU,bV=bp(bR(bA.Value[1]),bT),bp(bR(bA.Value[2]),bT)bq(bP,bU
,bS)bq(bQ,bV,bS)J(bN,'Position',h(0,bU,0,0),bS,'Follow')J(bN,'Size',h(0,bV-bU,1,
0),bS,'Follow')end function bA:Set(bT,bU,bV)bA.Value={math.min(bT[1],bT[2]),math
.max(bT[1],bT[2])}ag(bE,a2(bA.Value[1],bx)..by)ag(bC,a2(bA.Value[2],bx)..by)bS(
bV~=false)if not bU then aB(bA,bA.Value)end end local bT=function(bT)local bU=10
^-bx return math.clamp(k(bT/bU+0.5)*bU,bv,bw)end a7(bD,bE,function()return a2(bA
.Value[1],bx)end,function(bU)bA:Set{math.min(bT(bU),bA.Value[2]),bA.Value[2]}end
,bK,bL)a7(bB,bC,function()return a2(bA.Value[2],bx)end,function(bU)bA:Set{bA.
Value[1],math.max(bT(bU),bA.Value[1])}end,bI,bJ)local bU,bV=1,function(bU)return
bT(bv+(bw-bv)*br(bM,bU))end local bW=function(bW)local bX,bY=bV(bW),{bA.Value[1]
,bA.Value[2]}if bU==1 then bY[1]=math.min(bX,bY[2])else bY[2]=math.max(bX,bY[1])
end if bY[1]==bA.Value[1]and bY[2]==bA.Value[2]then return end bA:Set(bY)end bO.
InputBegan:Connect(function(bX)if not aE(bX)then return end local bY=aG()local
bZ=bV(bY)bU=math.abs(bZ-bA.Value[1])<=math.abs(bZ-bA.Value[2])and 1 or 2 bW(bY)
aJ(bW)end)table.insert(self.Window.ResizeJobs,function()bS(false)end)bA:Set(bA.
Value,true,false)bj(self,bt,bA,bs.Description)be(self,bA,bs,bt)return bA end
local bs,bt,bu,bv,bw=0.4,0.12,0.03,1.6,function(bs)local bt=string.format('%.6f'
,bs)bt=string.gsub(bt,'0+$','')local bu=string.find(bt,'.',1,true)return bu and#
bt-bu or 0 end function a0:Number(bx)local by,bz=self.Window,self:_item(n.Row,
'Number',bx.Name)bz.Label=al(bz.Frame,{Text=bx.Name,Truncate=Enum.TextTruncate.
AtEnd})local bA,bB,bC=bx.Min or-math.huge,bx.Max or math.huge,bx.Step or 1 local
bD,bE,bF=bx.Decimals or bw(bC),bx.Suffix or'',{Value=0,Item=bz,Callback=bx.
Callback}function bF.Display()return a2(bF.Value,bD)..bE end local bG=n.ChipH-2
local bH=aj('Frame',{Size=i(60,bG)},bz.Frame)local bI,bJ,bK=ba(bz,bH,60,n.ChipH,
n.Gap),a5(bH,'-')local bL,bM=a5(bH,'')local bN,bO=a5(bH,'+')local bP,bQ=function
(bP)local bQ=bG+2+n.ChipGap local bR=bQ+bP+n.ChipGap bJ.Position=i(0,0)bL.
Position=i(bQ,0)bN.Position=i(bR,0)bH.Size=i(bR+bG,bG)bI.Width=bR+bG+2 a9(bz)end
,function(bP,bQ)bP.Size=i(bG,bG)local bR=function()bQ.Position=i(k((bG-math.
ceil(bQ.TextBounds.X))/2),bQ.Position.Y.Offset)end bQ:GetPropertyChangedSignal
'TextBounds':Connect(bR)bR()local bS=aj('TextButton',{Size=h(1,0,1,0),ZIndex=2},
bP)aY(bP,'Element',nil,nil,bS)return bS end local bR,bS,bT,bU=bQ(bJ,bK),bQ(bN,bO
),a6(bL,bM,32,bP)function bF:Set(bV,bW)bV=tonumber(bV)if not bV or bV~=bV then
return end local bX=10^bD bV=math.clamp(k(bV*bX+0.5)/bX,bA,bB)local bY=bV~=bF.
Value bF.Value=bV ag(bM,bF.Display())if bY and not bW then aB(bF,bV)end end
local bV=function(bV)bF:Set(bF.Value+bV*bC)end a7(bL,bM,function()return a2(bF.
Value,bD)end,function(bW)bF:Set(bW)end,bT,bU)local bW=function(bW)bV(bW)local bX
,bY=0,bs aJ(nil,nil,function(bZ,b_)bX+=b_ while bX>=bY do bV(bW)bY+=bt+(bu-bt)*
aD((bX-bs)/bv)end end)end bR.InputBegan:Connect(function(bX)if aE(bX)then bW(-1)
end end)bS.InputBegan:Connect(function(bX)if aE(bX)then bW(1)end end)by.
WheelTargets=by.WheelTargets or{}table.insert(by.WheelTargets,function(bX,bY)if
not bz.Visible or self.Collapsed==true or self.Tab~=by.CurrentTab or not aI(bH,
bX,1)then return false end bV(bY>0 and 1 or-1)return true end)bF:Set(bx.Default
or 0,true)bj(self,bz,bF,bx.Description)be(self,bF,bx,bz)return bF end local bx=
function(bx)if bx==nil then return{}end if type(bx)~='table'then return{bx}end
local by={}for bz,bA in bx do if type(bz)=='number'then table.insert(by,bA)
elseif bA==true then table.insert(by,bz)end end return by end local by=function(
by,bz,bA)local bB={Options=bA.Options or{},Multi=bA.Multi==true,Open=false,Value
=nil,Callback=bA.Callback}if bB.Multi then bB.Value={}for bC,bD in bx(bA.Default
)do bB.Value[bD]=true end else bB.Value=bx(bA.Default)[1]end local bC=aj(
'TextButton',{Position=i(1,(bA.Y or 0)+1),Size=h(1,-2,0,n.InputH-2),Radius=n.
Radius,BackgroundTransparency=0},bz)aY(bC,'Element')ar(bC)local bD=aj('UIStroke'
,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1},bC)ac(bD,'Color',
function()return bB.Open and v.Accent or v.Outline end)local bE=al(bC,{Fg=
'InactiveText',TextSize=13,X=7,RowH=n.InputH-2,Right=28,Truncate=Enum.
TextTruncate.AtEnd})aU(bC,'layout',14,'InactiveText','Element',{AnchorPoint=g(1,
0),Position=h(1,-5,0,5)})local bF=aj('TextButton',{Bg='Background',
BackgroundTransparency=1,Radius=n.Radius,Visible=false,Size=i(10,0)},by.
Dropdowns)local bG=aj('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
Thickness=1,Transparency=1},bF)ac(bG,'Color','Outline')local bH,bI,bJ,bK,bL=aj(
'ScrollingFrame',{Size=h(1,0,1,0),ScrollBarThickness=0,CanvasSize=i(0,0)},bF),{}
,0,false,al(bF,{Fg='InactiveText',Text=bA.Empty or'No options',TextSize=13,X=9,
RowH=n.ListRowH,Right=8,TextTransparency=1})bB.Reveal=0 local bM,bN,bO=function(
bM)if bB.Multi then return bB.Value[bM]==true end return bB.Value==bM end,
function()if not bB.Multi then return bB.Value and tostring(bB.Value)or'None'end
local bM={}for bN,bO in bB.Options do if bB.Value[bO]then table.insert(bM,
tostring(bO))end end return#bM>0 and table.concat(bM,', ')or'None'end,function(
bM)local bN=bB.Reveal bM.Button.BackgroundTransparency=1-math.max(bM.Sel,bM.Hov)
*bN bM.Bar.BackgroundTransparency=1-bM.Sel*bN bM.Text.TextTransparency=1-bN end
local bP,bQ=function()local bP=bB.Reveal bF.BackgroundTransparency=1-bP bG.
Transparency=1-bP bL.TextTransparency=1-bP for bQ,bR in bI do bO(bR)end end,
function(bP)local bQ=bP and'Fast'or false for bR,bS in bI do local bT=bM(bS.
Option)if bP then H(bS,'Sel',bT and 1 or 0,'Fast',{Step=function()bO(bS)end})
else I(bS,'Sel',bT and 1 or 0)bO(bS)end J(bS.Text,'Position',i(bT and 17 or 8,bS
.TextY),bP,'Smooth')ad(bS.Text,bQ)ad(bS.Button,bQ)end ag(bE,bN())end local bR,bS
,bT=function()for bR,bS in bI do bS.Button:Destroy()end bI={}local bR=#bB.
Options for bS,bT in bB.Options do local bU={Option=bT,Sel=0,Hov=0,Hovering=
false}bU.Button=aj('TextButton',{Bg=function()return bU.Hovering and v.Inline or
v.Tab end,BackgroundTransparency=1,Position=i(0,(bS-1)*n.ListRowH),Size=h(1,0,0,
n.ListRowH),Radius=(bS==1 or bS==bR)and n.Radius or nil},bH)bU.Bar=aj('Frame',{
Bg='Accent',BackgroundTransparency=1,Position=i(7,6),Size=i(2,12)},bU.Button)bU.
Text=al(bU.Button,{Text=tostring(bT),X=8,TextSize=13,RowH=n.ListRowH,Right=18,
Truncate=Enum.TextTruncate.AtEnd,TextTransparency=1,Fg=function()return bM(bT)
and v.Text or v.InactiveText end})bU.TextY=bU.Text.Position.Y.Offset local bV=
function()bO(bU)end aO(bU.Button,function()bU.Hovering=true ad(bU.Button)H(bU,
'Hov',1,'Fast',{Step=bV})end,function()bU.Hovering=false ad(bU.Button)H(bU,'Hov'
,0,'Fast',{Step=bV})end)bU.Button.MouseButton1Click:Connect(function()if bB.
Multi then bB.Value[bT]=not bB.Value[bT]or nil bQ(true)aB(bB,bB.Value)else bB:
Set(bT)bB:Toggle(false)end end)table.insert(bI,bU)end bH.CanvasSize=i(0,bR*n.
ListRowH)bL.Visible=bR==0 bQ(false)end,function()bJ=math.clamp(#bB.Options,1,bA.
MaxRows or 10)*n.ListRowH end,function()local bR,bS,bT=bC.AbsolutePosition,bC.
AbsoluteSize,by.Screen.AbsolutePosition.Y+by.Screen.AbsoluteSize.Y bK=bR.Y+bS.Y+
6+bJ>bT-8 and bR.Y-6-bJ>by.Screen.AbsolutePosition.Y+8 local bU=aH(g(bR.X,bK and
bR.Y-6 or bR.Y+bS.Y+6))bF.AnchorPoint=bK and g(0,1)or g(0,0)bF.Position=i(bU.X,
bU.Y)end bB.Follow=bT bB.Display=bN function bB:Toggle(bU)if bU==nil then bU=not
bB.Open end if bU==bB.Open then return end bB.Open=bU ad(bD)local bV=bC.
AbsoluteSize.X if bU then if by.OpenDropdown and by.OpenDropdown~=bB then by.
OpenDropdown:Toggle(false)end by.OpenDropdown=bB bS()bT()bF.Visible=true bF.Size
=i(bV,bJ)H(bB,'Reveal',1,'Fast',{Step=bP})local bW,bX=not bB.Multi and table.
find(bB.Options,bB.Value),math.max(0,#bB.Options*n.ListRowH-bJ)bH.CanvasPosition
=g(0,bW and math.clamp(k((bW-1)*n.ListRowH-(bJ-n.ListRowH)/2),0,bX)or 0)for bY,
bZ in bI do local b_=(bY-1)*n.ListRowH bZ.Button.Position=i(0,b_+6)task.delay(
math.min(bY,10)*0.012,function()if bZ.Button.Parent then J(bZ.Button,'Position',
i(0,b_),bB.Open,'Smooth')end end)end else if by.OpenDropdown==bB then by.
OpenDropdown=nil end H(bB,'Reveal',0,'Fast',{Step=bP,Done=function()bF.Visible=
false end})end end function bB:Set(bU,bV)if bB.Multi then bB.Value={}for bW,bX
in bx(bU)do bB.Value[bX]=true end else bB.Value=bx(bU)[1]end bQ(true)if not bV
then aB(bB,bB.Value)end end function bB:SetOptions(bU)bB.Options=bU bR()if bB.
Open then bS()bF.Size=i(bC.AbsoluteSize.X,bJ)end end bB.Input,bB.Panel=bC,bF bC.
MouseButton1Click:Connect(function()if by.DropdownClosedBy==bC and os.clock()-by
.DropdownClosedAt<0.25 then return end bB:Toggle()end)bR()return bB end function
a0:Dropdown(bz)local bA=self:_item(n.DropdownH,'Dropdown',bz.Name)al(bA.Frame,{
Text=bz.Name,Truncate=Enum.TextTruncate.AtEnd})bz.Y=n.DropdownH-n.InputH local
bB=by(self.Window,bA.Frame,bz)bB.Item=bA bj(self,bA,bB,bz.Description)be(self,bB
,bz,bA)return bB end function a0:Chips(bz)local bA,bB,bC=self.Window,self,bz.
Name local bD,bE,bF=self:_item(n.Row,'Chips',bC),bz.Multi~=false,bz.Stretch~=
false local bG,bH,bI,bJ={Item=bD,Multi=bE,Options=bz.Options or{},Callback=bz.
Callback,Pills={}},7,22,4 local bK,bL=bC and bH+16+5 or bH,aj('Frame',{Bg=
'Inline',Position=i(1,1),Size=h(1,-2,1,-2),Radius=n.Radius,Border='Outline'},bD.
Frame)if bC then al(bL,{Text=bC,X=bH,Y=bH-1,RowH=16,Right=bH,Truncate=Enum.
TextTruncate.AtEnd})end if bE then bG.Value={}for bM,bN in bx(bz.Default)do bG.
Value[bN]=true end else bG.Value=bx(bz.Default)[1]end function bG:IsSelected(bM)
if bE then return bG.Value[bM]==true end return bG.Value==bM end function bG.
Display()local bM={}for bN,bO in bG.Options do if bG:IsSelected(bO)then table.
insert(bM,tostring(bO))end end return#bM>0 and table.concat(bM,', ')or'None'end
local bM=function(bM,bN)ad(bM.Button,bN)ad(bM.Stroke,bN)ad(bM.Text,bN)end local
bN,bO,bP=function(bN)for bO,bP in bG.Pills do bM(bP,bN and'Fast'or false)end end
,false local bQ=function()if bO then return end bO=true task.defer(function()bO=
false if bL.Parent then bP(false)end end)end function bP(bR)local bS,bT,bU,bV=
bm(bA,bD)-bH*2,{},0 for bW,bX in bG.Pills do local bY=math.ceil(bX.Text.
TextBounds.X)+14 bX.Natural=bY local bZ=math.min(bY,bS)if not bV or(bU>0 and bU+
bJ+bZ>bS)then bV,bU={},0 table.insert(bT,bV)end bU+=(bU>0 and bJ or 0)+bZ table.
insert(bV,bX)end local bW=bK for bX,bY in bT do local bZ,b_={},0 for b0,b1 in bY
do bZ[b0]=math.min(b1.Natural,bS)b_+=bZ[b0]end local b0=bF and math.max(0,bS-b_-
bJ*(#bY-1))or 0 local b1,b2,b3=k(b0/#bY),b0%#bY,0 for b4,b5 in bY do local b6=bZ
[b4]+b1+((b4>#bY-b2)and 1 or 0)b5.Y=bW b5.Button.ClipsDescendants=b5.Natural>bS
b5.Button.Size=i(b6-2,bI-2)local b7=b5.Natural-14 local b8=b5.Natural>bS and 6
or k((b6-2-b7)/2)b5.Text.Position=i(b8,b5.Text.Position.Y.Offset)J(b5.Button,
'Position',i(bH+b3+1,bW+1),bR,'Smooth')b3+=b6+bJ end if bX<#bT then bW+=bI+bJ
end end local bX=#bG.Pills>0 and bW+bI or bK-(bC and 5 or 0)local bY=bX+bH+2 if
bY~=bD.Height then bD.Height=bY bD.Frame.Size=h(1,0,0,bY)bB:Layout(bR)end end
local bR=function(bR)local bS={Option=bR,Hover=false,Y=0}bS.Button=aj(
'TextButton',{Bg=function()local bT=bG:IsSelected(bR)and v.Element:Lerp(v.Accent
,0.14)or v.Element return bS.Hover and bT:Lerp(v.HoveredElement,0.5)or bT end,
Border=function()if bG:IsSelected(bR)then return v.Accent end return bS.Hover
and v.Outline:Lerp(v.InactiveText,0.35)or v.Outline end,BackgroundTransparency=0
,Radius=n.Radius,Size=i(20,bI-2),Position=i(bH+1,bK+1)},bL)bS.Stroke=bS.Button:
FindFirstChildOfClass'UIStroke'ar(bS.Button)bS.Text=al(bS.Button,{Text=tostring(
bR),TextSize=12,X=6,W=1000,RowH=bI-2,Fg=function()if bG:IsSelected(bR)then
return v.Text end return bS.Hover and v.InactiveText:Lerp(v.Text,0.45)or v.
InactiveText end})bS.Text:GetPropertyChangedSignal'TextBounds':Connect(bQ)aO(bS.
Button,function()bS.Hover=true bM(bS,'Fast')end,function()bS.Hover=false bM(bS,
'Fast')end)bS.Button.MouseButton1Click:Connect(function()if bE then bG.Value[bR]
=not bG.Value[bR]or nil elseif bG.Value==bR then return else bG.Value=bR end bN(
true)aB(bG,bG.Value)end)bS.Entry=setmetatable({Name=tostring(bR),Kind='Option',
Group=bC,Section=bB,Frame=bS.Button,Option=bR},{__index=function(bT,bU)if bU==
'Y'then return bD.Y+1+bS.Y end if bU=='Visible'then return bD.Visible end return
nil end})table.insert(bA.Index,bS.Entry)bA.FlagOwners[bS.Entry]=bG return bS end
local bS=function()for bS,bT in bG.Pills do local bU=table.find(bA.Index,bT.
Entry)if bU then table.remove(bA.Index,bU)end bA.FlagOwners[bT.Entry]=nil bT.
Button:Destroy()end bG.Pills={}for bS,bT in bG.Options do table.insert(bG.Pills,
bR(bT))end bN(false)end function bG:Set(bT,bU)if bE then bG.Value={}for bV,bW in
bx(bT)do bG.Value[bW]=true end else bG.Value=bx(bT)[1]end bN(true)if not bU then
aB(bG,bG.Value)end end function bG:SetOptions(bT)bG.Options=bT or{}bS()bP(true)
end bS()bP(false)table.insert(bA.ResizeJobs,function()bP(false)end)be(self,bG,bz
,bD)return bG end function a0:Button(bz)local bA,bB=self:_item(n.ButtonH,
'Button',bz.Name),self.Window local bC=aj('TextButton',{Position=i(1,1),Size=h(1
,-2,0,n.ButtonH-2),Radius=n.Radius,Border='Outline',BackgroundTransparency=0},bA
.Frame)aY(bC,'Element','HoveredElement','Inline')ar(bC)local bD={Item=bA,
Instance=bC,Callback=bz.Callback,Armed=false}local bE,bF=am(bC,bm(bB,bA),{Text=
bz.Name,TextSize=13,RowH=n.ButtonH-2,Fg=function()return bD.Armed and v.Accent
or v.Text end})local bG,bH,bI=bz.Confirm==true and'Confirm?'or bz.Confirm,bz.
ConfirmTime or 3,bC:FindFirstChildOfClass'UIStroke'ac(bI,'Color',function()
return bD.Armed and v.Accent or v.Outline end)local bJ,bK,bL=(bm(bB,bA))local bM
=function()if not bK then return end local bM=bJ-12 bK.Size=i(bM,n.ButtonH-2)bL.
Size=bK.Size local bN=math.min(math.ceil(bL.TextBounds.X),bM)bK.Position=i(k((bJ
-bN)/2),bK.Position.Y.Offset)end local bN=function(bN)if not bK then bK=al(bC,{
Text='',TextSize=13,RowH=n.ButtonH-2,Fg='Accent'})bL=al(bC,{Text='',TextSize=13,
RowH=n.ButtonH-2,TextTransparency=1})Y[bL]=true bL:GetPropertyChangedSignal
'TextBounds':Connect(bM)end ag(bK,bN)ag(bL,(string.gsub(bN,'%d','0')))bM()end
table.insert(bB.ResizeJobs,function()bJ=bm(bB,bA)bF(bJ)bM()end)local bO
local function bP(bQ)if bD.Armed==bQ then return end bD.Armed=bQ if bO then C[bO
]=nil bO=nil end bE.Visible=not bQ if bK then bK.Visible=bQ end ad(bI,'Fast')ad(
bE,'Fast')if not bQ then return end local bR,bS=bH local bT=function()local bT=(
'%s (%.1fs)'):format(bG,math.ceil(math.max(bR,0)*10-1e-6)/10)if bT~=bS then bS=
bT bN(bS)end end bT()bO=function(bU)bR-=bU if bR<=0 then bP(false)else bT()end
end C[bO]=true T()end bD.Disarm=function()bP(false)end bC.Destroying:Once(
function()if bO then C[bO]=nil bO=nil end end)bC.MouseButton1Click:Connect(
function()if bG and not bD.Armed then bP(true)return end bP(false)aw(bD.Callback
)end)return bD end function a0:Textbox(bz)local bA=self:_item(n.InputH,'Textbox'
,bz.Name or bz.Placeholder)local bB=aj('Frame',{Bg='Element',Position=i(1,1),
Size=h(1,-2,0,n.InputH-2),Radius=n.Radius,Border='Outline'},bA.Frame)ar(bB)local
bC=aq(bB,{Position=i(7,0),Size=h(1,-14,1,0),RowH=n.InputH-2,TextSize=13,
Placeholder=bz.Placeholder or bz.Name or'',Default=bz.Default})local bD=bC.Box
local bE={Item=bA,Instance=bD,Field=bC,Value=bD.Text,Callback=bz.Callback}
function bE:Set(bF,bG)bD.Text=bF bE.Value=bF if not bG then aB(bE,bF)end end
local bF,bG=bB:FindFirstChildOfClass'UIStroke',false ac(bF,'Color',function()
return bG and v.Accent or v.Outline end)bD.Focused:Connect(function()bG=true ad(
bF)end)bD.FocusLost:Connect(function()if ao(bD)then return end bG=false ad(bF)bE
:Set(bD.Text)end)be(self,bE,bz,bA)return bE end function a0:Listbox(bz)local bA=
bz.Height or 177 local bB=self:_item(bA,'Listbox',bz.Name,false)local bC,bD=aj(
'ScrollingFrame',{Bg='Inline',Position=i(1,1),Size=h(1,-2,0,bA-2),Radius=n.
Radius,Border='Outline',ScrollBarThickness=0,CanvasSize=i(0,0)},bB.Frame),{
Options={},Value=nil,Item=bB,Callback=bz.Callback}aA(bD)local bE,bF={},al(bC,{Fg
='InactiveText',Text=bz.Empty or'Nothing here yet',TextSize=13,X=10,Y=2,RowH=n.
ListRowH,Right=8})local bG=function(bG)local bH=bG and'Fast'or false for bI,bJ
in bE do local bK=bD.Value==bJ.Option ad(bJ.Text,bH)J(bJ.Text,'Position',i(bK
and 17 or 8,bJ.TextY),bG,'Smooth')J(bJ.Bar,'BackgroundTransparency',bK and 0 or
1,bG,'Fast')end end function bD:Set(bH,bI)bD.Value=bH bG(true)if not bI then aB(
bD,bH)end end function bD:SetOptions(bH)for bI,bJ in bE do bJ.Button:Destroy()
end bE,bD.Options={},bH for bI,bJ in bH do local bK={Option=bJ}bK.Button=aj(
'TextButton',{Bg='HoveredElement',BackgroundTransparency=1,Position=i(2,2+(bI-1)
*n.ListRowH),Size=h(1,-4,0,n.ListRowH),Radius=n.SmallRadius},bC)Y[bK.Button]=
true bK.Bar=aj('Frame',{Bg='Accent',BackgroundTransparency=1,Position=i(6,6),
Size=i(2,12)},bK.Button)bK.Text=al(bK.Button,{Text=bJ,X=8,TextSize=13,RowH=n.
ListRowH,Right=18,Truncate=Enum.TextTruncate.AtEnd,Fg=function()return bD.Value
==bJ and v.Text or v.InactiveText end})bK.TextY=bK.Text.Position.Y.Offset aO(bK.
Button,function()H(bK.Button,'BackgroundTransparency',0,'Fast')end,function()H(
bK.Button,'BackgroundTransparency',1,'Fast')end)bK.Button.MouseButton1Click:
Connect(function()bD:Set(bJ)end)table.insert(bE,bK)end bC.CanvasSize=i(0,4+#bH*n
.ListRowH)bF.Visible=#bH==0 bG(false)end bD:SetOptions(bz.Options or{})return bD
end function a0:Paragraph(bz)if type(bz)=='string'then bz={Text=bz}end local bA,
bB=self,bz.Title local bC,bD=self:_item(n.Row,'Paragraph',bB,false),bB and n.Row
+3 or 0 if bB then al(bC.Frame,{Text=bB,Truncate=Enum.TextTruncate.AtEnd})end
local bE=aj('TextLabel',{Fg=bz.Color and function()return bz.Color end or
'InactiveText',TextSize=12,TextWrapped=true,Text=bz.Text or'',Position=i(0,bD),
Size=h(1,0,0,14)},bC.Frame)local bF,bG=bh(bE),{Item=bC,Instance=bE}local bH=
function()local bH=math.ceil(bF.TextBounds.Y)local bI=math.max(bD+bH,n.Row)bE.
Size=h(1,0,0,math.max(bH,14))if bI~=bC.Height then bC.Height=bI bC.Frame.Size=h(
1,0,0,bI)bA:Layout(false)end end bF:GetPropertyChangedSignal'TextBounds':
Connect(bH)table.insert(self.Window.ResizeJobs,bH)bH()function bG:Set(bI)bi(bE,
bF,bI)bH()end return bG end function a0:Segmented(bz)local bA,bB=self.Window,bz.
Name local bC=bB and n.DropdownH or n.InputH local bD=self:_item(bC,'Segmented',
bB)if bB then bD.Label=al(bD.Frame,{Text=bB,Truncate=Enum.TextTruncate.AtEnd})
end local bE,bF=bC-n.InputH,n.InputH-2 local bG=aj('Frame',{Bg='Element',
Position=i(1,bE+1),Size=h(1,-2,0,bF),Radius=n.Radius,Border='Outline'},bD.Frame)
ar(bG)local bH,bI=aj('Frame',{Bg=function()return v.Element:Lerp(v.Accent,0.22)
end,Border='Accent',Radius=n.SmallRadius,Position=i(3,3),Size=i(10,bF-6),Visible
=false},bG),{Item=bD,Options=bz.Options or{},Value=bx(bz.Default)[1],Callback=bz
.Callback,Segments={}}local bJ=function()local bJ,bK,bL,bM=bm(bA,bD),math.max(#
bI.Options,1),{},{}for bN=1,bK do local bO=bI.Segments[bN]bL[bN]=(bO and math.
ceil(bO.Meter.TextBounds.X)or 0)+16 end local bN,bO,bP=bJ,bK,true while bP and
bO>0 do bP=false local bQ=bN/bO for bR=1,bK do if not bM[bR]and bL[bR]<=bQ then
bM[bR],bN,bO,bP=bL[bR],bN-bL[bR],bO-1,true end end end local bQ={}for bR=1,bK do
bQ[bR]=bM[bR]or bN/math.max(bO,1)end if bO==0 then local bR=0 for bS=1,bK do bR=
math.max(bR,bL[bS])end for bS=1,bK do bQ[bS]=bR*bK<=bJ and bJ/bK or bL[bS]+bN/bK
end end return bQ end local bK=function(bK)local bL,bM=bJ(),0 for bN=1,bK-1 do
bM+=bL[bN]end return k(bM),k(bM+bL[bK])end local bL=function(bL)for bM,bN in bI.
Segments do local bO,bP=bK(bM)bN.Button.Position=i(bO,0)bN.Button.Size=i(bP-bO,
bF)bN.SetWidth(bP-bO)ad(bN.Text,bL and'Fast'or false)end local bM=table.find(bI.
Options,bI.Value)if bM then local bN,bO=bK(bM)local bP=not bH.Visible bH.Visible
=true J(bH,'Position',i(bN+3,3),bL and not bP,'Smooth')J(bH,'Size',i(bO-bN-6,bF-
6),bL and not bP,'Smooth')else bH.Visible=false end end for bM,bN in bI.Options
do local bO={Option=bN,Hover=false}bO.Button=aj('TextButton',{Size=i(10,bF),
ZIndex=2},bG)bO.Text,bO.SetWidth=am(bO.Button,10,{Text=tostring(bN),TextSize=12,
RowH=bF,ZIndex=2,Fg=function()if bI.Value==bN then return v.Text end return bO.
Hover and v.InactiveText:Lerp(v.Text,0.45)or v.InactiveText end})bO.Meter=al(bG,
{Text=tostring(bN),TextSize=12,W=1000,RowH=bF,TextTransparency=1})bO.Meter:
GetPropertyChangedSignal'TextBounds':Connect(function()bL(false)end)aO(bO.Button
,function()bO.Hover=true ad(bO.Text)end,function()bO.Hover=false ad(bO.Text)end)
bO.Button.MouseButton1Click:Connect(function()if bI.Value==bN then return end bI
:Set(bN)end)bI.Segments[bM]=bO end function bI:Set(bM,bN)bI.Value=bx(bM)[1]bL(
true)if not bN then aB(bI,bI.Value)end end function bI.Display()return bI.Value
~=nil and tostring(bI.Value)or'None'end bL(false)table.insert(bA.ResizeJobs,
function()bL(false)end)bj(self,bD,bI,bz.Description)be(self,bI,bz,bD)return bI
end function a0:PlayerDropdown(bz)local bA,bB=self.Window,b.LocalPlayer local bC
,bD=function(bC)local bD={}for bE,bF in b:GetPlayers()do if bF~=bC and not(bz.
ExcludeSelf and bF==bB)then table.insert(bD,bF.Name)end end table.sort(bD,
function(bE,bF)return string.lower(bE)<string.lower(bF)end)return bD end,table.
clone(bz)bD.Options=bC()bD.Empty=bz.Empty or'No players'bD.DependsOn,bD.Tooltip=
nil,nil local bE=self:Dropdown(bD)local bF=function(bF)local bG=bC(bF)bE:
SetOptions(bG)if bE.Multi then local bH,bI={},false for bJ in bE.Value do if
table.find(bG,bJ)then table.insert(bH,bJ)else bI=true end end if bI then bE:Set(
bH)end elseif bE.Value~=nil and bF and bE.Value==bF.Name then bE:Set(nil)end end
table.insert(bA.Connections,b.PlayerAdded:Connect(function()bF()end))table.
insert(bA.Connections,b.PlayerRemoving:Connect(function(bG)bF(bG)end))local bG=
function(bG)for bH,bI in b:GetPlayers()do if bI.Name==bG then return bI end end
return nil end function bE:GetPlayer()if bE.Multi then local bH={}for bI in bE.
Value do local bJ=bG(bI)if bJ then table.insert(bH,bJ)end end return bH end
return bE.Value and bG(bE.Value)or nil end return bE end local bz,bA,bB={
Whitelist={Text='Whitelisted',Color=Color3.fromRGB(96,200,120)},Target={Text=
'Target',Color=Color3.fromRGB(230,88,88)}},30,20 function a0:PlayerList(bC)local
bD,bE,bF,bG=self.Window,b.LocalPlayer,bC.Actions or{'Whitelist','Target',
'Spectate'},{}for bH,bI in bC.Momentary or{'Spectate'}do bG[bI]=true end local
bH,bI,bJ=bC.Search~=false,bA,4 local bK,bL=bC.Height or 6*bI+4,bH and n.InputH+
bJ or 0 local bM,bN,bO=bL+bK+bJ,bK,self:_item(bL+bK+(#bF>0 and bJ+n.ButtonH or 0
),'PlayerList',bC.Name,false)local bP,bQ,bR,bS,bT,bU,bV={Item=bO,Selected=nil,
Tags={},Value={},Callback=bC.Callback},{},{},{},'',8+bB+8,function(bP)local bQ,
bR=bz[bP]or{},bC.TagColors return bQ.Text or bP,bR and bR[bP]or bQ.Color end if
bH then local bW=aj('Frame',{Bg='Element',Position=i(1,1),Size=h(1,-2,0,n.InputH
-2),Radius=n.Radius,Border='Outline'},bO.Frame)ar(bW)local bX,bY,bZ=aq(bW,{
Position=i(7,0),Size=h(1,-14,1,0),RowH=n.InputH-2,TextSize=13,Placeholder=bC.
Placeholder or'Search players'}),bW:FindFirstChildOfClass'UIStroke',false ac(bY,
'Color',function()return bZ and v.Accent or v.Outline end)bX.Box.Focused:
Connect(function()bZ=true ad(bY)end)bX.Box.FocusLost:Connect(function()if ao(bX.
Box)then return end bZ=false ad(bY)end)bP.SearchBox=bX.Box bX.Box:
GetPropertyChangedSignal'Text':Connect(function()bT=string.lower(bX.Box.Text)bP:
_arrange()end)end local bW=aj('ScrollingFrame',{Bg='Inline',Position=i(1,bL+1),
Size=h(1,-2,0,bK-2),Radius=n.Radius,Border='Outline',ScrollBarThickness=0,
CanvasSize=i(0,0)},bO.Frame)local bX=al(bW,{Fg='InactiveText',Text=bC.Empty or
'No players',TextSize=13,X=10,Y=2,RowH=n.ListRowH,Right=8})bD.WheelTargets=bD.
WheelTargets or{}table.insert(bD.WheelTargets,function(bY)if not bO.Visible or
self.Collapsed==true or self.Tab~=bD.CurrentTab or not aI(bW,bY)then return
false end return bW.AbsoluteCanvasSize.Y>bW.AbsoluteWindowSize.Y+1 end)local bY=
function(bY)return bP.Tags[bY.UserId]end local bZ,b_,b0=function(bZ)local b_=bP.
Selected local b0=b_ and bY(b_)return b0~=nil and b0[bZ]==true end,function()for
bZ,b_ in bS do ad(b_.Text,'Fast')ad(b_.Stroke,'Fast')end end,function(bZ,b_)for
b0,b1 in{16,8}do local b2=bJ*(#bZ-1)for b3,b4 in bZ do b2+=b4.Natural+b1 end if
b2<=b_ then local b3=b_-b2 local b4,b5,b6=k(b3/#bZ),b3%#bZ,{}for b7,b8 in bZ do
b6[b7]=b8.Natural+b1+b4+((b7>#bZ-b5)and 1 or 0)end return b6 end end return nil
end local b1,b2,b3,b4=function()local b1,b2=bm(bD,bO),#bS if b2==0 then return
end for b3,b4 in bS do b4.Natural=math.ceil(b4.Meter.TextBounds.X)end local b3,
b4,b5={},{},0 for b6,b7 in bS do local b8=b7.Natural+8 if#b4>0 and b5+bJ+b8>b1
then table.insert(b3,b4)b4,b5={},0 end b5+=(#b4>0 and bJ or 0)+b8 table.insert(
b4,b7)end table.insert(b3,b4)local b6=(#b3-1)*(n.ButtonH+bJ)bN=bK-b6 bW.Size=h(1
,-2,0,bN-2)for b7,b8 in b3 do local b9,ca,cb=b0(b8,b1),bM-b6+(b7-1)*(n.ButtonH+
bJ),0 for cc,cd in b8 do local ce=b9 and b9[cc]or(k(cc*(b1+bJ)/#b8)-bJ-k((cc-1)*
(b1+bJ)/#b8))cd.Button.Position=i(1+cb,ca+1)cd.Button.Size=i(ce-2,n.ButtonH-2)cd
.SetWidth(ce-2)cb+=ce+bJ end end end,function(b1)local b2=bY(b1)if not b2 then
return nil end local b3={}for b4,b5 in bF do if b2[b5]then table.insert(b3,b5)
end end for b4 in b2 do if not table.find(b3,b4)then table.insert(b3,b4)end end
if#b3==0 then return nil end local b4,b5=bV(b3[1])return#b3>1 and b4..' +'..(#b3
-1)or b4,b5 or v.Accent,b3[1]end,function(b1)local b2=bm(bD,bO)-4 b1.Button.Size
=i(b2,bI)local b3=b1.TagText and math.ceil(b1.TagMeter.TextBounds.X)or 0 local
b4=b3>0 and b3+16 or 8 b1.Tag.Position=i(b2-8-b3,b1.TagY)b1.Tag.Size=i(b3,bI)
local b5=math.min(math.ceil(b1.NameMeter.TextBounds.X),math.max(b2-bU-b4,0))b1.
Name.Size=i(b5,bI)local b6=bU+b5+6 b1.Handle.Position=i(b6,b1.HandleY)b1.Handle.
Size=i(math.max(b2-b4-b6,0),bI)end,function(b1,b2)local b3=bP.Selected==b1.
Player ad(b1.Button,b2 and'Fast'or false)J(b1.Button,'BackgroundTransparency',(
b3 or b1.Hover)and 0 or 1,b2,'Fast')J(b1.Bar,'BackgroundTransparency',b3 and 0
or 1,b2,'Fast')end local b5,b6=function(b5)local b6,b7=b2(b5.Player)b5.TagText,
b5.TagColor=b6,b7 ag(b5.Tag,b6 or'')ag(b5.TagMeter,b6 or'')ad(b5.Tag)b3(b5)end,
function(b5)if bT==''then return true end return string.find(string.lower(b5.
DisplayName),bT,1,true)~=nil or string.find(string.lower(b5.Name),bT,1,true)~=
nil end function bP:_arrange()local b7,b8=2,0 for b9,ca in bR do local cb=b6(ca.
Player)ca.Button.Visible=cb if cb then ca.Button.Position=i(2,b7)b7+=bI b8+=1
end b3(ca)end bW.CanvasSize=i(0,b7+2)bX.Visible=b8==0 ag(bX,#bR>0 and
'No matches'or(bC.Empty or'No players'))end local b7=function(b7)local b8={
Player=b7,Hover=false}b8.Button=aj('TextButton',{Bg=function()return bP.Selected
==b7 and v.HoveredElement:Lerp(v.Accent,0.18)or v.HoveredElement end,
BackgroundTransparency=1,Size=i(10,bI),Radius=n.SmallRadius},bW)Y[b8.Button]=
true b8.Bar=aj('Frame',{Bg='Accent',BackgroundTransparency=1,Position=i(2,k((bI-
14)/2)),Size=i(2,14)},b8.Button)b8.Avatar=aj('ImageLabel',{Bg='Element',Position
=i(8,k((bI-bB)/2)),Size=i(bB,bB),Radius=m,Image=(
'rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48'):format(b7.UserId)},b8.Button)
b8.Name=al(b8.Button,{Text=b7.DisplayName,X=bU,TextSize=13,RowH=bI,Truncate=Enum
.TextTruncate.AtEnd})b8.Handle=al(b8.Button,{Text='@'..b7.Name,X=bU,TextSize=12,
RowH=bI,Fg='InactiveText',Truncate=Enum.TextTruncate.AtEnd})b8.Tag=al(b8.Button,
{Text='',X=0,TextSize=12,RowH=bI,W=10,Fg=function()return b8.TagColor or v.
InactiveText end})b8.NameMeter=al(b8.Button,{Text=b7.DisplayName,TextSize=13,W=
1000,RowH=bI,TextTransparency=1})b8.TagMeter=al(b8.Button,{Text='',TextSize=12,W
=1000,RowH=bI,TextTransparency=1})Y[b8.NameMeter],Y[b8.TagMeter]=true,true b8.
HandleY,b8.TagY=b8.Handle.Position.Y.Offset,b8.Tag.Position.Y.Offset b8.
NameMeter:GetPropertyChangedSignal'TextBounds':Connect(function()b3(b8)end)b8.
TagMeter:GetPropertyChangedSignal'TextBounds':Connect(function()b3(b8)end)aO(b8.
Button,function()b8.Hover=true b4(b8,true)end,function()b8.Hover=false b4(b8,
true)end)b8.Button.MouseButton1Click:Connect(function()bP:Select(bP.Selected~=b7
and b7 or nil)end)b5(b8)b4(b8,false)return b8 end local b8,b9,ca=function(b8,b9)
local ca={}for cb,cc in b:GetPlayers()do if cc~=b8 and not(bC.ExcludeLocal~=
false and cc==bE)and(bC.Filter==nil or bC.Filter(cc))then ca[cc]=true end end
for cb,cc in bQ do if b9 or not ca[cb]then cc.Button:Destroy()bQ[cb]=nil end end
for cb in ca do if not bQ[cb]then bQ[cb]=b7(cb)end end table.clear(bR)for cb,cc
in bQ do table.insert(bR,cc)end table.sort(bR,function(cb,cc)local cd,ce=string.
lower(cb.Player.DisplayName),string.lower(cc.Player.DisplayName)if cd~=ce then
return cd<ce end return cb.Player.UserId<cc.Player.UserId end)if bP.Selected and
not bQ[bP.Selected]then bP.Selected=nil b_()end for cb,cc in bR do b4(cc,false)
end bP:_arrange()end,function(b8)for b9,ca in b:GetPlayers()do if ca.UserId==b8
then return ca end end return nil end,function()local b8={}for b9,ca in bP.Tags
do b8[tostring(b9)]=table.clone(ca)end bP.Value=b8 end local cb=function(cb,cc,
cd)local ce=bP.Tags[cb]if cd then if ce and ce[cc]then return false end if not
ce then ce={}bP.Tags[cb]=ce end ce[cc]=true else if not(ce and ce[cc])then
return false end ce[cc]=nil if next(ce)==nil then bP.Tags[cb]=nil end end ca()
for cf,cg in bR do if cg.Player.UserId==cb then b5(cg)end end b_()return true
end function bP:SetTag(cc,cd,ce,cf)local cg=type(cc)=='number'and cc or cc.
UserId if ce==nil then ce=true end ce=ce and true or false if not cb(cg,cd,ce)
then return false end if not cf then local ch=type(cc)=='table'and cc or b9(cg)
if ch then aB(bP,ch,cd,ce)end end return true end function bP:GetTagged(cc)local
cd={}for ce,cf in bR do local cg=bY(cf.Player)if cg and cg[cc]then table.insert(
cd,cf.Player)end end return cd end function bP:Select(cc)local cd=cc and bQ[cc]
bP.Selected=cd and cc or nil for ce,cf in bR do b4(cf,true)end b_()if cd and cd.
Button.Visible then local ce,cf,cg=cd.Button.Position.Y.Offset,bN-2,bW.
CanvasPosition.Y if ce<cg then bW.CanvasPosition=g(0,math.max(ce-2,0))elseif ce+
bI>cg+cf then bW.CanvasPosition=g(0,ce+bI-cf+2)end end aw(bC.OnSelect,bP.
Selected)end function bP:Refresh()b8(nil,true)end function bP:Set(cc,cd)local ce
={}if type(cc)=='table'then for cf,cg in cc do local ch=tonumber(cf)if ch and
type(cg)=='table'then for ci,cj in cg do if cj==true then ce[ch]=ce[ch]or{}ce[ch
][ci]=true end end end end end local cf={}for cg,ch in bP.Tags do for ci in ch
do if not(ce[cg]and ce[cg][ci])then table.insert(cf,{cg,ci,false})end end end
for cg,ch in ce do for ci in ch do if not(bP.Tags[cg]and bP.Tags[cg][ci])then
table.insert(cf,{cg,ci,true})end end end for cg,ch in cf do bP:SetTag(ch[1],ch[2
],ch[3],cd)end end function bP.Display()local cc=0 for cd,ce in bP.Tags do for
cf in ce do cc+=1 end end return cc..' tagged'end for cc,cd in bF do local ce={
Name=cd}ce.Button=aj('TextButton',{Radius=n.Radius,Border='Outline',
BackgroundTransparency=0},bO.Frame)aY(ce.Button,'Element','HoveredElement',
'Inline')ar(ce.Button)ce.Stroke=ce.Button:FindFirstChildOfClass'UIStroke'ac(ce.
Stroke,'Color',function()return not bG[cd]and bZ(cd)and v.Accent or v.Outline
end)ce.Text,ce.SetWidth=am(ce.Button,10,{Text=cd,TextSize=12,RowH=n.ButtonH-2,Fg
=function()if not bP.Selected then return v.InactiveText end return not bG[cd]
and bZ(cd)and v.Accent or v.Text end})ce.Meter=al(ce.Button,{Text=cd,TextSize=12
,W=1000,RowH=n.ButtonH-2,TextTransparency=1})Y[ce.Meter]=true ce.Meter:
GetPropertyChangedSignal'TextBounds':Connect(function()b1()end)ce.Button.
MouseButton1Click:Connect(function()local cf=bP.Selected if not cf then return
end if bG[cd]then aB(bP,cf,cd,true)else bP:SetTag(cf,cd,not bZ(cd))end end)bS[cc
]=ce end table.insert(bD.Connections,b.PlayerAdded:Connect(function()b8()end))
table.insert(bD.Connections,b.PlayerRemoving:Connect(function(cc)b8(cc)end))
table.insert(bD.ResizeJobs,function()b1()for cc,cd in bR do b3(cd)end end)b1()
b8()bj(self,bO,bP,bC.Description)be(self,bP,bC,bO)return bP end function a0:Row(
bC)bC=bC or{}local bD,bE,bF=self,self.Window,self:_item(n.Row,'Row',nil,false)
local bG={Item=bF,Cells={},Gap=bC.Gap or n.Gap+2}local bH=function(bH)local bI={
}for bJ,bK in bG.Cells do if bK.Item and bK.Item.Visible then table.insert(bI,bK
)end end local bJ,bK=bF.CellWidth or bE.ColumnW-n.Pad*2,bG.Gap local bL,bM=(bJ-
bK*math.max(#bI-1,0))/math.max(#bI,1),0 for bN,bO in bI do bM=math.max(bM,bO.
Item.Height)end for bN,bO in bI do local bP,bQ=k((bN-1)*(bL+bK)),bN==#bI and bJ
or k((bN-1)*(bL+bK)+bL)local bR=bQ-bP local bS=bO.Item.CellWidth~=bR bO.Item.
CellWidth=bR bO.Holder.Size=i(bR,bO.Item.Height)J(bO.Holder,'Position',i(bP,bM-
bO.Item.Height),bH and not bS)if bS then for bT,bU in bO.Jobs do bU()end end end
local bN=#bI>0 local bO=bN~=bF.Visible or(bN and bM~=bF.Height)bF.Visible=bN if
bN then bF.Height=bM bF.Frame.Size=h(1,0,0,bM)end return bO end function bG:
Layout(bI)bH(bI)bD:Layout(bI)end local bI=function()local bI={Jobs={}}bI.Holder=
aj('Frame',{Size=i(0,0)},bF.Frame)bI.Proxy=setmetatable({_item=function(bJ,bK,bL
,bM,bN)local bO=aj('Frame',{Size=h(1,0,0,bK)},bI.Holder)local bP=setmetatable({
Frame=bO,Height=bK,Kind=bL,Name=bM,Section=bI.Proxy,Slots={},Visible=true,Row=bG
},{__index=function(bP,bQ)if bQ=='Y'then return bF.Y+bI.Holder.Position.Y.Offset
end return nil end})bI.Item=bP if bM and bN~=false then table.insert(bE.Index,bP
)end bG:Layout(false)return bP end,Layout=function(bJ,bK)bG:Layout(bK)end},{
__index=bD,__newindex=bD})table.insert(bG.Cells,bI)return bI end setmetatable(bG
,{__index=function(bJ,bK)local bL=a0[bK]if type(bL)~='function'or string.sub(bK,
1,1)=='_'then return nil end return function(bM,...)local bN,bO=bI(),#bE.
ResizeJobs local bP=bL(bN.Proxy,...)for bQ=bO+1,#bE.ResizeJobs do table.insert(
bN.Jobs,bE.ResizeJobs[bQ])end if not bN.Item then bN.Holder:Destroy()table.
remove(bG.Cells,table.find(bG.Cells,bN))end bG:Layout(false)return bP end end})
table.insert(bE.ResizeJobs,function()bH(false)end)bF.Visible=false bD:Layout(
false)return bG end local bC=function(bC)if type(bC)=='table'then return next(bC
)~=nil end return bC~=nil and bC~=false end local bD=function(bD,bE,bF,bG)if
type(bE)=='function'then return bE end return function()local bH=type(bE)==
'string'and bD.Flags[bE]or bE if type(bH)~='table'then return bG end local bI=bH
.Value if bF==nil then return bC(bI)end for bJ,bK in bx(bF)do if type(bI)==
'table'then if bI[bK]then return true end elseif bI==bK then return true end end
return false end end local bE,bF=function(bE,bF)return bD(bE,bF.DependsOn,bF.
DependsValue,true)end,function(bE,bF,bG,bH)if bE.Visible==bF then return end bE.
Visible=bF bE.Fader=bE.Fader or aQ(bE.Frame)if bF then bE.Frame.Visible=true if
bG then bE.Fader:Show(nil,'Fast')end elseif bG then bE.Fader:Hide(function()if
not bE.Visible then bE.Frame.Visible=false end end,'Fast')else bE.Frame.Visible=
false end bE.Section.Window:CloseFloating(true)if not bH then bE.Section:Layout(
bG)end end local bG,bH,bI=function(bG,bH,bI)local bJ=bG.Window local bK={Item=bH
,Check=bE(bJ,bI)}function bK:Evaluate()local bL,bM=pcall(self.Check)return not
bL or(bM and true or false)end function bK:Update(bL)bF(self.Item,self:Evaluate(
),true,bL)end table.insert(bJ.Dependents,bK)bF(bH,bK:Evaluate(),false)end,
function(bG,bH,bI)aO(bH.Frame,function()if not bH.Locked then bG:_showTip(bH,bI)
end end,function()bG:_hideTip(bH)end)end,0.55 local bJ=function(bJ,bK)local bL,
bM=(bK.LockManual or bK.LockCond)and true or false,bK.LockOverlay if bL==(bK.
Locked==true)and(bM or not bL)then return end local bN=not bK.LockReady bK.
Locked=bL if bK.Object then bK.Object.Locked=bL end if bL then bJ:CloseFloating(
true)bJ:_hideTip()if not bM then bM=aj('TextButton',{Name='Locked',Bg=
'Background',Size=h(1,0,1,0),ZIndex=40,Active=true,BackgroundTransparency=1},bK.
Frame)bK.LockOverlay=bM aO(bM,function()if bK.LockedReason and bK.LockedReason~=
''then bJ:_showTip(bK,bK.LockedReason)end end,function()bJ:_hideTip(bK)end)end
bM.Visible=true J(bM,'BackgroundTransparency',bI,not bN)elseif bM then bJ:
_hideTip(bK)H(bM,'BackgroundTransparency',1,'Fast',{Done=function()if not bK.
Locked then bM.Visible=false end end})end end local bK=function(bK,bL,bM,bN)
local bO=bK.Window bL.Object=bM bL.LockedReason=bN.LockedReason bL.LockManual=bN
.Locked==true function bM:SetLocked(bP,bQ)if bQ~=nil then bL.LockedReason=bQ end
bL.LockManual=bP and true or false bJ(bO,bL)end if bN.LockedWhen~=nil then local
bP={Item=bL,Check=bD(bO,bN.LockedWhen,bN.LockedValue,false)}function bP:Evaluate
()local bQ,bR=pcall(self.Check)return bQ and bR and true or false end bO.Lockers
=bO.Lockers or{}table.insert(bO.Lockers,bP)bL.LockCond=bP:Evaluate()end bM.
Locked=false bJ(bO,bL)bL.LockReady=true end for bL,bM in{'Toggle','Label',
'Keybind','Colorpicker','Slider','RangeSlider','Number','Dropdown','Chips',
'Button','Textbox','Listbox','Paragraph','Segmented','PlayerDropdown',
'PlayerList','Divider'}do local bN=a0[bM]a0[bM]=function(bO,bP,...)local bQ=bN(
bO,bP,...)local bR=type(bP)=='table'and type(bQ)=='table'and bQ.Item if bR then
if bP.Tooltip then bH(bO.Window,bR,bP.Tooltip)end bO.Window:_track(bM,bO,bP,bQ)
if bP.DependsOn~=nil then bG(bO,bR,bP)end bK(bO,bR,bQ,bP)end return bQ end end
function a0:_beginDrag()if self.Dropping then return end local bL,bM=self.Window
,aG()local bN,bO,bP,bQ,bR,bS,bT=bM-self.Root.AbsolutePosition,self.Card:
FindFirstChildOfClass'UIStroke',false,function(bN)return bN.Scroll.
AbsolutePosition+g(0,self.Y-bN.Scroll.CanvasPosition.Y)end,function(bN)local bO=
self.Tab local bP,bQ=bO.Columns[1],bO.Columns[2]local bR=(bP.Scroll.
AbsolutePosition.X+bP.Scroll.AbsoluteSize.X+bQ.Scroll.AbsolutePosition.X)/2
local bS=bN.X<bR and bP or bQ local bT,bU=table.find(bS.Sections,self),1 for bV,
bW in bS.Sections do if bW~=self then local bX,bY=bS.Scroll.AbsolutePosition.Y-
bS.Scroll.CanvasPosition.Y+bW.Y+bW.TotalH/2,(bT and bV<bT)and-14 or 14 if bN.Y>
bX+bY then bU+=1 end end end return bS,bU end local bU=function()bP=true self.
Dragging=true bL:CloseFloating()local bU,bV=self.Root.AbsolutePosition,self.Root
.AbsoluteSize local bW=aH(bU)self.Root.Parent=bL.DragLayer self.Root.Size=i(bV.X
,self.TotalH)self.Root.Position=i(bW.X,bW.Y)ad(bO)bS=aj('Frame',{Bg='Accent',
BackgroundTransparency=0.92,Radius=n.CardRadius,Border='Accent',Position=i(bW.X,
bW.Y),Size=i(bV.X,self.TotalH),ZIndex=-1},bL.DragLayer)bT=aQ(bS)bS.Visible=false
bT:Show(nil,'Fast')end local bV,bW=function(bV)if not bP then if(bV-bM).
Magnitude<5 then return end bU()end local bW=aH(bV-bN)H(self.Root,'Position',i(
bW.X,bW.Y),'Follow')local bX,bY=bR(bV)local bZ=table.find(bX.Sections,self)if bX
~=self.Column or bZ~=bY then local b_=self.Column table.remove(b_.Sections,table
.find(b_.Sections,self))table.insert(bX.Sections,math.min(bY,#bX.Sections+1),
self)self.Column=bX if b_~=bX then b_:Layout(true)end bX:Layout(true)end end,
function(bV)if not bP then return end local bW=self.Column local bX=bW.Scroll
local bY,bZ=bX.AbsolutePosition.Y,bX.AbsolutePosition.Y+bX.AbsoluteSize.Y if bV.
X>=bX.AbsolutePosition.X and bV.X<=bX.AbsolutePosition.X+bX.AbsoluteSize.X then
if bV.Y<bY+36 then bW:ScrollTo(bW.Target-8)elseif bV.Y>bZ-36 then bW:ScrollTo(bW
.Target+8)end end local b_=aH(bQ(bW))H(bS,'Position',i(b_.X,b_.Y),'Smooth')end
aJ(bV,function()if not bP then if self.Collapsible then self:SetCollapsed(not
self.Collapsed)end return end local bX=self.Column bX:Layout(true)self.Dragging=
false self.Dropping=true ad(bO)local bY,bZ=aH(bQ(bX)),bS bT:Hide(function()bZ:
Destroy()end)H(self.Root,'Position',i(bY.X,bY.Y),'Smooth',{Done=function()self.
Dropping=false self.Root.Parent=bX.Scroll self.Root.Size=h(1,0,0,self.TotalH)
self.Root.Position=i(0,self.Y)end})end,bW)end function a_:Section(bL)local bM,bN
,bO=self.Window,self.Columns[bL.Side or 1],bL.Description and n.HeaderDescH or n
.HeaderH local bP=aj('Frame',{Name=bL.Name,Size=h(1,0,0,bO)},bN.Scroll)local bQ,
bR=aj('TextButton',{Size=h(1,0,0,bO-8)},bP),false local bS=function()return bR
and v.Text or v.InactiveText end local bT,bU,bV=aU(bQ,bL.Icon or'cube',16,bS,
'Tab'),al(bQ,{Text=bL.Name,X=27,Right=bL.Collapsible and 20 or 0,Fg=bS,Truncate=
Enum.TextTruncate.AtEnd}),bL.Collapsible and aU(bQ,'chevron',12,bS,'Tab',{
AnchorPoint=g(1,0),Position=h(1,-3,0,2)})or nil if bL.Description then al(bQ,{Fg
='InactiveText',Text=bL.Description,TextSize=11,RowH=14,Y=18,Truncate=Enum.
TextTruncate.AtEnd})end local bW,bX=(aj('Frame',{Bg='Inline',Active=true,
Position=i(1,bO+1),Size=h(1,-2,0,0),Radius=n.CardRadius},bP))local bY=aj(
'UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1},bW)ac(bY,
'Color',function()return bX and bX.Dragging and v.Accent or v.Outline end)local
bZ=aj('Frame',{Position=i(n.Pad-1,-1),Size=h(1,-(n.Pad-1)*2,1,2)},bW)bX=
setmetatable({Window=bM,Tab=self,Column=bN,Name=bL.Name,Root=bP,Card=bW,Body=bZ,
Items={},HeaderH=bO,TotalH=bO,CardH=0,Y=0,Dragging=false,Dropping=false,Title=bU
,Collapsible=bL.Collapsible==true,Collapsed=false,Chevron=bV},a0)table.insert(bN
.Sections,bX)table.insert(bM.Sections,bX)local b_=function()bT.Update()ad(bU)if
bV then bV.Update()end end aO(bQ,function()bR=true b_()end,function()bR=false
b_()end)bQ.MouseButton1Down:Connect(function()bX:_beginDrag()end)if bX.
Collapsible then bW.ClipsDescendants=true if bL.NoSave~=true then local b0=self.
Name..'/'..tostring(bL.Name)..'/Collapsed'bX.CollapseFlag={Value=false,Set=
function(b1,b2)bX:SetCollapsed(b2==true)end}bM.Flags[b0]=bX.CollapseFlag end end
bX:Layout(false)if bL.Collapsed then bX:SetCollapsed(true,false)end return bX
end local bL,bM,bN=function(bL)local bM=false if typeof(gethui)=='function'then
bM=pcall(function()bL.Parent=gethui()end)end if not bM then bM=pcall(function()
bL.Parent=game:GetService'CoreGui'end)end if not bM or not bL.Parent then bL.
Parent=b.LocalPlayer:WaitForChild'PlayerGui'end end,function(bL,bM)if bM~=0 then
bL.Position=bL.Position+UDim2.fromOffset(0,bM)end end,function(bL)bL.
SidebarStart=bL.SidebarStart or bL.SidebarY bL.RootTabs=bL.RootTabs or{}bL.
CategoryList=bL.CategoryList or{}end function aZ:Relayout()bN(self)local bO,bP,
bQ=self.SidebarStart,false,false local bR=function(bR)bO+=bQ and n.CategoryToTab
or n.TabPitch bQ,bP=false,true local bS=bO-n.TabH/2 bM(bR.Button,bS-bR.Y)bR.Y=bS
end for bS,bT in self.RootTabs do bR(bT)end for bS,bT in self.CategoryList do
local bU=bO+(bP and n.TabToCategory or 0)bM(bT.Label,bU-bT.Y)bT.Y=bU bO=bU bQ=
true for bV,bW in bT.Tabs do bR(bW)end end self.SidebarY,self.SidebarHasTabs,
self.SidebarAfterCategory=bO,bP,bQ if self.CurrentTab and self.Indicator then J(
self.Indicator,'Position',i(n.Pad+1,self.CurrentTab.Y+1),false,'Soft')end if
self.Holder and self.Height and self.Height<self:_minHeight()then if self.Moved[
self.Holder]then self:SetSize(self.Width,self:_minHeight())else self:_applySize(
self.Width,self:_minHeight())end end end function aZ:Category(bO)bN(self)for bP,
bQ in self.CategoryList do if bQ.Name==bO then self.LastCategory=bQ return bQ
end end local bP={Name=bO,Y=0,Tabs={},Label=al(self.Sidebar,{Fg='InactiveText',
Text=bO,TextSize=11,Weight=Enum.FontWeight.Medium,X=n.Pad+1,RowH=14,Y=-7,W=120})
}table.insert(self.CategoryList,bP)self.LastCategory=bP self:Relayout()return bP
end function aZ:Tab(bO)bN(self)local bP=bO.Category and self:Category(bO.
Category)or self.LastCategory local bQ=setmetatable({Window=self,Name=bO.Name,
Category=bP and bP.Name or nil,Y=0},a_)local bR=aj('TextButton',{Position=i(n.
Pad,bQ.Y),Size=i(n.TabW,n.TabH),ZIndex=2},self.Sidebar)bQ.Button=bR local bS,bT=
false,function()return self.CurrentTab==bQ end local bU,bV=function()return(bT()
or bS)and v.Text or v.InactiveText end,function()return bT()and v.Inline or v.
Background end bQ.Icon=aU(bR,bO.Icon or'cube',16,bU,bV,{Position=i(6,6)})bQ.
Label=al(bR,{Text=bO.Name,X=33,TextSize=13,RowH=n.TabH,Fg=bU,Right=6,Truncate=
Enum.TextTruncate.AtEnd})bQ.LabelY=bQ.Label.Position.Y.Offset bQ.Page=aj('Frame'
,{Name=bO.Name,Size=h(1,0,1,0),Visible=false},self.Pages)bQ.Columns={}for bW=1,2
do local bX=aj('ScrollingFrame',{Position=i(n.Pad+(bW-1)*(self.ColumnW+n.Pad),0)
,Size=h(0,self.ColumnW,1,0),ScrollBarThickness=0,CanvasSize=i(0,0),
ScrollingEnabled=not c.MouseEnabled,ClipsDescendants=true},bQ.Page)local bY,bZ,
b_=setmetatable({Scroll=bX,Sections={},Target=0,ContentH=0,Tab=bQ,ShowTop=false,
ShowBottom=false},a1),function(bY,bZ)local b_=aj('Frame',{Bg='Tab',
BackgroundTransparency=1,Position=bY,Size=i(self.ColumnW,14),ZIndex=4},bQ.Page)
aj('UIGradient',{Rotation=bZ,Transparency=NumberSequence.new(1,0)},b_)return b_
end,n.Pad+(bW-1)*(self.ColumnW+n.Pad)bY.FadeTop,bY.FadeBottom=bZ(i(b_,0),270),
bZ(h(0,b_,1,-14),90)table.insert(self.Columns,bY)bQ.Columns[bW]=bY end local bW=
function()bQ.Icon.Update()ad(bQ.Label)H(bQ.Label,'Position',i(bS and not bT()and
35 or 33,bQ.LabelY),'Smooth')end bQ.Paint=bW aO(bR,function()bS=true bW()end,
function()bS=false bW()end)bR.MouseButton1Click:Connect(function()self:
SelectTab(bQ)end)table.insert(self.Tabs,bQ)table.insert(bP and bP.Tabs or self.
RootTabs,bQ)self:Relayout()if not self.CurrentTab then self:SelectTab(bQ,true)
end return bQ end function aZ:SelectTab(bO,bP)if self.CurrentTab==bO then return
end local bQ=self.CurrentTab self.CurrentTab=bO self:CloseFloating()if bQ then
bQ.Page.Visible=false bQ.Paint()end bO.Page.Visible=true bO.Paint()self.
Indicator.Visible=true J(self.Indicator,'Position',i(n.Pad+1,bO.Y+1),not bP,
'Soft')if not bP then self.Veil.BackgroundTransparency=0 H(self.Veil,
'BackgroundTransparency',1,'Soft')bO.Page.Position=i(0,10)H(bO.Page,'Position',
i(0,0),'Soft')end end function aZ:SetHotkeyActive(bO,bP)local bQ,bR=self.
HotkeyEntries[bO],bP and bO.Key~=nil if bR and not bQ then local bS=aj('Frame',{
Bg='Background',Size=i(40,24),Radius=n.FloatRadius,Border='Outline',Visible=
false},self.Hotkeys)aj('Frame',{Bg='Accent',Position=i(1,5),Size=i(2,14),Radius=
n.SmallRadius},bS)local bT=al(bS,{TextSize=12,X=n.Pad,W=1000,RowH=24,Weight=Enum
.FontWeight.SemiBold})bQ={Frame=bS,Label=bT,Fader=aQ(bS)}self.HotkeyEntries[bO]=
bQ table.insert(self.HotkeyOrder,bO)bT:GetPropertyChangedSignal'TextBounds':
Connect(function()bS.Size=i(math.ceil(bT.TextBounds.X)+n.Pad*2,24)end)ag(bT,(bO.
Name or'Key')..' - '..a4(bO.Key))bS.Size=i(math.ceil(bT.TextBounds.X)+n.Pad*2,24
)bS.Position=i(-14,33*#self.HotkeyOrder+1)bQ.Fader:Show()elseif bQ and bR then
ag(bQ.Label,(bO.Name or'Key')..' - '..a4(bO.Key))return elseif bQ then self.
HotkeyEntries[bO]=nil table.remove(self.HotkeyOrder,table.find(self.HotkeyOrder,
bO))H(bQ.Frame,'Position',i(-14,bQ.Frame.Position.Y.Offset),'Smooth')bQ.Fader:
Hide(function()bQ.Frame:Destroy()end)else return end for bS,bT in self.
HotkeyOrder do H(self.HotkeyEntries[bT].Frame,'Position',i(1,33*bS+1),'Settle')
end end function aZ:Notify(bO)if type(bO)=='string'then bO={Text=bO}end local bP
=aj('Frame',{Bg='Background',Size=i(60,28),Radius=n.FloatRadius,Border='Outline'
,Visible=false},self.Notifications)aU(bP,bO.Icon or'check',14,function()return
j(112,205,132)end,'Background',{Position=i(8,7)})local bQ,bR=al(bP,{Text=bO.Text
,TextSize=12,X=28,RowH=28,W=340,Truncate=Enum.TextTruncate.AtEnd}),{Frame=bP,
Fader=aQ(bP)}table.insert(self.NotifyStack,1,bR)local bS=function()bP.Size=i(
math.min(math.ceil(bQ.TextBounds.X),340)+38,28)if bR.Placed and not bR.Gone then
self:_stackNotifications()end end bQ:GetPropertyChangedSignal'TextBounds':
Connect(bS)bS()function bR.Dismiss()if bR.Gone then return end bR.Gone=true
table.remove(self.NotifyStack,table.find(self.NotifyStack,bR))local bT=bP.
Position H(bP,'Position',i(bT.X.Offset,bT.Y.Offset+12),'Smooth')bR.Fader:Hide(
function()bP:Destroy()end)self:_stackNotifications()end self:
_stackNotifications()bR.Fader:Show()if#self.NotifyStack>6 then self.NotifyStack[
#self.NotifyStack].Dismiss()end task.delay(bO.Duration or 3,bR.Dismiss)end
function aZ:_notifyBottom()local bO,bP=self.Screen.AbsoluteSize.Y-44-8-28,self.
NotifyLimit if bP then local bQ,bR=pcall(bP)if bQ and type(bR)=='number'then bO=
math.min(bO,k(bR)-8-28)end end return bO end function aZ:_stackNotifications()
local bO=self.Screen.AbsoluteSize if bO.X<=0 then return end local bP=self:
_notifyBottom()self.NotifyBottom=bP for bQ,bR in self.NotifyStack do local bS=bR
.Frame local bT,bU=k((bO.X-bS.Size.X.Offset)/2),bP-(bQ-1)*36 if not bR.Placed
then bR.Placed=true bS.Position=i(bT,bU+12)end H(bS,'Position',i(bT,bU),'Settle'
)end end local bO,bP=220,0.45 function aZ:_tip()if self.Tip then return self.Tip
end local bQ=aj('Frame',{Name='Tooltip',Bg='Background',Radius=n.Radius,Border=
'Outline',Visible=false,Size=i(40,24),ZIndex=60},self.Screen)local bR=aj(
'TextLabel',{Fg='Text',TextSize=12,TextWrapped=true,Position=i(8,6),Size=i(bO,
200),ZIndex=61},bQ)local bS={Frame=bQ,Text=bR,Fader=aQ(bQ)}function bS.Fit()
local bT=bR.TextBounds bQ.Size=i(math.ceil(math.min(bT.X,bO))+16,math.ceil(bT.Y)
+12)end bR:GetPropertyChangedSignal'TextBounds':Connect(bS.Fit)self.Tip=bS
return bS end function aZ:_showTip(bQ,bR)local bS,bT=self:_tip(),{}bS.Token,bS.
Owner=bT,bQ task.delay(bP,function()if bS.Token~=bT or not self.Visible or not
bQ.Frame.Visible then return end ag(bS.Text,bR)bS.Fit()local bU,bV,bW,bX=bQ.
Frame.AbsolutePosition,bQ.Frame.AbsoluteSize,self.Screen.AbsoluteSize,bS.Frame.
Size local bY=aH(g(bU.X,bU.Y+bV.Y+6))local bZ,b_=math.clamp(bY.X,4,math.max(4,bW
.X-bX.X.Offset-4)),bY.Y if b_+bX.Y.Offset>bW.Y-4 then b_=aH(bU).Y-bX.Y.Offset-6
end bZ,b_=l(bZ),l(b_)bS.Frame.Position=i(bZ,b_+4)H(bS.Frame,'Position',i(bZ,b_),
'Smooth')bS.Fader:Show(nil,'Fast')end)end function aZ:_hideTip(bQ)local bR=self.
Tip if not bR or(bQ and bR.Owner~=bQ)then return end bR.Token,bR.Owner=nil,nil
if bR.Frame.Visible then bR.Fader:Hide(nil,'Fast')end end local bQ=function(bQ)
if bQ.Buttons then return bQ.Buttons end local bR,bS=bQ.Callback,{}if bQ.Cancel
~=false then table.insert(bS,{Text=bQ.Cancel or'Cancel',Cancel=true,Callback=
function()aw(bR,false)end})end table.insert(bS,{Text=bQ.Confirm or'Confirm',
Primary=true,Delay=bQ.Delay,Callback=function()aw(bR,true)end})return bS end
function aZ:Dialog(bR)bR=bR or{}local bS={Options=bR,Closed=false}function bS.
Close()if bS.Closed then return end bS.Closed=true local bT=table.find(self.
DialogQueue,bS)if bT then table.remove(self.DialogQueue,bT)end if bS.Shut then
bS.Shut()end end if self.ActiveDialog then table.insert(self.DialogQueue,bS)else
self:_openDialog(bS)end return bS end function aZ:_openDialog(bR)local bS,bT=bR.
Options,n.Pad local bU=bS.Width or 320 self.ActiveDialog=bR self:CloseSearch()
self:CloseFloating()self:_hideTip()local bV=aj('Frame',{Name='DialogHost',Size=
h(1,0,1,0),Visible=false,ZIndex=25},self.Root)local bW=aj('TextButton',{
BackgroundTransparency=0.45,BackgroundColor3=Color3.new(0,0,0),Size=h(1,0,1,0),
Radius=n.WindowRadius},bV)local bX=aj('TextButton',{Bg='Background',Size=i(bU,
120),Radius=n.WindowRadius,Border='Outline'},bW)al(bX,{Text=bS.Title or'',
TextSize=14,Weight=Enum.FontWeight.SemiBold,X=bT*2,Y=bT+2,RowH=20,W=bU-bT*4,
Truncate=Enum.TextTruncate.AtEnd})local bY,bZ,b_,b0=aj('TextLabel',{Fg=
'InactiveText',TextSize=13,TextWrapped=true,Text=bS.Text or'',Position=i(bT*2,42
),Size=i(bU-bT*4,200)},bX),aS(bV,bW,0),{},120 local b1=function(b1)return i(k((
self.Width-bU)/2),k((self.Height-b0)/2)+b1)end local b2=function()local b2=(bS.
Text and bS.Text~='')and math.ceil(bY.TextBounds.Y)or 0 local b3=42+b2+(b2>0 and
18 or 4)b0=b3+28+bT*2 bX.Size=i(bU,b0)local b4=bU-bT*2 for b5=#b_,1,-1 do local
b6=b_[b5]b6.Width=math.max(b6.Width or 0,76,math.ceil(b6.Text.TextBounds.X)+28)
b4-=b6.Width b6.Button.Position=i(b4+1,b3+1)b6.Button.Size=i(b6.Width-2,26)b6.
Text.Position=i(k((b6.Width-2-math.ceil(b6.Text.TextBounds.X))/2),b6.TextY)b4-=6
end if bR.Shown then H(bX,'Position',b1(0),'Smooth')end end bR.Place=function()
bX.Position=b1(0)end local b3=function(b3)if not b3.Enabled or bR.Closed then
return end bR.Close()aw(b3.Spec.Callback)end bR.Accept=function()local b4 for b5
,b6 in b_ do if b6.Spec.Primary then b4=b6 end end b3(b4 or b_[#b_])end bR.
Dismiss=function()if bS.Dismissable==false then return end for b4,b5 in b_ do if
b5.Spec.Cancel then b3(b5)return end end bR.Close()end for b4,b5 in bQ(bS)do
local b6,b7={Spec=b5,Enabled=true,Hover=false},b5.Primary==true b6.Button=aj(
'TextButton',{Bg=function()local b8=(b7 and b6.Enabled)and v.Element:Lerp(v.
Accent,0.25)or v.Element return(b6.Hover and b6.Enabled)and b8:Lerp(v.
HoveredElement,0.5)or b8 end,Border=function()return(b7 and b6.Enabled)and v.
Accent or v.Outline end,BackgroundTransparency=0,Radius=n.Radius,Size=i(74,26)},
bX)ar(b6.Button)b6.Stroke=b6.Button:FindFirstChildOfClass'UIStroke'b6.Fill=aj(
'Frame',{Bg='Accent',BackgroundTransparency=0.75,Size=h(0,0,1,0),Radius=n.Radius
,Visible=false},b6.Button)b6.Text=al(b6.Button,{Text=b5.Text or'OK',TextSize=13,
RowH=26,Fg=function()return b6.Enabled and v.Text or v.InactiveText end})b6.
TextY=b6.Text.Position.Y.Offset b6.Text:GetPropertyChangedSignal'TextBounds':
Connect(b2)local b8=function()ad(b6.Button,'Fast')ad(b6.Stroke,'Fast')ad(b6.Text
,'Fast')end aO(b6.Button,function()b6.Hover=true b8()end,function()b6.Hover=
false b8()end)b6.Button.MouseButton1Click:Connect(function()b3(b6)end)local b9=
tonumber(b5.Delay)if b9 and b9>0 then b6.Enabled,b6.Remaining=false,b9 b6.Fill.
Visible=true ag(b6.Text,('%s (%d)'):format(b5.Text or'OK',math.ceil(b9)))local
ca=math.ceil(b9)local function cb(cc)if bR.Closed then C[cb]=nil return end b6.
Remaining-=cc b6.Fill.Size=h(math.clamp(1-b6.Remaining/b9,0,1),0,1,0)if b6.
Remaining<=0 then C[cb]=nil b6.Enabled=true ag(b6.Text,b5.Text or'OK')H(b6.Fill,
'BackgroundTransparency',1,'Fast')b8()elseif math.ceil(b6.Remaining)~=ca then ca
=math.ceil(b6.Remaining)ag(b6.Text,('%s (%d)'):format(b5.Text or'OK',ca))end end
C[cb]=true end b_[b4]=b6 end bR.Buttons=b_ bY:GetPropertyChangedSignal
'TextBounds':Connect(b2)b2()bW.MouseButton1Click:Connect(function()bR.Dismiss()
end)bR.Shut=function()if self.ActiveDialog==bR then self.ActiveDialog=nil end H(
bX,'Position',b1(7),'Fast')bZ:Hide(function()bV:Destroy()local b4=table.remove(
self.DialogQueue,1)if b4 and not self.ActiveDialog then self:_openDialog(b4)end
end)end bR.Shown=true bX.Position=b1(10)H(bX,'Position',b1(0),'Smooth')bZ:Show()
end function aZ:ApplyTheme(bR,bS)local bT=o[bR]if not bT then return end for bU,
bV in bT do v[bU]=bV end self.ThemeName=bR local bU={}for bV,bW in self.Tabs do
if bW~=self.CurrentTab then for bX,bY in bW.Page:GetDescendants()do bU[bY]=true
end end end for bV in U do ad(bV,not bU[bV]and'Soft'or false)end for bV,bW in
self.ThemeRows do bW.Color:Set(v[bW.Key],nil,true)end if not bS then self:
Notify(('Applied "%s" theme.'):format(bR))end end function aZ:SetThemeColor(bR,
bS)v[bR]=bS self.PendingThemeKeys[bR]=true end function aZ:_flushThemeColors(bR)
self.ThemeClock+=bR if next(self.PendingThemeKeys)==nil or self.ThemeClock<
3.333333333333333E-2 then return end self.ThemeClock=0 for bS in self.
PendingThemeKeys do local bT=V[bS]if bT then for bU,bV in bT do I(bU,bV,v[bS])
end end self.PendingThemeKeys[bS]=nil end for bS in W do ad(bS,false)end end
local bR=3 local bS,bT=function(bS)local bT,bU=pcall(function()return game:
GetService'ContentProvider'end)if not bT or not bU then return end local bV={}
for bW,bX in{Enum.FontWeight.Regular,Enum.FontWeight.Medium,Enum.FontWeight.
SemiBold,Enum.FontWeight.Bold}do local bY=Instance.new'TextLabel'bY.Text=
'Flora'bY.FontFace=Font.new(bS,bX,Enum.FontStyle.Normal)table.insert(bV,bY)end
local bW=false task.spawn(function()pcall(bU.PreloadAsync,bU,bV)pcall(function()
local bX=Instance.new'GetTextBoundsParams'bX.Text,bX.Size,bX.Width='Flora',13,
1000 bX.Font=Font.new(bS,y,Enum.FontStyle.Normal)game:GetService'TextService':
GetTextBoundsAsync(bX)end)bW=true end)local bX=os.clock()while not bW and os.
clock()-bX<bR do task.wait()end for bY,bZ in bV do bZ:Destroy()end end,{0.1,0.5,
1.5,3}function aZ:_remeasureSoon()self.MeasureToken={}local bU=self.MeasureToken
task.spawn(function()local bV=os.clock()for bW,bX in bT do local bY=bX-(os.
clock()-bV)if bY>0 then task.wait(bY)end if self.MeasureToken~=bU or not self.
Screen or not self.Screen.Parent then return end if not self.Resizing then local
bZ,b_=self.Width,self.Height self:_applySize(bZ+1,b_)task.wait()if self.Width==
bZ+1 and self.Height==b_ then self:_applySize(bZ,b_)end end end end)end function
aZ:SetCasing(bU,bV)w=bU ah()self:_remeasureSoon()if not bV then self:Notify((
'Set casing to "%s".'):format(bU))end end function aZ:SetFont(bU)x=s[bU]or bU
ah()self:_remeasureSoon()end function aZ:SetTextWeight(bU)y=Enum.FontWeight[bU]
ah()self:_remeasureSoon()end function aZ:CloseFloating(bU)if self.OpenDropdown
then self.OpenDropdown:Toggle(false)end self:ClosePopup()if not bU then self:
CloseSettings()end end function aZ:OpenSettings(bU)if self.ShownPanel==bU then
return end self:CloseFloating()self.ShownPanel=bU bU.OpenedAt=os.clock()bU.Slide
=-6 bU.Follow()bU.Fader:Show()H(bU,'Slide',0,'Settle',{Step=bU.Follow})bU.Paint(
)end function aZ:CloseSettings()local bU=self.ShownPanel if not bU then return
end self.ShownPanel=nil local bV=self.OpenDropdown if bV and bV.Input:
IsDescendantOf(bU.Frame)then bV:Toggle(false)end local bW=self.ActivePopup if bW
and bW.Anchor and bW.Anchor:IsDescendantOf(bU.Frame)then self:ClosePopup()end if
self.Listening and self.Listening.Chip and self.Listening.Chip:IsDescendantOf(bU
.Frame)then local bX=self.Listening self.Listening,bX.Listening=nil,false bX.
Refresh()end H(bU,'Slide',-4,'Fast',{Step=bU.Follow})bU.Fader:Hide()bU.Paint()
end function aZ:ClosePopup()local bU=self.ActivePopup if not bU then return end
self.ActivePopup=nil self.LastPopupAnchor,self.LastPopupTime=bU.Anchor,os.clock(
)if bU.OnClose then bU.OnClose()end local bV=bU.Frame.Position H(bU.Frame,
'Position',i(bV.X.Offset,bV.Y.Offset-4),'Fast')bU.Fader:Hide()end function aZ:
_openPopup(bU,bV,bW)if self.LastPopupAnchor==bV and os.clock()-self.
LastPopupTime<0.2 then return false end self:ClosePopup()local bX,bY,bZ=aH(bW),
self.Screen.AbsoluteSize,bU.Frame.Size local b_,b0=math.clamp(k(bX.X),8,math.
max(8,bY.X-bZ.X.Offset-8)),math.clamp(k(bX.Y),8,math.max(8,bY.Y-bZ.Y.Offset-8))
bU.Anchor=bV bU.Frame.Position=i(b_,b0-6)H(bU.Frame,'Position',i(b_,b0),'Settle'
)bU.Fader:Show()self.ActivePopup=bU return true end function aZ:OpenKeybindMenu(
bU,bV)local bW=self.KeybindMenu bW.Target=bV bW.Paint(false)local bX,bY=bU.
AbsolutePosition,bU.AbsoluteSize self:_openPopup(bW,bU,g(bX.X,bX.Y+bY.Y+n.Gap))
end function aZ:OpenPicker(bU,bV)local bW=self.Picker if self.LastPopupAnchor==
bU and os.clock()-self.LastPopupTime<0.2 then return end local bX,bY=bU.
AbsolutePosition,bU.AbsoluteSize bW.Target=bV bW.Sync()self:_openPopup(bW,bU,g(
bX.X-8,bX.Y+bY.Y+n.Pad))end function aZ:_clamped(bU,bV,bW)local bX,bY,bZ=self.
Screen.AbsoluteSize,bU.AbsoluteSize,bU.AnchorPoint local b_=math.min(60,bY.X)
local b0,b1=math.clamp(bV-bZ.X*bY.X,b_-bY.X,math.max(b_-bY.X,bX.X-b_)),math.
clamp(bW-bZ.Y*bY.Y,0,math.max(0,bX.Y-30))return i(l(b0+bZ.X*bY.X),l(b1+bZ.Y*bY.Y
))end function aZ:_modalPosition(bU)return i(k((self.Width-420)/2),k((self.
Height-340)/2)+bU)end local bU=function(bU,bV,bW)local bX=math.clamp(k(bU),bV,
math.max(bV,bW))return bX-bX%2 end function aZ:_minHeight()local bV=math.ceil(
self.SidebarY+n.TabH/2+n.Gap+n.SearchH+n.Pad)return bU(math.max(self.MinSize.Y,
bV+bV%2),0,math.huge)end function aZ:_applySize(bV,bW)self.Width,self.Height=bV,
bW self.ColumnW=(bV-n.ContentX-n.Pad*3)/2 self.Holder.Size=i(bV,bW)for bX,bY in
self.Tabs do for bZ,b_ in bY.Columns do local b0=n.Pad+(bZ-1)*(self.ColumnW+n.
Pad)b_.Scroll.Position=i(b0,0)b_.Scroll.Size=h(0,self.ColumnW,1,0)b_.FadeTop.
Position,b_.FadeTop.Size=i(b0,0),i(self.ColumnW,14)b_.FadeBottom.Position,b_.
FadeBottom.Size=h(0,b0,1,-14),i(self.ColumnW,14)b_:ClampScroll()if b_.Scroll.
CanvasPosition.Y>b_.Target then I(b_.Scroll,'CanvasPosition',g(0,b_.Target))end
end end for bX,bY in self.ResizeJobs do bY()end if self.Search and not self.
Search.Open then self.Search.Modal.Position=self:_modalPosition(0)end end
function aZ:SetSize(bV,bW)bV=bU(bV,self.MinSize.X,math.huge)bW=bU(bW,self:
_minHeight(),math.huge)local bX=self.Holder.Position I(self.Holder,'Position',i(
bX.X.Offset+(bV-self.Width)/2,bX.Y.Offset+(bW-self.Height)/2))self.Moved[self.
Holder]=true self:_applySize(bV,bW)end function aZ:_beginResize(bV,bW,bX)if self
.Search.Open then return end self:CloseFloating()local bY,bZ,b_,b0,b1=aG(),self.
Width,self.Height,self:_minHeight(),self.Holder.Position local b2,b3=b1.X.Offset
-bZ/2,b1.Y.Offset-b_/2 aJ(function(b4)local b5,b6=b4-bY,self.Screen.AbsoluteSize
local b7,b8=bV==1 and bU(bZ+b5.X,self.MinSize.X,b6.X-b2-4)or bZ,bW==1 and bU(b_+
b5.Y,b0,b6.Y-b3-4)or b_ if b7==self.Width and b8==self.Height then return end
self.Moved[self.Holder]=true I(self.Holder,'Position',i(b2+b7/2,b3+b8/2))self:
_applySize(b7,b8)end,bX)end function aZ:_buildResize()local bV,bW=0,false local
bX=function()return(bV>0 or bW)and v.InactiveText or v.Outline end local bY=aU(
self.Root,'grip',12,bX,'Tab',{AnchorPoint=g(1,1),Position=h(1,-2,1,-2),ZIndex=15
})local bZ=function(bZ,b_,b0,b1,b2,b3)local b4=aj('TextButton',{Name=bZ,
AnchorPoint=b1,Position=b_,Size=b0,ZIndex=16},self.Root)aO(b4,function()bV+=1 bY
.Update()end,function()bV-=1 bY.Update()end)b4.MouseButton1Down:Connect(function
()bW,self.Resizing=true,true bY.Update()self:_beginResize(b2,b3,function()bW,
self.Resizing=false,false bY.Update()end)end)table.insert(self.ResizeHandles,b4)
end bZ('ResizeRight',h(1,3,0,12),h(0,6,1,-30),g(1,0),1,0)bZ('ResizeBottom',h(0,
12,1,3),h(1,-30,0,6),g(0,1),0,1)bZ('ResizeCorner',h(1,3,1,3),i(18,18),g(1,1),1,1
)end function aZ:IsDragging()return P>0 end function aZ:SetShadows(bV)self.
ShadowsOff=not bV for bW,bX in at do bW.Parent=bV and bX or nil end end function
aZ:_makeDraggable(bV,bW,bX)bV.InputBegan:Connect(function(bY)if not aE(bY)then
return end local bZ,b_=aG(),bW.Position if bX and not bX(bZ)then return end aJ(
function(b0)local b1=b0-bZ if b1.Magnitude<1 and not self.Moved[bW]then return
end self.Moved[bW]=true H(bW,'Position',self:_clamped(bW,b_.X.Offset+b1.X,b_.Y.
Offset+b1.Y),'Follow')end)end)end function aZ:_overControl(bV)if self.Search.
Open then return true end if self.OpenDropdown and aI(self.OpenDropdown.Panel,bV
)then return true end if self.ActivePopup and aI(self.ActivePopup.Frame,bV)then
return true end if self.ShownPanel and aI(self.ShownPanel.Frame,bV)then return
true end if aI(self.SearchButton,bV)then return true end for bW,bX in self.
ResizeHandles do if aI(bX,bV)then return true end end for bW,bX in self.Tabs do
if aI(bX.Button,bV)then return true end end if self.CurrentTab then for bW,bX in
self.CurrentTab.Columns do if aI(bX.Scroll,bV)then for bY,bZ in bX.Sections do
if aI(bZ.Root,bV)then return true end end end end end return false end function
aZ:_popupFrame(bV,bW)local bX=aj('Frame',{Size=i(bV,bW),Visible=false,Active=
true},self.Popups)local bY=aj('TextButton',{Bg='Background',Size=h(1,0,1,0),
Radius=n.PopupRadius,Border='Outline'},bX)av(bY,'Large')local bZ={}self:
_makeDraggable(bY,bX,function(b_)for b0,b1 in bZ do if aI(b1,b_,6)then return
false end end return true end)return bX,bY,bZ end function aZ:_buildKeybindMenu(
)local bV,bW,bX,bY=n.Pad,n.Gap,n.InputH,202 local bZ=bY-bV*2 local b_,b0,b1,b2=(
bZ-bW)/2,self:_popupFrame(bY,bV*2+bX*2+bW)local b3,b4={Frame=b0,Fader=aS(b0,b1,
16),Target=nil},aj('Frame',{Bg='Accent',Size=i(b_-2,bX-2),Position=i(bV+b_+bW+1,
bV+1),Radius=n.Radius,Border='Outline'},b1)ar(b4)local b5=aj('TextButton',{
Position=i(bV,bV),Size=i(b_,bX),ZIndex=2},b1)am(b5,b_,{Text='On Toggle',RowH=bX}
)local b6=aj('TextButton',{Position=i(bV+b_+bW,bV),Size=i(b_,bX),ZIndex=2},b1)
am(b6,b_,{Text='On Hold',RowH=bX})local b7=aj('TextButton',{Position=i(bV+1,bV+
bX+bW+1),Size=i(bZ-2,bX-2),Radius=n.Radius,Border='Outline',
BackgroundTransparency=0},b1)aY(b7,'Element')ar(b7)table.insert(b2,b5)table.
insert(b2,b6)table.insert(b2,b7)local b8=k(bZ/2)aU(b7,'reset',14,'Text',
'Element',{Position=i(b8-32,5)})al(b7,{Text='Reset',X=b8-12,RowH=bX-2,W=50})
function b3.Paint(b9)local ca=b3.Target if not ca then return end local cb=ca.
Mode=='Hold'and bV+b_+bW or bV J(b4,'Position',i(cb+1,bV+1),b9,'Knob')end b5.
MouseButton1Click:Connect(function()if b3.Target then b3.Target.Mode='Toggle'b3.
Paint(true)aB(b3.Target,b3.Target.Key,b3.Target.Mode)end end)b6.
MouseButton1Click:Connect(function()if b3.Target then b3.Target.Mode='Hold'b3.
Paint(true)aB(b3.Target,b3.Target.Key,b3.Target.Mode)end end)b7.
MouseButton1Click:Connect(function()if b3.Target then b3.Target:Set(nil)end self
:ClosePopup()end)self.KeybindMenu=b3 end function aZ:_buildPicker()local bV,bW,
bX=n.Pad,n.Gap,216 local bY,bZ,b_=bX-bV*3-12,168,12 local b0=bV+bZ+bV local b1=
b0+b_+bV local b2=b1+n.Row+bW local b3,b4,b5=self:_popupFrame(bX,b2+n.InputH+bV)
local b6,b7={Frame=b3,Fader=aS(b3,b4,16),Target=nil,H=0,S=0,V=1,Alpha=0,Dragging
=false},aj('Frame',{BackgroundTransparency=0,Position=i(bV+1,bV+1),Size=i(bY-2,
bZ-2),Radius=n.Radius,Border='Outline'},b4)local b8=aj('Frame',{
BackgroundTransparency=0,BackgroundColor3=Color3.new(1,1,1),Size=h(1,0,1,0),
Radius=n.Radius},b7)aj('UIGradient',{Transparency=NumberSequence.new(0,1)},b8)
local b9=aj('Frame',{BackgroundTransparency=0,BackgroundColor3=Color3.new(0,0,0)
,Size=h(1,0,1,0),Radius=n.Radius},b7)aj('UIGradient',{Rotation=90,Transparency=
NumberSequence.new(1,0)},b9)local ca=function(ca)local cb=n.PickerKnob local cc=
aj('Frame',{Name='Knob',BackgroundTransparency=0,AnchorPoint=g(0.5,0.5),Size=i(
cb,cb),Radius=m,ZIndex=3},ca)local cd=aj('UIStroke',{Thickness=2},cc)ac(cd,
'Color','Text')av(cc,'PickerKnob')return cc end local cb=ca(b7)b6.SVKnob=cb
local cc=(n.PickerKnob+4)/2-1 local cd,ce,cf,cg=function(cd)return l(cc-cc*2*cd)
end,function(cd,ce,cf)return aD((cd-ce-cc)/(cf-cc*2))end,aj('Frame',{
BackgroundTransparency=0,BackgroundColor3=Color3.new(1,1,1),Position=i(bV*2+bY+1
,bV+1),Size=i(b_-2,bZ-2),Radius=n.Radius,Border='Outline'},b4),{}for ch=0,6 do
table.insert(cg,ColorSequenceKeypoint.new(ch/6,Color3.fromHSV((ch/6)%1,1,1)))end
aj('UIGradient',{Rotation=90,Color=ColorSequence.new(cg)},cf)local ch,ci=ca(cf),
aj('Frame',{Bg='Background',Position=i(bV+1,b0+1),Size=i(bX-bV*2-2,b_-2),Radius=
n.Radius,Border='Outline'},b4)local cj=aj('CanvasGroup',{Name='AlphaClip',
BackgroundTransparency=0,BackgroundColor3=Color3.new(1,1,1),Size=h(1,0,1,0),
Radius=n.Radius},ci)for ck=0,48 do for cl=0,2 do if(ck+cl)%2==1 then aj('Frame',
{BackgroundTransparency=0,BackgroundColor3=j(190,190,190),Position=i(ck*4,cl*4),
Size=i(4,4)},cj)end end end local ck=aj('Frame',{BackgroundTransparency=0,Size=
h(1,0,1,0)},cj)aj('UIGradient',{Transparency=NumberSequence.new(0,1)},ck)local
cl=ca(ci)al(b4,{Text='Animations',X=bV,Y=b1})local cm=aj('Frame',{Position=i(bV,
b2),Size=i(bX-bV*2,n.InputH)},b4)for cn,co in{b7,cf,ci,cm}do table.insert(b5,co)
end local cn=function()local cn,co=Color3.fromHSV(b6.H,b6.S,b6.V),Color3.
fromHSV(b6.H,1,1)b7.BackgroundColor3=co cb.BackgroundColor3=cn cb.Position=h(b6.
S,cd(b6.S),1-b6.V,cd(1-b6.V))ch.Position=h(0.5,0,b6.H,cd(b6.H))ch.
BackgroundColor3=co ck.BackgroundColor3=cn cl.Position=h(b6.Alpha,cd(b6.Alpha),
0.5,0)cl.BackgroundColor3=cn end local co=function()cn()if b6.Target then b6.
Target:Set(Color3.fromHSV(b6.H,b6.S,b6.V),b6.Alpha)end end function b6.Sync()
local cp=b6.Target if not cp then return end local cq,cr,cs=cp.Value:ToHSV()if
cr>0 and cs>0 then b6.H=cq end b6.S,b6.V,b6.Alpha=cr,cs,cp.Alpha or 0 cn()if b6.
Animation then b6.Animation:Set(cp.Animation or'None',true)end end local cp=
function(cp,cq,cr)local cs=aj('TextButton',{Position=i(-6,-6),Size=h(1,12,1,12),
ZIndex=5},cp)cs.InputBegan:Connect(function(ct)if not aE(ct)then return end b6.
Dragging=true cr(aG())aJ(cr,function()b6.Dragging=false end)end)end cp(b7,cb,
function(cq)b6.S=ce(cq.X,b7.AbsolutePosition.X,b7.AbsoluteSize.X)b6.V=1-ce(cq.Y,
b7.AbsolutePosition.Y,b7.AbsoluteSize.Y)co()end)cp(cf,ch,function(cq)b6.H=math.
min(ce(cq.Y,cf.AbsolutePosition.Y,cf.AbsoluteSize.Y),0.9999)co()end)cp(ci,cl,
function(cq)b6.Alpha=ce(cq.X,ci.AbsolutePosition.X,ci.AbsoluteSize.X)co()end)
self.Picker=b6 b6.Animation=by(self,cm,{Options={'None','Rainbow','Pulse'},
Default='None',MaxRows=3,Callback=function(cq)if b6.Target then b6.Target.
Animation=cq end end})b6.OnClose=function()b6.Animation:Toggle(false)end end
local bV=function(bV,bW,bX)local bY=string.lower(bV)local bZ,b_=string.find(bY,
bW,1,true)if bX and not bZ then return nil end if bZ then local b0=bZ==1 or
string.find(string.sub(bY,bZ-1,bZ-1),'[%s%p]')~=nil local b1=(bY==bW and 1000)or
(bZ==1 and 800)or(b0 and 600)or(400-bZ)return b1,{{bZ,b_}}end local b0,b1,b2,b3=
{},100,1,-2 for b4=1,#bW do local b5=string.find(bY,string.sub(bW,b4,b4),b2,true
)if not b5 then return nil end local b6=b5==1 or string.find(string.sub(bY,b5-1,
b5-1),'[%s%p]')~=nil b1+=(b5==b3+1 and 12 or 0)+(b6 and 10 or 0)-math.min(b5-b2,
6)local b7=b0[#b0]if b7 and b7[2]==b5-1 then b7[2]=b5 else table.insert(b0,{b5,
b5})end b3,b2=b5,b5+1 end return b1,b0 end function aZ:_buildSearch()local bW,bX
,bY,bZ,b_,b0=420,340,n.Pad,48,40,aj('Frame',{Name='SearchHost',Size=h(1,0,1,0),
Visible=false,ZIndex=20},self.Root)local b1=aj('TextButton',{
BackgroundTransparency=0.45,BackgroundColor3=Color3.new(0,0,0),Size=h(1,0,1,0),
Radius=n.WindowRadius},b0)local b2=aj('TextButton',{Bg='Background',Position=
self:_modalPosition(0),Size=i(bW,bX),Radius=n.WindowRadius,Border='Outline'},b1)
al(b2,{Text='Search',TextSize=14,Weight=Enum.FontWeight.SemiBold,X=bY*2,Y=bY+2,
RowH=20,W=200})local b3=al(b2,{Fg='InactiveText',TextSize=11,X=bW-bY*2-120,Y=bY+
2,RowH=20,W=120})local b4=b3.Position.Y.Offset b3:GetPropertyChangedSignal
'TextBounds':Connect(function()b3.Position=i(bW-bY*2-math.ceil(b3.TextBounds.X),
b4)end)local b5=aj('Frame',{Bg='Inline',Position=i(bY*2+1,43),Size=i(bW-bY*4-2,
34),Radius=n.PillRadius,Border='Outline'},b2)aU(b5,'search',14,'InactiveText',
'Inline',{Position=i(10,10)})local b6=aq(b5,{Position=i(34,0),Size=h(1,-44,1,0),
RowH=34,TextSize=13,Placeholder='Type to search...'})local b7,b8=b6.Box,bX-88-bY
-24 local b9=aj('ScrollingFrame',{Position=i(bY*2,88),Size=i(bW-bY*4+6,b8),
CanvasSize=i(0,0),ScrollBarThickness=2,ScrollBarImageTransparency=0},b2)ac(b9,
'ScrollBarImageColor3','Accent')al(b2,{Fg='InactiveText',Text=
'\u{2191} \u{2193}  choose      Enter  open      Esc  close',TextSize=11,X=bY*2,
Y=bX-bY-18,RowH=16,W=bW-bY*4})local ca,cb,cc,cd,ce,cf,cg=am(b2,bW,{Fg=
'InactiveText',Text='Find any tab, section or setting',Y=160}),{Overlay=b1,Modal
=b2,Fader=aS(b0,b1,0),Open=false,Rows={},Dirty=false,Box=b7,Input=b6,Order={},
Selected=1,CountLabel=b3},function(ca)self:CloseSearch()if ca.Page then self:
SelectTab(ca)return end local cb,cc=ca.Section and ca.Section.IsPanel and ca.
Section or nil,ca if cb then ca=cb.OwnerItem end local cd=ca.Section or ca self:
SelectTab(cd.Tab)if ca.Section and cd.Collapsed then cd:SetCollapsed(false)end
cd.Column:ScrollTo(cd.Y+(ca.Section and cd.HeaderH+ca.Y or 0)-40)if cb then self
:OpenSettings(cb)end local ce=cc.Frame or cc.Card if ce then local cf=aj('Frame'
,{Name='SearchFlash',Bg='Accent',BackgroundTransparency=0.7,Position=i(-6,-3),
Size=h(1,12,1,6),Radius=n.Radius,ZIndex=0},ce)task.delay(0.2,function()H(cf,
'BackgroundTransparency',1,'Soft',{Done=function()cf:Destroy()end})end)end end,{
},0,false local ch,ci=function(ch)if ch==''then return 0 end ch=ae(ch)local ci=
cd[ch]if not ci then ci={Label=aj('TextLabel',{Text=ch,TextSize=13,
TextTransparency=1,Position=i(0,bX+40),Size=i(10,18)},b2)}ci.Width=ci.Label.
TextBounds.X cd[ch],ce=ci,ce+1 ci.Label:GetPropertyChangedSignal'TextBounds':
Connect(function()local cj=ci.Label.TextBounds.X if cj==ci.Width then return end
ci.Width=cj if not cf then cf=true task.defer(cg)end end)end return l(ci.Width)
end,function()for ch,ci in cd do ci.Label:Destroy()end table.clear(cd)ce=0 end
local cj=function(cj,ck,cl)cj.MarkName,cj.MarkRanges=ck,cl local cm=not cj.
Revealed for cn,co in cj.Marks do co:Destroy()end cj.Marks={}local cn=bW-bY*4-14
-90 for co,cp in cl do local cq,cr=ch(string.sub(ck,1,cp[1]-1)),ch(string.sub(ck
,1,cp[2]))if cq<cn then table.insert(cj.Marks,aj('Frame',{Bg='Accent',
BackgroundTransparency=cm and 1 or 0.72,Position=i(13+cq,5),Size=i(math.min(cr,
cn)-cq+2,18),Radius=n.SmallRadius,ZIndex=1},cj.Frame))end end end function cg()
cf=false for ck,cl in cb.Rows do if not cl.Retired and cl.MarkName then cj(cl,cl
.MarkName,cl.MarkRanges)end end end local ck=function(ck)for cl,cm in cb.Rows do
local cn=cm.Index==cb.Selected J(cm.Frame,'BackgroundTransparency',cn and 0.35
or 1,ck,'Fast')end end local cl=function(cl,cm)local cn=#cb.Order if cn==0 then
return end cb.Selected=math.clamp(cl,1,cn)ck(true)if cm then local co,cp=(cb.
Selected-1)*bZ,b9.CanvasPosition.Y if co<cp then H(b9,'CanvasPosition',g(0,co),
'Smooth')elseif co+bZ>cp+b8 then H(b9,'CanvasPosition',g(0,co+bZ-b8),'Smooth')
end end end cb.Select=cl local cm,cn=function(cm)local cn=self.FlagOwners[cm]if
not cn then return''end if cm.Kind=='Toggle'then return cn.Value and'On'or'Off'
end if cm.Kind=='Option'then return cn:IsSelected(cm.Option)and'On'or'Off'end if
cn.Display then return cn.Display()end if cm.Kind=='Colorpicker'then return'#'..
cn.Value:ToHex()end if cm.Kind=='Keybind'then return a4(cn.Key)end if cm.Kind==
'Textbox'then return cn.Value end return''end,function(cm,cn,co)local cp=aj(
'TextButton',{Bg='HoveredElement',BackgroundTransparency=1,Position=i(10,co),
Size=i(bW-bY*4,44),Radius=n.Radius},b9)Y[cp]=true local cq={Frame=cp,Y=co,
Retired=false,Marks={},Entry=cm}cq.Bar=aj('Frame',{Bg='Accent',
BackgroundTransparency=1,Position=i(4,8),Size=i(3,28),Radius=n.SmallRadius},cp)
cq.Name=al(cp,{Text=cn.Name,TextSize=13,X=14,Y=5,RowH=18,TextTransparency=1,
Right=96,Truncate=Enum.TextTruncate.AtEnd,ZIndex=2})cq.Sub=al(cp,{Fg=
'InactiveText',Text=cn.Sub,TextSize=11,X=14,Y=22,RowH=16,TextTransparency=1,
Right=10,Truncate=Enum.TextTruncate.AtEnd,ZIndex=2})cq.Value=al(cp,{Fg=
'InactiveText',TextSize=11,X=bW-bY*4-90,Y=6,RowH=16,W=80,TextTransparency=1,
Truncate=Enum.TextTruncate.AtEnd,ZIndex=2})aO(cp,function()if cq.Index then cl(
cq.Index)end end,function()end)cp.MouseButton1Click:Connect(function()cc(cm)end)
return cq end local co=function()if ce>300 then ci()end local co,cp=b7.Text,{}
for cq in string.gmatch(string.lower(co),'%S+')do table.insert(cp,cq)end local
cq,cr={},0 if#cp>0 then local cs,ct={},function()local cs={}for ct,cu in self.
Tabs do table.insert(cs,cu.Name)end for ct,cu in self.Sections do table.insert(
cs,cu.Name)end for ct,cu in self.Index do if cu.Name then table.insert(cs,cu.
Name)end end return cs end local cu=ct()for cv,cw in cp do for cx,cy in cu do if
string.find(string.lower(cy),cw,1,true)then cs[cw]=true break end end end local
cv=0 local cw,cx,cy=function(cw,cx,cy,cz,cA)cv+=1 if not cx then return end
local cB,cC=0,{}for cD,cE in cp do local cF,cG=bV(cx,cE,cs[cE])if cF then cB+=cF
for cH,cI in cG do table.insert(cC,cI)end else local cH=bV(cy,cE,true)if not cH
then return end cB+=cH*0.3 end end table.insert(cq,{Entry=cw,Name=cx,Sub=cz,
Score=cB+cA,Ranges=cC,Position=cv})end,function(...)local cw={}for cx,cy in{...}
do if cy and cy~=''then table.insert(cw,cy)end end return cw end,function(cw,cx)
if#cw==0 then return cx end return table.concat(cw,' / ')..'  \u{b7}  '..cx end
for cz,cA in self.Tabs do local cB=cx(cA.Category)cw(cA,cA.Name,table.concat(cB,
' '),cy(cB,'Tab'),40)end for cz,cA in self.Sections do local cB=cx(cA.Tab.
Category,cA.Tab.Name)cw(cA,cA.Name,table.concat(cB,' '),cy(cB,'Section'),20)end
for cz,cA in self.Index do if cA.Visible~=false then local cB=cx(cA.Section.Tab.
Category,cA.Section.Tab.Name,cA.Section.Name,cA.Group)cw(cA,cA.Name,table.
concat(cB,' '),cy(cB,cA.Kind),0)end end table.sort(cq,function(cz,cA)if cz.Score
~=cA.Score then return cz.Score>cA.Score end return cz.Position<cA.Position end)
cr=#cq while#cq>b_ do table.remove(cq)end end local cs={}for ct,cu in cq do cs[
cu.Entry]=true end for ct,cu in cb.Rows do if not cs[ct]then cb.Rows[ct]=nil cu.
Retired=true cu.Frame:Destroy()end end local ct=0 cb.Order={}for cu,cv in cq do
local cw,cx=cv.Entry,(cu-1)*bZ table.insert(cb.Order,{cw,cv.Name,cv.Sub})local
cy=cb.Rows[cw]if cy then cy.Y=cx H(cy.Frame,'Position',i(0,cx),'Smooth')else cy=
cn(cw,cv,cx)cb.Rows[cw]=cy ct+=1 task.delay(math.min(ct,8)*0.025,function()if cy
.Retired then return end H(cy.Frame,'Position',i(0,cy.Y),'Smooth')H(cy.Bar,
'BackgroundTransparency',0,'Smooth')H(cy.Name,'TextTransparency',0,'Smooth')H(cy
.Sub,'TextTransparency',0,'Smooth')H(cy.Value,'TextTransparency',0,'Smooth')cy.
Revealed=true for cz,cA in cy.Marks do H(cA,'BackgroundTransparency',0.72,
'Smooth')end end)end cy.Index=cu ag(cy.Value,cm(cw))cj(cy,cv.Name,cv.Ranges)end
b9.CanvasSize=i(0,#cq*bZ)cb.Selected=1 if b9.CanvasPosition.Y>0 then H(b9,
'CanvasPosition',g(0,0),'Smooth')end ck(false)if#cp==0 then ag(b3,'')elseif cr>#
cq then ag(b3,('%d of %d results'):format(#cq,cr))else ag(b3,cr==1 and'1 result'
or cr..' results')end ag(ca,#cp==0 and'Find any tab, section or setting'or
'No results')ca.Visible=#cq==0 end function cb.Choose()if cb.Dirty then cb.Dirty
=false co()end local cp=cb.Order[cb.Selected]if cp then cc(cp[1])end end b7:
GetPropertyChangedSignal'Text':Connect(function()cb.Dirty=true end)b7.FocusLost:
Connect(function(cp)if not cb.Open or ao(b7)then return end if c:IsKeyDown(Enum.
KeyCode.Escape)then self:CloseSearch()elseif cp then cb.Choose()end end)b1.
MouseButton1Click:Connect(function()self:CloseSearch()end)cb.Sync=co self.Search
=cb end function aZ:OpenSearch()local bW=self.Search if bW.Open or self.
ActiveDialog then return end bW.Open=true self:CloseFloating()bW.Modal.Position=
self:_modalPosition(10)H(bW.Modal,'Position',self:_modalPosition(0),'Smooth')bW.
Fader:Show()bW.Box:CaptureFocus()local bX=bW.Box.Text if bX==''then bW.Input.
TypePlaceholder()else bW.Box.CursorPosition=#bX+1 bW.Box.SelectionStart=1 bW.
Dirty=true end end function aZ:CloseSearch()local bW=self.Search if not bW.Open
then return end bW.Open=false bW.Box:ReleaseFocus()H(bW.Modal,'Position',self:
_modalPosition(7),'Fast')bW.Fader:Hide()end function aZ:SetVisible(bW)if self.
Visible==bW then return end self.Visible=bW self:CloseFloating()self:_hideTip()
if not bW then self:CloseSearch()end self.ModalButton.Visible=bW if bW then self
.Fader:Show()else self.Fader:Hide()end end function aZ:SetLogo(bW,bX)self.Logo,
self.TintLogo=bW,bX==true for bY,bZ in self.LogoSpots do local b_=bZ.Icon bZ.
Icon=aX(self,bZ.Parent,bZ.Size,bZ.Position)b_.Root:Destroy()end end function aZ:
SetUnlockMouse(bW)self.UnlockMouse=bW==true self.ModalButton.Modal=self.
UnlockMouse if self.UnlockMouseToggle then self.UnlockMouseToggle:Set(self.
UnlockMouse,true)end end function aZ:Toggle()self:SetVisible(not self.Visible)
end local bW,bX,bY,bZ={},function(bW)return'Flora/'..bW..'.json'end,function(
bW)local bX=bW.Value if bW.Swatch then bX={Color=bW.Value:ToHex(),Alpha=bW.Alpha
}elseif bW.Chip then bX={Key=bW.Key and bW.Key.Name or false,Mode=bW.Mode}elseif
bW.Multi then local bY={}for bZ,b_ in bW.Value do if b_ then table.insert(bY,bZ)
end end bX=bY end return bX end,function(bW,bX)pcall(function()if bW.Swatch then
bW:Set(Color3.fromHex(bX.Color),bX.Alpha)elseif bW.Chip then bW.Mode=bX.Mode or
bW.Mode local bY if bX.Key then bY=string.find(bX.Key,'MouseButton',1,true)and
Enum.UserInputType[bX.Key]or Enum.KeyCode[bX.Key]end bW:Set(bY)else bW:Set(bX)
end end)end function aZ:_serialize()local b_={}for b0,b1 in self.UnclaimedValues
do b_[b0]=b1 end for b0,b1 in self.Flags do local b2=bY(b1)if b2~=nil then b_[b0
]=b2 end end return e:JSONEncode(b_)end function aZ:_deserialize(b_)local b0,b1=
pcall(e.JSONDecode,e,b_)if not b0 or type(b1)~='table'then return false end for
b2,b3 in b1 do local b4=self.Flags[b2]if b4 then bZ(b4,b3)else self.
UnclaimedValues[b2]=b3 end end return true end function aZ:GetFlag(b_)return
self.Flags[b_]end function aZ:OnFlag(b_,b0,b1)local b2=self.Flags[b_]if b2 and
b2.OnChanged then return b2:OnChanged(b0,b1)end self.PendingFlags=self.
PendingFlags or{}local b3=self.PendingFlags[b_]if not b3 then b3={}self.
PendingFlags[b_]=b3 end return az(b3,b0,b1)end function aZ:ListConfigs()local b_
={}if typeof(listfiles)=='function'and typeof(isfolder)=='function'and isfolder
'Flora'then for b0,b1 in listfiles'Flora'do local b2=string.match(b1,
'([^/\\]+)%.json$')if b2 and b2~='favourites'and b2~='plugins'then table.insert(
b_,b2)end end else for b0 in bW do table.insert(b_,b0)end end table.sort(b_)
return b_ end function aZ:SaveConfig(b_)local b0=self:_serialize()if typeof(
writefile)=='function'then if typeof(isfolder)=='function'and not isfolder
'Flora'then makefolder'Flora'end writefile(bX(b_),b0)else bW[b_]=b0 end end
function aZ:LoadConfig(b_)local b0 if typeof(readfile)=='function'and typeof(
isfile)=='function'and isfile(bX(b_))then b0=readfile(bX(b_))else b0=bW[b_]end
if b0 then return self:_deserialize(b0)end return false end function aZ:
DeleteConfig(b_)if typeof(delfile)=='function'and typeof(isfile)=='function'and
isfile(bX(b_))then delfile(bX(b_))end bW[b_]=nil end local b_,b0=
'Flora/autoload.txt'local b1,b2,b3=function()if typeof(readfile)=='function'
and typeof(isfile)=='function'then return isfile(b_)and readfile(b_)or nil end
return b0 end,function(b1)if typeof(writefile)~='function'then b0=b1 elseif b1
then if typeof(isfolder)=='function'and not isfolder'Flora'then makefolder
'Flora'end writefile(b_,b1)elseif typeof(delfile)=='function'and typeof(isfile
)=='function'and isfile(b_)then delfile(b_)end end,{Path=
'Flora/favourites.json',Memory={}}function b3.read()if typeof(readfile)==
'function'and typeof(isfile)=='function'then if not isfile(b3.Path)then return{}
end local b4,b5=pcall(function()return e:JSONDecode(readfile(b3.Path))end)local
b6={}if b4 and type(b5)=='table'then for b7,b8 in b5 do if type(b8)=='string'
then table.insert(b6,b8)end end end return b6 end return table.clone(b3.Memory)
end function b3.write(b4)if typeof(writefile)~='function'then b3.Memory=table.
clone(b4)return end if typeof(isfolder)=='function'and not isfolder'Flora'then
makefolder'Flora'end writefile(b3.Path,e:JSONEncode(b4))end local b4=function(
b4)if type(b4)=='table'then return table.clone(b4)end return b4 end local b5,b6,
b7=function(b5)if b5.Swatch then return{Value=b5.Value,Alpha=b5.Alpha}end if b5.
Chip then return{Key=b5.Key,Mode=b5.Mode}end return{Value=b4(b5.Value)}end,
function(b5,b6,b7)if b5.Swatch then b5:Set(b6.Value,b6.Alpha,b7)elseif b5.Chip
then b5.Mode=b6.Mode b5:Set(b6.Key)else b5:Set(b4(b6.Value),b7)end end,{Toggle=
true,Keybind=true,Colorpicker=true,Slider=true,RangeSlider=true,Dropdown=true,
PlayerDropdown=true,Chips=true,Button=true,Textbox=true,Listbox=true,Segmented=
true,Number=true,PlayerList=true}function a0:_removeItem(b8)local b9,ca=self.
Window,table.find(self.Items,b8)if ca then table.remove(self.Items,ca)end ca=
table.find(b9.Index,b8)if ca then table.remove(b9.Index,ca)end b9.FlagOwners[b8]
,b9.MenuOwners[b8]=nil,nil b8.Frame:Destroy()self:Layout(false)end function a0:
_destroy()local b8,b9=self.Window,self.Column local ca=table.find(b9.Sections,
self)if ca then table.remove(b9.Sections,ca)end ca=table.find(b8.Sections,self)
if ca then table.remove(b8.Sections,ca)end self.Root:Destroy()b9:Layout(true)end
function aZ:_track(b8,b9,ca,cb)if not b7[b8]then return end local cc=cb.Item
self.MenuOwners[cc]=cb cb.MenuSpec={Method=b8,Section=b9,Options=ca}if type(cb.
Set)~='function'then return end cb.ResetTo=b5(cb)if cb.Color then cb.Color.
ResetTo=b5(cb.Color)end if cb.Keybind then cb.Keybind.ResetTo=b5(cb.Keybind)end
function cb:Reset()b6(cb,cb.ResetTo)if cb.Color then b6(cb.Color,cb.Color.
ResetTo)end if cb.Keybind then b6(cb.Keybind,cb.Keybind.ResetTo)end end local cd
=cb.Flag if cd and self.FavouritesOn and not self.FavMirrors[cd]and table.find(
self.Favourites,cd)then table.insert(self.FavQueue,cb)if#self.FavQueue==1 then
task.defer(function()local ce=self.FavQueue self.FavQueue={}if self.Screen.
Parent==nil then return end table.sort(ce,function(cf,cg)return table.find(self.
Favourites,cf.Flag)<table.find(self.Favourites,cg.Flag)end)for cf,cg in ce do
local ch,ci=pcall(self._mirror,self,cg)if not ch then warn(
'Flora: could not restore favourite '..tostring(cg.Flag)..': '..tostring(ci))
end end end)end end end function aZ:_mirror(b8)local b9,ca=b8.MenuSpec,b8.Flag
if not(b9 and ca and self.FavouritesOn)or self.FavMirrors[ca]then return end
local cb=b9.Section local cc,cd=cb.Tab.Name..' / '..cb.Name,self.FavTab if not
cd then cd=self:Tab{Name='Favourites',Icon='layout'}self.FavTab=cd end local ce=
self.FavGroups[cc]if not ce then local cf=#cd.Columns[1].Sections<=#cd.Columns[2
].Sections and 1 or 2 ce={Section=cd:Section{Name=cc,Side=cf,NoSave=true},Count=
0,Title=cc}self.FavGroups[cc]=ce end local cf,cg=false local ch,ci,cj=function()
if cf or not cg then return end cf=true local ch,ci=pcall(function()b6(cg,b5(b8)
,true)end)cf=false if not ch then warn('Flora: favourite sync failed: '..
tostring(ci))end end,function()if cf or not cg then return end cf=true local ch,
ci=pcall(function()b6(b8,b5(cg))end)cf=false if not ch then warn(
'Flora: favourite sync failed: '..tostring(ci))end end,table.clone(b9.Options)
cj.NoSave,cj.Flag,cj.DependsOn,cj.DependsValue=true,nil,nil,nil cj.Settings,cj.
Color,cj.ColorCallback,cj.Keybind,cj.Callback=nil,nil,nil,nil,ci if type(cj.
Options)=='table'then cj.Options=table.clone(b8.Options or cj.Options)end if b9.
Method=='Keybind'then cj.Callback=nil end local ck,cl=b9.Method==
'PlayerDropdown'and'Dropdown'or b9.Method,#self.ResizeJobs cg=ce.Section[ck](ce.
Section,cj)local cm={}for cn=cl+1,#self.ResizeJobs do table.insert(cm,self.
ResizeJobs[cn])end for cn=#self.Index,1,-1 do if self.Index[cn].Section==ce.
Section then table.remove(self.Index,cn)end end ce.Count+=1 cg.MirrorOf=b8
function cg:Reset()b8:Reset()end if cg.Chip then cg.OnKeyChanged=ci end local cn
={Set=rawget(b8,'Set'),Callback=b8.Callback,OnKeyChanged=b8.OnKeyChanged,
SetOptions=rawget(b8,'SetOptions')}b8.Set=function(co,...)local cp=cn.Set(co,...
)ch()return cp end b8.Callback=function(...)ch()if cn.Callback then cn.Callback(
...)end end if b8.Chip then b8.OnKeyChanged=function()if cn.OnKeyChanged then cn
.OnKeyChanged()end ch()end end if cn.SetOptions and cg.SetOptions then b8.
SetOptions=function(co,cp)cn.SetOptions(co,cp)cg:SetOptions(table.clone(cp or{})
)ch()end end b8.Mirror=cg self.FavMirrors[ca]={Object=b8,Mirror=cg,Group=ce,
Previous=cn,Jobs=cm}ch()end function aZ:_unmirror(b8)local b9=self.FavMirrors[b8
]if not b9 then return end self.FavMirrors[b8]=nil local ca,cb,cc,cd=b9.Object,
b9.Mirror,b9.Group,b9.Previous ca.Set,ca.Callback,ca.OnKeyChanged,ca.SetOptions=
cd.Set,cd.Callback,cd.OnKeyChanged,cd.SetOptions ca.Mirror=nil local ce=cb.Item
if self.OpenDropdown==cb then cb:Toggle(false)end local cf=self.ActivePopup if
cf and cf.Anchor and cf.Anchor:IsDescendantOf(ce.Frame)then self:ClosePopup()end
if self.Listening==cb then self.Listening=nil end for cg,ch in{self.Binds,self.
Colors}do local ci=table.find(ch,cb)if ci then table.remove(ch,ci)end end for cg
,ch in cb.Pills or{}do self.FlagOwners[ch.Entry]=nil end if typeof(cb.Panel)==
'Instance'then cb.Panel:Destroy()end for cg,ch in b9.Jobs do local ci=table.
find(self.ResizeJobs,ch)if ci then table.remove(self.ResizeJobs,ci)end end cc.
Section:_removeItem(ce)cc.Count-=1 if cc.Count<=0 then cc.Section:_destroy()self
.FavGroups[cc.Title]=nil end end function aZ:Favourite(b8,b9)if type(b8)==
'string'then b8=self.Flags[b8]end if type(b8)~='table'then return false end b8=
b8.MirrorOf or b8 local ca=b8.Flag if not ca or not self.FavouritesOn or not b8.
MenuSpec or b8.MenuSpec.Method=='PlayerList'then return false end local cb=table
.find(self.Favourites,ca)if b9==nil then b9=cb==nil end if b9 and not cb then
table.insert(self.Favourites,ca)self:_mirror(b8)b3.write(self.Favourites)elseif
not b9 and cb then table.remove(self.Favourites,cb)self:_unmirror(ca)b3.write(
self.Favourites)end return b9==true end function aZ:IsFavourite(b8)if type(b8)==
'string'then b8=self.Flags[b8]end b8=type(b8)=='table'and(b8.MirrorOf or b8)or
nil return b8~=nil and b8.Flag~=nil and table.find(self.Favourites,b8.Flag)~=nil
end function aZ:_buildElementMenu()local b8,b9,ca,cb=n.Pad,n.Gap,n.InputH,150
local cc,cd,ce,cf=cb-b8*2,self:_popupFrame(cb,b8*2+ca)local cg={Frame=cd,Fader=
aS(cd,ce,16),Target=nil,Rows={},Width=cb}local ch=function(ch,ci,cj,ck)local cl=
aj('TextButton',{Size=i(cc-2,ca-2),Radius=n.Radius,Border='Outline',
BackgroundTransparency=0,Visible=false},ce)aY(cl,'Element')ar(cl)table.insert(cf
,cl)aU(cl,ci,14,'Text','Element',{Position=i(8,5)})local cm=al(cl,{Text=cj,X=28,
RowH=ca-2,Right=6,Truncate=Enum.TextTruncate.AtEnd})cl.MouseButton1Click:
Connect(function()local cn=cg.Target self:ClosePopup()if cn then ck(cn)end end)
cg.Rows[ch]={Button=cl,Caption=cm}end ch('Reset','reset','Reset',function(ci)ci:
Reset()end)ch('Favourite','check','Favourite',function(ci)self:Favourite(ci)end)
ch('Copy','file','Copy Flag',function(ci)local cj=ci.MirrorOf or ci if cj.Flag
and typeof(setclipboard)=='function'then setclipboard(cj.Flag)end end)self.
ElementMenu=cg end function aZ:OpenElementMenu(b8,b9)local ca,cb,cc=self.
ElementMenu,b8.MirrorOf or b8,{}if b8.Reset then table.insert(cc,'Reset')end if
self.FavouritesOn and cb.Flag and cb.MenuSpec and cb.MenuSpec.Method~=
'PlayerList'then table.insert(cc,'Favourite')end if cb.Flag and typeof(
setclipboard)=='function'then table.insert(cc,'Copy')end if#cc==0 then return
false end local cd,ce,cf=n.Pad,n.Gap,n.InputH ca.Target=b8 for cg,ch in ca.Rows
do ch.Button.Visible=false end for cg,ch in cc do local ci=ca.Rows[ch]ci.Button.
Position=i(cd+1,cd+1+(cg-1)*(cf+ce))ci.Button.Visible=true end ag(ca.Rows.
Favourite.Caption,self:IsFavourite(cb)and'Unfavourite'or'Favourite')ca.Frame.
Size=i(ca.Width,cd*2+#cc*cf+(#cc-1)*ce)return self:_openPopup(ca,b8.Item.Frame,
b9+g(2,2))end function aZ:_elementMenuAt(b8)if not self.Visible or self.
ActiveDialog or self.Search.Open or self.Listening or not self.CurrentTab then
return false end if self.ActivePopup and aI(self.ActivePopup.Frame,b8,6)then
return false end local b9=self.OpenDropdown if b9 and aI(b9.Panel,b8)then return
false end local ca=self.ShownPanel local cb,cc,cd=ca and aI(ca.Frame,b8),(math.
huge)for ce,cf in self.MenuOwners do local cg=ce.Frame if ce.Visible and cg.
Parent and aI(cg,b8)and aL(cg)then local ch if cb then ch=cg:IsDescendantOf(ca.
Frame)else ch=cg:IsDescendantOf(self.CurrentTab.Page)and not(ca and cg:
IsDescendantOf(ca.Frame))local ci=cg.Parent while ch and ci and ci~=self.
CurrentTab.Page do if ci:IsA'ScrollingFrame'and not aI(ci,b8)then ch=false end
ci=ci.Parent end end if ch then local ci=cf.Chip or(cf.Keybind and cf.Keybind.
Chip)if ci and aI(ci,b8)then return false end local cj=cg.AbsoluteSize if cj.X*
cj.Y<cc then cd,cc=cf,cj.X*cj.Y end end end end if not cd then return false end
if b9 then b9:Toggle(false)end self:_hideTip()return self:OpenElementMenu(cd,b8)
end local b8,b9,ca='Flora/Plugins','Plugins',{Path='Flora/plugins.json',
Memory={}}function ca.read()if typeof(readfile)=='function'and typeof(isfile)==
'function'then if not isfile(ca.Path)then return{}end local cb,cc=pcall(function
()return e:JSONDecode(readfile(ca.Path))end)local cd={}if cb and type(cc)==
'table'and type(cc.Disabled)=='table'then for ce,cf in cc.Disabled do if type(cf
)=='string'then cd[cf]=true end end end return cd end return table.clone(ca.
Memory)end function ca.write(cb)if typeof(writefile)~='function'then ca.Memory=
table.clone(cb)return end local cc={}for cd in cb do table.insert(cc,cd)end
table.sort(cc)if typeof(isfolder)=='function'and not isfolder'Flora'then
makefolder'Flora'end writefile(ca.Path,e:JSONEncode{Disabled=cc})end local cb,
cc={Notify=true,Dialog=true,GetFlag=true,OnFlag=true,SelectTab=true,SetVisible=
true,SaveConfig=true,LoadConfig=true,ListConfigs=true},function(cb)return string
.match(cb,'([^/\\]+)%.luau?$')end function aZ:_scanPlugins()local cd,ce={},{}
local cf=function(cf,cg)if ce[cf]then return end ce[cf]=true local ch=self.
PluginByName[cf]or{Name=cf,Loaded=false,Cleanup={}}ch.Source,ch.Path=cg.Source,
cg.Path self.PluginByName[cf]=ch table.insert(cd,ch)end for cg,ch in self.
PluginSources do if type(cg)=='string'then cf(cg,{Source=ch})end end if self.
PluginFolderOn and typeof(listfiles)=='function'and typeof(isfolder)=='function'
then if not isfolder(b8)and typeof(makefolder)=='function'then pcall(function()
if not isfolder'Flora'then makefolder'Flora'end makefolder(b8)end)end local
cg,ch=pcall(listfiles,b8)if cg and type(ch)=='table'then for ci,cj in ch do
local ck=cc(cj)if ck then cf(ck,{Path=cj})end end end end table.sort(cd,function
(cg,ch)return string.lower(cg.Name)<string.lower(ch.Name)end)for cg,ch in self.
PluginByName do if not ce[cg]then self:UnloadPlugin(cg)self.PluginByName[cg]=nil
end end self.Plugins=cd end local cd=function(cd)local ce=cd.Cleanup cd.Cleanup=
{}for cf=#ce,1,-1 do local cg=ce[cf]local ch,ci=pcall(function()if type(cg)==
'function'then cg()elseif type(cg)=='thread'then task.cancel(cg)else cg:
Disconnect()end end)if not ch then warn(('Flora: plugin %s cleanup failed: %s'
):format(cd.Name,tostring(ci)))end end end function aZ:_pluginContext(ce)local
cf,cg=self,{Name=ce.Name,Path=ce.Path}cg.Window=setmetatable({},{__index=
function(ch,ci)if ci=='Flags'then return cf.Flags end if cb[ci]then return
function(cj,...)return cf[ci](cf,...)end end return nil end,__newindex=function(
)error('Plugin.Window is read-only',2)end})function cg:Tab(ch)if ce.Tab then
warn(('Flora: plugin %s already has a tab; each plugin gets one'):format(ce.
Name))return ce.Tab end ch=table.clone(ch or{})ch.Name=ch.Name or ce.Name ch.
Category=b9 local ci,cj=cf.LastCategory,cf:Tab(ch)cf.LastCategory=ci cj.Plugin=
ce ce.Tab=cj return cj end function cg:Connect(ch,ci)local cj=ch:Connect(ci)
table.insert(ce.Cleanup,cj)return cj end function cg:Spawn(ch,...)local ci=task.
spawn(ch,...)table.insert(ce.Cleanup,ci)return ci end function cg:OnUnload(ch)
table.insert(ce.Cleanup,ch)end function cg:IsLoaded()return ce.Loaded and ce.
Context==cg end return cg end function aZ:_pluginStatus(ce)local cf=self.
PluginRows and self.PluginRows[ce.Name]if not cf then return end local cg if ce.
Error then cg='Error: '..ce.Error elseif ce.Loaded then cg=ce.Tab and(
'Loaded, in the %s tab'):format(ce.Tab.Name)or'Loaded, no tab'else cg='Off'end
cf.Toggle:Set(ce.Loaded or(ce.Error~=nil and not self.PluginsOff[ce.Name]),true)
cf.Toggle:SetDescription(cg)end function aZ:LoadPlugin(ce)local cf=self.
PluginByName[ce]if not cf then return false,'no plugin named '..tostring(ce)end
if cf.Loaded then return true end local cg,ch if type(cf.Source)=='function'then
cg=cf.Source else local ci=cf.Source if cf.Path then local cj,ck=pcall(readfile,
cf.Path)if cj then ci=ck else ch=tostring(ck)end end if ci and not ch then if
typeof(loadstring)~='function'then ch='this executor has no loadstring'else cg,
ch=loadstring(ci,'='..ce)end end end if cg then local ci=self:_pluginContext(cf)
cf.Loaded,cf.Context,cf.Error=true,ci,nil local cj,ck,cl,cm=#self.ResizeJobs,#
self.Connections,pcall(cg,ci)if cl and type(cm)=='function'then cl,cm=pcall(cm,
ci)end cf.ResizeJobs=table.move(self.ResizeJobs,cj+1,#self.ResizeJobs,1,{})cf.
Connections=table.move(self.Connections,ck+1,#self.Connections,1,{})if cl then
for cn,co in self.Flags do local cp=self.UnclaimedValues[cn]if cp~=nil and cf.
Tab and self:_ownedByTab(co,cf.Tab)then self.UnclaimedValues[cn]=nil bZ(co,cp)
end end self:_pluginStatus(cf)return true end ch=cm self:UnloadPlugin(ce)end cf.
Error=tostring(ch)warn(('Flora: plugin %s failed: %s'):format(ce,cf.Error))
self:Notify{Text=('Plugin "%s" failed to load.'):format(ce),Icon='cube'}self:
_pluginStatus(cf)return false,cf.Error end function aZ:UnloadPlugin(ce)local cf=
self.PluginByName[ce]if not cf or not cf.Loaded then return end cf.Loaded,cf.
Context=false,nil cd(cf)for cg,ch in cf.Connections or{}do pcall(function()ch:
Disconnect()end)local ci=table.find(self.Connections,ch)if ci then table.remove(
self.Connections,ci)end end for cg,ch in cf.ResizeJobs or{}do local ci=table.
find(self.ResizeJobs,ch)if ci then table.remove(self.ResizeJobs,ci)end end cf.
Connections,cf.ResizeJobs=nil,nil if cf.Tab then self:_removeTab(cf.Tab)cf.Tab=
nil end self:_pluginStatus(cf)end function aZ:SetPluginEnabled(ce,cf)if not self
.PluginByName[ce]then return false end self.PluginsOff[ce]=(not cf)or nil ca.
write(self.PluginsOff)if cf then return self:LoadPlugin(ce)end self.PluginByName
[ce].Error=nil self:UnloadPlugin(ce)return true end function aZ:ReloadPlugins()
for ce,cf in self.Plugins do self:UnloadPlugin(cf.Name)end self:_scanPlugins()
self:_syncPluginRows()for ce,cf in self.Plugins do cf.Error=nil if not self.
PluginsOff[cf.Name]then self:LoadPlugin(cf.Name)end end for ce,cf in self.
Plugins do self:_pluginStatus(cf)end end function aZ:_ownedByTab(ce,cf)if type(
ce)~='table'then return false end local cg=cf.Page for ch,ci in{'Frame','Swatch'
,'Chip','Root','Scroll'}do local cj=rawget(ce,ci)if typeof(cj)=='Instance'and cj
:IsDescendantOf(cg)then return true end end local ch=rawget(ce,'Item')return
type(ch)=='table'and ch~=ce and self:_ownedByTab(ch,cf)end function aZ:
_removeTab(ce)local cf=function(cf)return self:_ownedByTab(cf,ce)end local cg=
function(cg)if not cg then return end for ch=#cg,1,-1 do if cf(cg[ch])then table
.remove(cg,ch)end end end self:CloseFloating()if self.Search and self.Search.
Open then self:CloseSearch()end if self.Listening and cf(self.Listening)then
self.Listening=nil end for ch,ci in self.FavMirrors do if cf(ci.Object)then self
:_unmirror(ch)end end cg(self.FavQueue)for ch,ci in self.Flags do if cf(ci)then
local cj=bY(ci)if cj~=nil then self.UnclaimedValues[ch]=cj end if ci.Listeners
then for ck,cl in ci.Listeners do if cl.Connected then self.PendingFlags=self.
PendingFlags or{}self.PendingFlags[ch]=self.PendingFlags[ch]or{}cl.List=self.
PendingFlags[ch]table.insert(cl.List,cl)end end end self.Flags[ch]=nil end end
for ch,ci in table.clone(self.Binds)do if cf(ci)and self.HotkeyEntries[ci]then
self:SetHotkeyActive(ci,false)end end cg(self.Binds)cg(self.Colors)cg(self.Index
)cg(self.Dependents)cg(self.Lockers)cg(self.Sections)cg(self.Columns)for ch,ci
in{self.FlagOwners,self.MenuOwners}do for cj in ci do if cf(cj)then ci[cj]=nil
end end end local ch=table.find(self.Tabs,ce)if ch then table.remove(self.Tabs,
ch)end for ci,cj in self.CategoryList do local ck=table.find(cj.Tabs,ce)if ck
then table.remove(cj.Tabs,ck)if#cj.Tabs==0 then cj.Label:Destroy()table.remove(
self.CategoryList,table.find(self.CategoryList,cj))if self.LastCategory==cj then
self.LastCategory=self.CategoryList[#self.CategoryList]end end break end end ch=
table.find(self.RootTabs,ce)if ch then table.remove(self.RootTabs,ch)end if self
.CurrentTab==ce then self.CurrentTab=nil local ci=self.Tabs[1]if ci then self:
SelectTab(ci,true)else self.Indicator.Visible=false end end ce.Button:Destroy()
ce.Page:Destroy()self:Relayout()end function aZ:_syncPluginRows()local ce=self.
PluginSection if not ce then return end self.PluginRows=self.PluginRows or{}for
cf,cg in self.PluginRows do if not self.PluginByName[cf]then ce:_removeItem(cg.
Toggle.Item)self.PluginRows[cf]=nil end end for cf,cg in self.Plugins do if not
self.PluginRows[cg.Name]then local ch=cg.Name local ci=ce:Toggle{Name=ch,Default
=not self.PluginsOff[ch],NoSave=true,Description='Off',Callback=function(ci)self
:SetPluginEnabled(ch,ci)end}self.PluginRows[ch]={Toggle=ci}self:_pluginStatus(cg
)end end local cf=self.PluginEmpty and self.PluginEmpty.Item if cf and cf.
Visible~=(#self.Plugins==0)then bF(cf,#self.Plugins==0,true)end end function aZ:
_buildPluginSection(ce)local cf=ce:Section{Name='Plugins',Icon='cube',Side=2}
self.PluginSection=cf cf:Button{Name='Reload Plugins',Callback=function()self:
ReloadPlugins()end}self.PluginEmpty=cf:Paragraph{Text=
'No plugins yet. Put .lua files in '..b8..' and press Reload.'}self:
_syncPluginRows()end function aZ:BuildSettings(ce)local cf,cg=(b1())local ch,ci,
cj,ck=cf~=nil,cf,(ce:Section{Name='Profiles',Icon='cube',Side=1})cj:Label{Name=
'Configs'}local cl,cm=cj:Listbox{Height=177,Empty='No configs yet',Options=self:
ListConfigs(),Callback=function(cl)cg=cl end},cj:Textbox{Placeholder=
'Config name',NoSave=true}local cn=function()local cn=self:ListConfigs()cl:
SetOptions(cn)ck:SetOptions(cn)end cj:Button{Name='Create',Callback=function()
local co=cm.Instance.Text if co==''then self:Notify{Text=
'Enter a config name first.'}return end self:SaveConfig(co)cn()self:Notify((
'Created "%s".'):format(co))end}cj:Button{Name='Load',Callback=function()if cg
and self:LoadConfig(cg)then self:Notify(('Loaded "%s".'):format(cg))end end}cj:
Button{Name='Delete',Callback=function()if cg then self:DeleteConfig(cg)self:
Notify(('Deleted "%s".'):format(cg))cg=nil cn()end end}cj:Button{Name=
'Overwrite',Callback=function()if cg then self:SaveConfig(cg)self:Notify((
'Overwrote "%s".'):format(cg))end end}local co,cp=function()b2(ch and ci or nil)
end,ce:Section{Name='Autoload',Icon='cube',Side=1}cp:Toggle{Name='Load on start'
,Default=ch,NoSave=true,Callback=function(cq)ch=cq co()end}ck=cp:Dropdown{Name=
'Config',Options=self:ListConfigs(),Default=cf,Empty='No configs yet',NoSave=
true,Callback=function(cq)ci=cq co()end}local cq=ce:Section{Name='Theming',Icon=
'cube',Side=2}cq:Dropdown{Name='Theme',Options=p,Default=self.ThemeName,MaxRows=
11,NoSave=true,Callback=function(cr)self:ApplyTheme(cr)end}cq:Dropdown{Name=
'Casing',Options=r,Default='Normal',NoSave=true,Callback=function(cr)self:
SetCasing(cr)end}cq:Divider()for cr,cs in q do local ct=cs[2]local cu=cq:
Colorpicker{Name=cs[1],Default=v[ct],NoSave=true,Callback=function(cu)self:
SetThemeColor(ct,cu)end}table.insert(self.ThemeRows,{Key=ct,Color=cu})end local
cr=ce:Section{Name='Menu',Icon='cube',Side=2}local cs=cr:Keybind{Name='Menu Key'
,Default=self.MenuKey,NoSave=true}cs.OnKeyChanged=function()self.MenuKey=cs.Key
end cr:Toggle{Name='Watermark',Default=true,NoSave=true,Callback=function(ct)
self.Watermark.Visible=ct end}cr:Toggle{Name='Hotkey List',Default=true,NoSave=
true,Callback=function(ct)self.Hotkeys.Visible=ct end}self.UnlockMouseToggle=cr:
Toggle{Name='Unlock Mouse',Default=self.UnlockMouse,NoSave=true,Tooltip=
[[Frees the cursor while the menu is open, even in first person.]],Callback=
function(ct)self:SetUnlockMouse(ct)end}cr:Dropdown{Name='Font',Options=t,Default
='Inter',NoSave=true,Callback=function(ct)self:SetFont(ct)end}cr:Dropdown{Name=
'Text Weight',Options=u,Default=y.Name,NoSave=true,Callback=function(ct)self:
SetTextWeight(ct)end}if self.PluginsOn then self:_buildPluginSection(ce)end if
cf then task.defer(function()if self:LoadConfig(cf)then self:Notify((
'Autoloaded "%s".'):format(cf))end end)end end function aZ:_buildWatermark(ce)
local cf,cg=b.LocalPlayer,aj('Frame',{Bg='Background',Size=i(298,28),Radius=n.
FloatRadius,Border='Outline',Active=true},self.Screen)table.insert(self.
LogoSpots,{Parent=cg,Size=16,Position=i(8,6),Icon=aX(self,cg,16,i(8,6))})local
ch,ci=function(ch,ci,cj)return al(cg,{Text=ch,TextSize=ci,Weight=cj,RowH=28,W=
1000})end,function()return aj('Frame',{Bg='Outline',Position=i(0,7),Size=i(1,14)
},cg)end local cj,ck,cl,cm,cn,co,cp,cq=ch(ce.Script or'blossom.lua',12,Enum.
FontWeight.Medium),ci(),ch(ce.Build or'release',12,Enum.FontWeight.SemiBold),ci(
),aU(cg,'user',13,'Text','Background'),ch(('%s (@%s)'):format(cf.DisplayName,cf.
Name),11,Enum.FontWeight.SemiBold),ci(),ch('',11,Enum.FontWeight.SemiBold)cp.
Visible,cq.Visible=false,false local cr=function()local cr=31 for cs,ct in{{cj,
ck},{cl,cm}}do local cu=math.ceil(ct[1].TextBounds.X)ct[1].Position=i(cr,ct[1].
Position.Y.Offset)cr+=cu+8 ct[2].Position=i(cr,7)cr+=9 end cn.Root.Position=i(cr
,7)cr+=20 local cs=math.ceil(co.TextBounds.X)co.Position=i(cr,co.Position.Y.
Offset)cr+=cs local ct=cq.Text~=''cp.Visible,cq.Visible=ct,ct if ct then cp.
Position=i(cr+8,7)cq.Position=i(cr+17,cq.Position.Y.Offset)cr+=17+math.ceil(cq.
TextBounds.X)end cg.Size=i(cr+n.Pad,28)self:_placeOverlays()end for cs,ct in{cj,
cl,co,cq}do ct:GetPropertyChangedSignal'TextBounds':Connect(cr)end self.
Watermark=cg self.WatermarkLayout=cr self.WatermarkStats=cq self:_makeDraggable(
cg,cg)end function aZ:SetWatermarkStats(ce)local cf=self.WatermarkStats if not
cf or cf.Text==(ce or'')then return end cf.Text=ce or''self.WatermarkLayout()end
function aZ:_buildHotkeys()local ce=aj('Frame',{Size=i(200,300)},self.Screen)
local cf=aj('Frame',{Bg='Background',Position=i(1,1),Size=i(88,25),Radius=n.
FloatRadius,Border='Outline',Active=true},ce)aU(cf,'key',14,'Accent',
'Background',{Position=i(9,5)})local cg=al(cf,{Text='Hotkeys',TextSize=12,Weight
=Enum.FontWeight.SemiBold,X=31,W=1000,RowH=25})local ch=function()cf.Size=i(math
.ceil(cg.TextBounds.X)+41,25)end cg:GetPropertyChangedSignal'TextBounds':
Connect(ch)ch()self.Hotkeys=ce self:_makeDraggable(cf,ce)end function aZ:
_placeOverlays()local ce=self.Screen.AbsoluteSize if ce.X<=0 then return end if
not self.Moved[self.Holder]then self.Holder.Position=i(k(ce.X/2),k(ce.Y/2))end
if self.Watermark and not self.Moved[self.Watermark]then self.Watermark.Position
=i(k((ce.X-self.Watermark.Size.X.Offset)/2),ce.Y-44)end if self.Hotkeys and not
self.Moved[self.Hotkeys]then self.Hotkeys.Position=i(14,k((ce.Y-300)/2))end if
self.NotifyStack and#self.NotifyStack>0 then self:_stackNotifications()end end
function aZ:Destroy()P=0 for ce,cf in self.Plugins or{}do if cf.Loaded then cf.
Loaded=false cd(cf)end end for ce,cf in self.Connections do cf:Disconnect()end
table.clear(C)table.clear(Q)table.clear(aK)for ce,cf in A do cf.Dead=true end
table.clear(A)table.clear(B)if R then R:Disconnect()R=nil end if aM==self then
aM=nil end if aF==self.Screen then aF=nil end self.Screen:Destroy()end local ce,
cf={Themes=o,ThemeOrder=p,Metrics=n,Fonts=s},function(ce)local cf=0 for cg in ce
do cf+=1 end return cf end function ce.Stats(cg)local ch={Animations=#A,Jobs=cf(
C),Tracked=cf(B),Bound=cf(U),Dynamic=cf(W),Cased=cf(X),Hovered=cf(aK),LoopMs=N>0
and M/N*1000 or 0}M,N=0,0 for ci,cj in O do if cj[3]>0 then ch[ci..'Fps']=math.
floor(cj[3]/cj[1]+0.5)ch[ci..'FloraMs']=cj[2]/cj[3]*1000 end cj[1],cj[2],cj[3]
=0,0,0 end if cg then ch.ResizeJobs,ch.Index,ch.Dependents=#cg.ResizeJobs,#cg.
Index,#cg.Dependents ch.Connections=#cg.Connections local ci=cg.Screen and cg.
Screen:GetDescendants()or{}ch.Instances,ch.CanvasGroups=#ci,0 for cj,ck in ci do
if ck.ClassName=='CanvasGroup'then ch.CanvasGroups+=1 end end end return ch end
local cg function ce.Profile(ch,ci)if cg then task.cancel(cg)cg=nil end if not
ch then return end cg=task.spawn(function()while true do task.wait(ci or 5)local
cj,ck=ce.Stats(ch),{}for cl,cm in cj do local cn=(cl=='LoopMs'or string.find(cl,
'FloraMs',1,true))and('%.3f'):format(cm)or tostring(cm)table.insert(ck,(
'%s=%s'):format(cl,cn))end table.sort(ck)print('[Flora] '..table.concat(ck,' '
))end end)end function ce.IsDragging()return P>0 end local ch function ce.new(ci
)ci=ci or{}local cj=typeof(getgenv)=='function'and getgenv()or nil local ck=ch
or(cj and cj.__FloraWindow)if ck then pcall(ck.Destroy,ck)end if ci.Theme and
o[ci.Theme]then for cl,cm in o[ci.Theme]do v[cl]=cm end end if ci.Font then x=s[
ci.Font]or ci.Font end bS(x)local cl=ci.MinSize or g(n.MinWindowW,n.MinWindowH)
cl=g(cl.X-cl.X%2,cl.Y-cl.Y%2)local cm=ci.Size or g(n.WindowW,n.WindowH)local cn,
co=bU(cm.X,cl.X,math.huge),bU(cm.Y,cl.Y,math.huge)local cp=setmetatable({Width=
cn,Height=co,MinSize=cl,ColumnW=(cn-n.ContentX-n.Pad*3)/2,ResizeJobs={},
ResizeHandles={},Title=ci.Title or'Flora',Logo=ci.Logo,TintLogo=ci.TintLogo==
true,Tabs={},Sections={},Columns={},Index={},Binds={},Colors={},Flags={},
ThemeRows={},HotkeyEntries={},HotkeyOrder={},NotifyStack={},Connections={},Jobs=
{},Moved={},PendingThemeKeys={},FlagOwners={},ThemeClock=0,SidebarY=n.
FirstCategory,SidebarHasTabs=false,SidebarAfterCategory=false,Visible=true,
ThemeName=ci.Theme or'Flora',MenuKey=ci.MenuKey or Enum.KeyCode.RightShift,
LastPopupTime=0,DropdownClosedAt=0,Dependents={},DialogQueue={}},aZ)cp.
FavouritesOn=ci.Favourites~=false cp.Favourites,cp.FavMirrors,cp.FavGroups,cp.
FavQueue,cp.MenuOwners=cp.FavouritesOn and b3.read()or{},{},{},{},{}cp.PluginsOn
=ci.Plugins~=false cp.PluginSources=type(ci.Plugins)=='table'and ci.Plugins or{}
cp.PluginFolderOn=cp.PluginsOn cp.Plugins,cp.PluginByName,cp.PluginsOff,cp.
UnclaimedValues={},{},ca.read(),{}T()ch,aM=cp,cp if cj then cj.__FloraWindow=
cp end local cq=aj('ScreenGui',{Name='Flora',ResetOnSpawn=false,IgnoreGuiInset
=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=100})bL(cq)cp.
Screen=cq aF=cq local cr=aj('Frame',{Name='Window',AnchorPoint=g(0.5,0.5),Size=
i(cp.Width,cp.Height),ZIndex=10},cq)cp.Holder=cr local cs=aj('Frame',{Bg=
'Background',Active=true,Size=h(1,0,1,0),Radius=n.WindowRadius,Border='Outline'}
,cr)av(cs,'Large')cp.Root=cs cp.Fader=aS(cr,cs,24)cp.UnlockMouse=ci.UnlockMouse
~=false cp.ModalButton=aj('TextButton',{Modal=cp.UnlockMouse,Size=i(1,1)},cr)
local ct=aj('Frame',{Size=h(0,n.SidebarW,1,0)},cs)cp.Sidebar=ct cp.LogoSpots={}
table.insert(cp.LogoSpots,{Parent=ct,Size=20,Position=i(n.Pad*2,15),Icon=aX(cp,
ct,20,i(n.Pad*2,15))})al(ct,{Text=cp.Title,TextSize=16,Weight=Enum.FontWeight.
Bold,X=51,Y=11,RowH=28,W=85})cp.Indicator=aj('Frame',{Bg='Inline',Size=i(n.TabW-
2,n.TabH-2),Radius=n.PillRadius,Border='Outline',Visible=false},ct)local cu=aj(
'TextButton',{Position=h(0,n.Pad+1,1,-(n.Pad+n.SearchH)+1),Size=i(n.TabW-2,n.
SearchH-2),Radius=n.PillRadius,Border='Outline',BackgroundTransparency=0},ct)aY(
cu,'Inline')cp.SearchButton=cu aU(cu,'search',14,'InactiveText','Inline',{
Position=i(6,6)})cp.SearchLabel=al(cu,{Fg='InactiveText',Text='Search...',X=30,
RowH=n.SearchH-2,Right=6})cu.MouseButton1Click:Connect(function()cp:OpenSearch()
end)aj('Frame',{Bg='Outline',Position=i(n.SidebarW,0),Size=h(0,1,1,0)},cs)local
cv=aj('Frame',{Bg='Tab',Position=i(n.ContentX,0),Size=h(1,-n.ContentX,1,0),
Radius=n.WindowRadius},cs)aj('Frame',{Name='CornerPatch',Bg='Tab',Size=h(0,12,1,
0)},cv)cp.Pages=aj('Frame',{Name='Pages',Position=i(0,n.Pad),Size=h(1,0,1,-n.Pad
*2),ClipsDescendants=true},cv)cp.Veil=aj('Frame',{Bg='Tab',
BackgroundTransparency=1,Size=h(1,0,1,0),ZIndex=5},cp.Pages)cp.DragLayer=aj(
'Frame',{Name='Drag',Size=h(1,0,1,0),ZIndex=30},cq)cp.Panels=aj('Frame',{Name=
'Panels',Size=h(1,0,1,0),ZIndex=38},cq)cp.Popups=aj('Frame',{Name='Popups',Size=
h(1,0,1,0),ZIndex=40},cq)cp.Dropdowns=aj('Frame',{Name='Dropdowns',Size=h(1,0,1,
0),ZIndex=45},cq)cp.Notifications=aj('Frame',{Name='Notifications',Size=h(1,0,1,
0),ZIndex=50},cq)cp:_buildWatermark(ci)cp:_buildHotkeys()cp:_buildKeybindMenu()
cp:_buildElementMenu()cp:_buildPicker()cp:_buildSearch()table.insert(cp.
ResizeJobs,function()if cp.ActiveDialog and cp.ActiveDialog.Place then cp.
ActiveDialog.Place()end end)if ci.Resizable~=false then cp:_buildResize()end cp:
_placeOverlays()cp.WatermarkLayout()table.insert(cp.Connections,cq:
GetPropertyChangedSignal'AbsoluteSize':Connect(function()cp:_placeOverlays()end)
)cp:_makeDraggable(cs,cr,function(cw)return not cp:_overControl(cw)end)table.
insert(cp.Connections,c.InputBegan:Connect(function(cw,cx)if aE(cw)then local cy
,cz=aG(),cp.OpenDropdown local cA=cz and aI(cz.Panel,cy)if cz and not cA then if
aI(cz.Input,cy)then cp.DropdownClosedBy,cp.DropdownClosedAt=cz.Input,os.clock()
end cz:Toggle(false)end local cB=cp.ActivePopup and aI(cp.ActivePopup.Frame,cy,6
)if cp.ActivePopup and not cA and not cB then cp:ClosePopup()end local cC=cp.
ShownPanel if cC and not cA and not cB and not aI(cC.Frame,cy,6)and not aI(cC.
Cog,cy,3)then cp:CloseSettings()end cp:_hideTip()end local cy=cp.ActiveDialog if
cy and cp.Visible and cw.UserInputType==Enum.UserInputType.Keyboard then if cw.
KeyCode==Enum.KeyCode.Escape then cy.Dismiss()return elseif cw.KeyCode==Enum.
KeyCode.Return or cw.KeyCode==Enum.KeyCode.KeypadEnter then cy.Accept()return
end end local cz=cp.Search if cz.Open and cw.UserInputType==Enum.UserInputType.
Keyboard then if cw.KeyCode==Enum.KeyCode.Down or cw.KeyCode==Enum.KeyCode.Up
then cz.Select(cz.Selected+(cw.KeyCode==Enum.KeyCode.Down and 1 or-1),true)
return elseif cw.KeyCode==Enum.KeyCode.Escape then cp:CloseSearch()return elseif
cw.KeyCode==Enum.KeyCode.Return and not cz.Box:IsFocused()then cz.Choose()return
end end if cw.KeyCode==Enum.KeyCode.F and cp.Visible and not cz.Open and(c:
IsKeyDown(Enum.KeyCode.LeftControl)or c:IsKeyDown(Enum.KeyCode.RightControl))
then cp:OpenSearch()return end local cA=cp.Listening if cA then local cB,cC=cw.
UserInputType==Enum.UserInputType.Keyboard,cw.UserInputType==Enum.UserInputType.
MouseButton2 or cw.UserInputType==Enum.UserInputType.MouseButton3 if cB or cC
then cp.Listening=nil cA.Listening=false if cB and cw.KeyCode==Enum.KeyCode.
Escape then cA.Key=nil else cA.Key=cB and cw.KeyCode or cw.UserInputType end cA.
Refresh()aB(cA,cA.Key,cA.Mode)elseif aE(cw)then cp.Listening=nil cA.Listening=
false cA.Refresh()end return end if cw.KeyCode==Enum.KeyCode.Escape and cp.
ShownPanel then cp:CloseSettings()return end if cw.UserInputType==Enum.
UserInputType.MouseButton2 and cp:_elementMenuAt(aG())then return end if cx then
return end if cw.KeyCode==cp.MenuKey then cp:Toggle()end for cB,cC in cp.Binds
do if cC.Key and not cC.Owner.Locked and(cC.Key==cw.KeyCode or cC.Key==cw.
UserInputType)then aw(cC.OnPress)end end end))table.insert(cp.Connections,c.
InputEnded:Connect(function(cw)for cx,cy in cp.Binds do if cy.Key and(cy.Key==cw
.KeyCode or cy.Key==cw.UserInputType)then aw(cy.OnRelease)end end end))table.
insert(cp.Connections,c.InputChanged:Connect(function(cw)if cw.UserInputType~=
Enum.UserInputType.MouseWheel or not cp.Visible or cp.Search.Open or not cp.
CurrentTab then return end local cx,cy=aG(),cp.OpenDropdown if cy then if aI(cy.
Panel,cx)then return end cy:Toggle(false)end for cz,cA in cp.WheelTargets or{}do
if cA(cx,cw.Position.Z)then return end end for cz,cA in cp.CurrentTab.Columns do
if aI(cA.Scroll,cx)then cA:ScrollTo(cA.Target-cw.Position.Z*60)end end end))
local cw,cx=0,0 local cy=function(cy)cw+=cy cx+=cy cp:_flushThemeColors(cy)if cp
.NotifyLimit and#cp.NotifyStack>0 and cp:_notifyBottom()~=cp.NotifyBottom then
cp:_stackNotifications()end if cp.OpenDropdown then cp.OpenDropdown.Follow()end
if cp.CurrentTab then for cz,cA in cp.CurrentTab.Columns do local cB=cA.Scroll.
CanvasPosition.Y local cC,cD=cB>1,cB<cA.ContentH-cA.Scroll.AbsoluteSize.Y-1 if
cC~=cA.ShowTop then cA.ShowTop=cC H(cA.FadeTop,'BackgroundTransparency',cC and 0
or 1,'Fast')end if cD~=cA.ShowBottom then cA.ShowBottom=cD H(cA.FadeBottom,
'BackgroundTransparency',cD and 0 or 1,'Fast')end end end if cp.Search.Dirty
then cp.Search.Dirty=false cp.Search.Sync()end local cz=cp.ShownPanel if cz then
if os.clock()-cz.OpenedAt>0.6 and not cz.InView()then cp:CloseSettings()else cz.
Follow()end end local cA for cB,cC in cp.Dependents do if cC:Evaluate()~=cC.Item
.Visible then cC:Update(true)cA=cA or{}cA[cC.Item.Section]=true end end if cA
then for cB in cA do cB:Layout(true)end end if cp.Lockers then for cB,cC in cp.
Lockers do local cD=cC:Evaluate()if cD~=cC.Item.LockCond then cC.Item.LockCond=
cD bJ(cp,cC.Item)end end end if cx>=3.333333333333333E-2 then cx=0 for cB,cC in
cp.Colors do if cC.Animation=='Rainbow'then local cD,cE,cF=cC.Value:ToHSV()cC:
Set(Color3.fromHSV((cw*0.25)%1,math.max(cE,0.5),math.max(cF,0.6)))elseif cC.
Animation=='Pulse'then local cD,cE=cC.Value:ToHSV()cC:Set(Color3.fromHSV(cD,cE,
0.65+math.sin(cw*4)*0.35))end end end end C[cy]=true table.insert(cp.Jobs,cy)cp:
_remeasureSoon()cr.Visible,cp.Visible=false,false cp.Watermark.Visible,cp.
Hotkeys.Visible=false,false if cp.PluginsOn then cp:_scanPlugins()end task.
defer(function()if cp.Screen.Parent==nil or not cp.PluginsOn then return end for
cz,cA in cp.Plugins do if not cp.PluginsOff[cA.Name]then cp:LoadPlugin(cA.Name)
end end end)task.defer(function()if cp.Screen.Parent==nil then return end cp:
SetVisible(true)aQ(cp.Watermark):Show()aQ(cp.Hotkeys):Show()end)return cp end
return ce end function a.d()if not isfolder'ModzAR2'then makefolder'ModzAR2'
end local aa={}for ab,ac in {["lightning_1"] = "\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\001\000\000\000\000\064\008\006\000\000\000\245\093\169\190\000\000\040\127\073\068\065\084\120\218\237\157\233\179\037\197\121\230\127\153\085\103\187\091\239\052\208\141\160\217\026\036\004\002\036\129\048\146\176\100\131\037\203\182\070\227\136\113\132\198\142\137\249\048\243\213\127\205\124\152\249\228\113\204\040\102\028\010\135\228\009\143\004\066\003\090\048\208\013\136\006\154\134\110\186\213\244\070\239\203\093\206\086\085\057\031\234\173\170\204\172\172\115\027\104\154\123\205\169\136\019\231\238\247\156\202\124\183\231\125\222\039\149\121\219\048\189\166\215\058\184\020\160\081\242\012\010\069\132\066\203\215\181\252\140\178\126\199\000\006\067\006\100\129\103\003\100\242\115\159\201\043\158\238\171\233\181\238\140\191\050\250\200\251\092\215\028\128\033\067\161\048\242\219\185\209\023\142\194\088\207\083\007\048\189\166\215\058\048\254\168\124\182\031\033\007\144\027\191\193\144\002\105\105\238\133\107\200\029\003\159\101\039\048\117\000\211\107\045\095\069\170\175\064\210\253\220\224\099\121\228\031\083\058\002\237\153\120\145\234\039\024\052\070\050\129\234\251\000\233\212\001\076\175\233\181\118\141\095\123\017\191\048\254\150\227\008\170\159\045\012\188\168\237\051\207\041\020\095\211\048\205\002\166\014\096\122\173\023\227\207\141\093\211\178\140\191\133\166\077\196\060\049\243\101\038\016\049\135\166\085\254\238\144\019\244\121\143\148\062\074\140\223\072\102\097\166\024\192\244\154\094\235\193\248\091\165\241\107\218\165\019\232\114\011\155\121\146\136\047\000\045\032\002\230\128\182\252\189\008\120\141\051\252\119\150\121\011\067\082\254\125\227\100\007\211\012\096\122\077\175\053\110\252\109\049\254\054\138\136\152\005\054\242\004\017\063\004\122\192\089\096\012\044\201\199\009\176\013\120\140\109\092\034\225\034\003\126\111\225\000\159\249\107\234\000\166\215\218\051\254\010\213\111\089\105\127\101\252\154\022\154\030\115\220\079\139\239\072\196\255\041\075\252\150\140\001\041\075\036\044\098\072\232\178\147\005\126\128\226\078\218\220\196\128\223\127\150\083\254\169\003\152\094\235\193\248\237\154\223\142\250\045\098\230\233\113\059\115\124\137\022\223\002\238\005\246\112\137\127\102\133\119\048\130\250\067\074\198\152\033\039\072\089\038\098\129\001\071\165\037\088\116\008\140\229\012\166\093\128\233\053\189\214\140\241\187\245\126\071\162\126\151\057\238\103\129\031\002\015\075\205\255\006\043\252\035\125\142\136\081\023\061\255\020\200\200\088\225\010\047\099\072\073\089\193\144\150\198\111\028\007\048\205\000\166\215\244\186\238\198\175\044\090\111\216\248\219\037\232\023\049\203\060\015\003\143\001\167\129\103\185\194\191\176\194\001\178\210\184\019\239\145\122\031\087\206\033\127\224\101\002\083\007\048\189\166\215\026\049\254\078\089\002\032\237\061\197\014\137\242\207\112\134\255\077\194\133\210\192\051\198\024\198\158\225\167\066\006\178\141\127\154\005\076\029\192\244\090\163\198\111\131\125\185\003\104\177\153\046\187\152\227\062\224\001\032\101\196\073\018\046\090\134\063\010\056\000\219\216\167\195\064\083\007\048\189\214\076\205\063\201\248\115\195\239\072\218\191\192\006\030\167\195\247\129\093\228\237\190\253\012\057\142\097\076\198\152\140\033\134\081\249\185\177\112\000\083\166\250\046\240\087\069\254\041\006\048\189\088\143\003\050\147\046\179\134\095\119\213\231\111\050\254\002\241\007\077\155\109\116\248\067\096\055\240\006\240\058\203\188\193\050\111\147\049\034\099\036\209\127\036\209\127\108\025\126\234\025\186\169\125\254\025\095\231\169\003\088\095\070\175\062\196\198\088\139\237\045\229\076\245\133\137\062\029\090\220\064\143\219\081\180\232\113\059\112\015\112\142\021\254\023\087\216\067\202\010\025\003\049\250\161\101\252\137\151\254\219\070\207\058\106\251\233\171\088\231\107\242\062\166\014\096\253\024\126\097\060\172\226\008\076\000\220\050\107\238\125\020\014\160\226\246\231\245\126\204\038\182\240\020\049\223\001\230\129\025\096\043\240\034\003\142\146\112\089\234\247\145\083\247\103\226\000\220\154\223\172\179\094\191\191\214\202\163\040\043\235\253\040\121\159\031\043\027\152\058\128\245\183\025\252\207\169\009\096\032\131\175\238\244\155\089\051\209\191\026\223\109\089\100\159\150\068\252\059\136\249\046\057\193\231\016\112\010\120\155\049\191\097\196\105\137\238\035\178\050\242\143\060\227\079\061\146\143\089\135\163\207\042\048\221\072\109\162\049\159\103\248\088\239\115\234\000\214\199\102\168\171\225\132\054\070\053\254\090\033\221\074\220\193\167\027\001\253\232\239\059\129\220\017\180\216\204\006\030\001\238\002\014\177\194\127\163\207\017\032\099\204\005\018\046\005\234\253\196\035\255\216\247\097\189\057\122\127\022\194\151\057\051\165\200\073\145\001\040\178\143\051\206\060\117\000\107\219\248\181\101\044\213\166\040\230\223\093\243\047\162\094\042\143\098\059\184\243\240\159\102\252\167\204\000\116\045\003\232\114\027\155\249\054\240\103\242\051\123\088\230\077\198\092\176\162\254\168\161\229\151\120\145\063\251\087\036\117\230\058\000\037\206\221\144\090\162\102\025\006\125\149\153\158\227\040\226\009\117\164\098\058\052\241\105\161\228\174\002\014\014\096\022\210\191\051\022\240\165\060\089\172\181\032\122\161\044\055\160\045\101\159\252\061\245\184\157\045\252\016\248\099\242\241\221\095\112\133\231\073\089\145\223\205\044\098\207\056\192\236\091\111\041\191\095\206\105\047\043\138\157\161\168\106\221\178\178\197\089\105\026\093\141\173\250\152\145\182\029\128\158\128\050\170\085\016\199\169\147\248\100\162\065\020\080\192\177\101\176\034\207\200\083\233\153\207\144\049\096\204\165\210\024\148\003\008\126\026\235\165\060\012\160\082\243\085\104\052\109\230\184\095\140\095\003\063\230\018\191\096\200\073\139\173\151\150\081\207\101\245\101\013\072\255\250\049\124\044\064\180\090\239\200\147\057\195\210\054\048\100\172\144\049\114\222\123\238\228\181\151\253\084\193\064\133\129\227\226\159\077\234\047\026\071\065\109\245\126\164\153\058\133\143\109\252\218\049\122\091\005\039\020\253\053\061\102\185\135\005\190\194\010\007\185\192\211\130\150\087\162\023\074\092\193\167\219\207\086\086\068\139\228\161\173\204\101\153\062\251\025\114\170\220\180\126\230\098\214\229\222\010\001\184\186\033\195\179\031\154\136\025\058\236\164\195\014\218\108\039\101\145\139\060\199\128\099\014\169\170\217\232\039\130\199\177\240\172\253\027\059\169\111\106\086\237\073\174\047\178\197\090\034\124\212\211\227\106\020\054\022\160\108\019\109\110\034\098\166\188\231\029\110\161\199\183\128\109\116\232\163\232\056\011\255\201\016\081\204\071\118\114\202\041\111\096\200\113\186\156\004\238\164\203\046\150\217\047\236\190\172\166\254\091\025\140\219\234\083\037\014\162\215\216\190\155\004\242\069\142\184\169\171\117\024\017\049\203\002\143\050\207\119\129\219\201\167\031\223\098\153\003\012\057\097\105\027\102\165\236\185\239\108\253\146\209\013\030\042\070\211\173\053\025\066\204\041\021\112\000\117\130\069\145\142\100\150\051\200\166\142\224\042\217\113\213\098\181\060\114\076\011\205\012\061\118\177\137\063\068\243\053\096\193\002\125\186\192\018\009\079\115\145\255\071\198\242\004\227\157\084\006\132\201\070\202\195\020\038\007\138\144\209\107\235\253\213\203\155\049\023\128\163\192\110\020\247\016\243\027\198\092\068\163\203\045\094\236\045\109\153\121\230\188\230\074\221\119\237\204\250\251\237\060\093\115\100\218\137\248\149\208\041\040\186\220\202\060\223\007\030\002\246\147\177\143\021\222\102\204\185\064\039\072\005\246\147\091\074\216\152\130\100\003\049\017\179\019\140\063\155\072\044\169\054\067\102\181\040\220\161\139\234\056\134\245\214\158\249\116\210\099\215\056\114\227\111\177\141\013\060\202\012\223\005\190\036\063\123\137\092\254\042\001\014\178\194\051\092\226\121\134\124\032\173\177\213\254\151\009\002\068\245\052\081\005\254\130\009\144\142\124\071\160\026\122\255\197\166\108\137\099\107\099\024\003\031\200\239\125\078\082\221\021\009\060\154\172\108\125\106\050\249\125\083\062\087\160\032\165\030\128\090\003\212\223\016\194\223\148\234\219\165\094\110\164\017\051\204\243\032\112\063\112\138\069\254\007\087\120\153\148\101\082\150\003\061\022\029\216\071\197\223\140\027\228\211\085\076\196\124\160\157\132\213\075\054\141\172\042\219\168\043\163\119\199\046\043\071\144\149\152\244\180\060\008\071\127\187\246\047\234\254\136\089\054\242\056\061\254\035\176\003\120\131\049\207\051\224\072\217\010\027\115\158\033\199\073\184\098\173\085\104\051\102\013\153\129\093\055\234\134\186\145\192\186\219\078\061\020\109\085\080\219\175\018\245\204\169\191\016\145\177\132\198\000\091\105\115\035\035\206\136\003\168\052\001\082\249\221\140\022\025\035\148\012\001\249\083\128\238\190\243\179\217\236\058\101\005\046\194\095\025\160\109\148\246\115\193\140\236\209\227\086\230\120\144\022\127\066\206\134\124\154\037\222\018\153\179\052\224\104\117\249\185\095\078\020\067\085\021\142\228\180\024\099\098\054\005\000\060\211\048\058\233\026\174\177\090\019\197\240\069\086\107\211\036\040\011\197\173\047\072\104\049\204\058\024\108\185\150\045\063\109\201\096\069\206\166\136\217\076\143\199\164\006\124\142\203\252\136\062\135\200\232\091\027\127\092\070\192\208\006\201\023\061\171\137\097\186\198\173\029\148\222\141\096\042\200\068\043\016\122\021\076\187\109\231\022\123\051\254\029\052\093\121\244\228\121\190\004\007\053\061\034\230\196\029\141\075\198\159\102\032\051\000\093\121\030\146\049\068\201\247\139\251\144\213\088\129\118\016\082\215\129\029\169\003\239\223\078\243\139\123\017\059\025\095\196\060\243\060\204\044\223\007\190\040\032\233\094\105\137\094\182\090\162\166\033\250\107\113\034\246\056\117\199\153\174\172\156\141\056\128\022\027\189\084\207\088\134\157\121\153\128\189\208\004\162\126\130\046\185\217\035\113\002\035\071\156\193\093\016\179\010\144\120\053\117\230\122\074\243\077\067\015\056\148\026\230\209\161\205\086\224\022\096\153\017\047\138\238\221\216\185\143\198\234\147\187\027\219\223\028\077\245\162\170\073\115\185\245\162\014\016\142\220\118\156\114\246\009\014\159\065\151\229\076\167\052\250\136\025\034\102\208\244\100\015\222\038\191\183\066\198\016\077\023\069\132\033\035\034\021\018\208\080\030\003\113\128\003\235\243\106\042\080\005\020\129\148\245\122\171\126\200\039\145\137\214\039\030\177\024\143\054\168\091\136\155\198\108\164\195\014\022\120\024\197\055\129\027\129\195\024\094\230\050\047\010\040\058\174\173\173\191\166\170\044\173\242\251\028\149\206\181\120\046\166\044\045\012\160\199\029\040\218\140\057\095\214\079\238\012\181\043\162\104\130\089\066\106\013\100\140\027\184\218\174\080\131\010\252\189\176\193\155\117\216\093\104\026\214\209\053\086\156\170\161\193\149\151\046\234\255\092\218\250\050\067\078\089\227\174\227\146\021\087\017\100\082\171\132\171\218\138\110\141\175\107\125\121\031\045\174\247\161\149\087\087\103\222\204\189\045\179\085\245\165\109\186\111\206\247\239\006\028\064\151\014\059\129\059\041\122\221\049\095\036\102\023\112\137\148\075\036\044\073\239\123\040\239\123\072\070\159\180\204\008\006\242\189\161\053\034\236\102\071\121\086\080\060\082\043\154\094\235\146\064\121\006\025\149\041\191\045\113\214\230\006\102\184\151\025\238\038\226\014\114\250\243\054\224\036\025\063\226\010\047\210\231\040\041\139\130\145\100\086\154\175\044\254\078\100\221\235\216\186\207\246\061\158\037\162\091\226\074\049\027\232\114\043\154\045\049\179\252\039\096\003\176\151\062\047\146\209\015\044\118\070\120\166\218\141\254\246\120\166\155\162\013\157\197\176\055\076\115\215\033\171\097\012\106\077\207\116\171\171\036\095\216\134\168\003\053\155\237\000\102\153\225\046\096\035\240\042\035\001\248\076\089\106\141\188\218\215\120\140\059\021\208\218\087\053\186\113\093\142\059\246\014\221\084\022\194\110\060\102\094\226\100\031\198\217\164\145\021\233\058\040\058\018\149\122\101\244\215\244\232\240\069\137\122\000\155\200\073\065\000\035\034\022\137\184\008\156\003\142\049\228\000\041\151\201\232\089\037\193\192\217\111\245\000\052\066\057\083\131\057\120\090\157\024\124\173\156\064\008\211\113\103\030\034\102\153\101\055\155\120\010\120\002\184\065\192\220\011\192\011\044\243\012\139\188\078\202\021\139\000\101\151\203\218\226\131\224\101\109\149\147\141\152\045\031\249\253\158\165\203\078\098\238\005\062\015\236\004\218\049\249\212\021\192\159\203\236\245\011\140\056\091\070\148\144\193\249\204\178\042\202\167\226\000\134\229\162\164\012\172\175\141\172\072\149\058\101\070\189\182\204\044\081\135\204\074\225\178\134\236\193\124\234\068\158\038\020\093\213\080\245\122\047\184\050\252\150\164\204\045\102\185\007\205\227\192\034\035\126\109\057\128\036\224\076\077\192\177\068\013\244\082\191\190\111\034\165\248\172\067\227\208\142\235\226\155\105\013\123\168\162\127\219\073\071\035\102\080\180\104\177\213\234\108\024\111\228\181\013\108\145\199\157\192\087\233\112\000\248\013\003\142\097\232\121\101\193\208\113\004\085\086\080\125\045\239\028\104\025\147\074\172\255\120\045\156\128\242\102\030\092\240\051\162\199\060\015\177\129\127\015\124\021\088\006\094\032\097\031\125\014\051\228\056\099\206\202\235\118\247\181\114\040\193\070\254\075\225\188\011\224\184\083\222\091\205\012\017\115\068\204\138\164\218\215\229\127\110\180\094\111\022\091\109\060\013\220\007\220\078\155\019\226\113\207\001\023\197\067\021\055\039\006\102\037\107\216\036\139\116\130\068\250\147\153\147\001\012\044\047\061\180\038\185\018\071\175\205\173\043\235\221\132\234\231\253\090\110\181\050\226\122\026\190\014\244\125\235\236\043\183\039\092\031\138\081\114\188\085\155\027\089\224\073\114\025\172\095\112\153\023\072\089\182\162\191\109\116\056\050\091\054\134\160\045\018\081\069\051\213\013\025\065\100\181\171\226\134\114\193\056\152\067\229\208\019\007\003\112\223\091\219\003\254\010\153\239\089\058\060\010\220\234\181\039\235\192\099\254\208\018\189\118\208\229\037\018\246\145\112\025\077\023\195\140\099\248\149\209\247\229\076\192\001\138\062\138\190\180\021\149\056\001\060\039\096\174\137\212\153\251\104\149\162\166\027\248\003\224\235\192\081\198\252\003\139\188\194\152\243\100\012\060\007\106\106\210\105\021\146\227\227\053\046\198\146\167\254\069\244\159\165\203\019\192\183\003\247\082\199\210\079\222\104\057\130\025\169\071\238\146\175\013\203\225\131\234\141\118\188\005\122\128\152\071\136\121\007\195\235\012\056\030\240\206\021\080\083\159\224\114\013\191\056\210\057\171\069\187\144\234\075\102\213\071\215\075\253\165\105\152\195\062\195\190\217\017\168\026\007\060\118\198\098\035\102\088\224\043\178\081\078\112\133\103\024\113\186\188\047\056\239\157\128\051\169\107\235\085\173\183\144\003\112\209\255\234\185\069\155\173\040\090\162\194\211\047\235\112\059\131\051\181\215\147\191\166\138\228\210\177\228\190\242\114\160\203\173\192\163\146\129\070\158\225\047\145\203\126\207\008\225\105\214\059\245\119\003\240\036\049\119\017\115\000\195\081\198\156\035\165\111\129\208\021\088\168\089\033\101\133\212\226\217\099\253\053\188\006\245\135\231\170\052\149\081\177\115\186\081\069\127\142\128\019\044\242\026\067\062\112\214\160\202\068\138\024\031\005\178\052\237\117\016\218\086\150\213\043\083\254\028\095\217\001\124\197\011\244\010\024\000\103\098\224\199\192\031\144\203\046\105\207\120\148\024\059\129\054\157\127\147\182\000\143\161\248\060\061\094\034\225\013\018\046\089\227\155\195\171\112\000\126\212\031\091\191\239\003\138\099\015\249\206\130\061\233\107\091\038\212\091\102\245\133\137\028\246\219\106\179\253\069\127\088\091\012\176\022\091\036\050\110\004\126\198\010\007\157\210\201\222\036\246\134\008\165\218\085\196\109\055\204\019\184\153\073\049\051\016\049\075\143\175\201\230\105\003\043\192\101\224\188\100\133\231\232\115\144\132\203\114\143\211\134\250\063\118\168\204\109\182\161\121\016\120\080\012\219\159\062\125\027\216\075\202\121\217\216\115\192\102\224\110\009\074\218\026\113\222\005\236\066\113\137\054\071\129\035\100\162\022\156\178\068\042\206\080\149\045\176\152\180\236\110\084\235\153\089\016\243\135\115\002\042\208\062\013\181\115\243\103\067\194\144\163\116\088\002\118\208\098\051\035\062\112\246\101\049\212\163\029\103\092\253\077\237\028\139\030\059\132\177\028\099\177\219\171\109\020\187\197\137\250\247\120\063\112\033\102\200\049\034\254\137\152\195\114\147\183\010\249\032\186\074\125\058\063\077\219\008\060\069\204\110\098\246\050\230\048\041\203\232\090\004\079\106\056\128\095\091\086\070\063\244\000\069\187\148\112\203\009\085\003\045\051\111\137\063\170\051\088\109\132\051\010\212\221\161\209\221\208\252\119\213\050\210\116\005\248\187\007\056\207\050\251\072\185\108\033\239\174\145\185\232\111\071\188\127\079\106\192\060\026\168\050\250\250\056\128\242\156\125\254\151\219\108\035\226\091\034\193\093\092\155\005\056\042\174\148\030\111\147\240\051\217\196\147\169\168\049\243\068\236\006\190\044\192\151\031\145\206\000\047\049\102\063\025\003\235\181\157\007\222\039\226\093\098\118\075\214\176\213\250\125\037\123\110\035\240\000\154\203\180\057\043\074\066\167\073\120\159\033\199\045\195\209\222\132\157\157\009\140\165\101\088\084\217\217\068\138\179\235\056\117\224\108\131\234\145\059\002\069\194\069\058\044\003\219\164\195\163\188\054\173\189\063\226\018\015\082\222\201\200\186\116\230\069\240\232\088\123\160\043\153\228\156\236\035\172\180\255\004\240\027\097\090\018\011\181\112\133\049\191\066\179\151\152\013\068\108\005\110\002\182\147\203\048\023\155\037\150\077\183\044\209\096\073\188\248\109\178\040\054\197\244\054\096\039\045\014\211\226\053\198\028\245\056\001\137\215\009\200\188\145\079\219\001\084\128\098\022\004\021\147\134\081\209\204\081\200\113\103\020\062\076\121\160\188\246\139\154\200\233\118\005\060\194\019\089\118\025\160\153\161\205\013\116\216\073\143\059\136\120\068\238\253\243\244\057\104\001\172\118\228\143\203\185\129\080\235\039\079\001\103\164\229\180\157\022\015\075\036\024\123\198\191\044\143\161\172\231\070\201\008\111\010\056\074\187\007\029\001\247\017\211\067\241\083\198\092\180\012\043\042\123\220\057\213\124\155\080\090\119\121\134\171\129\062\240\059\082\094\046\037\191\092\026\121\254\094\013\067\018\246\208\230\125\052\143\065\121\028\184\159\177\110\144\199\157\050\238\118\129\152\159\177\204\043\214\186\132\231\028\138\217\130\138\055\064\160\038\039\016\004\194\020\110\085\042\028\231\025\080\204\006\102\185\087\238\241\017\018\046\148\178\094\149\067\183\219\135\237\218\057\009\046\107\176\075\204\060\138\118\137\005\085\193\096\086\192\213\237\222\107\127\151\132\043\197\025\138\049\009\151\172\055\176\204\152\243\040\142\150\168\098\181\209\170\077\087\009\047\170\242\141\041\110\023\016\241\038\235\118\198\146\085\220\074\139\253\192\155\100\044\162\075\071\082\252\173\138\216\146\210\039\101\209\194\012\198\037\168\168\233\151\117\168\251\125\155\015\158\214\142\129\202\001\067\251\052\152\038\018\018\019\116\015\154\134\044\226\224\024\103\126\095\054\210\102\155\252\199\021\011\232\081\066\218\156\165\203\231\152\227\126\052\015\008\225\167\024\242\121\131\021\158\102\088\166\136\197\204\183\242\210\065\027\248\153\041\129\159\252\185\067\155\237\068\252\169\213\103\111\186\082\096\036\233\126\228\069\103\038\076\003\222\065\196\159\017\241\091\249\249\077\214\099\131\100\147\115\086\218\157\089\031\031\002\094\096\192\033\185\063\149\218\015\094\153\083\056\186\001\043\068\156\165\195\155\228\082\225\183\075\249\025\002\013\149\100\046\127\076\151\051\012\057\081\099\054\166\094\230\098\202\071\065\041\054\001\122\051\129\206\073\040\090\219\231\027\244\088\224\171\192\159\002\125\082\126\206\128\099\178\150\056\076\062\151\051\080\128\167\085\027\049\102\051\017\055\073\144\221\033\118\182\040\120\094\193\024\188\203\202\216\138\123\126\001\195\187\114\070\226\024\195\056\022\002\144\014\212\044\081\227\040\161\107\000\017\025\043\192\025\090\028\064\179\155\124\122\201\078\211\058\082\243\221\141\102\137\124\122\173\093\114\152\149\164\093\144\161\233\211\226\172\164\042\039\025\115\166\068\073\011\246\087\090\130\081\054\241\035\084\098\212\143\137\114\203\132\073\099\206\166\145\221\085\031\225\140\107\228\157\030\119\010\144\119\159\252\141\075\210\235\029\090\209\111\179\024\230\141\018\153\143\001\047\049\226\016\043\188\067\159\195\146\014\027\039\242\087\006\209\181\250\234\179\101\219\039\111\177\117\104\177\217\050\254\236\042\186\025\061\171\108\210\098\000\039\197\049\216\209\127\155\056\170\226\062\221\105\109\182\238\004\204\072\151\027\017\094\102\204\235\034\249\053\146\053\245\065\070\099\209\091\171\110\066\198\128\132\203\068\028\160\197\054\033\210\236\018\071\176\032\224\161\178\254\239\054\034\030\036\226\138\167\127\161\106\206\061\067\139\003\026\091\163\182\153\151\049\132\135\123\170\084\191\237\156\117\016\049\199\060\015\209\225\175\128\155\129\159\178\200\094\012\169\204\066\216\152\144\125\038\098\183\196\117\098\054\209\226\110\073\233\111\242\218\121\088\101\085\104\015\107\033\064\253\134\033\039\044\091\026\043\115\202\060\017\064\164\099\047\197\213\129\121\230\240\204\122\126\148\211\054\052\095\150\026\178\227\181\030\062\204\085\016\036\094\101\200\094\082\150\028\226\071\133\015\084\192\160\251\241\200\249\058\014\107\205\076\024\112\170\167\188\097\228\222\159\223\158\097\150\047\176\129\167\164\214\221\046\198\115\089\162\106\199\138\182\197\198\091\004\014\048\228\053\086\056\192\136\211\242\062\135\065\126\125\133\250\118\172\126\239\108\105\248\005\143\190\205\054\224\113\065\217\179\143\160\013\112\025\120\150\033\111\136\250\076\053\072\212\227\011\192\095\090\107\075\141\043\016\254\127\099\224\045\012\047\149\027\049\239\046\172\056\093\134\252\255\165\078\106\028\162\019\087\006\210\033\098\142\152\005\052\155\196\065\221\039\209\177\120\045\231\048\252\003\035\206\146\177\066\194\021\018\046\147\178\072\194\146\220\243\021\171\125\056\114\074\203\250\108\133\014\024\126\203\059\222\044\207\142\055\242\013\098\254\082\034\246\091\172\240\119\244\057\236\072\164\215\177\156\142\116\097\110\032\226\062\105\127\222\060\225\062\135\112\173\194\222\046\002\207\051\224\085\082\174\088\247\122\028\147\112\209\217\216\212\000\045\029\232\113\107\207\243\217\030\171\035\233\250\057\058\028\020\208\230\142\015\185\249\010\143\219\018\035\250\014\029\122\140\249\023\175\215\091\048\015\125\163\031\213\078\141\209\078\231\032\173\205\056\172\014\018\078\030\233\140\089\096\129\071\152\225\007\082\239\094\000\126\197\136\215\024\114\082\234\181\013\194\111\079\228\191\037\140\056\203\128\247\073\184\032\078\202\076\096\151\197\086\228\175\140\061\127\204\208\102\187\080\104\239\144\205\182\193\219\036\071\037\237\078\045\039\052\035\206\169\200\202\000\022\201\120\149\101\014\096\024\090\209\088\149\010\062\051\060\108\001\076\170\001\032\078\196\001\046\009\167\100\063\099\014\149\142\060\199\159\150\074\028\202\205\000\018\239\222\183\172\146\167\227\100\063\154\158\096\070\067\052\139\104\078\017\115\009\248\115\121\095\249\148\161\226\001\034\094\144\074\153\154\002\111\234\101\116\085\199\170\202\002\092\093\131\216\209\108\112\163\127\094\066\047\240\040\049\127\035\017\250\045\070\252\132\017\167\005\168\211\022\216\215\114\234\124\077\135\014\187\129\111\088\101\181\241\074\051\101\057\214\086\131\195\221\071\198\011\012\120\095\090\161\203\226\112\251\121\009\144\143\144\170\000\152\161\003\253\109\031\248\136\107\094\171\242\206\003\082\094\039\230\040\109\238\019\064\098\147\252\173\177\128\063\137\215\146\233\074\010\215\242\156\129\006\030\167\197\050\009\251\197\201\036\222\121\112\035\047\226\143\060\106\232\104\021\042\114\086\019\048\049\094\123\166\158\254\231\247\170\197\054\054\243\109\034\190\047\014\107\015\125\126\206\050\111\072\249\050\010\028\236\224\011\166\168\090\230\225\102\029\177\149\082\186\181\126\139\205\210\054\124\080\162\159\010\144\062\222\007\158\177\014\212\244\049\147\172\116\074\085\134\149\120\004\159\252\181\140\072\152\097\159\212\224\197\026\021\160\240\021\203\129\159\001\078\098\028\035\031\202\006\180\141\223\118\000\035\203\001\084\035\174\088\135\136\020\251\044\239\241\119\069\011\113\134\136\017\017\009\048\067\194\113\098\014\201\084\093\145\189\124\149\152\014\177\056\229\184\188\199\085\249\155\209\034\165\141\042\051\204\177\133\121\225\101\129\054\042\223\038\102\035\179\220\075\139\027\024\115\006\067\074\155\167\196\248\143\051\230\167\244\121\207\026\211\141\002\019\130\145\100\051\095\006\190\022\200\160\011\241\147\115\082\158\157\148\044\114\070\074\202\045\098\071\087\128\055\233\179\191\196\212\138\123\157\223\255\001\134\081\076\202\082\064\139\092\175\130\098\135\080\207\118\112\204\051\163\207\152\115\196\252\142\152\005\171\174\026\075\061\094\069\213\220\043\110\150\027\182\083\234\058\109\049\016\159\032\166\005\028\019\086\220\208\027\086\162\124\147\021\025\100\024\056\060\050\105\060\037\214\159\132\172\143\093\218\194\141\121\203\108\011\223\003\254\141\188\198\159\113\153\127\098\133\247\228\245\101\181\078\135\173\207\167\106\147\130\126\043\200\101\122\085\045\190\185\178\238\239\240\117\224\091\158\211\084\094\228\127\154\145\108\202\176\172\118\082\043\161\220\110\013\037\057\072\017\177\194\043\204\240\040\240\057\049\252\103\073\057\078\196\141\226\136\110\020\135\191\068\194\169\114\152\167\138\066\203\146\122\231\031\167\130\239\184\070\231\182\060\051\137\148\005\195\180\114\004\067\162\114\141\071\050\149\058\034\102\175\128\132\179\022\040\253\048\176\139\014\047\147\240\134\055\175\208\038\149\251\156\150\076\214\145\231\004\181\135\210\183\136\152\099\134\187\153\227\155\210\065\217\076\139\115\210\093\185\077\126\239\077\134\156\146\182\108\228\100\116\021\168\219\163\197\077\082\062\222\027\104\149\094\001\222\003\222\035\227\148\232\003\248\101\138\150\223\026\148\014\053\092\106\013\114\012\224\093\051\095\219\116\110\205\171\106\178\206\117\161\135\122\025\080\039\161\196\001\006\147\159\117\180\044\207\218\035\226\097\224\049\234\114\086\023\005\084\091\178\192\171\182\044\240\069\224\005\250\028\118\050\129\240\233\177\153\119\134\092\230\181\035\141\131\070\087\189\223\252\245\182\217\206\070\190\075\165\101\255\099\046\242\127\172\169\189\144\102\189\105\148\203\174\103\087\054\151\190\206\243\214\116\233\178\011\248\119\114\015\050\015\103\185\002\028\032\229\069\225\152\143\172\022\106\072\087\223\119\004\137\115\192\102\181\105\115\096\107\043\127\001\252\117\201\108\203\215\228\022\011\032\044\152\164\191\101\200\175\024\113\078\054\095\238\004\242\041\191\101\007\000\204\215\042\241\192\055\021\028\172\169\178\078\027\008\157\021\206\193\060\017\115\116\121\072\104\176\243\129\046\196\219\100\252\146\017\167\133\050\028\050\146\145\007\074\186\116\235\152\141\108\226\155\104\190\103\181\057\199\094\022\187\140\225\239\233\115\168\060\244\084\057\228\158\030\049\059\164\164\186\075\162\185\253\090\013\176\015\216\195\152\179\164\012\130\221\174\162\125\094\241\104\198\030\019\119\197\153\207\049\036\113\153\158\022\045\166\166\227\168\194\002\018\118\039\160\080\107\025\120\034\004\109\135\133\230\099\011\225\035\162\059\114\211\095\036\046\251\153\198\138\108\155\229\017\186\110\002\118\210\227\121\070\236\043\055\084\085\026\036\222\025\114\038\072\071\174\151\008\008\161\101\035\109\182\211\229\022\020\015\074\068\209\192\079\184\196\207\203\174\010\165\032\183\009\136\170\084\099\185\161\225\157\138\180\226\103\086\061\203\001\020\061\246\071\044\244\094\203\230\123\031\056\012\028\097\200\041\137\178\003\103\083\215\075\034\155\080\021\026\240\169\122\242\249\058\015\185\200\047\216\196\102\201\062\118\200\003\073\073\207\072\039\104\003\240\117\058\092\102\196\211\242\090\250\101\196\119\241\156\250\176\024\214\145\024\085\006\230\234\078\104\198\068\181\211\129\243\071\159\061\244\056\047\233\244\110\171\197\169\128\123\005\093\248\185\204\020\116\072\229\094\167\022\032\232\150\036\021\104\023\179\129\077\060\041\217\223\188\056\220\087\196\025\022\006\061\003\236\035\225\018\017\243\078\230\012\154\152\157\210\053\187\213\194\096\108\158\196\050\240\107\198\188\046\153\173\139\111\213\113\173\180\054\046\094\159\143\040\059\045\177\144\030\108\249\229\130\012\129\119\032\165\125\196\084\168\045\150\191\160\188\142\026\122\104\104\203\235\046\232\032\168\086\241\197\139\084\119\000\252\146\152\088\080\093\213\032\063\174\202\249\238\252\090\000\190\067\155\077\100\236\179\080\245\049\186\092\072\099\081\088\019\079\123\222\212\210\246\136\089\230\121\064\064\205\029\226\128\138\122\236\151\044\242\044\041\075\210\013\049\229\251\042\188\184\041\239\170\105\072\241\099\079\057\167\085\195\085\042\129\135\142\068\225\251\101\083\027\011\116\123\142\148\055\173\025\250\129\149\118\247\157\077\157\121\074\066\182\148\155\009\170\011\105\033\229\140\208\116\164\077\249\119\204\241\058\029\030\145\178\237\052\009\123\025\114\146\014\059\173\115\254\190\070\139\223\049\228\164\183\009\235\014\153\154\016\077\177\039\083\105\225\038\024\199\017\228\014\062\114\156\086\101\020\043\188\075\204\105\218\124\094\058\035\091\173\148\249\030\034\070\040\126\045\082\234\085\167\165\048\026\223\001\228\032\226\060\011\060\005\124\079\106\238\083\210\053\057\034\237\236\227\196\188\139\162\071\198\101\097\230\181\029\053\100\205\046\025\009\158\243\034\126\145\161\028\019\244\254\096\057\213\232\150\074\163\154\195\171\103\002\227\134\099\212\019\076\062\013\152\057\080\087\211\252\122\232\227\194\043\231\078\036\023\104\044\156\065\085\175\185\154\103\149\128\129\246\234\127\031\224\201\055\125\078\012\250\071\058\188\035\232\246\013\082\091\246\188\001\145\196\074\187\138\122\239\113\052\247\160\057\047\229\194\018\112\138\148\083\130\130\166\040\180\180\143\010\214\227\057\134\028\023\250\109\142\068\231\076\186\039\196\083\023\173\188\037\224\056\176\159\062\123\005\144\234\089\252\114\091\073\089\149\250\006\097\222\120\236\128\073\085\230\212\009\100\083\029\025\161\253\162\100\070\218\218\056\007\072\120\189\076\097\083\150\072\088\116\144\095\119\243\184\012\202\186\010\148\063\223\175\101\157\091\100\140\209\140\024\048\100\196\007\196\188\076\139\205\101\186\169\136\024\112\140\057\022\233\240\159\129\155\232\242\121\150\216\103\181\249\082\239\132\219\058\229\058\044\084\171\075\039\145\146\160\045\131\143\028\077\192\252\057\018\071\150\241\042\093\046\072\119\096\171\021\048\238\071\179\149\054\199\129\179\192\025\134\028\147\153\252\110\013\055\138\089\096\150\063\002\158\148\061\119\022\120\150\049\199\137\232\149\051\029\133\092\089\046\242\057\235\177\074\111\151\097\175\158\023\241\083\224\247\178\150\239\148\227\193\085\121\210\183\216\176\118\025\151\121\039\035\219\129\109\092\150\004\030\011\055\166\089\127\079\005\232\049\170\054\251\108\202\023\159\150\094\089\149\014\033\014\114\227\253\154\215\143\126\021\126\080\032\188\043\140\057\071\196\094\098\022\196\000\182\138\049\102\146\246\142\165\006\123\200\075\243\182\090\164\164\188\062\139\248\128\136\247\101\192\229\070\169\091\055\150\081\180\195\041\224\032\112\068\188\251\215\005\236\066\186\023\123\129\119\101\002\109\017\195\136\136\217\192\123\204\129\043\099\101\029\110\075\175\046\021\229\107\184\229\247\096\078\090\136\155\229\245\238\014\240\233\151\129\061\036\092\033\163\047\134\191\232\033\191\125\007\015\169\015\099\153\128\016\172\189\226\069\198\146\136\192\070\133\023\164\244\165\189\213\046\091\097\160\089\226\077\058\060\007\252\021\112\031\045\182\144\112\193\114\044\090\130\136\046\037\192\148\076\007\186\084\092\155\184\085\141\145\043\178\082\050\067\091\078\203\088\250\017\069\100\140\201\024\112\132\046\255\023\248\011\139\117\169\164\199\126\115\137\091\116\120\015\120\137\001\135\165\035\144\201\116\221\205\104\190\106\149\126\231\196\248\079\090\204\217\200\106\023\042\235\084\159\182\148\004\059\196\121\119\188\054\237\017\224\085\018\014\147\112\185\140\248\238\250\245\107\165\073\072\095\099\242\088\125\225\028\039\030\014\106\086\253\154\113\048\130\204\074\119\083\089\196\177\103\232\122\130\086\122\028\044\003\114\076\161\043\089\193\128\132\069\070\156\014\234\231\105\222\039\230\188\164\121\115\013\229\066\075\012\254\150\134\097\166\216\250\254\080\022\185\229\177\170\020\025\043\130\054\119\107\154\238\138\184\084\174\213\214\232\172\075\036\177\179\030\219\248\043\254\119\135\093\018\233\011\230\221\156\053\164\101\191\158\049\240\028\003\025\188\202\201\045\190\003\240\071\178\067\124\008\127\038\222\004\051\062\069\090\058\122\035\025\095\209\167\207\179\192\033\153\220\143\140\001\139\252\154\121\030\002\110\103\142\251\025\242\062\025\099\047\011\202\202\034\195\148\243\010\137\165\080\077\109\168\075\057\034\050\025\089\109\042\180\110\008\049\009\125\246\211\163\045\224\237\076\096\143\116\132\120\179\139\046\251\132\059\209\019\199\187\203\250\157\162\236\186\149\022\219\045\058\117\034\175\191\048\248\158\172\223\070\121\238\006\102\043\094\039\229\185\146\025\153\137\225\215\219\164\131\198\057\152\186\116\095\214\048\110\095\150\192\202\188\109\062\217\163\143\086\019\201\008\019\139\058\150\130\108\087\244\204\058\158\129\248\236\171\010\100\204\013\231\081\137\150\221\192\072\115\182\202\116\099\230\049\169\178\064\121\116\006\248\029\025\007\037\011\072\106\082\104\021\040\149\005\216\124\177\051\213\101\227\037\017\061\098\190\036\029\144\217\134\215\094\188\182\019\192\175\025\240\022\009\087\044\227\095\042\251\236\021\195\205\007\254\124\053\038\159\097\102\038\028\092\090\063\207\206\030\125\181\165\205\034\022\184\129\127\139\226\063\000\239\177\200\127\097\137\125\030\056\235\179\057\147\224\180\167\011\166\186\251\205\189\151\029\107\056\170\096\074\206\059\237\211\025\238\147\123\188\093\012\085\007\248\039\133\145\071\001\113\215\038\018\091\226\168\002\053\019\221\138\191\255\042\009\207\150\217\091\221\240\087\060\080\114\228\136\194\048\081\182\207\052\124\047\003\184\086\014\096\146\035\240\055\207\234\167\152\132\235\225\182\007\042\182\038\082\048\139\180\057\063\247\096\131\148\001\187\036\205\107\005\094\251\005\073\163\055\120\109\172\213\014\078\061\006\188\065\042\003\045\213\020\163\095\159\213\029\000\114\056\102\053\187\093\156\211\240\101\097\019\170\192\102\177\091\124\175\144\176\087\232\195\125\049\248\069\169\253\151\156\254\186\235\144\194\039\234\154\198\121\008\021\020\051\245\059\057\122\130\252\245\044\095\096\035\127\043\025\205\223\115\134\031\009\009\205\004\164\228\199\181\174\141\043\132\098\060\236\192\013\036\046\136\106\143\071\207\058\051\019\133\034\111\174\081\176\085\050\173\045\146\253\109\009\104\021\152\064\041\108\038\004\019\019\116\162\213\053\002\246\048\226\121\209\206\024\056\198\095\111\073\014\027\008\109\102\226\001\062\174\131\207\252\227\193\175\229\085\121\102\019\016\200\108\002\027\141\183\128\057\168\024\151\045\012\063\226\215\015\087\240\029\064\155\148\037\198\156\115\162\082\204\188\016\045\238\144\118\097\036\189\235\163\100\028\039\163\047\181\252\173\082\243\111\145\236\065\091\227\208\179\094\116\188\005\216\073\196\126\034\246\144\112\094\082\095\023\056\242\089\148\160\232\176\093\230\037\182\091\211\145\115\226\132\252\040\180\034\028\135\243\192\105\012\135\074\122\103\190\113\150\156\168\111\183\219\220\136\145\120\081\223\092\197\052\100\085\002\080\066\115\153\067\013\206\241\142\092\182\045\119\004\149\100\155\034\165\207\097\022\120\001\205\189\192\035\204\241\022\203\236\151\181\206\121\031\153\000\138\121\070\149\015\230\232\178\056\176\005\059\210\154\081\022\019\158\121\108\027\089\114\113\089\009\014\250\200\120\036\200\122\062\150\123\164\164\026\183\216\036\029\150\047\089\237\230\166\089\010\245\033\116\051\050\001\143\207\075\215\224\032\003\201\032\221\090\127\217\002\114\155\064\191\073\116\118\026\006\221\106\235\122\173\051\128\171\057\100\082\077\016\082\084\142\178\078\211\017\074\161\239\185\066\009\157\114\138\074\213\056\008\170\004\215\144\014\070\129\246\043\075\146\169\056\110\187\210\212\043\156\207\078\097\186\221\028\048\210\115\192\107\018\157\187\146\105\180\128\203\024\025\242\065\192\036\205\221\162\182\179\121\149\020\113\036\160\227\001\018\046\201\102\089\041\039\033\109\102\093\177\113\252\168\097\156\040\154\125\204\019\114\212\132\082\046\242\102\022\090\206\233\052\011\124\153\013\252\173\204\242\031\018\160\117\096\233\075\094\100\145\159\112\133\023\011\174\122\131\180\124\018\104\019\054\049\040\091\094\055\197\085\037\246\091\171\246\056\119\053\091\209\245\024\121\182\230\127\241\220\018\231\061\039\181\127\065\121\047\186\079\203\192\089\050\206\146\112\137\132\069\139\169\023\034\033\245\029\208\182\174\165\153\078\136\248\087\125\168\206\245\114\000\031\245\004\213\200\019\170\012\041\239\196\141\202\041\245\114\033\182\052\013\084\077\022\203\175\237\108\213\085\059\195\200\231\177\031\182\228\178\252\212\048\241\178\043\035\092\249\015\036\138\111\179\006\164\154\082\124\036\082\060\199\136\003\101\063\186\034\117\020\027\100\037\096\244\125\047\093\028\007\250\250\230\019\040\247\148\199\214\139\029\039\220\098\051\155\248\022\061\158\148\247\063\039\239\191\111\137\121\236\225\034\255\149\037\222\044\015\150\169\191\023\159\093\153\053\240\083\180\151\037\118\002\051\043\157\160\108\090\053\054\172\189\242\213\023\080\213\150\211\112\079\222\169\183\222\018\057\061\203\126\095\125\011\221\183\009\082\126\217\102\207\101\100\215\074\234\110\173\056\128\213\143\082\174\139\046\234\137\167\234\052\149\012\225\003\047\008\214\186\238\223\109\123\152\068\151\014\247\000\223\244\090\114\170\161\102\084\013\145\190\048\252\129\213\073\233\003\071\049\236\017\129\085\159\210\233\107\035\132\181\241\195\084\228\236\058\028\132\025\121\017\184\058\011\048\102\129\014\055\211\229\054\058\220\012\024\057\029\024\102\120\082\218\184\207\112\142\031\049\224\136\037\043\239\147\088\146\134\153\013\002\173\230\216\147\234\106\123\018\090\157\096\153\025\110\093\055\207\205\216\142\194\148\002\046\166\198\208\179\069\110\178\137\103\027\172\054\193\250\177\141\055\102\109\093\062\104\161\028\163\050\181\069\240\075\134\106\227\101\214\092\129\075\065\142\044\213\219\038\013\127\026\014\181\172\218\147\134\033\125\094\163\195\007\162\221\255\128\023\197\213\004\230\034\086\026\185\008\188\042\228\143\145\240\183\151\025\115\177\060\255\207\221\028\253\160\014\190\177\162\100\214\104\036\230\019\092\183\204\058\104\163\238\230\148\028\237\093\148\049\003\126\047\153\065\161\008\028\145\178\196\060\091\128\039\217\074\143\043\252\051\139\188\042\042\085\149\049\154\160\227\054\129\255\136\211\042\204\200\068\025\170\224\049\180\004\099\106\053\024\127\211\089\010\077\083\178\254\126\202\038\056\128\113\077\239\210\102\234\185\179\024\245\161\181\107\229\185\215\088\006\208\156\017\212\103\017\212\004\071\160\173\052\174\089\223\064\121\234\176\033\209\206\122\006\208\117\168\185\057\086\048\079\151\047\010\229\117\214\138\226\067\073\115\111\144\244\214\119\008\111\003\047\050\228\132\053\172\100\071\186\145\051\188\225\030\178\226\242\231\093\145\212\186\222\226\245\057\043\065\053\140\150\199\053\192\182\174\158\171\209\204\176\137\111\208\229\007\050\069\247\123\086\248\159\156\231\231\036\092\242\068\094\234\173\204\171\063\162\091\055\096\075\173\218\129\157\205\099\241\042\112\246\098\232\032\213\044\192\206\075\002\071\233\133\166\051\179\218\041\221\215\248\138\089\219\151\241\184\224\212\162\181\041\049\226\084\234\046\023\144\178\157\066\157\155\160\002\253\253\186\234\175\118\250\244\133\244\114\191\164\043\231\072\242\175\136\120\069\036\158\042\121\245\124\126\127\001\205\013\086\123\105\000\188\195\144\183\201\202\195\062\108\033\147\161\197\067\031\054\104\027\216\200\126\019\029\244\122\026\063\030\034\143\195\228\051\066\220\209\100\100\164\082\142\165\064\092\118\017\012\041\023\121\142\025\078\178\129\063\001\158\096\134\111\179\200\239\068\184\230\163\188\158\020\083\078\212\217\100\181\172\100\172\134\079\067\210\019\074\128\208\136\124\115\011\208\157\050\077\002\167\042\249\070\159\006\015\230\253\004\174\181\238\000\152\208\210\112\091\141\202\234\013\231\180\210\068\022\190\094\054\184\199\120\133\041\206\118\109\151\057\184\066\091\012\223\063\230\186\077\202\178\133\057\196\229\220\195\152\243\024\014\163\216\035\237\205\113\041\249\085\001\093\163\198\115\237\234\233\125\125\234\045\076\148\201\062\181\117\114\157\064\069\133\046\210\112\037\173\222\226\097\196\240\012\099\174\240\050\025\125\054\113\027\112\043\029\110\150\083\145\063\170\017\100\086\027\211\212\088\171\245\083\145\116\067\192\208\092\253\025\144\052\016\114\082\239\048\021\123\038\034\189\214\032\223\191\038\007\048\217\033\212\105\201\202\195\014\148\247\051\174\036\116\072\214\202\103\041\102\214\040\172\174\241\246\219\094\183\033\170\201\131\215\233\153\073\224\224\019\059\186\143\026\004\058\154\248\223\107\229\172\068\223\009\024\143\158\155\202\061\117\157\129\041\163\175\161\207\081\054\241\058\112\135\133\200\103\001\221\198\143\194\081\209\229\192\080\181\031\210\009\001\163\057\099\084\019\091\220\190\003\008\209\115\077\096\002\245\186\173\225\122\118\000\171\149\011\033\018\146\186\170\065\039\101\057\014\095\008\052\231\186\143\074\000\169\078\077\142\107\169\164\189\121\066\245\160\091\243\143\027\106\250\164\097\084\055\091\163\167\037\219\233\175\178\192\056\227\028\205\093\221\219\076\074\184\072\014\208\184\192\089\126\074\196\044\125\014\122\218\124\126\255\251\195\151\005\254\030\169\131\205\133\163\160\001\131\106\230\181\212\123\240\087\075\207\189\238\107\184\214\065\192\107\013\038\174\206\222\082\065\076\064\079\152\221\111\057\108\195\144\232\073\005\016\209\112\188\246\216\003\129\066\066\029\089\003\127\127\173\025\254\106\224\096\024\040\196\001\106\171\159\117\211\228\180\241\084\169\107\183\063\154\040\235\225\189\163\086\017\187\053\141\108\188\208\252\197\117\095\195\152\207\198\213\036\197\021\250\201\122\138\023\154\073\087\162\032\095\213\180\177\085\215\250\032\146\106\056\098\219\149\111\010\031\251\157\054\204\232\175\007\195\111\202\006\084\109\220\072\057\197\092\228\112\253\077\009\160\101\171\204\046\092\235\236\209\172\106\232\102\098\054\096\026\156\001\159\210\105\214\181\235\255\003\129\221\041\027\099\117\094\012\000\000\000\000\073\069\078\068\174\066\096\130",["lightning_2"] = "\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\001\000\000\000\000\064\008\006\000\000\000\245\093\169\190\000\000\035\080\073\068\065\084\120\218\237\157\219\179\036\213\149\222\127\123\103\214\229\092\251\074\003\221\072\008\196\069\128\144\016\214\140\004\099\073\035\004\178\053\030\123\060\097\057\098\020\118\132\047\225\255\195\255\134\031\028\126\152\151\177\028\142\024\028\154\152\152\177\004\154\065\018\023\033\025\169\161\105\026\154\230\214\077\211\247\062\247\170\202\204\189\253\144\043\051\247\222\185\179\206\001\154\190\064\101\068\117\159\083\167\078\157\172\204\189\190\245\173\181\190\181\182\178\071\045\179\227\134\059\212\212\175\085\231\207\221\195\202\191\214\249\222\214\207\095\187\207\165\229\252\019\020\026\069\138\034\113\190\215\206\121\091\044\005\150\028\075\001\020\242\189\001\204\053\254\044\055\196\145\206\046\193\013\097\228\225\115\202\121\070\069\126\166\058\126\214\024\127\101\064\170\054\164\234\117\215\210\112\148\156\179\022\099\079\000\045\198\159\136\241\087\000\097\177\228\242\059\026\048\088\249\236\010\037\095\207\000\096\006\000\055\148\177\199\013\054\110\200\161\161\043\199\024\220\159\043\143\017\184\134\111\107\099\111\060\166\189\102\108\064\123\159\161\241\250\041\154\158\243\189\162\199\001\134\220\198\152\083\140\120\015\195\088\126\223\068\174\145\253\012\056\006\159\213\205\000\224\134\186\153\161\145\170\214\034\238\242\242\202\051\026\085\027\145\010\254\111\027\131\193\202\163\252\186\164\207\229\163\242\174\230\042\001\129\010\206\185\052\116\072\196\240\171\071\042\175\154\103\015\223\102\158\031\048\230\023\156\225\127\145\113\078\126\199\120\076\224\211\099\252\093\107\163\011\004\118\124\207\102\000\112\237\014\237\024\174\027\251\086\134\236\123\246\198\219\135\158\082\059\191\175\163\255\183\023\072\005\000\185\019\067\231\066\169\043\032\112\067\133\043\029\022\040\231\026\016\208\254\084\030\165\225\107\250\053\000\104\006\044\241\053\230\249\215\192\237\192\175\228\247\083\057\079\181\003\047\121\099\058\008\127\061\196\195\186\118\040\183\045\043\152\001\192\181\077\116\133\134\155\056\070\235\122\069\021\241\250\058\136\139\181\147\040\075\130\247\013\067\128\050\089\102\200\196\240\039\088\050\249\062\019\032\208\088\114\009\021\174\084\088\208\197\120\170\207\146\212\198\095\025\190\102\128\162\071\202\018\203\124\147\005\126\008\220\007\252\146\085\094\196\048\150\223\203\197\243\107\103\241\127\090\152\097\215\247\161\241\027\039\167\163\119\114\191\102\000\112\237\140\191\089\244\212\011\063\113\158\211\001\149\247\191\086\045\099\119\223\043\137\128\137\114\050\231\149\199\207\048\076\176\076\040\024\161\152\096\024\215\096\080\158\111\209\074\028\198\061\139\221\038\121\217\014\115\220\207\130\120\255\146\246\247\005\000\250\002\000\041\243\220\203\002\255\014\120\016\248\037\043\060\201\152\083\040\018\172\115\189\236\013\237\253\099\134\174\061\134\068\011\000\092\227\215\053\187\083\024\135\013\216\025\000\092\063\055\086\215\139\189\122\104\135\242\118\003\065\200\020\018\231\125\146\014\000\112\127\159\122\161\148\180\127\130\017\131\055\140\080\244\049\108\161\072\049\140\132\001\232\154\013\208\042\173\217\128\085\116\231\245\219\011\187\137\247\043\230\162\029\234\095\026\125\031\205\176\006\128\001\183\001\119\001\155\140\248\057\155\028\147\119\235\161\200\005\008\180\243\254\070\188\224\141\082\014\156\198\012\117\132\209\169\160\154\099\234\123\091\253\068\201\079\166\132\002\051\000\184\090\198\031\026\111\019\227\246\106\079\215\196\187\062\016\196\140\063\102\236\021\133\198\123\077\219\083\032\241\127\009\000\035\010\054\049\108\081\208\067\177\085\191\079\197\006\154\058\123\059\049\104\235\037\102\167\148\245\194\107\224\135\043\202\051\254\202\235\015\228\235\062\144\200\223\207\128\121\185\078\169\188\166\192\146\213\159\215\214\201\064\045\070\161\062\106\134\252\026\229\131\098\225\092\172\012\170\188\028\141\117\114\055\013\083\051\051\006\112\125\220\088\215\120\221\133\222\071\049\032\097\136\102\040\011\122\224\044\240\212\003\128\184\135\079\130\112\192\079\168\105\006\036\044\144\176\027\216\011\100\228\188\075\198\089\049\252\057\052\067\010\054\208\244\041\232\081\212\140\036\149\016\033\019\214\080\056\229\194\114\129\169\150\182\032\230\253\227\000\166\034\217\126\093\131\225\144\148\093\244\185\133\033\159\035\229\094\096\000\204\209\231\022\018\230\234\112\070\145\009\011\040\080\222\057\054\102\194\212\240\229\122\050\254\240\190\166\142\051\208\117\041\180\252\020\070\140\222\162\072\036\108\051\242\158\086\192\089\077\003\193\025\000\092\013\227\015\023\186\022\122\091\026\255\060\154\057\018\049\196\242\249\134\025\148\055\095\007\032\080\153\087\234\001\139\102\072\194\002\154\093\192\110\096\031\112\147\024\254\018\208\147\187\126\137\148\227\192\171\140\056\065\206\101\049\254\138\129\244\049\108\098\232\075\136\048\009\212\118\038\096\020\211\001\064\121\098\158\112\097\167\129\241\247\209\204\177\192\003\204\241\024\112\055\112\051\048\116\140\248\102\018\150\156\082\102\225\133\040\198\187\007\062\115\241\193\192\094\135\014\034\188\054\238\067\059\149\019\077\202\046\122\236\039\101\055\000\027\188\194\022\239\056\159\215\204\202\128\215\234\198\250\070\235\102\182\007\098\168\067\052\243\226\157\231\229\235\057\052\243\164\236\066\209\195\074\034\078\211\147\058\119\185\096\251\220\132\226\014\096\217\041\027\206\137\209\047\003\011\181\177\251\071\069\009\247\000\127\000\060\196\144\019\088\126\206\022\111\010\224\244\005\000\250\020\108\161\107\000\200\156\146\161\169\147\077\174\049\217\150\081\237\100\113\247\060\096\084\244\152\231\075\204\241\031\128\123\156\243\118\019\140\251\073\089\150\235\083\233\026\172\023\075\151\249\139\066\114\024\198\075\142\093\031\064\160\167\132\134\169\195\138\092\006\208\151\068\103\193\128\067\236\227\079\208\124\077\238\247\121\044\255\131\049\167\040\200\035\249\167\089\014\224\026\040\218\066\202\063\020\227\175\012\126\081\000\096\145\132\121\018\230\153\231\171\192\063\149\123\243\030\240\054\134\011\088\114\052\243\040\238\002\030\018\239\062\237\048\017\241\136\014\126\214\003\238\069\177\135\033\255\155\049\239\213\094\216\048\068\179\133\097\036\009\195\204\209\010\152\000\004\026\048\104\179\128\006\004\125\101\095\047\088\236\125\018\230\089\224\062\082\254\084\140\127\011\056\012\156\004\022\041\203\127\011\192\073\097\079\075\206\103\210\094\078\193\144\122\249\011\043\225\065\147\040\179\014\112\092\237\068\161\154\018\026\166\053\011\171\128\095\211\163\207\173\044\241\048\041\139\100\092\098\158\251\129\239\003\107\192\017\050\142\147\115\177\037\019\183\051\006\112\109\018\126\205\077\109\104\109\229\225\043\163\079\089\020\227\095\068\051\100\200\023\128\063\019\047\014\240\057\224\235\104\222\007\046\010\021\062\020\040\190\232\080\137\105\231\117\155\178\080\038\018\014\044\004\239\113\000\205\035\164\172\073\037\160\002\128\057\073\004\250\000\224\134\002\085\094\160\105\192\113\099\110\055\182\077\107\015\087\001\000\104\089\240\125\122\236\101\129\063\006\254\024\216\037\239\245\060\057\191\173\075\092\009\111\163\072\201\056\071\194\124\011\096\010\199\120\148\156\183\117\206\219\144\003\121\237\069\203\051\052\059\172\153\219\079\176\020\028\103\066\138\148\148\093\204\243\037\118\241\125\224\081\096\142\030\035\185\135\103\216\226\047\089\225\151\100\092\164\096\077\238\071\060\036\155\001\192\085\109\102\113\061\255\156\120\248\133\218\224\083\150\072\088\114\088\192\002\138\071\197\248\221\236\109\031\248\130\060\092\163\213\180\107\238\153\120\205\085\224\018\112\089\128\099\005\203\150\156\225\046\074\021\221\093\146\031\168\222\243\001\122\188\069\198\113\052\003\010\134\088\135\254\251\012\160\168\189\170\155\028\180\094\079\129\197\085\046\182\233\127\066\143\125\164\236\197\050\097\200\031\000\127\042\159\107\029\120\009\195\081\185\134\137\240\150\145\252\125\072\088\172\061\189\155\067\040\024\096\024\009\112\185\231\063\065\137\208\169\076\150\249\098\039\063\140\128\237\165\182\059\001\005\245\161\061\127\163\127\232\051\224\032\123\120\140\148\039\128\003\192\009\224\131\218\065\140\121\142\075\060\205\132\179\002\116\153\019\150\133\226\173\089\008\112\149\168\191\155\148\235\215\148\191\052\242\037\082\150\229\255\198\248\021\125\082\238\004\238\173\061\167\031\187\217\200\223\185\012\188\006\092\016\163\203\129\117\012\171\020\108\136\177\020\142\151\172\012\101\029\197\007\036\028\003\190\039\044\195\008\208\060\066\143\077\010\206\163\232\139\177\148\070\164\037\195\108\037\235\220\006\000\183\021\183\049\168\118\105\171\100\001\011\220\071\194\019\192\065\097\040\123\228\179\093\002\158\198\112\006\205\080\066\157\161\228\056\134\082\009\216\192\242\006\025\231\028\086\049\160\096\019\205\080\000\096\036\231\062\022\181\096\197\100\198\082\086\172\018\155\074\206\123\007\132\057\040\127\198\153\216\118\045\218\097\069\164\087\179\032\215\248\231\248\034\251\248\115\224\159\073\034\243\111\185\196\207\152\112\022\077\031\139\037\227\002\057\043\094\142\035\212\107\108\003\106\202\030\181\122\135\180\103\214\090\185\061\173\211\158\152\165\140\245\023\132\234\047\145\178\075\000\096\089\190\046\031\229\226\255\006\112\155\003\000\006\024\203\194\119\143\017\240\050\240\123\050\206\137\167\043\188\090\189\109\101\128\067\080\026\000\009\061\238\000\254\149\024\127\245\057\046\202\251\191\137\097\132\038\021\195\091\004\230\129\115\140\121\027\203\068\086\069\238\120\213\074\104\052\233\244\128\037\165\125\020\120\076\042\019\225\177\006\188\037\063\171\254\102\079\030\238\251\157\005\126\143\225\024\025\023\196\211\143\041\106\227\223\238\225\086\055\242\160\162\049\029\000\124\047\107\118\220\196\163\156\220\080\152\015\169\140\191\204\003\221\195\030\126\008\060\001\156\037\231\073\199\211\231\094\040\230\043\058\243\032\076\051\219\205\070\080\246\053\155\078\029\026\097\091\032\096\103\128\208\153\245\175\074\125\003\039\163\191\084\027\124\143\221\164\236\102\129\135\128\175\075\172\059\239\149\232\026\000\056\006\188\034\113\255\173\226\249\206\001\175\136\001\086\134\159\073\124\155\181\006\099\052\247\200\007\166\038\025\057\071\143\199\229\092\220\208\002\224\140\128\205\162\196\155\067\121\126\002\028\198\242\091\114\046\073\066\173\071\143\155\037\076\073\129\183\025\115\130\156\139\242\115\077\194\018\067\110\023\160\123\048\168\074\176\195\001\038\054\146\239\056\013\028\166\224\053\114\046\201\117\152\120\198\094\176\133\097\211\017\060\109\057\097\066\230\085\054\226\057\149\176\210\097\058\074\161\219\041\032\187\250\030\122\181\242\113\145\007\217\205\191\007\030\001\222\099\204\143\185\204\047\200\089\013\026\183\050\239\127\227\053\116\025\071\179\065\112\126\214\007\128\099\118\110\042\226\197\068\020\159\124\009\101\218\034\184\158\218\060\195\058\119\072\251\023\073\088\174\013\063\097\153\037\190\002\252\040\226\253\092\003\220\004\254\006\195\153\090\220\097\041\132\218\111\057\006\063\137\160\127\017\168\246\124\000\168\068\071\085\217\177\207\205\036\124\031\120\032\048\074\053\229\252\042\015\124\088\094\119\151\080\121\023\196\078\011\136\157\004\246\075\120\115\155\195\054\108\096\096\042\114\159\217\001\059\173\094\119\010\120\137\156\099\020\172\213\018\231\070\233\056\018\227\223\112\190\031\213\215\174\209\055\132\010\070\060\025\053\142\228\182\187\138\016\111\222\137\151\068\123\181\240\171\207\173\028\224\063\001\255\018\056\202\038\255\147\085\094\172\147\123\109\176\207\130\123\094\116\148\104\167\036\001\149\220\016\021\092\240\246\196\024\067\216\113\228\051\004\251\017\194\006\053\117\218\205\206\022\192\078\191\191\154\165\156\190\099\100\110\226\111\089\188\237\082\196\208\148\211\124\243\002\057\239\213\049\171\031\207\078\106\029\127\147\157\207\166\000\128\114\026\109\250\024\006\146\148\108\178\251\061\254\154\062\175\003\127\024\084\025\098\189\232\213\243\007\128\199\167\148\030\015\202\195\004\045\201\049\195\087\078\149\098\151\115\029\050\121\140\036\028\218\112\254\246\254\224\060\015\001\007\073\249\050\041\103\228\189\198\242\056\195\006\047\051\225\140\156\139\111\132\013\115\178\129\126\193\111\166\177\142\228\182\201\119\020\173\018\168\138\206\107\208\145\092\072\021\002\148\178\230\037\030\002\190\013\172\050\226\073\086\120\190\206\229\248\221\154\153\023\246\249\096\228\159\191\203\224\035\054\158\214\229\148\182\241\217\040\234\169\086\092\097\162\000\048\029\024\166\119\137\117\051\001\187\109\142\194\110\011\064\246\099\148\121\186\040\093\234\197\215\154\185\032\243\095\138\125\250\220\036\073\055\119\225\027\089\252\035\249\255\040\025\175\214\222\190\157\208\154\072\118\187\089\012\037\075\112\023\132\137\228\000\082\039\060\105\222\043\017\032\201\185\076\159\227\164\124\021\248\170\084\008\180\024\208\166\100\230\231\028\195\115\043\021\254\028\131\182\240\200\070\064\174\082\052\022\192\009\044\079\147\115\145\030\055\073\024\145\009\069\055\142\152\167\202\035\044\001\119\010\107\185\053\248\091\110\197\132\250\111\044\240\020\134\255\019\045\213\054\033\128\141\052\044\169\160\141\218\180\098\240\198\248\108\116\180\153\063\155\065\005\138\200\158\072\189\246\049\199\035\192\045\192\223\177\206\203\146\075\049\094\172\031\026\063\030\107\209\173\117\060\109\062\164\042\001\096\169\245\098\027\076\142\105\016\047\111\149\125\026\064\192\099\005\042\146\037\109\163\145\138\078\183\105\202\071\031\037\039\097\167\176\016\027\097\057\049\175\212\061\174\043\212\183\251\158\223\053\254\005\207\251\151\207\029\160\084\235\041\103\209\062\011\188\133\101\147\130\053\114\086\157\056\117\083\064\096\092\211\213\070\149\055\241\098\191\112\032\102\117\079\026\111\148\098\232\161\197\243\235\058\254\157\200\247\101\205\095\115\150\030\191\163\199\033\161\244\091\088\054\005\044\230\128\047\083\010\145\230\131\235\243\001\112\084\140\247\094\073\108\246\060\035\044\195\134\231\036\209\248\069\121\237\049\054\121\093\242\009\006\197\137\128\081\249\255\067\066\193\058\138\179\164\028\069\115\023\240\149\041\250\008\004\108\190\205\002\111\176\198\075\040\052\069\013\220\253\000\096\008\006\144\186\186\251\208\024\115\167\018\098\090\012\034\108\199\110\196\080\126\011\052\088\082\246\212\206\193\240\166\100\247\113\186\055\099\073\189\246\200\183\088\210\049\254\026\097\000\165\236\052\250\067\231\003\023\083\098\142\194\011\015\252\176\193\122\117\097\021\149\137\134\125\225\177\081\086\076\201\065\224\001\144\138\106\190\137\182\176\170\029\179\020\090\237\172\046\149\171\060\171\095\242\091\240\106\252\154\057\169\191\247\156\155\183\002\162\224\042\099\213\013\010\214\197\251\111\008\008\108\057\177\234\036\146\237\205\003\144\014\099\082\087\149\216\171\105\127\082\179\135\137\024\126\211\143\080\176\206\152\247\156\210\097\201\112\114\052\112\134\001\199\036\148\057\032\101\187\163\228\188\073\198\005\241\208\207\210\099\175\044\232\101\049\248\211\140\120\143\017\239\200\223\123\006\176\020\108\057\221\123\186\115\064\074\091\074\220\163\096\179\006\130\148\007\005\152\110\234\096\142\067\052\143\146\114\130\156\021\089\105\041\186\094\211\046\125\079\234\249\009\205\057\208\154\158\100\234\225\041\033\000\104\079\255\144\176\132\102\128\097\083\088\116\226\037\004\193\200\250\152\115\134\157\198\195\225\242\188\116\199\112\048\221\049\030\078\119\135\000\229\141\034\050\060\178\068\026\019\201\058\182\069\033\161\028\180\045\019\085\129\208\034\108\112\105\183\061\118\213\194\219\073\200\118\070\054\158\168\116\061\190\234\104\014\217\009\075\169\208\187\233\097\111\168\191\235\245\221\058\127\159\219\196\083\185\140\227\012\005\151\036\067\189\078\206\026\005\107\002\002\155\117\178\042\020\228\048\069\132\211\006\062\151\242\230\034\041\174\254\175\128\096\140\150\036\089\211\139\031\211\162\151\159\059\231\018\154\215\133\053\108\073\098\178\025\054\050\225\172\051\072\132\026\100\154\114\091\065\238\120\093\095\057\168\059\250\041\018\103\110\128\223\057\104\024\145\113\158\062\175\144\112\167\168\029\149\228\090\238\023\166\097\129\251\089\224\187\192\101\012\043\108\240\042\005\171\222\181\171\000\032\101\153\030\251\049\140\201\185\236\148\061\141\147\144\203\034\097\151\159\119\153\231\139\044\240\184\128\229\017\214\121\137\156\085\105\250\074\229\094\090\137\255\015\214\097\117\172\107\210\047\017\079\235\184\116\065\083\005\051\033\090\000\176\047\050\106\200\214\094\165\001\000\055\227\156\069\164\161\038\160\073\093\114\081\213\146\112\186\143\006\004\084\036\121\228\027\108\200\060\098\032\212\078\084\134\229\028\255\247\084\036\155\219\094\136\161\180\117\080\215\253\027\000\088\170\037\190\101\236\255\061\241\134\238\077\060\070\206\010\005\155\228\172\138\241\175\145\179\030\208\255\137\092\255\048\206\047\002\150\101\166\132\049\090\128\184\188\055\218\097\117\090\000\192\023\163\052\058\244\202\240\124\128\246\025\146\207\066\010\143\057\186\235\032\222\079\016\139\159\099\211\112\066\000\024\056\013\086\165\135\085\156\018\041\112\217\060\051\160\000\030\150\247\031\000\127\034\240\178\197\018\063\101\157\167\041\216\036\097\129\001\007\157\207\255\008\112\135\040\043\143\003\199\024\241\030\057\151\049\094\108\158\057\177\184\034\097\089\064\063\101\200\231\208\060\033\033\017\192\215\089\228\091\018\010\045\011\027\156\200\103\173\216\210\017\070\156\068\211\147\251\100\107\190\106\072\164\153\169\171\217\042\028\161\158\004\172\154\032\252\164\001\128\120\034\047\140\121\170\172\116\022\065\064\215\027\021\017\177\066\044\097\017\246\130\247\060\016\104\039\097\218\013\028\241\166\020\119\234\109\040\243\180\083\154\089\076\132\001\232\040\013\141\181\247\186\012\032\101\017\205\128\030\123\080\124\087\098\084\215\043\031\102\194\017\010\054\196\248\087\201\089\037\103\205\161\255\097\035\078\088\234\233\098\047\049\000\112\199\127\027\012\133\048\130\076\148\126\099\239\030\132\160\172\157\214\099\130\248\056\126\031\252\044\185\015\006\190\099\216\158\121\169\000\120\195\225\033\253\096\166\066\165\165\031\097\121\001\197\061\162\103\112\043\018\011\192\063\103\145\069\224\188\148\050\239\022\163\076\004\044\144\092\198\065\224\081\134\124\032\002\169\035\140\121\087\194\151\198\001\045\112\063\154\239\136\122\049\017\131\030\138\074\115\069\222\235\046\121\196\142\215\200\248\009\025\231\037\036\080\050\113\033\017\160\110\156\104\124\126\128\238\024\012\211\132\003\214\023\048\041\059\178\255\021\139\165\207\205\104\110\019\068\090\113\098\209\045\167\246\156\059\113\104\028\000\154\239\187\106\149\110\146\036\117\110\086\223\107\130\240\067\001\034\198\028\002\064\188\057\165\253\123\054\202\086\252\082\138\141\094\228\238\118\214\129\019\002\052\173\189\067\190\128\226\113\185\225\110\029\253\004\057\127\205\132\211\228\172\009\011\088\149\016\096\061\160\254\089\132\101\217\136\199\223\073\181\069\119\136\081\210\128\234\167\083\199\139\053\049\236\244\170\081\252\058\155\022\051\156\062\076\132\096\183\160\036\104\042\026\120\067\068\170\123\225\062\191\192\099\226\249\019\231\090\109\055\098\219\076\041\079\111\002\111\138\040\235\013\010\054\152\231\046\224\207\157\042\073\117\108\073\226\243\188\036\080\239\144\053\176\033\097\210\186\128\195\069\114\126\087\003\139\137\138\149\108\224\152\146\200\206\073\097\200\150\212\215\210\079\012\215\101\192\005\082\062\047\053\221\125\181\218\043\097\068\194\186\104\206\143\147\113\148\156\149\072\066\048\076\068\085\064\145\069\234\212\110\169\165\185\137\205\013\027\056\044\064\183\116\212\109\003\182\193\108\251\112\161\153\206\240\192\079\098\022\001\045\181\145\249\125\093\131\026\220\065\022\067\241\070\139\204\241\144\208\254\189\129\241\159\166\224\039\140\121\095\226\254\149\218\251\055\198\191\229\073\085\219\067\056\062\172\016\203\214\073\172\242\243\248\163\164\170\153\122\237\121\131\254\208\209\248\092\186\184\104\204\015\193\186\216\129\233\072\214\118\101\180\221\097\168\101\085\163\010\087\170\053\148\200\061\104\192\160\207\006\079\177\192\136\178\205\250\214\136\194\079\069\042\065\122\074\169\120\094\212\140\015\048\224\085\009\017\190\033\198\159\003\239\010\072\020\034\080\154\007\190\227\040\062\149\211\145\153\000\071\200\057\074\193\168\110\114\042\234\220\210\196\009\051\008\132\093\073\196\216\195\048\173\017\168\165\044\163\232\147\115\137\130\117\064\041\107\237\147\192\119\157\248\180\075\140\243\022\240\027\050\078\008\035\040\034\165\145\208\227\231\078\252\218\005\000\013\141\011\133\017\077\111\122\238\116\130\185\201\192\034\160\251\004\057\008\019\169\070\132\030\041\086\206\113\123\217\221\122\109\018\048\148\180\053\176\161\199\094\250\124\019\248\150\168\222\092\193\207\007\088\158\100\147\215\037\227\095\209\254\042\254\223\008\140\063\235\028\190\113\229\039\207\234\232\036\226\174\239\195\242\082\060\028\233\202\215\152\086\133\104\250\103\154\038\165\109\143\088\243\217\192\176\238\200\028\112\043\067\238\019\157\195\157\078\041\051\038\082\058\035\006\124\176\067\169\104\131\150\235\010\068\014\099\121\190\078\228\149\094\255\155\029\128\082\029\027\192\223\144\115\082\108\166\209\125\248\206\211\175\082\208\154\169\152\214\247\170\236\057\185\201\153\010\181\095\066\144\190\168\051\127\197\132\083\202\090\187\038\241\081\151\252\210\093\192\185\160\221\027\192\025\114\086\196\048\141\024\075\057\191\221\098\106\015\215\036\016\093\189\181\246\000\160\052\156\061\244\057\040\117\242\189\114\178\203\082\026\153\200\013\057\133\229\012\005\107\114\049\154\013\035\170\076\176\169\027\081\076\071\117\194\058\226\146\034\146\175\136\001\064\234\000\064\234\081\096\133\070\051\164\199\094\082\238\150\197\117\135\083\251\174\004\047\175\080\240\083\070\188\043\198\191\086\199\252\141\241\111\058\055\062\078\251\175\254\236\249\152\162\173\107\203\177\184\062\195\118\084\108\182\031\053\174\034\064\224\087\098\194\169\202\110\056\016\130\065\227\009\119\051\228\118\210\090\052\244\057\089\115\169\220\179\035\228\252\084\052\029\063\146\181\216\037\089\038\096\016\207\137\004\026\209\058\252\145\051\085\089\079\145\051\159\004\254\175\084\037\242\160\081\041\076\160\043\009\217\191\032\239\113\009\035\114\225\132\093\078\158\097\255\148\142\223\117\224\101\101\173\181\206\201\025\224\125\135\162\204\059\218\237\240\003\172\074\054\243\172\156\068\101\180\187\228\231\111\096\248\071\198\156\174\167\208\054\114\075\237\121\213\001\135\080\060\001\124\190\099\148\085\216\045\182\042\095\207\201\249\085\217\212\099\192\239\200\056\239\073\059\043\163\109\199\161\185\035\181\044\130\068\037\045\109\130\139\182\154\121\073\240\029\148\005\244\249\072\252\087\157\239\051\140\248\053\057\023\041\216\018\170\191\230\196\252\149\241\143\034\067\056\237\039\188\209\133\218\102\067\209\174\013\041\148\083\151\182\059\232\036\181\157\059\017\111\175\222\084\029\121\129\112\015\065\119\154\206\032\120\012\061\166\089\221\203\132\121\082\246\050\228\054\020\123\129\021\054\057\078\193\058\154\033\011\124\141\114\072\201\065\007\204\017\137\114\047\002\012\085\194\047\115\012\208\173\252\092\150\255\135\142\227\173\062\227\107\210\095\177\129\173\133\095\035\199\009\107\145\019\221\045\225\076\181\222\198\098\019\035\177\193\197\072\046\067\007\207\233\050\009\088\002\064\245\033\126\073\193\075\034\110\025\010\008\124\094\106\169\187\183\105\022\137\029\103\129\167\152\112\162\165\149\174\016\188\020\073\252\011\017\201\132\222\067\071\098\181\237\254\238\042\240\170\040\211\022\132\002\237\117\178\177\174\081\101\192\073\114\126\239\212\131\109\160\178\074\232\115\064\022\199\080\000\110\081\104\213\077\029\052\178\186\041\175\098\249\053\091\028\175\019\059\165\193\087\053\255\141\064\242\059\246\202\074\109\073\239\213\222\118\092\117\036\229\020\031\167\087\035\222\075\111\063\050\107\105\079\024\078\091\155\139\104\111\226\178\155\108\214\173\109\215\220\177\220\101\037\103\063\067\190\040\189\018\247\201\235\079\201\026\123\080\156\080\087\248\092\025\219\068\084\159\039\229\249\161\132\006\183\005\000\050\146\144\160\026\238\114\070\030\023\229\185\007\228\060\122\219\252\205\208\086\114\121\223\057\231\124\173\178\214\110\200\011\159\101\204\179\050\033\037\241\228\139\101\169\240\043\242\097\231\035\232\066\135\193\086\211\093\158\199\242\166\228\014\140\183\255\187\230\027\148\003\042\187\078\186\112\074\050\236\096\014\158\238\096\044\211\142\087\049\252\003\150\177\183\064\203\165\245\160\036\120\022\167\132\072\097\179\140\002\126\198\022\079\213\049\125\041\236\217\008\212\126\155\078\198\119\226\108\203\117\045\140\255\147\104\216\226\099\052\138\125\152\189\005\099\035\199\123\173\009\059\110\197\169\098\012\093\226\179\106\141\186\027\150\012\185\157\001\255\089\024\223\123\024\158\068\115\171\052\240\028\152\146\079\200\129\103\048\028\241\214\137\230\038\224\007\206\020\040\058\214\172\017\197\101\038\189\002\093\235\059\124\238\130\116\101\158\145\161\161\151\081\044\002\255\068\180\009\042\037\231\191\161\072\068\162\057\009\102\204\151\023\167\212\094\191\047\025\207\047\009\043\184\201\009\015\112\122\197\043\193\069\069\121\022\129\199\081\124\133\132\211\148\061\237\235\242\179\253\018\051\187\006\116\009\120\091\168\210\101\241\164\203\148\125\241\183\008\019\073\004\024\038\130\152\090\060\125\026\120\112\067\247\174\170\238\235\238\071\115\081\180\236\238\124\184\251\041\251\178\117\132\138\199\026\096\170\247\187\064\206\097\010\214\133\198\109\006\000\224\026\255\200\107\242\184\190\140\127\154\209\126\152\109\170\175\116\011\183\117\114\044\074\174\186\109\041\079\149\132\121\186\174\072\249\122\019\227\141\085\215\209\225\046\166\046\243\150\010\199\001\023\004\000\038\020\108\145\113\132\062\231\081\124\089\180\030\213\032\147\202\054\046\002\207\145\241\074\112\254\009\005\239\208\227\031\041\135\123\014\166\056\023\029\012\129\117\019\144\023\197\030\022\100\253\079\132\157\188\134\225\004\005\171\226\092\138\058\020\087\188\206\144\047\001\055\167\172\240\108\176\077\083\088\115\109\134\022\148\018\198\215\069\038\121\064\232\203\062\065\184\203\018\251\024\209\100\223\023\236\217\126\192\065\201\204\153\119\231\026\206\006\240\020\005\167\034\237\173\150\132\185\186\076\226\150\239\202\144\229\160\147\221\213\145\062\130\113\016\070\244\131\133\249\085\185\152\085\126\225\014\039\123\027\011\063\140\188\182\026\216\249\101\001\170\012\248\007\198\188\043\009\189\173\090\214\219\148\248\070\117\157\191\081\085\022\142\178\239\070\024\182\098\063\161\215\126\148\243\112\183\004\199\019\060\217\090\249\152\003\019\052\061\081\212\165\065\201\172\045\247\174\214\126\009\206\125\025\100\122\169\254\027\085\147\214\152\147\192\251\158\022\068\177\000\040\114\206\146\113\046\232\021\160\254\219\134\255\199\128\077\161\246\213\004\164\121\001\132\094\135\195\170\018\242\191\150\112\087\201\239\014\129\203\100\156\150\004\124\017\105\230\043\109\170\060\103\149\146\115\185\163\133\049\236\089\110\030\057\107\140\249\000\045\067\027\195\068\140\230\028\009\023\157\088\037\252\000\177\231\000\094\036\231\109\217\185\118\018\180\063\022\114\174\038\056\199\042\043\127\142\132\227\244\184\155\114\164\244\188\036\224\046\008\056\109\201\223\169\038\032\029\146\243\171\012\124\073\168\220\069\001\135\091\002\253\245\072\134\050\094\018\160\091\195\112\065\084\091\125\122\220\042\249\129\012\203\249\122\046\159\059\162\202\214\025\254\082\031\097\156\044\239\181\027\081\253\105\056\154\117\084\138\102\181\100\156\170\125\000\010\138\122\255\192\044\186\229\090\187\057\173\081\122\054\078\072\009\224\035\006\106\132\029\151\181\253\178\182\110\059\132\101\038\024\056\162\157\038\171\023\208\252\222\027\025\175\089\018\205\194\033\249\127\087\224\245\127\073\198\107\206\144\016\087\047\080\068\027\151\034\029\163\041\121\141\104\116\108\227\212\011\054\175\236\117\204\117\079\029\113\198\022\057\079\051\224\148\176\129\091\197\192\084\071\082\167\044\147\229\252\134\156\181\218\080\252\015\229\054\107\196\021\122\005\235\100\156\069\241\027\209\082\187\101\199\052\056\215\179\104\246\072\072\083\221\152\221\078\178\051\076\224\060\069\206\107\065\125\182\144\197\133\080\185\125\192\046\020\143\144\240\186\008\167\038\094\223\190\219\068\197\039\082\222\251\172\003\001\142\092\214\058\027\100\021\210\069\023\147\051\183\059\232\074\150\217\147\189\009\141\212\245\149\051\148\036\171\243\057\229\107\099\250\148\162\197\098\125\000\072\130\049\224\097\243\213\081\052\003\153\038\117\179\132\221\057\134\055\024\243\190\183\211\179\047\184\171\214\155\223\053\218\006\000\155\146\113\121\234\182\205\110\211\139\063\195\044\141\000\128\063\215\188\224\055\036\188\074\143\253\104\014\073\238\224\214\096\046\125\006\188\073\198\051\245\144\075\127\092\147\047\132\064\016\190\189\185\164\171\127\086\209\157\115\221\152\078\049\070\243\188\131\174\177\057\251\090\206\239\231\100\028\118\250\241\199\193\005\047\088\229\057\150\153\007\254\013\112\047\067\110\103\139\019\206\141\040\166\120\247\088\162\109\006\010\031\159\013\084\251\227\042\167\142\222\236\120\220\181\115\113\227\157\027\199\083\194\200\192\153\141\120\158\140\139\228\172\214\061\253\190\194\212\116\012\013\241\067\128\248\126\000\254\230\176\019\206\001\111\120\091\188\251\205\072\049\000\136\205\138\008\187\071\197\107\182\039\242\116\129\064\218\249\240\203\047\141\182\191\244\202\023\081\156\144\142\185\069\041\049\170\058\142\042\165\137\091\129\241\199\202\098\097\207\246\180\230\135\246\207\253\141\058\134\020\108\049\228\103\034\131\222\021\044\164\092\244\219\191\098\204\203\173\201\060\190\130\176\156\022\179\206\179\044\242\048\112\055\009\127\196\030\010\214\121\153\045\222\142\212\220\181\080\082\151\165\076\029\224\056\059\062\022\016\168\000\008\154\077\051\149\243\189\146\109\197\148\076\191\162\222\100\220\074\254\102\005\205\004\056\192\028\119\176\193\150\204\032\204\002\131\239\026\217\101\035\186\146\144\089\167\193\230\176\225\128\082\095\125\219\030\011\023\111\196\107\183\045\163\236\235\118\169\099\234\141\191\135\187\027\231\251\070\149\116\236\245\230\207\057\111\114\005\190\032\161\057\201\137\019\047\251\155\058\052\141\016\177\137\043\073\071\043\100\216\034\153\006\091\113\055\211\113\007\028\146\105\061\120\227\183\051\206\048\225\092\100\054\159\091\178\179\078\017\116\158\253\252\080\088\192\080\114\016\063\225\028\127\037\226\164\137\055\221\199\109\175\118\111\082\091\049\055\059\174\172\232\137\041\194\039\237\209\115\191\217\107\200\002\015\176\151\031\137\016\103\029\056\202\152\231\089\225\133\122\010\114\152\192\142\179\191\184\164\057\108\230\105\108\070\121\010\215\134\105\116\027\125\247\166\045\181\004\059\149\210\159\079\065\109\071\047\188\127\210\211\118\124\237\005\064\224\211\154\176\135\220\120\173\198\110\162\108\018\217\155\158\109\006\032\232\232\048\009\213\234\035\111\212\097\057\151\130\006\036\031\101\195\193\156\237\222\006\164\092\186\197\101\254\158\093\172\162\120\088\146\140\095\099\192\051\082\142\049\226\089\250\245\085\174\186\244\145\027\168\100\163\010\021\209\215\207\142\043\197\010\220\057\006\190\190\065\069\058\019\173\211\133\191\193\017\010\254\059\251\120\023\205\119\129\135\037\139\255\060\057\107\142\234\053\143\024\160\141\110\033\071\203\134\252\022\223\056\003\008\231\110\228\083\134\196\152\200\126\017\002\000\200\030\105\093\241\104\067\139\186\000\161\093\053\240\195\130\158\167\165\111\098\047\119\208\098\238\128\192\100\202\102\148\118\202\120\174\088\195\074\124\154\076\051\245\102\224\124\157\122\163\160\124\096\154\056\160\052\110\245\013\184\195\077\054\121\131\017\239\178\196\113\022\056\004\220\195\050\127\193\128\095\176\198\139\082\061\113\023\086\041\135\178\114\173\171\113\080\229\117\223\110\208\199\236\184\178\250\134\106\220\150\241\162\245\170\211\165\218\124\124\147\215\201\056\199\028\047\048\207\093\076\056\207\132\015\100\228\151\137\116\200\154\206\028\083\232\188\226\221\151\049\000\176\209\233\196\033\224\196\123\047\104\066\128\163\086\237\112\008\166\106\053\100\196\074\039\221\189\243\049\058\099\059\102\014\102\083\226\039\166\076\142\081\173\228\078\059\151\017\118\143\245\156\009\050\137\051\017\169\058\175\137\051\059\207\087\235\181\233\092\149\200\073\024\112\027\251\249\011\074\029\249\094\224\028\057\063\230\002\127\043\155\060\228\094\169\179\097\059\217\020\239\097\102\118\123\213\246\122\072\130\158\149\180\086\005\186\061\246\074\036\185\085\183\106\059\238\142\079\061\114\165\199\113\199\170\034\137\074\058\054\040\049\219\116\089\118\077\236\174\149\115\116\170\189\108\016\059\085\020\021\047\113\162\234\018\139\109\093\188\120\205\053\070\103\170\017\100\196\051\150\157\244\077\057\137\158\246\084\225\216\048\137\170\026\016\134\038\218\155\098\091\158\087\184\025\067\108\019\137\038\107\092\138\078\250\140\057\205\121\126\204\060\191\101\158\239\003\079\144\242\024\003\094\198\240\102\045\144\178\146\116\106\190\174\166\192\132\141\166\230\058\219\020\229\211\204\012\084\029\152\089\071\201\216\132\112\137\220\051\100\106\178\109\181\161\071\018\110\173\169\071\109\059\210\094\194\146\150\241\211\057\218\110\187\249\150\241\001\185\042\253\144\026\110\213\138\153\092\212\156\022\038\236\012\205\226\023\047\062\234\074\005\123\160\171\000\028\148\055\069\053\140\185\052\041\214\217\179\222\167\090\182\197\078\252\082\138\241\122\023\148\147\053\214\152\154\064\142\120\135\009\167\049\140\089\228\046\224\062\118\243\103\044\241\046\057\043\172\242\034\019\078\215\231\103\228\253\180\231\235\155\074\182\157\149\008\175\210\097\188\236\076\147\236\053\245\092\197\080\021\218\030\118\098\167\014\060\217\222\177\018\217\051\035\054\124\101\090\183\229\118\107\197\166\087\160\169\035\076\026\054\165\150\110\084\011\223\213\116\076\146\217\046\009\166\060\076\013\047\148\106\049\024\093\239\085\087\200\062\241\241\025\119\068\135\135\196\123\243\117\189\088\180\112\006\063\193\007\027\188\198\034\207\000\255\022\248\129\064\208\069\150\081\092\228\239\040\048\018\062\088\001\143\074\193\102\234\157\152\236\117\183\045\218\103\037\071\080\025\050\158\236\184\061\011\193\078\141\189\183\219\222\204\118\132\223\118\138\062\228\163\119\085\114\037\183\007\183\001\117\010\193\160\141\106\219\237\185\190\243\236\183\157\218\128\098\091\229\031\227\036\122\042\101\152\010\194\146\208\019\216\041\055\085\057\106\065\235\145\122\227\140\031\207\184\192\037\254\158\093\108\162\185\153\178\171\242\030\006\124\139\101\046\050\226\036\019\209\111\087\042\243\042\156\080\245\187\169\079\168\177\102\118\236\092\085\104\106\038\107\035\219\232\125\220\145\109\113\199\186\221\014\089\031\107\045\040\123\212\126\210\109\164\093\117\215\237\039\201\124\082\131\047\148\215\078\218\181\019\209\118\027\163\018\217\242\089\007\090\008\191\226\080\142\011\159\099\047\079\144\242\095\040\021\145\239\003\111\099\056\066\198\089\114\214\024\241\022\235\028\038\227\178\151\024\188\254\058\005\063\075\218\129\216\080\146\216\182\116\055\084\217\054\229\234\080\168\024\170\113\149\055\243\180\017\150\098\157\146\100\017\029\247\212\053\197\198\045\147\198\232\153\113\152\064\067\237\011\012\027\172\240\028\251\216\077\217\110\124\059\240\029\052\127\200\128\203\012\088\097\142\167\216\226\173\090\166\109\163\114\225\025\011\184\218\138\066\188\233\071\106\202\090\191\097\238\077\122\029\183\144\094\157\250\175\157\218\223\190\147\141\070\173\147\048\242\249\076\051\104\173\217\137\072\097\025\241\014\103\248\043\018\150\217\203\247\208\252\071\202\014\196\163\024\142\178\193\081\076\048\156\100\102\240\215\155\136\200\094\135\107\251\186\007\128\235\185\159\221\126\204\172\177\155\091\104\022\140\145\194\158\118\202\072\085\187\051\156\099\149\069\118\115\031\096\184\204\095\178\206\097\153\032\180\254\017\118\056\158\029\159\029\071\118\101\226\155\079\048\007\240\089\141\023\117\116\227\006\229\181\084\167\117\233\049\097\129\057\238\196\146\179\201\027\020\172\005\013\030\093\251\207\205\142\217\049\099\000\215\161\103\048\129\156\212\214\225\065\201\017\154\137\196\010\141\097\066\198\111\157\223\205\091\251\020\216\089\047\192\236\152\001\192\141\006\002\170\022\021\043\103\187\245\182\154\076\057\253\007\166\181\197\026\059\222\065\103\118\204\142\025\000\092\151\053\228\080\083\016\118\045\218\096\075\246\176\193\099\214\017\056\059\102\000\112\195\102\141\117\061\010\221\058\003\043\109\045\040\081\094\086\057\108\238\136\235\017\102\199\236\152\001\000\055\142\174\060\028\079\101\059\246\065\232\222\083\111\102\252\179\099\006\000\159\138\241\084\026\040\130\230\030\213\170\053\207\134\129\204\142\025\000\124\074\019\132\110\183\226\078\122\035\102\199\236\152\001\192\167\178\203\236\083\163\040\155\029\051\000\152\029\159\097\069\217\236\184\049\015\061\187\004\179\099\118\204\000\096\118\204\142\217\049\003\128\217\049\059\102\199\103\233\248\255\251\082\247\176\061\232\038\087\000\000\000\000\073\069\078\068\174\066\096\130",["lightning_3"] = "\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\001\000\000\000\000\064\008\006\000\000\000\245\093\169\190\000\000\035\182\073\068\065\084\120\218\237\157\217\147\029\199\149\222\127\089\203\093\186\209\141\149\004\119\112\095\036\013\055\081\067\173\035\137\051\035\123\020\097\123\100\059\028\158\055\251\201\203\171\223\253\127\248\217\142\024\079\200\150\045\091\116\080\020\069\107\023\061\220\009\130\004\001\018\036\001\016\000\137\189\183\187\085\101\250\161\078\085\101\102\101\221\110\130\000\009\144\149\017\055\238\069\163\251\046\117\243\124\231\156\239\124\231\164\050\111\026\190\064\075\001\017\010\229\061\142\000\133\034\146\159\213\247\229\227\122\025\012\026\067\014\228\152\234\150\001\026\131\001\052\240\133\186\176\221\186\054\087\242\005\250\172\165\145\207\055\120\223\240\149\252\174\109\252\197\207\140\101\236\037\184\168\206\240\187\213\001\192\213\233\249\107\227\175\141\059\177\030\199\242\056\014\024\191\066\017\147\176\157\132\029\204\056\203\148\083\098\236\101\132\160\045\211\239\128\160\091\029\000\092\133\097\127\105\232\177\024\122\082\253\187\254\121\228\001\065\097\204\049\011\236\228\009\022\248\038\107\252\146\051\060\073\078\094\069\019\054\200\152\206\248\187\213\001\192\213\022\246\199\018\218\151\070\159\202\227\196\001\002\219\240\085\021\250\067\196\144\005\238\002\190\193\054\062\226\060\191\066\179\142\177\140\191\091\221\234\000\224\051\245\244\161\144\223\245\252\133\177\167\068\164\022\008\164\214\255\069\242\012\061\018\150\208\100\068\244\088\230\107\192\035\064\070\206\122\245\058\133\199\239\140\191\091\029\000\124\230\057\190\235\181\149\069\244\213\198\095\027\126\074\204\034\067\238\038\097\137\049\199\209\172\163\072\073\088\102\145\047\177\192\227\192\088\158\235\091\064\012\060\197\121\158\069\179\113\137\094\095\181\220\083\017\141\225\251\110\117\171\003\128\057\070\175\170\096\221\245\252\145\229\221\019\020\061\034\122\040\018\250\220\200\030\254\037\112\063\019\126\202\058\007\088\224\094\006\060\006\060\008\220\098\189\206\057\052\127\199\105\254\007\019\062\144\178\031\146\239\155\032\239\224\254\188\126\143\062\072\053\255\222\120\207\109\058\032\232\086\007\000\091\169\231\215\117\123\101\025\127\108\133\250\041\017\125\020\009\049\219\128\091\129\135\232\179\141\062\039\128\007\128\061\192\123\192\083\192\014\224\058\224\143\156\225\103\076\056\129\033\195\160\105\214\251\085\101\222\198\242\238\046\064\217\145\073\040\130\048\085\137\081\201\243\119\064\208\173\014\000\130\198\083\123\120\188\123\183\188\103\231\254\061\020\061\020\177\024\241\134\024\213\093\114\059\011\252\146\017\207\178\206\235\068\244\137\217\198\132\015\152\112\210\018\001\105\143\237\175\223\087\097\188\198\009\241\221\146\098\228\001\152\242\140\095\163\208\022\200\104\235\245\108\237\065\183\186\245\133\000\000\021\048\158\040\080\206\075\002\037\189\056\144\002\164\064\076\202\046\224\122\121\238\083\192\115\140\121\153\017\135\152\114\026\205\008\205\012\083\221\050\010\245\159\109\252\170\034\014\203\176\095\085\225\059\141\116\164\009\080\109\042\067\237\040\012\017\229\033\002\047\157\218\176\091\095\000\000\080\013\175\239\215\241\035\043\180\119\025\253\054\016\072\005\000\034\250\220\042\121\126\006\252\031\206\243\011\050\086\209\076\196\008\221\144\220\084\094\025\203\171\151\188\131\113\034\002\101\193\067\019\176\124\205\129\173\052\172\165\197\037\232\148\055\136\048\100\150\210\096\179\148\160\003\136\110\093\147\000\160\026\033\178\107\204\169\024\126\175\010\235\035\121\092\003\065\105\100\202\051\184\164\170\012\244\185\001\088\006\206\048\226\048\057\027\149\012\184\052\120\156\080\220\246\234\165\049\155\185\229\072\063\098\241\181\007\056\000\080\123\125\205\020\195\020\195\012\205\020\205\084\128\074\073\036\160\130\000\096\090\008\197\142\063\232\214\085\014\000\170\165\126\111\203\118\099\171\140\215\019\195\239\011\169\215\183\064\032\241\100\190\197\243\197\108\099\129\123\137\089\196\048\067\241\117\185\006\103\200\089\067\145\086\158\182\169\238\043\061\056\098\248\225\252\222\037\254\124\005\098\098\069\041\054\008\148\000\080\026\255\012\195\020\205\152\156\113\245\123\005\040\068\086\090\224\070\036\245\059\050\065\082\209\005\130\014\012\046\239\222\053\095\084\000\080\159\048\220\156\095\190\043\067\230\176\225\015\172\091\079\064\032\181\012\213\141\036\150\120\148\136\191\001\150\196\155\014\229\254\032\154\049\017\061\052\160\200\196\232\242\202\243\071\034\008\086\085\020\208\222\072\228\167\046\225\074\068\001\002\046\112\104\001\128\137\220\070\040\054\228\190\004\129\216\074\011\180\084\010\154\161\127\109\240\218\034\014\107\195\239\008\197\079\038\050\219\060\237\050\091\120\158\016\088\127\170\169\091\114\025\005\044\151\034\100\153\199\234\251\057\126\155\225\219\183\130\220\235\113\061\003\246\001\057\025\023\201\088\197\048\035\226\081\096\151\069\216\157\004\126\207\136\023\228\125\164\068\149\081\232\138\112\051\196\194\009\024\011\172\106\046\034\034\153\211\068\020\006\128\146\171\136\217\070\068\074\206\006\154\113\149\247\107\038\228\172\163\232\145\059\169\205\068\034\129\044\024\001\212\006\094\027\190\095\085\040\254\109\044\066\177\139\010\062\174\192\108\171\198\095\092\097\213\002\002\155\105\063\174\056\024\036\091\190\000\225\122\054\173\117\108\055\031\053\045\245\114\053\199\240\083\167\108\087\024\191\109\236\067\098\134\213\227\242\247\023\184\031\248\011\033\247\012\009\099\018\086\040\202\125\055\201\251\200\129\119\129\083\228\156\032\103\036\239\033\173\160\161\052\116\067\082\177\242\190\241\151\070\089\002\143\205\059\184\196\101\036\064\145\058\032\048\224\203\192\099\192\000\056\013\028\069\115\140\041\167\200\184\096\125\238\148\092\110\138\049\017\083\052\051\073\025\076\080\072\228\242\023\246\220\130\178\154\160\173\008\162\211\026\204\119\076\004\202\182\202\097\122\252\235\103\028\037\008\158\253\168\057\218\015\255\057\174\232\119\162\100\032\136\010\122\122\223\224\067\185\110\027\002\026\047\228\108\083\203\109\110\248\165\199\239\123\134\095\222\106\081\079\159\175\001\127\006\044\088\175\217\006\084\051\249\191\243\192\126\114\246\051\230\061\114\214\172\210\095\102\137\126\176\154\138\098\071\082\236\242\013\081\064\130\028\057\229\202\136\148\132\071\128\239\130\128\078\189\054\036\050\121\142\013\094\037\103\077\110\235\085\148\080\084\041\102\045\017\000\213\207\235\114\098\201\043\020\101\076\093\149\051\109\080\208\222\140\003\211\025\126\235\204\008\229\013\137\193\051\126\237\237\123\213\226\248\066\128\109\060\226\153\045\216\210\039\002\128\056\128\080\180\120\177\040\000\004\254\069\112\167\226\216\067\051\092\067\178\203\122\165\225\247\172\092\190\054\124\215\211\023\143\099\006\002\020\067\097\243\031\007\030\178\242\222\168\097\020\243\163\151\011\192\065\224\032\027\188\206\140\243\141\047\179\238\038\044\189\120\036\239\121\072\194\050\009\187\128\221\242\251\103\201\089\021\038\223\088\169\064\143\136\135\129\175\075\037\065\183\228\151\035\224\127\050\226\053\114\054\200\089\071\179\065\206\168\170\014\216\101\073\085\209\127\198\243\252\153\163\101\112\193\173\188\255\162\003\065\184\220\236\070\123\126\233\054\010\010\184\112\174\191\011\000\174\013\169\006\023\099\170\042\080\173\003\113\159\075\123\017\223\039\006\004\101\014\154\094\192\227\251\232\023\007\031\055\063\136\014\136\089\180\007\010\126\121\204\054\254\190\023\226\215\070\095\131\064\095\026\121\150\232\113\011\240\037\224\062\033\246\108\227\031\001\111\003\059\129\027\197\216\182\178\102\192\075\076\121\134\009\031\056\225\159\205\228\071\044\208\231\110\010\041\241\245\020\242\225\101\203\163\079\128\139\114\179\027\135\150\129\125\022\115\172\090\060\073\004\156\032\231\199\204\056\139\102\036\017\192\004\195\196\050\092\227\245\023\096\109\164\204\050\252\169\084\022\166\206\099\211\136\118\114\079\233\248\121\038\010\085\203\176\024\183\121\140\198\099\187\186\084\027\177\191\231\155\105\111\020\080\129\218\222\063\247\190\135\204\002\114\059\165\107\075\179\183\010\006\170\006\128\067\102\219\028\181\093\029\194\170\138\232\106\019\177\216\225\075\238\205\204\107\150\172\236\060\218\037\247\074\131\095\176\238\007\085\074\144\178\139\132\059\197\240\111\151\252\217\246\240\074\228\188\079\051\230\032\049\003\082\110\018\016\072\040\186\251\198\098\160\187\128\059\228\150\122\006\121\018\120\150\017\251\209\204\156\013\144\178\131\152\239\000\015\007\120\020\109\145\140\108\194\022\151\175\245\174\188\159\235\045\146\178\252\255\103\153\241\188\120\242\081\021\254\235\170\020\104\188\141\100\167\097\089\101\228\117\101\097\082\129\072\253\239\018\016\074\048\200\189\077\247\121\004\130\080\136\031\238\026\117\203\203\169\229\004\149\067\186\214\196\108\238\125\023\056\054\229\042\064\075\145\089\153\158\205\026\160\172\029\005\106\030\136\056\076\128\072\244\185\135\032\008\040\243\182\217\211\074\090\185\242\218\180\033\185\245\135\101\214\097\076\214\064\179\058\164\193\098\199\075\101\222\064\194\250\033\017\011\196\114\043\192\160\008\177\083\174\035\230\094\224\203\192\205\214\107\219\225\190\001\222\198\240\012\035\222\147\077\061\017\017\141\159\162\128\034\033\101\007\011\220\007\124\067\064\197\078\019\050\224\021\224\077\114\206\161\217\032\101\183\144\140\119\110\209\224\077\192\211\043\235\111\095\006\014\200\191\251\066\010\222\101\253\205\057\224\073\114\206\096\200\171\010\128\107\164\134\152\069\082\246\000\134\041\167\037\253\040\211\004\027\000\198\206\045\023\080\041\042\016\126\084\144\059\222\204\004\009\041\115\013\015\138\177\069\090\137\055\043\162\116\074\061\075\099\210\179\202\183\145\069\254\213\041\151\109\172\046\113\236\234\089\234\190\017\093\241\052\046\096\219\160\156\005\108\041\020\017\152\214\105\084\045\149\008\101\222\053\251\002\225\073\228\041\214\018\167\118\109\003\064\137\100\225\048\198\191\217\249\116\108\105\243\093\227\143\088\168\154\112\006\085\152\127\191\228\215\126\152\092\134\237\071\128\003\076\057\200\140\179\149\144\166\190\144\153\151\130\184\082\225\148\157\044\242\035\033\230\140\119\161\114\225\008\078\075\168\191\039\240\059\035\009\247\047\072\084\176\093\194\253\126\224\235\200\133\124\124\005\205\033\009\064\019\121\206\061\192\063\020\141\066\249\252\039\128\223\163\249\200\234\015\200\069\146\180\013\197\062\185\070\055\202\223\124\008\028\198\112\152\041\031\146\179\097\109\166\082\096\180\097\165\021\035\121\060\150\200\096\106\149\026\243\006\016\052\189\140\153\083\211\190\022\188\190\077\062\247\173\219\208\225\162\106\000\072\061\192\215\129\208\061\092\054\086\149\078\069\089\021\004\237\168\063\181\056\046\083\069\103\051\007\008\236\239\164\126\029\063\205\110\075\119\028\064\080\230\168\249\147\064\254\147\088\185\110\210\018\010\197\001\082\205\246\254\246\155\158\121\036\083\025\001\164\086\121\111\072\204\162\128\193\018\003\238\002\254\004\184\007\216\214\226\109\215\128\119\196\240\143\144\113\049\224\229\038\158\055\195\169\060\212\161\094\196\144\187\025\240\239\172\114\033\030\208\248\155\091\085\134\012\039\048\172\162\025\085\019\133\034\150\004\008\020\056\081\200\148\156\179\228\172\004\054\071\068\196\055\129\175\122\105\205\069\224\121\105\090\074\036\245\185\089\162\133\093\045\095\250\026\069\091\243\219\104\142\051\019\197\099\105\232\133\247\223\176\072\198\145\144\140\118\106\208\140\054\154\044\119\072\128\244\169\213\178\047\209\248\109\062\199\175\056\217\149\166\194\057\169\074\113\234\207\139\180\083\223\089\229\232\108\000\240\203\198\133\254\099\017\136\101\172\092\105\204\211\070\170\086\236\223\080\100\230\243\053\161\072\141\205\074\248\202\156\052\127\214\050\054\043\177\052\247\169\211\069\167\170\082\088\113\161\010\196\218\168\066\124\191\153\197\069\175\026\021\235\080\171\188\200\061\250\220\032\249\245\131\064\047\144\223\035\097\241\027\192\091\076\056\065\206\154\000\206\184\218\200\053\000\076\173\188\214\071\100\119\060\088\204\034\059\249\075\224\159\137\247\102\019\085\215\081\224\087\204\056\229\228\126\053\074\103\129\060\218\078\009\034\143\012\045\000\054\101\055\138\127\228\001\081\217\003\176\034\215\165\111\241\015\126\068\020\074\075\046\010\175\241\030\154\035\076\056\074\198\154\024\253\122\117\211\085\100\096\167\004\109\032\208\052\244\112\061\252\179\212\023\168\057\198\111\059\160\126\131\123\170\211\208\097\005\018\003\110\037\226\014\043\178\043\247\230\000\248\136\049\047\075\005\009\143\239\170\109\106\200\151\129\063\149\239\241\013\102\188\070\198\069\073\033\166\150\019\155\088\078\108\026\224\007\218\128\128\022\000\136\154\000\112\218\252\181\083\223\118\135\100\218\179\243\098\025\151\181\157\148\189\034\180\185\069\088\246\117\049\134\119\152\241\145\132\156\062\179\172\003\130\154\164\034\000\139\139\123\007\240\231\194\172\251\249\189\150\080\248\077\052\135\153\089\237\186\197\069\218\168\060\090\169\161\175\149\117\185\005\000\202\099\244\093\178\039\101\055\219\120\144\148\125\020\131\064\254\084\042\012\198\099\238\015\163\249\005\025\231\044\222\195\206\217\066\200\172\027\134\225\138\132\234\205\056\224\054\224\007\192\109\001\003\111\035\028\203\102\161\056\192\063\216\057\224\058\240\060\019\126\077\198\005\114\070\149\214\160\140\008\106\016\045\155\146\050\143\208\117\165\198\126\057\203\102\183\253\255\255\236\024\126\191\043\212\247\248\011\196\044\138\241\047\074\042\058\144\125\177\071\180\027\143\121\206\193\095\111\144\243\011\038\028\247\210\233\152\136\062\041\095\005\190\103\057\055\128\227\192\139\100\188\045\058\148\137\197\219\076\131\252\140\174\246\117\136\180\213\094\246\175\002\067\114\069\009\152\178\203\010\107\148\023\022\151\006\162\072\216\078\204\195\020\019\115\118\007\004\044\119\002\095\039\229\004\041\199\196\075\175\162\197\203\100\172\136\120\165\014\171\237\042\064\202\253\192\247\229\226\218\027\190\084\237\029\032\231\093\050\046\056\023\166\054\248\081\021\194\106\043\151\117\195\127\227\200\115\253\252\207\208\067\051\101\198\057\098\134\196\108\099\007\167\128\127\033\159\215\062\004\164\135\034\170\192\174\206\219\102\115\012\070\183\176\195\197\053\175\055\228\002\027\028\166\199\069\018\158\160\024\070\170\090\200\172\082\195\112\088\064\056\146\050\227\237\146\026\168\000\096\044\002\223\163\207\016\197\047\080\092\172\174\067\041\059\206\005\144\148\128\104\065\164\214\064\218\004\051\151\152\050\228\040\011\248\107\041\114\124\133\244\005\109\098\027\229\017\112\137\092\107\187\220\092\026\252\162\000\192\054\001\132\062\049\203\244\120\064\028\193\205\222\117\084\129\170\206\151\136\185\142\005\158\097\194\097\001\249\152\152\037\098\190\013\060\090\165\014\245\115\220\002\220\068\194\251\036\188\011\156\036\231\180\164\180\035\139\187\113\203\182\218\139\004\220\008\205\056\242\101\021\104\112\003\148\089\055\255\161\250\097\161\075\239\087\243\238\074\244\074\184\085\088\242\125\129\205\164\156\208\186\089\083\159\074\217\237\029\052\047\072\215\157\219\226\027\115\027\240\087\018\070\217\225\254\025\224\015\130\140\171\078\147\076\109\236\163\170\060\102\231\253\245\197\202\060\070\086\121\085\008\091\210\219\107\232\017\122\092\199\118\126\008\252\131\000\242\255\140\053\158\150\215\154\084\030\211\125\237\188\069\028\101\071\035\182\071\042\189\209\034\049\003\098\182\051\168\038\018\047\087\028\066\161\045\152\072\088\127\144\153\068\034\165\183\075\216\142\226\022\217\180\055\008\104\135\082\170\231\153\241\012\051\206\073\255\193\134\120\161\013\235\090\206\188\207\099\002\236\179\246\054\098\081\190\050\158\234\240\242\031\159\166\130\070\031\046\103\219\223\241\080\064\222\054\250\109\018\005\012\072\216\065\143\187\196\096\239\241\102\060\170\150\114\174\029\181\078\036\077\093\147\235\126\131\101\063\109\127\083\174\169\128\250\009\224\085\038\188\111\069\211\182\174\035\243\082\078\027\160\141\211\169\234\170\027\085\093\006\028\153\255\040\181\242\251\037\239\094\144\205\181\038\247\003\017\218\044\204\009\069\105\001\006\223\107\029\001\126\131\097\098\117\236\245\164\172\118\147\119\033\142\000\191\102\202\137\202\184\109\053\156\205\092\215\030\127\226\133\073\046\042\218\225\112\179\212\233\170\017\107\015\209\039\097\039\203\124\141\132\199\228\125\222\046\249\247\147\092\228\039\150\225\143\156\186\186\159\010\052\243\102\187\089\200\141\000\202\144\180\124\015\041\187\133\241\087\085\179\080\233\005\106\131\054\094\239\070\036\227\205\151\137\217\035\122\135\135\229\187\180\065\224\077\073\009\142\144\177\090\025\198\132\083\140\057\042\252\078\230\017\185\004\060\127\222\040\103\149\021\024\155\188\010\165\068\159\252\220\007\213\210\157\153\120\181\253\126\037\048\243\141\191\120\188\196\128\123\036\212\191\219\210\135\216\251\254\132\168\070\087\171\041\077\069\218\250\136\021\041\070\115\164\242\074\156\226\138\084\125\230\113\055\235\226\004\247\163\025\201\245\087\068\164\024\114\137\172\051\139\128\215\155\012\163\245\034\000\099\254\078\216\246\251\055\105\115\212\030\251\126\082\110\107\194\003\236\019\033\075\178\201\007\063\036\108\118\038\063\187\079\100\188\246\122\021\205\239\152\113\094\012\191\204\079\215\045\230\186\102\250\219\242\035\130\057\043\013\121\115\147\248\172\121\137\146\001\142\089\032\097\137\001\251\024\242\111\196\152\222\098\198\079\088\099\191\120\080\063\002\201\188\174\061\159\012\043\191\140\018\128\250\045\076\116\223\170\188\196\129\049\098\198\019\005\069\129\105\073\197\231\234\113\143\068\051\219\061\016\040\075\169\167\133\119\216\005\124\004\252\154\021\158\099\198\153\064\121\011\043\228\180\203\191\083\043\077\043\203\089\051\143\197\254\036\209\128\010\200\211\099\015\212\125\013\139\095\113\090\240\000\096\081\188\254\119\045\130\206\223\247\171\192\203\104\246\147\113\222\225\184\010\014\235\097\224\009\185\182\033\002\185\180\175\243\192\011\066\204\222\040\054\176\103\014\191\099\128\215\037\021\094\002\246\202\247\099\128\131\100\188\088\157\085\017\214\007\068\178\175\082\159\031\080\198\152\153\024\109\027\147\108\163\072\014\188\010\188\038\228\215\180\250\128\069\200\186\087\062\208\162\220\150\133\072\075\189\077\255\158\108\180\030\112\175\212\188\203\205\251\006\025\079\089\013\048\107\214\109\195\138\000\198\213\070\115\075\142\185\103\116\186\165\017\137\192\156\062\055\029\112\013\114\032\233\208\078\118\243\035\224\071\226\073\143\049\227\191\112\142\103\004\141\167\021\131\238\019\144\166\021\000\252\126\008\119\206\065\009\070\117\211\145\106\052\145\184\207\025\089\013\075\061\167\166\093\116\033\222\013\252\208\210\085\232\057\081\093\006\188\196\136\159\050\225\088\139\216\068\123\068\232\180\033\054\114\245\005\051\015\076\244\199\168\022\216\051\030\226\150\073\075\238\224\021\063\181\115\009\191\109\002\238\203\164\252\005\240\181\192\053\185\000\188\037\229\230\019\242\025\124\002\174\200\245\135\220\073\196\159\075\148\152\122\014\209\008\079\243\130\085\205\041\005\096\123\044\037\232\014\075\225\106\188\158\131\144\147\126\027\248\061\025\103\172\210\099\079\074\141\059\228\121\175\151\114\186\077\196\163\140\049\198\251\176\019\033\106\124\079\254\033\240\007\166\188\041\155\091\007\154\019\168\042\007\245\006\190\083\080\113\048\231\003\024\171\214\253\099\198\028\067\179\065\198\138\024\254\170\213\013\055\114\234\251\058\232\085\242\150\050\020\115\136\162\056\064\012\134\166\014\245\233\177\151\093\060\033\229\194\221\192\127\229\020\255\137\025\103\044\062\096\106\017\103\225\107\213\100\168\155\017\072\061\197\216\030\115\214\230\253\219\000\192\086\090\014\165\202\112\059\138\239\075\152\027\205\033\183\202\199\047\051\226\199\204\056\023\084\152\025\105\179\174\103\025\140\026\066\163\080\105\214\173\208\232\057\253\240\237\164\094\179\139\212\158\254\156\006\192\124\232\048\253\049\067\082\190\105\137\192\074\071\184\010\236\023\195\255\208\019\150\077\131\250\146\194\002\118\211\231\070\098\182\011\177\125\135\000\233\111\209\028\016\098\048\149\223\079\196\171\043\137\166\149\252\251\094\017\119\249\220\131\105\009\241\079\139\115\086\086\132\176\093\156\148\218\108\030\064\036\002\147\087\037\191\233\011\090\044\201\227\115\100\028\098\102\041\209\092\150\027\007\137\053\041\017\019\020\035\034\094\035\037\145\242\094\220\082\006\042\055\224\011\140\121\095\136\168\021\050\086\197\248\203\104\096\020\008\249\243\057\066\149\054\033\138\017\025\166\123\160\103\221\031\175\209\213\227\154\201\142\228\179\143\121\159\021\094\100\153\239\001\041\083\222\177\164\183\083\207\211\229\129\190\125\059\132\046\103\016\022\172\185\178\052\020\138\020\221\152\113\024\181\052\096\185\083\136\125\048\137\024\160\089\032\102\076\196\144\013\014\146\112\138\062\247\200\070\187\035\016\186\218\004\239\035\012\089\037\225\143\082\014\094\146\253\209\003\206\051\227\140\148\020\055\136\152\017\049\068\179\065\068\143\188\026\106\146\084\000\235\071\002\053\183\160\091\101\173\205\114\094\234\001\102\191\146\239\214\160\221\054\072\102\088\053\156\021\220\206\183\027\141\088\240\012\083\142\123\194\178\081\064\036\165\029\098\089\179\193\148\147\040\082\182\179\032\209\128\001\046\200\144\151\008\195\072\064\249\001\225\101\082\121\205\099\192\135\024\126\135\226\164\164\199\203\115\038\018\149\239\249\058\225\210\008\118\232\182\180\240\039\192\175\129\011\076\057\064\198\249\198\168\162\166\182\223\239\030\171\235\217\245\151\226\094\112\195\223\211\163\039\023\185\109\008\201\171\076\121\174\242\250\197\253\170\149\255\219\030\100\182\137\066\109\043\196\146\009\000\129\105\116\053\082\013\105\040\194\220\136\092\230\015\044\010\186\030\101\157\055\189\057\002\254\251\203\003\010\045\123\148\132\174\082\172\002\008\050\153\254\059\107\180\162\054\079\032\014\213\214\035\143\245\046\067\223\177\003\002\154\049\051\206\018\179\159\030\123\165\026\243\229\000\235\093\174\239\144\242\021\249\014\135\086\041\120\070\202\069\082\217\192\154\035\140\057\070\046\070\089\026\097\089\098\044\070\156\077\002\234\054\127\088\073\123\186\100\015\131\173\013\218\159\016\213\119\110\202\017\253\020\064\017\243\168\236\203\216\138\132\207\001\063\103\194\209\074\228\230\206\099\024\091\242\242\220\147\151\039\214\225\051\049\025\199\073\152\072\004\252\125\082\238\147\148\226\188\132\229\015\089\169\192\014\241\252\167\081\188\130\225\008\138\029\146\150\024\139\060\060\034\247\119\123\101\115\031\188\253\217\029\019\235\253\154\002\000\046\242\159\173\188\033\241\000\064\091\097\218\172\170\071\186\242\094\099\005\179\177\167\167\030\136\231\025\160\249\037\003\142\011\091\026\091\111\058\019\005\213\027\034\085\245\243\254\053\139\245\159\004\006\117\232\079\168\054\243\129\192\245\212\090\230\002\105\025\199\089\068\006\049\083\078\178\200\073\096\137\152\109\114\045\092\213\156\171\163\015\191\063\099\133\181\198\026\071\086\002\065\120\204\152\106\140\143\114\035\128\200\242\070\069\052\086\108\220\001\177\060\142\024\087\181\110\205\132\140\139\040\142\144\240\018\003\190\066\113\022\226\173\129\077\181\043\112\237\082\171\071\226\065\034\086\088\224\055\140\249\123\034\086\171\040\160\116\014\154\094\037\214\050\001\173\187\171\027\048\094\003\089\236\017\122\003\075\193\231\087\079\220\105\209\145\213\212\083\040\063\031\176\206\124\044\141\127\005\120\074\140\127\068\102\013\100\169\231\049\076\172\001\043\186\005\000\138\215\217\224\016\203\252\063\145\118\239\144\155\191\142\089\019\171\150\132\071\219\133\226\140\016\236\126\185\125\085\170\016\199\100\174\196\222\022\142\107\067\192\236\067\033\236\207\089\146\116\141\193\040\115\218\252\147\150\001\031\166\193\238\250\147\114\092\182\209\245\058\254\020\159\154\201\182\155\033\180\116\184\077\028\041\175\059\001\103\035\192\172\231\115\152\245\203\053\146\188\045\207\044\194\241\132\157\236\229\111\072\121\156\053\126\194\089\158\148\077\210\118\141\244\037\140\066\143\002\165\174\208\020\090\211\114\016\073\028\152\183\208\054\083\177\062\049\073\017\211\099\047\125\030\150\244\224\182\128\244\085\205\233\122\044\123\031\254\059\099\025\184\090\126\175\077\165\161\175\157\152\121\189\240\058\208\065\218\019\145\206\130\087\206\043\213\123\165\188\124\145\132\237\036\236\150\058\252\046\241\182\145\120\228\219\229\115\217\198\255\051\121\207\035\043\005\181\101\210\181\054\130\198\060\006\255\122\151\003\107\110\102\200\029\244\171\182\244\189\194\029\101\192\126\070\188\064\206\136\062\055\147\242\144\148\032\119\123\021\129\153\245\029\024\224\215\104\222\032\098\089\082\136\219\005\200\086\037\157\047\082\137\140\243\149\088\173\169\210\052\101\047\000\129\112\065\111\210\225\151\123\013\015\254\128\143\190\055\206\203\030\219\029\091\061\236\153\200\121\109\129\207\134\163\234\043\181\208\237\198\127\229\218\069\221\195\060\018\039\031\031\112\007\125\110\096\196\187\114\096\232\204\170\205\135\187\232\062\222\153\008\180\206\160\011\015\131\008\157\071\208\214\244\210\252\126\234\110\183\094\245\119\009\059\024\112\155\076\049\122\204\035\115\063\020\163\185\222\227\015\074\131\122\147\156\167\170\238\195\026\212\215\173\239\118\028\032\215\050\007\064\235\021\123\181\252\005\167\140\087\202\120\135\220\133\226\110\049\250\189\242\222\250\155\148\183\055\040\038\048\029\144\189\183\234\001\128\047\143\206\026\228\107\115\244\187\223\065\091\190\239\069\018\201\235\051\206\203\188\137\072\068\113\067\022\184\159\062\223\149\210\250\057\224\000\154\139\068\060\046\145\068\004\188\070\206\047\171\200\061\018\034\081\011\119\166\171\161\049\225\241\111\018\061\038\204\056\239\109\182\038\195\108\156\039\200\130\204\182\189\225\234\176\051\181\054\087\090\157\202\235\078\231\201\045\169\163\173\244\155\120\140\241\172\117\042\202\229\095\117\224\223\156\165\111\036\068\141\024\113\136\017\135\172\107\163\157\028\246\210\162\147\146\077\159\103\248\243\014\002\169\091\076\155\188\066\078\084\093\203\226\122\071\076\156\158\119\151\061\079\133\039\056\067\194\059\044\114\072\116\236\229\044\132\083\024\158\067\177\093\064\224\065\073\003\202\247\124\059\049\055\003\031\200\166\141\132\003\232\019\053\000\096\226\137\168\066\067\079\034\139\208\027\122\034\158\005\018\182\051\224\113\097\243\151\090\234\234\190\108\184\084\237\253\092\134\191\212\158\063\011\114\080\205\238\082\127\094\164\157\010\232\202\033\198\192\136\220\153\008\020\053\014\176\201\089\101\198\057\082\222\036\097\103\085\085\130\136\001\167\025\112\083\053\015\163\120\063\153\124\223\231\028\030\037\044\031\110\164\164\137\180\164\050\039\005\208\129\033\147\121\032\172\117\203\051\197\230\074\209\076\026\077\069\205\097\010\153\195\049\212\041\193\180\069\130\250\105\052\148\212\032\096\207\125\041\211\029\019\024\135\102\071\076\225\178\223\165\112\019\225\227\062\230\029\001\230\130\135\113\014\024\205\201\004\012\102\168\202\235\166\114\038\130\123\210\146\182\134\098\100\024\086\248\035\139\092\036\230\095\075\046\187\093\094\239\002\138\021\121\173\239\091\004\226\016\248\030\049\031\018\147\145\114\138\156\067\210\200\213\183\052\019\019\175\003\206\221\180\245\231\139\027\237\227\165\241\167\236\162\199\019\034\089\087\001\085\093\168\165\123\038\098\167\223\176\193\043\086\234\185\058\119\024\107\051\061\065\246\067\084\029\032\083\220\102\114\008\109\226\013\136\013\113\058\238\084\162\066\050\127\178\250\188\138\030\083\078\050\224\132\000\192\016\077\070\046\125\028\181\020\219\030\038\050\009\140\125\115\162\210\164\082\016\133\115\058\002\083\074\067\141\032\165\215\041\063\072\038\031\188\216\100\005\032\184\167\245\216\155\211\056\003\021\102\141\041\182\159\190\241\055\103\236\043\135\116\115\057\147\102\039\156\110\209\031\124\178\247\113\105\196\166\059\050\076\085\030\034\183\128\192\006\234\094\005\008\037\065\088\228\219\057\017\125\198\188\207\034\239\011\000\236\068\177\064\206\057\217\164\039\040\198\177\093\103\121\237\082\132\082\154\240\067\196\188\076\198\091\100\156\071\209\179\192\191\057\162\172\142\054\107\146\057\174\120\139\034\228\239\113\003\009\063\000\190\018\016\241\148\179\025\207\072\173\124\069\012\127\006\172\051\229\036\083\062\178\218\162\107\209\089\051\239\159\054\042\079\238\085\183\075\186\133\029\216\098\165\208\153\017\126\179\142\125\214\132\146\230\180\136\041\017\253\106\226\085\145\138\221\072\159\125\172\241\002\154\181\106\255\213\234\203\105\096\220\091\099\090\081\130\102\220\010\000\254\112\135\230\032\008\227\109\081\101\133\157\113\005\004\110\104\020\005\071\034\055\231\008\102\129\144\255\211\158\073\231\074\094\237\168\037\012\000\243\196\071\159\197\114\251\244\149\117\200\169\066\091\027\116\038\027\046\193\048\117\058\035\235\230\048\123\164\219\126\145\143\111\007\110\067\115\018\208\040\166\068\028\144\052\033\010\076\011\082\194\116\223\068\194\195\036\028\002\142\050\227\067\233\124\027\019\057\013\047\054\000\016\232\153\024\146\178\155\132\127\044\037\049\027\160\199\020\131\090\142\160\185\032\205\100\099\079\050\094\123\202\130\147\088\023\195\119\021\167\181\231\159\181\068\119\165\214\222\046\233\214\064\096\002\227\196\109\059\008\009\210\180\213\149\091\126\023\154\041\043\252\095\150\185\083\244\001\127\197\054\150\152\114\128\017\239\138\022\037\179\148\152\254\048\145\070\004\224\078\005\110\247\058\102\147\137\047\033\133\157\141\104\246\125\180\197\084\195\092\129\206\177\203\217\106\074\064\051\113\053\031\174\225\031\112\049\159\232\180\009\195\122\034\115\081\102\027\112\059\139\252\091\169\089\031\039\231\191\145\177\034\081\195\002\049\095\023\128\024\110\210\023\082\118\190\157\145\158\248\247\152\241\158\200\204\115\111\034\174\063\070\174\039\044\255\095\074\045\221\159\158\244\044\051\014\123\131\052\166\222\144\212\169\197\057\141\189\014\211\241\199\228\160\054\235\074\108\059\097\072\005\143\145\119\103\114\216\202\208\033\075\060\204\054\254\149\116\042\034\215\238\105\046\242\091\038\156\176\042\043\099\135\083\113\001\192\020\000\096\159\011\176\245\243\206\204\199\026\196\208\060\064\211\047\101\153\134\172\245\234\052\166\121\039\035\093\043\167\240\170\045\156\204\020\091\146\218\190\055\048\099\072\204\018\187\248\167\020\115\018\166\192\223\178\193\129\074\178\092\200\165\111\144\052\161\036\125\151\197\075\223\072\120\138\081\249\179\227\192\043\100\028\038\103\197\010\255\085\163\044\155\240\184\212\241\109\080\057\037\010\190\163\086\024\028\154\119\232\207\222\155\004\038\240\180\025\142\222\018\208\182\157\181\225\014\233\084\065\231\233\146\137\061\171\178\214\147\067\110\239\099\059\143\075\218\115\159\188\175\223\177\194\147\172\115\064\142\195\155\006\134\139\058\206\053\217\228\195\092\202\070\110\010\107\092\086\154\214\090\246\213\239\069\077\075\119\215\181\052\025\183\077\001\169\045\142\032\177\132\079\077\130\106\192\110\017\009\021\147\147\053\235\100\172\086\108\119\078\076\198\057\207\096\083\018\094\038\230\110\169\022\220\210\056\088\163\248\247\173\192\173\036\124\064\194\065\224\040\057\023\036\156\142\173\082\243\003\094\023\169\018\133\221\207\153\240\158\165\224\043\181\036\161\121\013\083\143\045\159\182\012\225\212\031\163\156\107\156\170\131\217\180\146\227\218\068\077\038\230\002\000\121\037\073\087\214\097\047\107\188\204\006\111\209\227\058\022\120\128\033\063\000\190\197\050\009\083\062\098\202\233\042\210\153\035\158\075\174\224\230\181\015\047\152\119\176\232\103\122\058\234\167\076\206\093\157\096\086\147\183\110\138\167\101\068\169\033\022\018\119\130\098\059\075\124\091\140\111\013\120\154\117\014\160\089\071\123\105\133\223\153\167\217\064\241\017\009\111\146\112\015\197\064\211\155\132\075\240\057\131\155\229\182\070\204\113\224\125\033\241\022\068\156\116\143\167\224\155\000\207\048\230\136\211\066\222\062\035\114\230\009\220\050\207\080\124\014\074\095\066\057\151\064\037\071\205\061\053\216\117\150\245\235\234\234\128\215\092\120\146\172\082\112\022\196\236\007\236\224\223\003\015\178\192\189\242\157\076\060\046\037\243\009\252\228\083\039\163\062\071\103\171\127\142\086\025\018\042\235\219\080\014\033\091\110\160\194\011\223\036\198\247\091\046\240\191\172\082\050\001\221\190\127\044\122\143\156\017\083\062\034\230\037\018\118\017\115\163\168\013\247\137\120\199\086\028\110\163\152\085\113\159\213\066\059\244\216\254\066\025\055\230\053\233\034\093\109\180\144\187\222\063\107\017\201\108\126\018\207\229\183\001\229\028\091\231\054\168\217\004\110\001\000\017\090\042\056\121\117\062\129\102\194\058\175\051\228\041\250\060\066\206\134\252\157\221\140\022\156\230\148\116\094\180\091\141\020\076\121\061\009\182\024\172\216\092\103\229\247\215\042\246\222\085\143\154\198\105\056\205\206\189\094\053\043\050\226\004\138\215\073\217\073\204\061\066\234\221\018\224\010\182\123\134\095\182\236\254\145\009\127\144\014\210\053\175\131\116\221\106\224\153\005\134\182\134\015\218\184\050\050\243\173\242\107\042\112\108\187\177\034\129\018\000\234\210\226\140\025\103\248\025\049\191\146\179\032\214\002\093\187\141\078\217\164\219\247\221\010\182\142\218\071\085\155\170\058\099\036\156\062\073\068\006\236\037\102\032\100\157\009\213\153\189\218\182\123\248\134\219\157\055\145\046\193\211\164\028\036\225\065\010\141\251\117\001\194\181\044\243\189\134\225\069\105\033\095\151\046\210\144\247\159\120\010\190\182\025\004\250\042\225\160\108\193\153\171\065\169\075\184\185\215\030\174\152\112\212\027\068\155\007\006\211\058\159\171\003\128\110\133\182\159\169\136\065\229\048\223\006\195\148\049\199\088\096\005\184\147\062\183\048\225\148\151\067\135\059\069\181\151\010\184\061\252\117\095\066\217\166\156\178\159\132\187\036\005\184\149\162\015\097\068\113\024\204\139\140\121\167\058\232\164\032\034\215\188\241\113\027\094\222\031\238\037\105\150\182\175\150\168\212\006\227\178\091\052\114\058\117\093\065\017\155\028\206\219\248\108\029\000\116\107\107\034\040\251\012\187\017\239\176\192\027\192\183\088\224\081\214\057\192\140\243\158\020\213\029\150\065\227\116\229\158\051\172\067\053\058\072\251\034\135\061\078\204\011\244\216\075\196\018\057\023\153\114\146\156\117\033\194\198\149\092\215\053\252\081\067\193\231\014\036\189\172\199\108\127\042\106\084\042\142\198\085\163\154\214\022\113\119\192\074\224\243\117\000\208\045\230\010\192\220\084\192\072\012\112\146\025\191\151\214\213\135\233\243\172\140\010\211\129\163\201\253\067\050\099\039\026\176\129\064\121\003\060\074\045\066\206\042\083\078\057\158\186\100\193\107\001\143\125\214\225\056\120\168\201\181\123\210\177\159\018\216\018\111\090\084\169\108\037\165\233\000\160\091\155\017\083\182\007\209\178\173\038\172\242\010\187\120\029\120\132\037\190\202\006\239\144\115\049\032\239\246\071\085\071\222\248\184\016\016\244\172\206\196\196\235\032\053\214\064\206\169\115\030\132\059\034\126\218\000\161\043\223\069\250\105\165\004\077\065\145\009\170\082\055\077\107\058\000\232\214\060\038\192\084\033\167\155\051\107\050\046\080\168\238\134\040\238\035\097\089\000\192\021\190\184\071\194\249\186\131\216\155\035\089\206\064\076\189\211\169\018\167\187\209\141\048\166\094\003\204\052\120\044\221\181\231\245\217\210\113\243\077\093\129\250\056\169\077\007\000\221\218\074\019\148\118\188\186\034\161\199\094\153\011\160\129\147\104\233\089\087\213\077\057\207\098\079\106\046\035\001\035\035\207\010\054\123\138\177\132\067\205\097\168\054\168\228\206\168\058\247\060\136\172\245\108\198\207\111\148\230\158\208\253\049\086\007\000\221\154\095\009\112\195\127\093\073\084\023\185\159\162\025\232\004\235\188\064\206\170\048\213\202\170\209\055\163\129\250\249\114\139\192\138\229\156\197\204\083\017\198\206\120\182\230\168\058\029\056\027\047\107\156\199\248\197\208\154\092\210\103\236\000\160\091\155\135\155\198\057\240\083\139\032\104\157\148\053\064\087\185\122\217\254\090\203\129\035\107\078\004\158\070\222\056\210\215\162\101\054\175\180\240\056\195\051\084\176\133\188\057\168\070\095\193\089\145\159\203\213\001\064\183\054\107\122\050\206\020\168\098\136\235\152\021\158\103\192\211\192\015\025\242\215\164\236\033\099\133\009\199\165\044\056\105\155\069\239\048\213\166\058\035\177\076\019\202\105\075\185\035\139\013\143\171\051\045\053\125\221\025\126\007\000\221\186\060\137\064\121\054\066\025\110\039\024\050\038\156\224\044\063\101\055\123\128\239\144\240\000\009\083\006\188\079\159\255\205\057\158\102\194\007\150\174\093\205\237\172\052\022\201\087\252\126\110\213\185\219\026\200\076\099\114\085\103\248\029\000\116\235\050\087\001\106\047\091\146\110\017\154\041\035\014\113\129\191\101\007\103\040\154\120\034\224\070\006\252\115\118\146\113\154\159\160\025\109\049\071\181\219\148\195\167\075\187\007\162\112\149\170\247\058\000\232\214\231\138\084\210\002\003\229\120\171\153\180\009\023\112\176\202\203\140\056\082\157\132\179\200\151\088\228\027\141\030\130\173\019\086\109\236\118\232\175\058\163\239\000\160\091\092\073\225\073\065\206\105\025\036\090\080\114\048\171\102\038\231\228\104\054\170\240\125\204\113\086\121\073\154\114\086\002\098\162\143\107\188\157\145\119\000\208\173\207\152\012\052\150\004\117\086\025\101\209\154\154\088\067\047\013\154\041\027\092\112\068\056\102\206\129\159\221\234\000\160\091\215\004\023\224\030\098\106\139\132\202\201\183\052\116\003\121\096\148\124\231\213\059\000\232\214\053\169\005\080\214\220\058\127\106\013\222\041\074\077\239\223\133\244\087\225\250\255\185\191\046\035\010\177\086\203\000\000\000\000\073\069\078\068\174\066\096\130",["logo"] = "\137\080\078\071\013\010\026\010\000\000\000\013\073\072\068\082\000\000\000\020\000\000\000\020\008\006\000\000\000\141\137\029\013\000\000\002\050\073\068\065\084\120\001\124\146\081\150\235\048\008\067\133\055\054\233\202\154\174\172\217\216\171\222\021\164\077\231\103\056\198\008\129\033\196\094\250\075\234\029\252\000\213\027\002\002\075\165\044\181\148\022\174\034\099\103\215\149\161\017\203\246\102\191\238\118\024\242\002\040\106\089\229\112\040\096\189\241\088\139\028\145\078\116\086\157\158\165\187\084\251\139\194\161\074\074\019\005\019\083\139\075\159\145\147\032\162\009\070\129\242\203\219\203\047\190\204\247\146\015\073\055\108\042\201\154\019\000\104\086\187\190\010\082\028\214\036\075\093\132\098\016\079\152\039\118\243\020\008\126\050\186\077\163\212\136\118\200\194\212\085\048\157\058\040\137\095\033\036\135\073\082\066\027\177\029\238\092\120\210\015\053\052\031\050\116\252\190\148\014\015\055\123\233\007\064\001\223\108\239\196\131\081\161\181\203\186\073\074\147\238\054\031\080\138\179\186\067\112\187\197\184\222\128\028\212\110\213\179\170\131\112\181\081\168\121\070\200\215\111\255\114\065\036\027\133\203\206\200\120\070\219\043\171\024\069\156\140\130\067\083\088\020\068\033\220\049\128\180\175\090\071\233\020\143\093\099\134\166\222\184\189\015\023\120\033\209\016\047\135\173\221\188\075\157\002\219\232\044\152\012\077\239\170\135\092\121\034\036\204\247\000\206\149\060\180\112\163\242\150\095\022\024\043\218\157\005\067\169\133\183\199\009\109\066\076\002\230\107\093\121\103\251\201\011\237\164\153\127\024\043\247\081\219\247\128\233\166\254\207\191\127\131\144\156\022\183\092\061\197\107\222\043\252\044\158\077\053\114\239\217\172\139\177\166\056\118\066\146\003\244\196\228\214\113\252\147\166\115\070\090\103\042\129\094\140\080\013\148\178\085\217\037\213\117\155\165\075\192\172\141\226\103\031\189\071\254\228\016\076\248\227\007\236\085\235\182\138\097\164\093\017\082\042\118\116\211\151\115\094\202\068\200\219\063\049\227\065\087\110\029\155\089\169\249\000\030\223\005\240\019\194\204\201\095\005\135\154\093\133\157\154\036\251\028\169\098\055\136\089\214\033\213\124\068\126\164\042\035\151\222\194\088\249\130\157\150\168\014\226\135\062\050\121\156\131\243\065\229\131\248\163\152\192\000\124\050\121\054\233\057\169\148\129\077\066\213\074\226\013\156\231\161\137\187\015\048\246\173\214\066\043\241\003\082\253\190\052\242\031\000\000\255\255\096\035\251\009\000\000\000\006\073\068\065\084\003\000\188\102\224\047\088\051\227\107\000\000\000\000\073\069\078\068\174\066\096\130"} do local ad=`ModzAR2/{ab}.png`writefile(
ad,ac)aa[ab]=getcustomasset(ad)end local ab=a.load'c'local ac,ad=ab.new{Title=
'ModzAR2',Script='ModzAR2',Build=_P.cfg,Theme='Slate',Logo=aa.logo,TintLogo=
true},{}local ae=ac.Destroy function ac:Destroy()for af,ag in ad do pcall(ag)end
table.clear(ad)ae(self)end local af={Flags=ac.Flags,Interface=ab,Window=ac,Icons
=aa,OnCleanup=function(af)table.insert(ad,af)end}do local ag,ah={},false local
ai=coroutine.create(function()while true do ah=false local ai=table.remove(ag,1)
if ai then pcall(ac.Notify,ac,ai)else coroutine.yield()end end end)function af.
Notify(aj,ak)table.insert(ag,if type(aj)=='table'then aj else{Text=aj,Icon=ak or
'check'})if not ah and coroutine.status(ai)=='suspended'then ah=true task.defer(
ai)end end end function af.AddSettings()ac:Category'Other'ac:BuildSettings(ac:
Tab{Name='Settings',Icon='gear'})end return af end function a.e()local aa=a.load
'd'return function(ab)local ac=aa.Window:Tab{Name='Aim',Icon='target'}do local
ad=ac:Section{Name='Silent Aim',Icon='target',Side=1}local ae=ad:Toggle{Name=
'Enabled',Default=false,Keybind=Enum.UserInputType.MouseButton2,KeybindMode=
'Hold',KeybindName='Silent Aim',Description=
'Redirects your shots to the selected target while held.',Flag=
'Combat/Silent/Enabled'}local af=ae:Settings()af:Segmented{Name='Hit Part',
Options={'Head','Torso','Closest'},Default='Head',Tooltip=
'Which part of the target shots go to.',Flag='Combat/Silent/Part'}af:Toggle{Name
='Predict Movement',Default=true,Tooltip='Leads moving targets.',Flag=
'Combat/Silent/Prediction'}af:Toggle{Name='Bullet Drop',Default=true,Tooltip=
'Aims above for gravity.',Flag='Combat/Silent/Drop'}af:Toggle{Name=
'Only While Aiming',Default=false,Tooltip='Only while you aim or are scoped in.'
,Flag='Combat/Shots/AimOnly'}af:Slider{Name='Minimum Range',Min=0,Max=100,
Default=0,Suffix='st',Tooltip='Closer targets are shot where you aim.',Flag=
'Combat/Shots/MinRange'}local ag=ad:Toggle{Name='Use FOV',Default=true,Tooltip=
'Only targets inside a circle around your mouse.',Flag=
'Combat/Silent/FOV/Enabled',DependsOn=ae}ag:Settings():Toggle{Name='Show Circle'
,Default=true,Color=Color3.fromRGB(255,255,255),ColorAlpha=0,Tooltip=
'Draws the FOV circle.',Flag='Combat/Silent/FOV/Visible'}ad:Slider{Name=
'FOV Radius',Min=10,Max=800,Default=150,Suffix='px',Tooltip=
'Size of the circle on screen.',Flag='Combat/Silent/FOV/Radius',DependsOn=ag}
local ah=ad:Toggle{Name='Target Line',Default=false,Color=Color3.fromRGB(255,255
,255),ColorAlpha=0,Description=
'Draws a line to the target while silent aim is held.',Flag=
'Combat/Silent/Line/Visible',DependsOn=ae}ad:Segmented{Name='Line From',Options=
{'Bottom','Center','Mouse'},Default='Bottom',Tooltip=
'Where on screen the line starts.',Flag='Combat/Silent/Line/Origin',DependsOn=ah
}end do local ad=ac:Section{Name='Camera Aim',Icon='robot',Side=1,Collapsible=
true}local ae=ad:Toggle{Name='Enabled',Default=false,Keybind=Enum.UserInputType.
MouseButton2,KeybindMode='Hold',KeybindName='Camera Aim',Description=
'Turns your camera toward the selected target while held.',Flag=
'Combat/Aim/Enabled'}ad:Slider{Name='Smoothness',Min=1,Max=100,Default=20,Suffix
='%',Tooltip='Higher turns slower and looks more natural, 1% snaps.',Flag=
'Combat/Aim/Smoothness',DependsOn=ae}ad:Slider{Name='FOV',Min=10,Max=800,Default
=120,Suffix='px',Tooltip='Only targets this close to your mouse are picked.',
Flag='Combat/Aim/FOV',DependsOn=ae}ad:Toggle{Name='Sticky Target',Default=false,
Tooltip='Keeps one target until you let go or it is no longer valid.',Flag=
'Combat/Aim/Sticky',DependsOn=ae}end do local ad=ac:Section{Name='Trigger Bot',
Icon='bullet',Side=1,Collapsible=true}local ae=ad:Toggle{Name='Enabled',Default=
false,KeybindName='Trigger Bot',Description=
'Fires when a target is under your crosshair.',Flag='Combat/Trigger/Enabled'}ad:
Slider{Name='Delay',Min=0,Max=500,Default=60,Suffix='ms',Tooltip=
'How long the target must stay under the crosshair first.',Flag=
'Combat/Trigger/Delay',DependsOn=ae}ad:Toggle{Name='Visible Only',Default=true,
Tooltip='Off: also fires when the target is behind a wall.',Flag=
'Combat/Trigger/Visible',DependsOn=ae}end do local ad=ac:Section{Name=
'Autoshoot',Icon='bullet',Side=1,Collapsible=true}local ae=ad:Toggle{Name=
'Enabled',Default=false,Keybind=false,KeybindName='Autoshoot',Description=
[[Fires by itself whenever a target is inside the circle, even if your crosshair is off it.]]
,Flag='Combat/Auto/Enabled'}ad:Slider{Name='Delay',Min=0,Max=500,Default=40,
Suffix='ms',Tooltip='How long a target must stay in the circle before it fires.'
,Flag='Combat/Auto/Delay',DependsOn=ae}ad:Slider{Name='Circle Size',Min=10,Max=
600,Default=150,Suffix='px',Tooltip=
[[Only targets this close to your mouse count. Range, checks and priority come from Selection.]]
,Flag='Combat/Auto/FOV',DependsOn=ae}ad:Toggle{Name='Needs Aim',Default=true,
Tooltip=
[[Only fires while silent aim or camera aim is active (their keys held). Off: fires wherever you are looking.]]
,Flag='Combat/Auto/NeedsAim',DependsOn=ae}end do local ad=ac:Section{Name=
'Selection',Icon='search',Side=2,Description=
'Used by every aim, melee and grenade feature'}ad:Chips{Name='Checks',Options={
'Visible Only','Team Check','Include Zombies'},Default={'Visible Only',
'Team Check'},Multi=true,Flag='Combat/Selection/Checks',Tooltip=
[[Visible Only skips targets behind walls, Team Check skips your squad, Include Zombies also targets zombies.]]
}local ae=ad:Dropdown{Name='Priority',Options={'Hit Chance','Near Crosshair',
'Nearest'},Default='Hit Chance',Multi=false,Description=
[[Hit Chance mixes near crosshair and near you with a chance roll. Near Crosshair is closest to your mouse, Nearest is closest to you.]]
,Flag='Combat/Selection/Target'}ad:RangeSlider{Name='Hit Chance',Min=0,Max=100,
Default={20,80},Suffix='%',Description=
[[Each shot's chance to be redirected is picked between these two.]],Flag=
'Combat/Selection/Chance',DependsOn=ae,DependsValue='Hit Chance'}ad:Slider{Name=
'Max Distance',Min=50,Max=2000,Default=800,Suffix='st',Tooltip=
'Targets further away are ignored.',Flag='Combat/Selection/Distance'}end do
local ad=ac:Section{Name='Hitbox Expander',Icon='cube',Side=2,Collapsible=true}
local ae=ad:Toggle{Name='Enabled',Default=false,Keybind=Enum.KeyCode.H,
KeybindName='Hitbox Expander',Color=Color3.fromRGB(255,90,90),ColorAlpha=0.6,
Description='Makes enemy heads bigger so shots land more easily.',Flag=
'Combat/Hitbox/Enabled'}local af=ae:Settings()af:Toggle{Name='Visualize',Default
=true,Tooltip='Shows the enlarged heads.',Flag='Combat/Hitbox/Visualize'}af:
Segmented{Name='Material',Options={'Neon','Glass','Flat'},Default='Glass',
Tooltip='How the shown heads look.',Flag='Combat/Hitbox/Material',DependsOn=
'Combat/Hitbox/Visualize'}af:Slider{Name='Update Every',Min=0,Max=1000,Default=
100,Suffix='ms',Tooltip='Higher is lighter on FPS.',Flag='Combat/Hitbox/Rate'}ad
:Slider{Name='Head Size',Min=0,Max=100,Default=0,Suffix='st',Description=
[[Edge length of the enlarged head. Anything smaller than the real head leaves it alone.]]
,Flag='Combat/Hitbox/Multiplier',DependsOn=ae}ad:Chips{Name='Apply To',Options={
'Players','Zombies','Teammates'},Default={'Players'},Multi=true,Flag=
'Combat/Hitbox/Targets',DependsOn=ae,Tooltip='Whose heads are enlarged.'}ad:
Slider{Name='Range',Min=50,Max=2000,Default=500,Suffix='st',Tooltip=
'Only heads this close are enlarged.',Flag='Combat/Hitbox/Range',DependsOn=ae}
end do local ad=ac:Section{Name='Indicators',Icon='layout',Side=2,Collapsible=
true}ad:Toggle{Name='Highlight Target',Default=false,Color=Color3.fromRGB(255,80
,80),Description='Outlines the selected target.',Flag='Combat/Aim/Highlight'}ad:
Toggle{Name='Prediction Point',Default=false,Color=Color3.fromRGB(80,200,255),
Description='Marks where shots are aimed after prediction.',Flag=
'Combat/Aim/PredictionPoint'}local ae=ad:Toggle{Name='Target Info',Default=false
,Description="The current target's name under the crosshair.",Flag=
'Combat/Info/Enabled'}ae:Settings():Toggle{Name='Show Distance',Default=true,
Tooltip='Adds the distance in studs.',Flag='Combat/Info/Distance'}end end end
function a.f()local aa=a.load'd'return function(ab)local ac=aa.Window:Tab{Name=
'Weapons',Icon='bullet'}do local ad=ac:Section{Name='Gun Mods',Icon='bullet',
Side=1}local ae=ad:Toggle{Name='No Recoil',Default=false,Description=
'Removes the kick your gun and camera get when you fire.',Flag=
'Combat/Guns/NoRecoil'}ad:Slider{Name='Recoil Reduction',Min=0,Max=100,Default=0
,Suffix='%',Tooltip='Cuts the kick by this share instead of removing it.',Flag=
'Combat/Guns/RecoilReduction',DependsOn=function()return not ae.Value end}ad:
Toggle{Name='No Spread',Default=false,Description=
[[The tightest spread the game allows, as if aiming down sights.]],Flag=
'Combat/Guns/NoSpread'}ad:Toggle{Name='Always Head',Default=false,Description=
'Shots on a player or zombie count as headshots.',Flag='Combat/Guns/AlwaysHead'}
ad:Toggle{Name='Instant Hit',Default=false,Description=
[[Bullets land on the next frame instead of flying, with the same drop. The server may notice hits that arrive too fast.]]
,Flag='Combat/Guns/InstantHit'}local af=ad:Toggle{Name='Wallbang',Default=false,
Description=
[[Shots go through walls when a player or zombie is behind them. Missed shots still hit walls. The server may reject hits through walls.]]
,Flag='Combat/Guns/Wallbang'}af:Settings():Slider{Name='Max Walls',Min=1,Max=20,
Default=8,Tooltip=
[[The most walls one shot goes through. A path with more is left as a normal shot.]]
,Flag='Combat/Guns/Wallbang/Max'}ad:Toggle{Name='All Fire Modes',Default=false,
Description=
[[Every gun can switch between semi, burst and automatic. The server may not agree with modes a gun does not have.]]
,Flag='Combat/Guns/AllFireModes'}ad:Toggle{Name='Always Suppressed',Default=
false,Tooltip='No tracer and a quieter sound on your screen.',Flag=
'Combat/Guns/Suppressed'}ad:Toggle{Name='Vehicle Equip',Default=false,
Description=
[[Take out a gun while seated. Sitting down still puts it away, equip it again once seated.]]
,Flag='Combat/Guns/VehicleEquip'}end do local ad=ac:Section{Name='Ammo',Icon=
'cube',Side=2}ad:Toggle{Name='Instant Reload',Default=false,Tooltip=
'Finishes a reload straight away.',Flag='Combat/Guns/InstantReload'}ad:Toggle{
Name='Auto Reload',Default=false,Tooltip=
'Reloads by itself when your gun runs empty.',Flag='Combat/Guns/AutoReload'}ad:
Toggle{Name='Keep Firing',Default=true,Tooltip=
[[Holding the fire button on an automatic gun keeps shooting after a reload, without letting go.]]
,Flag='Combat/Guns/KeepFiring'}local ae=ad:Toggle{Name='Auto Fill Mags',Default=
false,Description='Fills empty magazines from the ammo you carry.',Flag=
'Combat/Guns/AutoFillMags'}ad:Slider{Name='Minimum Rounds',Min=1,Max=60,Default=
10,Description=
[[A magazine is only filled when at least this many rounds would go into it.]],
Flag='Combat/Guns/MinFillRounds',DependsOn=ae}ad:Toggle{Name='Grab Ground Ammo',
Default=false,Description=
'Picks up ammo within reach when you have room for it.',Flag=
'Combat/Guns/GrabAmmo'}end do local ad=ac:Section{Name='Melee',Icon='wrench',
Side=2,Collapsible=true}ad:Toggle{Name='Melee Aura',Default=false,Description=
'Swings your melee weapon whenever a target is within reach.',Flag=
'Combat/Melee/Aura'}ad:Toggle{Name='Shove Aura',Default=false,Description=
'Shoves the nearest target within about 4 studs.',Flag='Combat/Melee/ShoveAura'}
local ae=ad:Toggle{Name='Long Reach',Default=false,Description=
[[Hits targets further away. The server may check the distance.]],Flag=
'Combat/Melee/Reach'}ad:Number{Name='Reach',Min=4,Max=30,Step=1,Default=12,
Suffix=' st',Tooltip='How far from you a target can be hit.',Flag=
'Combat/Melee/ReachStuds',DependsOn=ae}ad:Number{Name='Reported Gap',Min=0,Max=
10,Step=0.5,Default=3,Suffix=' st',Tooltip=
'How far in front of the target the reported hit starts.',Flag=
'Combat/Melee/ReportedGap',DependsOn=ae}end do local ad=ac:Section{Name=
'Grenades',Icon='bomb',Side=1,Collapsible=true}local ae=ad:Toggle{Name=
'Throw Aim',Default=false,Description=
[[Lands grenades on the selected target, leading it while it runs.]],Flag=
'Combat/Grenades/ThrowAim'}ae:Settings():Slider{Name='Aim Hold Tail',Min=0,Max=1
,Default=0.4,Decimals=2,Suffix='s',Tooltip=
'How long the aim is kept after you let go.',Flag='Combat/Grenades/HoldTail'}ad:
Slider{Name='Range',Min=10,Max=150,Default=60,Suffix='st',Tooltip=
'Only targets this close are aimed at.',Flag='Combat/Grenades/Range',DependsOn=
ae}ad:Slider{Name='Tolerance',Min=1,Max=10,Default=2,Suffix='st',Tooltip=
[[Only aimed when the simulated landing is this close to the target.]],Flag=
'Combat/Grenades/Tolerance',DependsOn=ae}end end end function a.g()local aa=a.
load'd'return function(ab)local ac=aa.Window:Tab{Name='Players',Icon='user'}do
local ad=ac:Section{Name='Player ESP',Icon='user',Side=1}local ae=ad:Toggle{Name
='Enabled',Default=false,KeybindName='Player ESP',Description=
'Draws information over other players.',Flag='Visuals/Players/Enabled'}local af=
ad:Toggle{Name='Boxes',Default=false,Color=Color3.fromRGB(255,255,255),Tooltip=
'A box fitted to the body from every angle.',Flag='Visuals/Players/Boxes',
DependsOn=ae}af:Settings():Segmented{Name='Box Style',Options={'Full','Corners'}
,Default='Full',Tooltip='The whole box or its corners.',Flag=
'Visuals/Players/BoxStyle'}local ag=ad:Toggle{Name='Names',Default=false,Color=
Color3.fromRGB(255,255,255),Tooltip="The player's name above the box.",Flag=
'Visuals/Players/Names',DependsOn=ae}ag:Settings():Segmented{Name='Name Source',
Options={'Username','Display Name'},Default='Username',Tooltip=
'Which name is shown.',Flag='Visuals/Players/NameSource'}ad:Toggle{Name=
'Skeleton',Default=false,Color=Color3.fromRGB(255,255,255),Tooltip=
'Lines through the joints, following every animation.',Flag=
'Visuals/Players/Skeleton',DependsOn=ae}ad:Divider{Text='Info',DependsOn=ae}ad:
Chips{Name='Info Lines',Options={'Distance','Held Item','Health Bar'},Default={}
,Multi=true,Flag='Visuals/Players/Info',DependsOn=ae,Tooltip=
[[Health Bar is exact for your squad. Others are estimated from the damage you dealt, as the server sends only squad health.]]
}ad:Divider{Text='Markers',DependsOn=ae}ad:Toggle{Name='Head Dot',Default=false,
Color=Color3.fromRGB(255,255,255),Tooltip='A circle on each head.',Flag=
'Visuals/Players/HeadDot',DependsOn=ae}ad:Toggle{Name='View Direction',Default=
false,Color=Color3.fromRGB(255,255,255),Description=
'A line where each player is looking.',Flag='Visuals/Players/Look',DependsOn=ae}
ad:Toggle{Name='Off-screen Arrows',Default=false,Color=Color3.fromRGB(255,255,
255),Description=
[[Arrows around the screen centre pointing at players you can't see.]],Flag=
'Visuals/Players/Arrows',DependsOn=ae}end do local ad=ac:Section{Name='Filters',
Icon='search',Side=2,Description='Who the ESP and chams show'}ad:Chips{Name=
'Show',Options={'Squad Members','Enemies','Dead Players'},Default={'Enemies'},
Multi=true,Flag='Visuals/Players/Show',Tooltip=
'Dead Players marks every corpse.'}ad:Slider{Name='Max Distance',Min=100,Max=
3000,Default=1000,Suffix='st',Tooltip='Players further away are not drawn.',Flag
='Visuals/Players/MaxDistance'}ad:Colorpicker{Name='Squad Color',Default=Color3.
fromRGB(96,200,120),Description='Replaces every color for squad members.',Flag=
'Visuals/Players/SquadColor'}end do local ad=ac:Section{Name='Chams',Icon=
'smile',Side=2}local ae=ad:Toggle{Name='Enabled',Default=false,KeybindName=
'Player Chams',Color=Color3.fromRGB(255,80,80),Description=
'Colors every limb, with no limit on how many players.',Flag=
'Visuals/Chams/Enabled'}ad:Toggle{Name='Through Walls',Default=true,Tooltip=
'Drawn on top of everything.',Flag='Visuals/Chams/Walls',DependsOn=ae}ad:Slider{
Name='Fill',Min=0,Max=1,Default=0.5,Decimals=2,Tooltip='How solid the color is.'
,Flag='Visuals/Chams/Fill',DependsOn=ae}ad:Toggle{Name='Visible Color',Default=
false,Color=Color3.fromRGB(90,220,120),Description=
'Players you have line of sight to use this color.',Flag='Visuals/Chams/Visible'
,DependsOn=ae}ad:Segmented{Name='Effect',Options={'None','Pulse','Rainbow'},
Default='None',Tooltip='Pulse breathes the fill, Rainbow cycles the colors.',
Flag='Visuals/Chams/Effect',DependsOn=ae}end do local ad=ac:Section{Name='Text',
Icon='file',Side=1,Collapsible=true,Description=
'Also used by zombie and loot ESP'}ad:Segmented{Name='Font Size',Options={
'Small','Medium','Large'},Default='Medium',Tooltip='Size of every ESP label.',
Flag='Visuals/Players/TextSize'}ad:Toggle{Name='Outline',Default=true,Tooltip=
'A dark edge so text reads on any background.',Flag=
'Visuals/Players/TextOutline'}end end end function a.h()local aa=a.load'd'return
function(ab)local ac=aa.Window:Tab{Name='Zombies',Icon='smile'}do local ad=ac:
Section{Name='Zombie ESP',Icon='smile',Side=1}local ae=ad:Toggle{Name='Enabled',
Default=false,KeybindName='Zombie ESP',Description=
'Draws information over zombies.',Flag='Visuals/Zombies/Enabled'}local af=ad:
Toggle{Name='Boxes',Default=false,Color=Color3.fromRGB(255,170,60),Tooltip=
'A box fitted to the body from every angle.',Flag='Visuals/Zombies/Boxes',
DependsOn=ae}af:Settings():Segmented{Name='Box Style',Options={'Full','Corners'}
,Default='Full',Tooltip='The whole box or its corners.',Flag=
'Visuals/Zombies/BoxStyle'}ad:Toggle{Name='Names',Default=false,Color=Color3.
fromRGB(255,170,60),Tooltip=
[[The name you learn by inspecting a zombie, "Infected" before that.]],Flag=
'Visuals/Zombies/Names',DependsOn=ae}ad:Toggle{Name='Skeleton',Default=false,
Color=Color3.fromRGB(255,170,60),Tooltip='Lines through the joints.',Flag=
'Visuals/Zombies/Skeleton',DependsOn=ae}ad:Toggle{Name='Distance',Default=false,
Tooltip='Studs from you, under the box.',Flag='Visuals/Zombies/Distance',
DependsOn=ae}ad:Toggle{Name='Type',Default=false,Description=
[[What kind of zombie it is, its Rare, Special, Legacy or Event tag, and whether it is buried.]]
,Flag='Visuals/Zombies/Type',DependsOn=ae}end do local ad=ac:Section{Name=
'Chams',Icon='cube',Side=1}ad:Toggle{Name='Enabled',Default=false,KeybindName=
'Zombie Chams',Color=Color3.fromRGB(255,170,60),Description=
'Colors zombies through walls.',Flag='Visuals/Zombies/Highlight'}end do local ad
=ac:Section{Name='Limits',Icon='layout',Side=2,Description=
'For the ESP, chams and alerts'}ad:Slider{Name='Max Distance',Min=50,Max=1500,
Default=300,Suffix='st',Tooltip='Zombies further away are ignored.',Flag=
'Visuals/Zombies/MaxDistance'}ad:Slider{Name='Max Drawn',Min=5,Max=100,Default=
30,Tooltip='Only the nearest ones are drawn and highlighted.',Flag=
'Visuals/Zombies/MaxCount'}end do local ad=ac:Section{Name='Alerts',Icon='bomb',
Side=2}local ae=ad:Toggle{Name='Horde Warning',Default=false,Description=
'Labels groups of zombies and notifies you when one appears.',Flag=
'Visuals/Zombies/Horde'}ae:Settings():Slider{Name='Horde Size',Min=3,Max=30,
Default=8,Tooltip='How many zombies close together count as a horde.',Flag=
'Visuals/Zombies/HordeSize'}ad:Toggle{Name='Special Zombie Alert',Default=false,
Description=
[[Notifies you when a Rare, Special, Legacy or Event zombie comes within Max Distance.]]
,Flag='Visuals/Zombies/Special'}end end end function a.i()local aa=a.load'd'
return function(ab)local ac=aa.Window:Tab{Name='Vehicles',Icon='cube'}do local
ad=ac:Section{Name='Vehicle ESP',Icon='cube',Side=1}local ae=ad:Toggle{Name=
'Enabled',Default=false,KeybindName='Vehicle ESP',Description=
[[Draws information over every vehicle in range, cars and boats.]],Flag=
'Visuals/Vehicles/Enabled'}local af=ad:Toggle{Name='Boxes',Default=false,Color=
Color3.fromRGB(180,140,255),Tooltip='A box that turns with the vehicle.',Flag=
'Visuals/Vehicles/Boxes',DependsOn=ae}af:Settings():Segmented{Name='Box Style',
Options={'Full','Corners'},Default='Full',Tooltip=
'The whole box or its corners.',Flag='Visuals/Vehicles/BoxStyle'}ad:Toggle{Name=
'Names',Default=false,Color=Color3.fromRGB(180,140,255),Tooltip=
"The vehicle's name, like Humvee or Speed Boat.",Flag='Visuals/Vehicles/Names',
DependsOn=ae}ad:Toggle{Name='Distance',Default=false,Tooltip=
'Studs from you, under the box.',Flag='Visuals/Vehicles/Distance',DependsOn=ae}
ad:Toggle{Name='Tracers',Default=false,Color=Color3.fromRGB(180,140,255),Tooltip
='A line from the bottom of the screen to each vehicle.',Flag=
'Visuals/Vehicles/Tracers',DependsOn=ae}ad:Toggle{Name='Highlight',Default=false
,Color=Color3.fromRGB(180,140,255),Description=
[[Colors the vehicle through walls. Only the nearest 25 are highlighted: the game draws no more at once.]]
,Flag='Visuals/Vehicles/Highlight',DependsOn=ae}ad:Slider{Name='Max Distance',
Min=100,Max=5000,Default=2000,Suffix=' studs',Tooltip=
'Vehicles farther than this are not drawn.',Flag='Visuals/Vehicles/MaxDistance',
DependsOn=ae}end end end function a.j()local aa=a.load'd'return function(ab)
local ac=aa.Window:Tab{Name='Loot',Icon='search'}do local ad=ac:Section{Name=
'Loot ESP',Icon='search',Side=1}local ae=ad:Toggle{Name='Enabled',Default=false,
KeybindName='Loot ESP',Description='Marks lootable containers and items.',Flag=
'World/Loot/Enabled'}ad:Toggle{Name='Containers',Default=true,Color=Color3.
fromRGB(255,220,90),Tooltip='Furniture you can search.',Flag=
'World/Loot/Containers',DependsOn=ae}ad:Toggle{Name='Items',Default=true,Color=
Color3.fromRGB(120,200,255),Tooltip='Items lying in the world.',Flag=
'World/Loot/Items',DependsOn=ae}ad:Toggle{Name='Show Names',Default=true,Tooltip
='Off: loot shows as a dot only.',Flag='World/Loot/Names',DependsOn=ae}ad:Slider
{Name='Max Distance',Min=25,Max=1000,Default=250,Suffix='st',Tooltip=
'Loot and deployables further away are not marked.',Flag=
'World/Loot/MaxDistance'}end do local ad=ac:Section{Name='Item Filters',Icon=
'layout',Side=2,Collapsible=true,Description=
'Applies to items and the item alert'}ad:Chips{Name='Rarity',Options={'Normal',
'Rare','Special','Legacy','Event'},Default={'Normal','Rare','Special','Legacy',
'Event'},Multi=true,Flag='World/Loot/Rarity',Tooltip=
'The rarity marks the game gives items.'}ad:Chips{Name='Category',Options={
'Weapons','Ammo','Attachments','Medical','Food','Clothing','Other'},Default={
'Weapons','Ammo','Attachments','Medical','Food','Clothing','Other'},Multi=true,
Flag='World/Loot/Category',Tooltip=
"The kind of item, from its type in the game's item data."}end do local ad=ac:
Section{Name='World Objects',Icon='cube',Side=1}ad:Toggle{Name='Deployables',
Default=false,Color=Color3.fromRGB(255,140,90),Description=
'Tents, traps, barricades and storage.',Flag='World/Deployables'}end do local ad
=ac:Section{Name='Alerts',Icon='bomb',Side=2}local ae=ad:Toggle{Name=
'Item Alert',Default=false,Description=
[[Notifies you once when an item that passes the filters comes in range. Works without the ESP.]]
,Flag='World/Loot/Alert'}ad:Slider{Name='Alert Range',Min=25,Max=500,Default=100
,Suffix='st',Tooltip='How close an item must be to notify you.',Flag=
'World/Loot/AlertRange',DependsOn=ae}end end end function a.k()local aa=a.load
'd'return function(ab)local ac,ad=(aa.Window:Tab{Name='Crosshair',Icon='target'}
)do local ae=ac:Section{Name='Crosshair',Icon='target',Side=1}ad=ae:Toggle{Name=
'Enabled',Default=false,Color=Color3.fromRGB(255,255,255),KeybindName=
'Crosshair',Description='Draws your own crosshair on the screen.',Flag=
'Visuals/Crosshair/Enabled'}local af=ad:Settings()af:Segmented{Name='Position',
Options={'Center','Mouse'},Default='Center',Tooltip=
'Screen centre or your mouse.',Flag='Visuals/Crosshair/Position'}af:Toggle{Name=
'Hide Game Crosshair',Default=true,Tooltip=
"Hides the game's own crosshair while yours is on.",Flag=
'Visuals/Crosshair/HideGame'}af:Toggle{Name='Outline',Default=true,Tooltip=
'A dark border for any background.',Flag='Visuals/Crosshair/Outline'}af:Toggle{
Name='Rainbow',Default=false,Tooltip='Cycles colors instead of the swatch.',Flag
='Visuals/Crosshair/Rainbow'}local ag=ae:Segmented{Name='Style',Options={'Cross'
,'Star','Triangle','Circle'},Default='Cross',Tooltip=
'The shape of the crosshair.',Flag='Visuals/Crosshair/Style',DependsOn=ad}ae:
Slider{Name='Length',Min=2,Max=40,Default=8,Suffix='px',Tooltip=
'How long each line is.',Flag='Visuals/Crosshair/Length',DependsOn=ad}ae:Slider{
Name='Gap',Min=0,Max=40,Default=4,Suffix='px',Tooltip=
'Space between the centre and the lines.',Flag='Visuals/Crosshair/Gap',DependsOn
=ad}ae:Slider{Name='Thickness',Min=1,Max=6,Default=2,Suffix='px',Tooltip=
'How thick the lines are.',Flag='Visuals/Crosshair/Thickness',DependsOn=ad}ae:
Toggle{Name='Center Dot',Default=true,Tooltip='A dot in the middle.',Flag=
'Visuals/Crosshair/Dot',DependsOn=ad}ae:Toggle{Name='T Style',Default=false,
Tooltip='Leaves out the top line.',Flag='Visuals/Crosshair/TStyle',DependsOn=ag,
DependsValue='Cross'}end do local ae=ac:Section{Name='Motion',Icon='reset',Side=
2,Collapsible=true}local af=ae:Dropdown{Name='Rotation',Options={'Off',
'Constant','On Shoot','Swing'},Default='Off',Multi=false,Tooltip=
[[Spins all the time, while you shoot, or swings back and forth.]],Flag=
'Visuals/Crosshair/Rotation',DependsOn=ad}ae:Slider{Name='Rotation Speed',Min=10
,Max=720,Default=120,Suffix='\u{b0}/s',Tooltip='How fast it turns.',Flag=
'Visuals/Crosshair/Speed',DependsOn=af,DependsValue={'Constant','On Shoot',
'Swing'}}ae:Toggle{Name='Pulse',Default=false,Tooltip=
'The gap breathes in and out.',Flag='Visuals/Crosshair/Pulse',DependsOn=ad}ae:
Divider{Text='Dynamic',DependsOn=ad}ae:Toggle{Name='Follow Spread',Default=true,
Description="The gap grows with your gun's real spread.",Flag=
'Visuals/Crosshair/Spread',DependsOn=ad}ae:Toggle{Name='Expand When Moving',
Default=false,Tooltip='The gap opens while you walk or run.',Flag=
'Visuals/Crosshair/Moving',DependsOn=ad}ae:Toggle{Name='Kick When Firing',
Default=true,Tooltip='Opens up for a moment while you shoot.',Flag=
'Visuals/Crosshair/Kick',DependsOn=ad}end do local ae=ac:Section{Name=
'Hit Effects',Icon='check',Side=2,Collapsible=true}local af=ae:Toggle{Name=
'Hit Marker',Default=true,Color=Color3.fromRGB(255,70,70),Description=
'Four small marks fly out when a bullet hits someone.',Flag=
'Visuals/Crosshair/HitMarker',DependsOn=ad}ae:Toggle{Name='Flash On Hit',Default
=true,Tooltip='The crosshair takes the hit color for a moment.',Flag=
'Visuals/Crosshair/Flash',DependsOn=af}ae:Slider{Name='Duration',Min=0.1,Max=1,
Default=0.35,Decimals=2,Suffix='s',Tooltip='How long the hit effects last.',Flag
='Visuals/Crosshair/HitTime',DependsOn=af}end end end function a.l()local aa=a.
load'd'return function(ab)local ac=aa.Window:Tab{Name='Shots',Icon='bullet'}do
local ad=ac:Section{Name='Bullet Tracers',Icon='bullet',Side=1}local ae=ad:
Toggle{Name='Enabled',Default=false,Color=Color3.fromRGB(255,255,255),
KeybindName='Bullet Tracers',Description=
'A beam from your gun to where each bullet lands.',Flag='Combat/Tracers/Enabled'
}local af=ae:Settings()af:Segmented{Name='Origin',Options={'Gun','Camera'},
Default='Gun',Tooltip='Where the tracer starts.',Flag='Combat/Tracers/Origin'}af
:Toggle{Name='Hit Only',Default=false,Tooltip='Only shots that hit someone.',
Flag='Combat/Tracers/HitOnly'}af:Toggle{Name='Hit Color',Default=false,Color=
Color3.fromRGB(255,70,70),Tooltip='Hits use this color instead.',Flag=
'Combat/Tracers/HitColor'}local ag=ad:Dropdown{Name='Style',Options={'Solid',
'Beam','Lightning','Dashed','Comet'},Default='Beam',Multi=false,Tooltip=
[[Solid line, glowing beam, crackling lightning, marching dashes or a flying comet.]]
,Flag='Combat/Tracers/Style',DependsOn=ae}ad:Toggle{Name='Taper',Default=true,
Tooltip='The beam gets thinner toward the gun.',Flag='Combat/Tracers/Taper',
DependsOn=ag,DependsValue='Beam'}ad:Slider{Name='Comet Speed',Min=50,Max=1500,
Default=500,Suffix=' st/s',Tooltip='How fast the comet flies.',Flag=
'Combat/Tracers/Speed',DependsOn=ag,DependsValue='Comet'}ad:Slider{Name=
'Dash Speed',Min=50,Max=1500,Default=500,Suffix=' st/s',Tooltip=
'How fast the dashes march.',Flag='Combat/Tracers/DashSpeed',DependsOn=ag,
DependsValue='Dashed'}ad:Slider{Name='Thickness',Min=1,Max=5,Default=2,Suffix=
'px',Tooltip='How thick the tracer is.',Flag='Combat/Tracers/Thickness',
DependsOn=ae}ad:Slider{Name='Lifetime',Min=0.1,Max=5,Default=1.5,Decimals=1,
Suffix='s',Tooltip='How long a tracer stays.',Flag='Combat/Tracers/Lifetime',
DependsOn=ae}ad:Slider{Name='Fade',Min=0,Max=2,Default=0.5,Decimals=1,Suffix='s'
,Tooltip='How long it takes to fade out at the end.',Flag='Combat/Tracers/Fade',
DependsOn=ae}local ah=ad:Toggle{Name='Impact Marker',Default=false,Tooltip=
'Marks the spot where the bullet landed.',Flag='Combat/Tracers/Impact',DependsOn
=ae}ad:Slider{Name='Marker Size',Min=2,Max=20,Default=6,Suffix='px',Tooltip=
'Size of the impact mark.',Flag='Combat/Tracers/ImpactSize',DependsOn=ah}end do
local ad=ac:Section{Name='Notifications',Icon='check',Side=2}ad:Toggle{Name=
'Hit Notifications',Default=false,Description=
[[Who you hit, the damage, their estimated health left and the distance.]],Flag=
'Combat/Visuals/HitNotify'}ad:Toggle{Name='Rejected Shots',Default=true,
Description=
[[Tells you when a hit on a player got no answer from the server, so you know it did not count.]]
,Flag='Combat/Visuals/RejectNotify'}end end end function a.m()local aa=a.load'd'
return function(ab)local ac=aa.Window:Tab{Name='World',Icon='globe'}do local ad=
ac:Section{Name='Environment',Icon='globe',Side=1}ad:Toggle{Name='Fullbright',
Default=false,Description='Removes darkness from the world.',Flag=
'World/Fullbright'}ad:Toggle{Name='No Fog',Default=false,Description=
'Clears the haze and distance fog.',Flag='World/NoFog'}ad:Toggle{Name=
'No Shadows',Default=false,Tooltip='Turns off shadows everywhere.',Flag=
'World/NoShadows'}ad:Toggle{Name='No Clouds',Default=false,Tooltip=
'Removes the clouds from the sky.',Flag='World/NoClouds'}local ae=ad:Toggle{Name
='Custom Time',Default=false,Description=
'Lights the world as it would be at this hour.',Flag='World/CustomTime'}ad:
Slider{Name='Time of Day',Min=0,Max=24,Default=12,Decimals=1,Suffix='h',Tooltip=
'0 and 24 are midnight, 12 is noon.',Flag='World/TimeOfDay',DependsOn=ae}end do
local ad=ac:Section{Name='Color',Icon='smile',Side=2,Collapsible=true}ad:Toggle{
Name='Sky Tint',Default=false,Color=Color3.fromRGB(120,170,255),Description=
'Tints the sky and haze.',Flag='World/SkyColor',LockedWhen='World/NoFog',
LockedReason='Needs fog: turn off No Fog first'}ad:Slider{Name='Saturation',Min=
-1,Max=1,Default=0,Decimals=2,Tooltip=
"Added to the game's own saturation. -1 is grey, 1 is vivid.",Flag=
'World/Saturation'}end do local ad=ac:Section{Name='Camera',Icon='target',Side=2
}local ae=ad:Toggle{Name='Field of View',Default=false,Description=
[[Replaces the game's FoV setting, aiming still zooms from it.]],Flag=
'World/FOV/Enabled'}ad:Slider{Name='FoV',Min=60,Max=120,Default=90,Suffix=
'\u{b0}',Tooltip='Your field of view when not aiming.',Flag='World/FOV/Amount',
DependsOn=ae}ad:Toggle{Name='Zoom',Default=false,Keybind=false,KeybindMode=
'Hold',KeybindName='Zoom',Description=
[[Zooms the view in. Click the box beside it to give it a key: it zooms while you hold the key. Right click the box to make the key switch it on and off instead.]]
,Flag='World/Zoom/Enabled'}ad:Slider{Name='Zoom Level',Min=1.5,Max=10,Default=3,
Decimals=1,Suffix='x',Tooltip=
[[How much closer things look. 3x shows a third as much of the view.]],Flag=
'World/Zoom/Amount'}ad:Toggle{Name='Third Person Lock',Default=false,KeybindName
='Third Person',Description=
[[Keeps the camera out of first person, aiming included. Scopes still zoom in.]]
,Flag='Misc/ThirdPerson',Tooltip=
[[The game still reports that you are out of first person, which Hardcore servers may notice.]]
}ad:Toggle{Name='No Camera Shake',Default=false,Description=
[[Removes the flinch from nearby shots and the jump and landing bob.]],Flag=
'World/NoShake'}end do local ad=ac:Section{Name='Effects',Icon='layout',Side=1,
Description="Turn off the game's screen effects"}ad:Toggle{Name='No Blur',
Default=false,Description='Removes the damage, menu and radial menu blur.',Flag=
'World/NoBlur'}ad:Toggle{Name='No Bloom',Default=false,Tooltip=
'Removes the glow around bright lights.',Flag='World/NoBloom'}ad:Toggle{Name=
'No Sun Rays',Default=false,Tooltip='Removes the rays from the sun.',Flag=
'World/NoSunRays'}ad:Toggle{Name='No Water Blur',Default=false,Tooltip=
'Removes the blur and tint when your camera is under water.',Flag=
'World/NoWater'}end end end function a.n()local aa,ab,ac={},game:GetService
'Players',game:GetService'UserInputService'local ad,ae=ab.LocalPlayer,function(
ad,ae,af,ag)for ah,ai in ad do if not ai(ae,af,ag)then return false end end
return true end function aa.IsVisible(af,ag,ah)local ai,aj=workspace.
CurrentCamera.CFrame.Position,RaycastParams.new()aj.FilterType=Enum.
RaycastFilterType.Exclude aj.FilterDescendantsInstances={ad.Character}local ak=
workspace:Raycast(ai,ah.Position-ai,aj)return ak==nil or ak.Instance:
IsDescendantOf(ag)end local af,ag=500,{'HumanoidRootPart'}function aa.GetClosest
(ah)local ai,aj,ak,al,am,an,ao,ap,aq=ah.Radius,ah.Filters,ah.FOV,ah.Parts or ag,
workspace.CurrentCamera,ac:GetMouseLocation(),(math.huge)local ar,as,at=ak or am
.ViewportSize.Magnitude/2,ai or af,ad.Character local au=at and at:
FindFirstChild'HumanoidRootPart'if not au then return nil,nil,nil end local av=
function(av)local aw=(av.Position-au.Position).Magnitude if ai and aw>ai then
return nil end local ax,ay=am:WorldToViewportPoint(av.Position)if not ay then
return nil end local az=(an-Vector2.new(ax.X,ax.Y)).Magnitude if ak and az>=ak
then return nil end return{Part=av,Mouse=az,World=aw}end local aw=function(aw)
local ax={}for ay,az in al do local aA=aw:FindFirstChild(az)if aA and aA:IsA
'BasePart'then local aB=av(aA)if aB then table.insert(ax,aB)end if not ah.
ClosestPart then break end end end table.sort(ax,function(ay,az)return ay.Mouse<
az.Mouse end)return ax end local ax=function(ax,ay)if not ay then return end for
az,aA in aw(ay)do if not aj or ae(aj,ax,ay,aA.Part)then local aB if ah.Mode==
'Mouse'then aB=aA.Mouse elseif ah.Mode=='Player'then aB=aA.World else aB=aA.
Mouse/ar+aA.World/as end if aB<ao then ap,aq,ao=ay,aA.Part,aB end break end end
end for ay,az in ab:GetPlayers()do if az~=ad then ax(az,az.Character)end end if
ah.Extra then for ay,az in ah.Extra do ax(nil,az)end end return ap,aq,if ap then
ao else nil end function aa.BuildFilters(ah,ai)local aj={}for ak,al in ah do if
ai[ak]then table.insert(aj,al)end end return aj end return aa end function a.o()
local aa,ab=a.load'd',a.load'n'local ac,ad,ae=aa.Flags,require(game:GetService
'ReplicatedFirst'.Framework),{'Abstracts','Classes','Configs','Entities',
'Interface','Libraries'}local af,ag=function(af)return setmetatable({},{__index=
function(ag,ah)local ai=ad.require(af,ah)rawset(ag,ah,ai)return ai end})end,{
Framework=ad,SpectateTarget=nil,SpectatePosition=nil,RealView=nil}for ah,ai in
ae do ag[ai]=af(ai)end ag.Checks={['Visible Only']=function(ah,ai,aj)return ab.
IsVisible(ah,ai,aj)end,['Team Check']=function(ah,ai)return not ag.Interface.
PlayerList:IsSquadCharacter(ai)end}local ah,ai=function()local ah=workspace:
FindFirstChild'Zombies'return ah and ah:GetChildren()or{}end,{'Head',
'UpperTorso','LowerTorso','LeftUpperArm','LeftLowerArm','LeftHand',
'RightUpperArm','RightLowerArm','RightHand','LeftUpperLeg','LeftLowerLeg',
'LeftFoot','RightUpperLeg','RightLowerLeg','RightFoot'}local aj={Head={Parts={
'Head','HumanoidRootPart'}},Torso={Parts={'UpperTorso','HumanoidRootPart'}},
Closest={Parts=ai,ClosestPart=true}}function ag.GetTarget()local ak,al=ac[
'Combat/Silent/FOV/Enabled'].Value and ac['Combat/Silent/FOV/Radius'].Value or
nil,ac['Combat/Selection/Checks'].Value local am,an,ao=ab.BuildFilters(ag.Checks
,al),al['Include Zombies']and ah()or nil,ac['Combat/Selection/Target'].Value
local ap,aq=if ao=='Near Crosshair'then'Mouse'elseif ao=='Nearest'then'Player'
else'Both',aj[ac['Combat/Silent/Part'].Value]or aj.Head local ar,as=ab.
GetClosest{Radius=ac['Combat/Selection/Distance'].Value,Filters=am,FOV=ak,Extra=
an,Mode=ap,Parts=aq.Parts,ClosestPart=aq.ClosestPart}return ar,as end return(ag)
end function a.p()local aa,ab=a.load'd',a.load'o'return function(ac)local ad=aa.
Window:Tab{Name='Movement',Icon='globe'}do local ae=ad:Section{Name='Spectate',
Icon='user',Side=2}ae:PlayerList{Name='Players',Actions={'Spectate'},Momentary={
'Spectate'},Callback=function(af)if ab.SpectateTarget then ab.SpectateTarget=af
return end aa.Window:Dialog{Title='Spectate',Text=
[[Spectating loads the map around the other player while your own character stays where it is. This can cause lag, missing or late rendering and brief frame drops, especially when they are far away. Press Stop Spectating to bring your view back.]]
,Confirm='Continue',Cancel='Cancel',Callback=function(ag)if ag then ab.
SpectateTarget=af end end}end}ae:Segmented{Name='View',Options={'Third Person',
'First Person'},Default='Third Person',Tooltip=
'Watch from behind them or through their eyes.',Flag='Misc/Spectate/View'}ae:
Slider{Name='Distance',Min=4,Max=40,Default=12,Suffix='st',Tooltip=
'How far behind them the camera sits.',Flag='Misc/Spectate/Distance',DependsOn=
'Misc/Spectate/View',DependsValue='Third Person'}ae:Button{Name=
'Stop Spectating',Callback=function()ab.SpectateTarget=nil end}end do local ae=
ad:Section{Name='Float',Icon='globe',Side=1}local af=ae:Toggle{Name='Float',
Default=false,Keybind=false,KeybindName='Float',Description=
[[Slowly rises into the sky while on. You can still steer. The server may notice you flying.]]
,Flag='Misc/Float/Enabled'}ae:Slider{Name='Rise Speed',Min=1,Max=30,Default=4,
Suffix=' st/s',Tooltip='How fast you go up.',Flag='Misc/Float/Speed',DependsOn=
af}local ag=ae:Toggle{Name='Slow Fall',Default=true,Description=
[[After you turn Float off, you come down gently instead of dropping. Normal falls are not affected.]]
,Flag='Misc/Float/SlowFall'}ae:Slider{Name='Fall Speed',Min=2,Max=40,Default=8,
Suffix=' st/s',Tooltip='The fastest you fall while Slow Fall is on.',Flag=
'Misc/Float/FallSpeed',DependsOn=ag}end do local ae=ad:Section{Name='Spin Bot',
Icon='reset',Side=1}local af=ae:Toggle{Name='Spin Bot',Default=false,Keybind=
false,KeybindName='Spin Bot',Description=
[[Spins your character on the spot. Other players see it, you do not. Mostly for show, and the server may notice.]]
,Flag='Misc/Spin/Enabled'}ae:Slider{Name='Speed',Min=60,Max=3600,Default=720,
Suffix=' deg/s',Tooltip='How fast it turns. 360 is one turn a second.',Flag=
'Misc/Spin/Speed',DependsOn=af}end do local ae,af=ad:Section{Name='Teleport',
Icon='globe',Side=2,Description='Kills you, then takes you to the player'},false
ae:PlayerList{Name='Teleport Players',NoSave=true,Actions={'Teleport'},Momentary
={'Teleport'},Callback=function(ag)local ah=function()if ab.Teleport then ab.
Teleport.Visit(ag)end end if af then ah()return end aa.Window:Dialog{Title=
'Teleport',Text=
[[To get you there, this kills you first (it keeps trying until the fall counts), and you lose what you carry. Once you have respawned you are taken to where the player is. Respawn yourself if you are not on Fast Respawn.]]
,Confirm='Kill And Teleport',Cancel='Cancel',Callback=function(ai)if ai then af=
true ah()end end}end}end do local ae=ad:Section{Name='Respawn',Icon='reset',Side
=1}local af=ae:Toggle{Name='Fast Respawn',Default=false,Description=
[[Skips the death screen: after a short look at your body you respawn on your own.]]
,Flag='Misc/FastRespawn'}af:Settings():Slider{Name='Death Camera',Min=0,Max=5,
Default=1.5,Decimals=1,Suffix=' s',Tooltip=
[[How long the camera stays on your body before you respawn. The game's own is 10 seconds.]]
,Flag='Misc/FastRespawn/Delay'}ae:Toggle{Name='Respawn Teleport',Default=false,
Description=
[[After you die and respawn, moves you back to where you died. The server may refuse a jump that far.]]
,Flag='Misc/Respawn/Enabled'}ae:Button{Name='Teleport To Death Point',Callback=
function()if ab.Teleport then ab.Teleport.Death()end end}ae:Dropdown{Name=
'Kill Method',Options={'Fall','Void'},Default='Fall',Multi=false,Tooltip=
[[Fall: thrown up and dropped. Void: sent under the map to be destroyed. Void is a guess: if the server does not notice, you can be left without a body and have to rejoin.]]
,Flag='Misc/Kill/Method'}ae:Slider{Name='Fall Height',Min=100,Max=1500,Default=
300,Suffix=' st',Tooltip=
[[How high you are thrown. A smaller jump is less likely to be rubberbanded, a bigger fall hurts more.]]
,Flag='Misc/Kill/Height',DependsOn='Misc/Kill/Method',DependsValue='Fall'}ae:
Button{Name='Force Kill',Tooltip=
[[Throws you far up and lets you fall, trying again when the server puts you back. The game has no way to die on request.]]
,Callback=function()aa.Window:Dialog{Title='Force Kill',Text=
[[You will be thrown into the air and fall, again and again (up to 10 times) until it counts and you die. You lose what you carry. Turn Float off first, and get out of any vehicle.]]
,Confirm='Kill Me',Cancel='Cancel',Callback=function(ag)if ag and ab.Teleport
then ab.Teleport.Kill()end end}end}end end end function a.q()local aa,ab=a.load
'd',a.load'o'return function(ac)local ad=aa.Window:Tab{Name='Driving',Icon=
'wrench'}do local ae=ad:Section{Name='Fly',Icon='globe',Side=1,Description=
"Only from the driver's seat"}local af=ae:Toggle{Name='Vehicle Fly',Default=
false,Keybind=false,KeybindName='Vehicle Fly',Description=
[[W and S fly where you look, A and D sideways, Space up, Left Control down. The server may notice a flying vehicle.]]
,Flag='Misc/Vehicle/Fly/Enabled'}ae:Slider{Name='Fly Speed',Min=10,Max=300,
Default=80,Suffix=' st/s',Tooltip='How fast the vehicle flies.',Flag=
'Misc/Vehicle/Fly/Speed',DependsOn=af}ae:Toggle{Name='Safe Flight',Default=true,
Tooltip=
[[Speeds up and slows down smoothly, stops in front of walls and the ground instead of hitting them, turns gently and lands softly when you turn fly off. Hard impacts and sudden stops are what wreck a vehicle.]]
,Flag='Misc/Vehicle/Fly/Safe',DependsOn=af}end do local ae=ad:Section{Name=
'Handling',Icon='gear',Side=2}ae:Slider{Name='Top Speed',Min=0.5,Max=5,Default=1
,Decimals=1,Suffix='x',Description=
[[Multiplies the top speed, forwards and in reverse. The server may notice speeds the vehicle cannot reach.]]
,Flag='Misc/Vehicle/Speed'}ae:Slider{Name='Acceleration',Min=0.5,Max=5,Default=1
,Decimals=1,Suffix='x',Tooltip=
[[Motor strength: how fast it gets up to speed and climbs hills.]],Flag=
'Misc/Vehicle/Torque'}ae:Slider{Name='Grip',Min=0.5,Max=3,Default=1,Decimals=1,
Suffix='x',Tooltip='Tyre friction. Higher slides less in turns.',Flag=
'Misc/Vehicle/Grip'}ae:Toggle{Name='All Terrain',Default=false,Tooltip=
'Sand, mud and grass drive like a road.',Flag='Misc/Vehicle/AllTerrain'}ae:
Toggle{Name='Full Steering',Default=false,Tooltip=
'Keeps the full turning angle at high speed.',Flag='Misc/Vehicle/FullSteering'}
end do local ae=ad:Section{Name='Utility',Icon='reset',Side=1}ae:Toggle{Name=
'Keep Upright',Default=false,Description=
'Turns the vehicle back onto its wheels when it tips over.',Flag=
'Misc/Vehicle/Upright'}ae:Toggle{Name='Always Drivable',Default=false,
Description=
[[Keeps the throttle working when the server says the vehicle can't drive, most likely no fuel or a broken engine. The server may notice.]]
,Flag='Misc/Vehicle/AlwaysDrivable'}ae:Button{Name='Flip Upright',Callback=
function()if ab.Vehicle then ab.Vehicle.FlipUpright()end end}end end end
function a.r()local aa,ab=a.load'd',a.load'o'return function(ac)local ad=aa.
Window:Tab{Name='Inventory',Icon='search'}do local ae=ad:Section{Name='Interact'
,Icon='key',Side=1}ae:Toggle{Name='Instant Interact',Default=false,Tooltip=
'No hold time on interaction prompts.',Flag='Misc/InstantUse'}local af=ae:Toggle
{Name='Long Interact',Default=false,Description=
[[Interact from further away. The server may still refuse a distance it does not allow.]]
,Flag='Misc/Interact/Long'}ae:Slider{Name='Reach',Min=10,Max=40,Default=20,
Suffix='st',Tooltip='How far away you can interact.',Flag='Misc/Interact/Reach',
DependsOn=af}ae:Toggle{Name='Interact Through Walls',Default=false,Tooltip=
'Prompts stay available behind walls.',Flag='Misc/Interact/Walls'}ae:Toggle{Name
='No Inventory Blur',Default=false,Tooltip=
'Keeps the world sharp behind the inventory.',Flag='Misc/Interact/NoBlur'}end do
local ae=ad:Section{Name='Auto Consume',Icon='check',Side=2}local af=ae:Toggle{
Name='Enabled',Default=false,KeybindName='Auto Consume',Description=
'Eats, drinks and heals for you when a bar drops low enough.',Flag=
'Misc/Consume/Enabled'}af:Settings():Toggle{Name='Notify On Use',Default=true,
Tooltip='A notification each time something is used.',Flag='Misc/Consume/Notify'
}ae:Slider{Name='Drink Below',Min=5,Max=95,Default=40,Suffix='%',Tooltip=
'Drinks when hydration drops under this.',Flag='Misc/Consume/Drink',DependsOn=af
}ae:Slider{Name='Eat Below',Min=5,Max=95,Default=40,Suffix='%',Tooltip=
'Eats when energy drops under this.',Flag='Misc/Consume/Eat',DependsOn=af}ae:
Slider{Name='Heal Below',Min=5,Max=95,Default=50,Suffix='%',Tooltip=
'Heals when health drops under this.',Flag='Misc/Consume/Heal',DependsOn=af}ae:
Toggle{Name='Use Medical Too',Default=false,Description=
[[Heals with bandages and medical items, not only food and drink.]],Flag=
'Misc/Consume/Medical',DependsOn=af}end do local ae=ad:Section{Name='Actions',
Icon='reset',Side=2}ae:Button{Name='Drop Everything',Confirm='Drop all items?',
Callback=function()ab.Inventory.DumpAll()end}end end end function a.s()local aa,
ab=a.load'd',a.load'o'return function(ac)local ad=aa.Window:Tab{Name='Utility',
Icon='wrench'}do local ae=ad:Section{Name='Session',Icon='gear',Side=1}ae:Toggle
{Name='Anti AFK',Default=false,Description=
'Stops Roblox kicking you after 20 minutes idle.',Flag='Misc/AntiAFK'}ae:Toggle{
Name='Join Alerts',Default=false,Tooltip=
'A notification when someone joins or leaves.',Flag='Misc/JoinAlerts'}local af=
ae:Toggle{Name='Staff Alert',Default=true,Description=
[[A notification when a moderator, administrator, developer or tester is in your server, with their rank.]]
,Flag='Misc/Staff/Alert',Callback=function(af)if af and ab.StaffCheck then ab.
StaffCheck()end end}af:Settings():Toggle{Name='Leave Server',Default=false,
Tooltip='Leaves the game as soon as one is found. Testers count too.',Flag=
'Misc/Staff/Leave'}local ag=ae:Toggle{Name='Nearby Player Alert',Default=true,
Description=
[[A notification when a player comes within range. Squad mates are left out.]],
Flag='Misc/NearbyPlayer'}ag:Settings():Slider{Name='Range',Min=20,Max=500,
Default=120,Suffix=' st',Tooltip='How close a player has to get.',Flag=
'Misc/NearbyPlayer/Range'}local ah=ae:Toggle{Name='Low Health Alert',Default=
true,Description='A notification when your health drops under the set share.',
Flag='Misc/LowHealth'}ah:Settings():Slider{Name='Threshold',Min=5,Max=80,Default
=35,Suffix='%',Tooltip='The share of full health.',Flag=
'Misc/LowHealth/Threshold'}end do local ae=ad:Section{Name='Staff',Icon='user',
Side=2,Description=
[[Moderators, administrators, developers and testers in this server]]}ab.
StaffList=ae:PlayerList{Name='Staff',Actions={},Search=false,Height=124,Empty=
'No staff in the server',NoSave=true,Filter=function(af)return ab.StaffRanks~=
nil and ab.StaffRanks[af]~=nil end,TagColors={Contractor=Color3.fromRGB(120,170,
220),Tester=Color3.fromRGB(120,170,220),Moderator=Color3.fromRGB(240,170,80),[
'Senior Moderator']=Color3.fromRGB(240,170,80),Administrator=Color3.fromRGB(230,
88,88),['Chief Administrator']=Color3.fromRGB(230,88,88),Developer=Color3.
fromRGB(230,88,88)}}end do local ae=ad:Section{Name='Watermark',Icon='layout',
Side=2,Description="Live numbers at the end of the menu's watermark"}ae:Toggle{
Name='Frame Rate',Default=false,Tooltip=
'Frames per second, averaged over half a second.',Flag='Misc/FrameRate'}ae:
Toggle{Name='Ping',Default=false,Tooltip='Round trip time to the server.',Flag=
'Misc/Ping'}end end end function a.t()local aa,ab={Threads={},Drawings={},
Connections={}},a.load'd'function aa.NewThread(ac,...)local ad=task.spawn(ac,...
)table.insert(aa.Threads,ad)return ad end function aa.Drawing(ac,ad)local ae=
Drawing.new(ac)for af,ag in ad do ae[af]=ag end table.insert(aa.Drawings,ae)
return ae end function aa.Connection(ac)table.insert(aa.Connections,ac)return ac
end function aa.Cleanup()for ac,ad in aa.Threads do if coroutine.status(ad)~=
'dead'then task.cancel(ad)end end for ac,ad in aa.Connections do ad:Disconnect()
end for ac,ad in aa.Drawings do pcall(function()ad:Remove()end)end table.clear(
aa.Threads)table.clear(aa.Drawings)table.clear(aa.Connections)end ab.OnCleanup(
function()aa.Cleanup()end)return aa end function a.u()local aa,ab,ac={},16,1e-4
function aa.Solve(ad,ae,af,ag,ah,ai)if ag<=0 then return nil,nil,nil end local
aj,ak=ai or 5,ae-ad local al=ak.Magnitude/ag for am=1,ab do local an=ak+(if af
then af(al)else Vector3.zero)-ah*al^2 local ao=math.min(an.Magnitude/ag,aj)local
ap=math.abs(ao-al)<ac al=ao if ap then break end end local am=ak+(if af then af(
al)else Vector3.zero)-ah*al^2 if am.Magnitude<1e-3 then return nil,nil,nil end
return am.Unit,al,ad+am end function aa.Position(ad,ae,af,ag,ah)return ad+ae*af*
ah+ag*ah^2 end return aa end function a.v()local aa,ab,ac,ad,ae={},setmetatable(
{},{__mode='k'}),150,0.08,0.25 function aa.Record(af,ag)local ah,ai=os.clock(),
ab[af]if not ai then ab[af]={Position=ag,Time=ah,Velocity=Vector3.zero}return
end local aj=ah-ai.Time if aj<=0 then return end local ak=(ag-ai.Position)/aj if
ak.Magnitude>ac then ak=Vector3.zero ai.Velocity=Vector3.zero end local al=1-
math.exp(-aj/ad)ai.Velocity=ai.Velocity:Lerp(ak,al)ai.Position,ai.Time=ag,ah end
function aa.GetVelocity(af)local ag=ab[af]if not ag or os.clock()-ag.Time>ae
then return Vector3.zero end return ag.Velocity end return aa end function a.w()
local aa,ab,ac,ad,ae,af,ag,ah,ai=game:GetService'Players',game:GetService
'RunService',game:GetService'GuiService',a.load'd',a.load't',a.load'n',a.load'u'
,a.load'v',a.load'o'local aj,ak,al,am,an,ao,ap=ad.Flags,aa.LocalPlayer,Color3.
new(0,0,0),Color3.new(1,1,1),math.rad(80),9,DrawingImmediate local aq=(ap and ap
.Fonts)or Drawing.Fonts or{}local ar,as,at,au=aq.Plex or aq.UI or 2,14,3,{'Head'
,'UpperTorso','LowerTorso','LeftUpperArm','LeftLowerArm','LeftHand',
'RightUpperArm','RightLowerArm','RightHand','LeftUpperLeg','LeftLowerLeg',
'LeftFoot','RightUpperLeg','RightLowerLeg','RightFoot'}local av={Head={Parts={
'Head','HumanoidRootPart'}},Torso={Parts={'UpperTorso','HumanoidRootPart'}},
Closest={Parts=au,ClosestPart=true}}return function(aw)local ax,ay,az=(ai.
Libraries.Cameras)local aA,aB,aC,aD=function()local aA=ax:GetCamera'Character'if
not aA or ax:GetCurrent()~=aA then return nil,nil end local aB=aA.Step if aB~=az
then az,ay=aB,nil for aC,aD in debug.getupvalues(aB)do if type(aD)=='table'and
type(rawget(aD,'Pitch'))=='number'and type(rawget(aD,'Yaw'))=='number'then ay=aD
break end end if not ay then warn
'[ModzAR2] camera aim: could not find the camera angles'end end return aA,ay
end,function()local aA=ai.Classes.Players.get()return aA and aA.Character end,
function(aA)local aB=aA:FindFirstChildOfClass'Humanoid'return aA.Parent~=nil and
(not aB or aB.Health>0)end,function(aA)local aB,aC,aD,aE=aj[
'Combat/Selection/Checks'].Value,aj['Combat/Selection/Target'].Value,av[aj[
'Combat/Silent/Part'].Value]or av.Head,workspace:FindFirstChild'Zombies'return
af.GetClosest{Radius=aj['Combat/Selection/Distance'].Value,Filters=af.
BuildFilters(ai.Checks,aB),FOV=aA or aj['Combat/Aim/FOV'].Value,Extra=if aB[
'Include Zombies']and aE then aE:GetChildren()else nil,Mode=if aC==
'Near Crosshair'then'Mouse'elseif aC=='Nearest'then'Player'else'Both',Parts=aD.
Parts,ClosestPart=aD.ClosestPart}end local aE,aF=function(aE,aF)if not aE or not
aF or aF.Parent~=aE or not aC(aE)then return false end local aG=aa:
GetPlayerFromCharacter(aE)if aG and aG.Character~=aE then return false end local
aH=ak.Character and ak.Character:FindFirstChild'HumanoidRootPart'if not aH or(aF
.Position-aH.Position).Magnitude>aj['Combat/Selection/Distance'].Value then
return false end local aI,aJ=workspace.CurrentCamera:WorldToViewportPoint(aF.
Position)if not aJ then return false end for aK,aL in af.BuildFilters(ai.Checks,
aj['Combat/Selection/Checks'].Value)do if not aL(aG,aE,aF)then return false end
end return true end,function(aE,aF)local aG,aH=ah.GetVelocity(aE),aE:
FindFirstChild'HumanoidRootPart'local aI=Vector3.new(aG.X,0,aG.Z)if not aH then
return function(aJ)return aG*aJ end end local aJ=RaycastParams.new()aJ.
FilterType=Enum.RaycastFilterType.Exclude aJ.FilterDescendantsInstances={aE,aF,
workspace:FindFirstChild'Effects',workspace:FindFirstChild'Characters',workspace
:FindFirstChild'Zombies'}local aK=workspace:Raycast(aH.Position,Vector3.new(0,-
300,0),aJ)local aL=if aK then aH.Position.Y-aK.Position.Y else math.huge if aL<
4.5 and aG.Y<20 then return function(aM)return aI*aM end end local aM,aN=
workspace.Gravity,if aK then-(aL-3)else-math.huge return function(aO)local aP=aG
.Y*aO-0.5*aM*aO^2 return aI*aO+Vector3.new(0,math.max(aP,aN),0)end end local aG,
aH,aI=function(aG,aH,aI,aJ)local aK,aL=aJ.Position,aG and aG.EquippedItem if not
aL or aL.Type~='Firearm'or not aL.FireConfig then return aK end local aM,aN=aj[
'Combat/Silent/Prediction'].Value,aj['Combat/Silent/Drop'].Value if not aM and
not aN then return aK end local aO if aH and aH.FirstPerson then aO=aH.Instance.
CFrame.Position else local aP=aG.Animator and aG.Animator.BodyParts and aG.
Animator.BodyParts.Head if not aP then return aK end aO=aP.CFrame*Vector3.new(0,
0,0.45)end local aP=ai.Configs.Globals local aQ,aR,aS=(aL.FireConfig.
MuzzleVelocity or 0)*aP.MuzzleVelocityMod,if aM then aF(aI,aG.Instance)else nil,
if aN then Vector3.new(0,aP.ProjectileGravity,0)else Vector3.zero local aT,aU,aV
=ag.Solve(aO,aK,aR,aQ,aS)return aV or aK end ab:BindToRenderStep('ModzAR2 Aim'
,ao,function(aJ)if not aj['Combat/Aim/Enabled'].Value then aH,aI=nil,nil return
end local aK,aL,aM=aB(),aA()if not aK or not aL or not aM or not aL.Enabled or
ai.SpectateTarget or ac.MenuIsOpen then aH,aI=nil,nil return end if not(aj[
'Combat/Aim/Sticky'].Value and aE(aH,aI))then aH,aI=aD()end if not aH then
return end local aN=aL.Instance.CFrame local aO=aG(aK,aL,aH,aI)-aN.Position if
aO.Magnitude<0.5 then return end aO=aO.Unit local aP=aN.LookVector local aQ,aR,
aS=(math.atan2(-aO.X,-aO.Z)-math.atan2(-aP.X,-aP.Z)+math.pi)%(math.pi*2)-math.pi
,math.asin(math.clamp(aO.Y,-1,1))-math.asin(math.clamp(aP.Y,-1,1)),math.clamp((1
-aj['Combat/Aim/Smoothness'].Value/100)^2,0.005,1)local aU=1-(1-aS)^(math.max(aJ
,0)*60)aM.Yaw+=aQ*aU aM.Pitch=math.clamp(aM.Pitch+aR*aU,-an,an)end)ad.OnCleanup(
function()pcall(ab.UnbindFromRenderStep,ab,'ModzAR2 Aim')end)local aJ,aK,aL,aM
=false local aN,aO=function(aN)if aJ then aJ=false if aN and aN.Actions then
task.spawn(pcall,aN.Actions.UseItem,aN,'End')end end end,function(aN)local aO,aP
,aQ,aR=workspace.CurrentCamera.CFrame,aj['Combat/Selection/Distance'].Value,aj[
'Combat/Selection/Checks'].Value,workspace:FindFirstChild'Characters'local aS,aU
,aV=aQ['Include Zombies']and workspace:FindFirstChild'Zombies'or nil,
RaycastParams.new(),{}if aj['Combat/Trigger/Visible'].Value then aU.FilterType=
Enum.RaycastFilterType.Exclude table.insert(aV,aN.Instance)table.insert(aV,
workspace:FindFirstChild'Effects')else aU.FilterType=Enum.RaycastFilterType.
Include table.insert(aV,aR)table.insert(aV,aS)end aU.FilterDescendantsInstances=
aV local aW=workspace:Raycast(aO.Position,aO.LookVector*aP,aU)if not aW then
return nil end local aX=aW.Instance while aX and aX.Parent~=aR and(not aS or aX.
Parent~=aS)do aX=aX.Parent end if not aX or aX==aN.Instance or not aX:IsA'Model'
or not aC(aX)then return nil end local aY=aa:GetPlayerFromCharacter(aX)if aX.
Parent==aR and(not aY or aY==ak)then return nil end local aZ=aW.Instance for a_,
a0 in ai.Checks do if aQ[a_]and a_~='Visible Only'and not a0(aY,aX,aZ)then
return nil end end return aX end local aP=function()local aP=aB()local aQ,aR,aS=
aP and aP.EquippedItem,aj['Combat/Trigger/Enabled'].Value,aj[
'Combat/Auto/Enabled'].Value if not(aR or aS)or not aP or not aP.Actions or not
aQ or aQ.Type~='Firearm'or aQ.Reloading or ai.SpectateTarget or ac.MenuIsOpen
then aK,aL=nil,nil aN(aP)return end if aM~=aQ then aN(aP)aM=aQ end local aU,aV=
os.clock(),false if aR and aO(aP)then aK=aK or aU aV=aU-aK>=aj[
'Combat/Trigger/Delay'].Value/1000 else aK=nil end if aS and(not aj[
'Combat/Auto/NeedsAim'].Value or aj['Combat/Silent/Enabled'].Value or aj[
'Combat/Aim/Enabled'].Value)and aD(aj['Combat/Auto/FOV'].Value)then aL=aL or aU
aV=aV or aU-aL>=aj['Combat/Auto/Delay'].Value/1000 else aL=nil end if not aV
then if not aK and not aL then aN(aP)end return end if aJ then if aQ.FireMode~=
'Automatic'then aN(aP)end return end if aP.UseItemInput or workspace:
GetServerTimeNow()<(aQ.NextShotValid or 0)then return end aJ=true task.spawn(
pcall,aP.Actions.UseItem,aP,'Begin')end ad.OnCleanup(function()aN(aB())end)local
aQ,aR={},0 local aS,aU=function(aS,aU,aV,aW,aX,aY,aZ,a_,a0,a1)aR+=1 local a2=aQ[
aR]if not a2 then a2={}aQ[aR]=a2 end a2[1],a2[2],a2[3],a2[4],a2[5]=aS,aU,aV,aW,
aX a2[6],a2[7],a2[8],a2[9],a2[10]=aY,aZ,a_,a0,a1 end,{Circle=6,FilledCircle=5,
Rectangle=6,OutlinedText=9}if ap then local aV=ap.GetPaint(at):Connect(function(
)for aV=1,aR do local aW=aQ[aV]local aX=aW[1]ap[aX](table.unpack(aW,2,aU[aX]+1))
end end)ad.OnCleanup(function()aR=0 pcall(function()aV:Disconnect()end)end)else
warn
[[[ModzAR2] aim: this executor has no DrawingImmediate, the target indicators will not show]]
end local aV=function(aV,aW,aX,aY)local aZ,a_=aW:GetBoundingBox()local a0,a1,a2,
a3,a4=a_/2,math.huge,math.huge,-math.huge,-math.huge for a5=-1,1,2 do for a6=-1,
1,2 do for a7=-1,1,2 do local a8=aV:WorldToViewportPoint(aZ*(a0*Vector3.new(a5,
a6,a7)))if a8.Z<=0 then return end a1,a2=math.min(a1,a8.X),math.min(a2,a8.Y)a3,
a4=math.max(a3,a8.X),math.max(a4,a8.Y)end end end local a5,a6=Vector2.new(a1,a2)
,Vector2.new(a3-a1,a4-a2)aS('Rectangle',a5,a6,al,aY*0.8,0,3)aS('Rectangle',a5,a6
,aX,aY,0,1)end ae.Connection(ab.RenderStepped:Connect(function()aP()end))ab:
BindToRenderStep('ModzAR2 Aim Draw',Enum.RenderPriority.Last.Value,function()
aR=0 local aW,aX,aY=aj['Combat/Aim/Highlight'],aj['Combat/Aim/PredictionPoint'],
aj['Combat/Info/Enabled'].Value if not aW.Value and not aX.Value and not aY then
return end local aZ,a_,a0=aB(),aA(),workspace.CurrentCamera if not aZ or not a0
or ai.SpectateTarget then return end local a1,a2=aH,aI if not a1 or not a2 or a2
.Parent~=a1 then a1,a2=aD()end if not a1 or not a2 then return end if aW.Value
then aV(a0,a1,aW.Color.Value,1-aW.Color.Alpha)end if aX.Value then local a3=a0:
WorldToViewportPoint(aG(aZ,a_,a1,a2))if a3.Z>0 then local a4,a5=Vector2.new(a3.X
,a3.Y),1-aX.Color.Alpha aS('FilledCircle',a4,3,aX.Color.Value,a5,12)aS('Circle',
a4,4,al,a5*0.8,12,1)end end if aY then local a3,a4=aa:GetPlayerFromCharacter(a1)
,a0.ViewportSize/2+Vector2.new(0,40)aS('OutlinedText',a4,ar,as,am,1,al,1,if a3
then a3.Name else a1.Name,true)local a5=ak.Character and ak.Character:
FindFirstChild'HumanoidRootPart'if aj['Combat/Info/Distance'].Value and a5 then
local a6=string.format('%d studs',math.round((a2.Position-a5.Position).Magnitude
))aS('OutlinedText',a4+Vector2.new(0,as+2),ar,as,am,1,al,1,a6,true)end end end)
ad.OnCleanup(function()pcall(ab.UnbindFromRenderStep,ab,'ModzAR2 Aim Draw')end
)end end function a.x()local aa,ab,ac,ad,ae=game:GetService'RunService',game:
GetService'UserInputService',a.load'd',a.load't',a.load'o'local af=ac.Flags
return function(ag)do local ah=ad.Drawing('Line',{Visible=false,Thickness=1,
Color=af['Combat/Silent/Line/Visible'].Color.Value,Transparency=1-af[
'Combat/Silent/Line/Visible'].Color.Alpha})ad.Connection(aa.RenderStepped:
Connect(function()local ai,aj,ak=(af['Combat/Silent/Line/Visible'])if ai.Value
and af['Combat/Silent/Enabled'].Value then aj,ak=ae.GetTarget()end if not ak
then ah.Visible=false return end local al=workspace.CurrentCamera local am,an=al
.ViewportSize,af['Combat/Silent/Line/Origin'].Value local ao,ap,aq=if an==
'Mouse'then ab:GetMouseLocation()elseif an=='Center'then am/2 else Vector2.new(
am.X/2,am.Y),al:WorldToViewportPoint(ak.Position)ah.From=ao ah.To=Vector2.new(ap
.X,ap.Y)ah.Color=ai.Color.Value ah.Transparency=1-ai.Color.Alpha ah.Visible=aq
end))end do local ah=(ad.Drawing('Circle',{Visible=af[
'Combat/Silent/FOV/Visible'].Value and af['Combat/Silent/FOV/Enabled'].Value,
Radius=af['Combat/Silent/FOV/Radius'].Value,Thickness=1,NumSides=64,Color=af[
'Combat/Silent/FOV/Visible'].Color.Value,Transparency=1-af[
'Combat/Silent/FOV/Visible'].Color.Alpha,Filled=false}))ad.Connection(aa.
RenderStepped:Connect(function()ah.Position=ab:GetMouseLocation()ah.Visible=af[
'Combat/Silent/FOV/Visible'].Value and af['Combat/Silent/FOV/Enabled'].Value ah.
Radius=af['Combat/Silent/FOV/Radius'].Value ah.Color=af[
'Combat/Silent/FOV/Visible'].Color.Value ah.Transparency=1-af[
'Combat/Silent/FOV/Visible'].Color.Alpha end))end end end function a.y()local aa
,ab,ac,ad,ae,af,ag=game:GetService'RunService',a.load'd',a.load't',a.load'n',a.
load'u',a.load'v',a.load'o'local ah,ai,aj=ab.Flags,'ModzAR2 Throw Aim',
function()local ah=ag.Classes.Players.get()return ah and ah.Character end local
ak,al=function()local ak,al,am=ah['Combat/Selection/Checks'].Value,ah[
'Combat/Selection/Target'].Value,workspace:FindFirstChild'Zombies'return ad.
GetClosest{Radius=ah['Combat/Grenades/Range'].Value,Filters=ad.BuildFilters(ag.
Checks,ak),FOV=ah['Combat/Silent/FOV/Enabled'].Value and ah[
'Combat/Silent/FOV/Radius'].Value or nil,Extra=if ak['Include Zombies']and am
then am:GetChildren()else nil,Mode=if al=='Near Crosshair'then'Mouse'elseif al==
'Nearest'then'Player'else'Both',Parts={'HumanoidRootPart'}}end,function(ak)local
al=RaycastParams.new()al.FilterType=Enum.RaycastFilterType.Exclude al.
FilterDescendantsInstances={workspace:FindFirstChild'Characters',workspace:
FindFirstChild'Zombies',workspace:FindFirstChild'Effects',workspace:
FindFirstChild'Corpses'}local am,an=workspace:Raycast(ak.Position,Vector3.new(0,
-15,0),al),ag.Libraries.Throwables.Radius or 0.3 return if am then am.Position+
Vector3.new(0,an,0)else ak.Position-Vector3.new(0,3,0)end local am=function(am,
an)local ao,ap,aq,ar=ag.Libraries.Throwables,am.RootPart,ak()if not ap or not aq
or not ar or type(an.Speed)~='number'then return nil end local as=am.Instance
and am.Instance:FindFirstChild'Head'local at,au=ao:GetThrowOrigin(if as then as.
Position else ap.Position+Vector3.new(0,1.5,0),ap.CFrame),af.GetVelocity(aq)
local av=Vector3.new(au.X,0,au.Z)local aw,ax,ay=function(aw)return av*aw end,al(
ar),Vector3.new(0,-workspace.Gravity/2,0)local az,aA=ae.Solve(at,ax,aw,an.Speed,
ay,6)if not az then return nil end local aB,aC,aD=az,math.rad(an.UpwardAngle or
0),az:Cross(Vector3.yAxis)if aC~=0 and aD.Magnitude>0.01 then aB=CFrame.
fromAxisAngle(aD.Unit,-aC):VectorToWorldSpace(az)end local aE,aF=ao:
PredictImpact(at,ao:GetLaunchVelocity(aB,an),ao:BuildParams(),6,
3.333333333333333E-2)local aG=ax+aw(aA or 0)if not aF or(aF-aG).Magnitude>ah[
'Combat/Grenades/Tolerance'].Value then return nil end return aB end return
function(an)local ao,ap,aq=0 aa:BindToRenderStep(ai,Enum.RenderPriority.First.
Value,function()if aq then local ar=workspace.CurrentCamera if ar then ar.CFrame
=aq end aq=nil end end)ab.OnCleanup(function()pcall(aa.UnbindFromRenderStep,aa,
ai)if aq and workspace.CurrentCamera then workspace.CurrentCamera.CFrame=aq aq=
nil end end)ac.Connection(aa.Stepped:Connect(function()if aq or not ah[
'Combat/Grenades/ThrowAim'].Value then return end local ar=aj()local as=ar and
ar.EquippedItem if as and as.Type=='Explosive'and as.ThrowConfig then ap=as end
if not ar or not ap or ap.Destroyed then ap=nil return end if ap.Holding then ao
=os.clock()elseif os.clock()-ao>ah['Combat/Grenades/HoldTail'].Value then return
end local at,au=pcall(am,ar,ap.ThrowConfig)local av=workspace.CurrentCamera if
at and au and av then aq=av.CFrame av.CFrame=CFrame.lookAt(aq.Position,aq.
Position+au)end end))end end function a.z()local aa,ab,ac,ad,ae,af,ag=game:
GetService'Players',game:GetService'RunService',game:GetService
'UserInputService',game:GetService'GuiService',a.load'd',a.load't',a.load'o'
local ah,ai,aj,ak=ae.Flags,{'Semiautomatic','Burst','Automatic'},1.5,function()
local ah=ag.Classes.Players.get()local ai=ah and ah.Character local aj=ai and ai
.EquippedItem if aj and aj.Type=='Firearm'then return ai,aj end return ai,nil
end return function(al)local am=setmetatable({},{__mode='k'})af.Connection(ab.
Heartbeat:Connect(function()local an,ao=ak()if not ao then return end if ah[
'Combat/Guns/AllFireModes'].Value then if not am[ao]then am[ao]={Modes=ao.
FireModes}ao.FireModes=table.clone(ai)end elseif am[ao]then ao.FireModes=am[ao].
Modes am[ao]=nil end end))local an,ao=function(an)local ao=an.Attachments and an
.Attachments.Ammo if ao then return(ao.WorkingAmount or 0)<=0 end if an.
FireConfig and an.FireConfig.InternalMag then return(an.WorkingAmount or 0)<=0
end return false end,0 af.NewThread(function()while true do task.wait(0.25)if ah
['Combat/Guns/AutoReload'].Value and os.clock()-ao>aj then local ap,aq=ak()if aq
and not aq.Reloading and aq.OnReload and an(aq)then ao=os.clock()pcall(aq.
OnReload,aq,ap)end end end end)local ap,aq,ar=ag.Configs.Keybinds,false,0 local
as=function()local as=ap.Character and ap.Character.UseItem local at=as and as.
Key if not at or ac:GetFocusedTextBox()~=nil or ad.MenuIsOpen then return false
end if at.EnumType==Enum.KeyCode then return ac:IsKeyDown(at)elseif at.EnumType
==Enum.UserInputType then return ac:IsMouseButtonPressed(at)end return false end
af.Connection(ab.RenderStepped:Connect(function()local at,au=ak()if not ah[
'Combat/Guns/KeepFiring'].Value or not au or au.FireMode~='Automatic'or not as()
then aq=false return end if at.UsingItem then aq=true return end if not aq or au
.Reloading or an(au)or os.clock()-ar<0.1 then return end local av=at.Actions if
av and av.UseItem then ar=os.clock()local aw=au.LastShot pcall(av.UseItem,at,
'Begin')if au.LastShot==aw then aq=false end end end))local at={}af.NewThread(
function()while true do task.wait(1)if not ah['Combat/Guns/AutoFillMags'].Value
then continue end local au=ag.Classes.Players.get()local av=au and au.Character
local aw=av and av.Inventory if not aw or not aw.Containers then continue end
local ax,ay={},{}for az,aA in aw.Containers do if aA.IsCarried then for aB,aC in
aA.Occupants do if aC.Type=='Ammo'then if aC.SubType=='Magazine'then if aC.
Capacity and aC.Amount<aC.Capacity then table.insert(ay,aC)end elseif aC.Amount>
0 then ax[aC.Caliber]=(ax[aC.Caliber]or 0)+aC.Amount end end end end end for az,
aA in ay do local aB,aC=aA.Capacity-aA.Amount,ax[aA.Caliber]or 0 local aD=math.
min(aB,aC)if aD>=ah['Combat/Guns/MinFillRounds'].Value and os.clock()-(at[aA.Id]
or 0)>4 then at[aA.Id]=os.clock()ax[aA.Caliber]=aC-aD pcall(aw.Request,aw,
'FillAmmo',aA.Id)task.wait(0.3)end end end end)local au=setmetatable({},{__mode=
'k'})local av,aw=function()for av in au do pcall(rawset,av,'CanEquipInVehicles',
nil)end table.clear(au)end,function(av)local aw=type(av)=='table'and rawget(av,
'__item')if aw and not au[aw]and av.Type=='Firearm'and not av.CanEquipInVehicles
then rawset(aw,'CanEquipInVehicles',true)au[aw]=true end end af.NewThread(
function()while true do task.wait(0.5)if not ah['Combat/Guns/VehicleEquip'].
Value then if next(au)then av()end continue end local ax=ag.Classes.Players.get(
)local ay=ax and ax.Character local az=ay and ay.Inventory if not az or type(az.
Equipment)~='table'then continue end for aA,aB in az.Equipment do if type(aB)~=
'table'then continue end local aC=rawget(aB,'Items')if type(aC)=='table'then for
aD,aE in aC do aw(aE)end else aw(aB)end end end end)local ax,ay,az=9,{},function
()for ax,ay in debug.getupvalues(ag.Libraries.Entities.Find)do if type(ay)==
'table'then return ay end end return nil end af.NewThread(function()local aA
while true do task.wait(0.35)if not ah['Combat/Guns/GrabAmmo'].Value then
continue end local aB=ag.Classes.Players.get()local aC=aB and aB.Character local
aD,aE=aC and aC.Inventory,aC and aC.RootPart if not aD or not aE or(aC.Health
and aC.Health:Get()<=0)then continue end aA=aA or az()if not aA then continue
end local aF,aG,aH=ag.Configs.ItemData,(os.clock())for aI,aJ in aA do if type(aJ
)~='table'or aJ.Type~='Loot Node'or type(aJ.Interactables)~='table'then continue
end if typeof(aJ.Position)=='Vector3'and(aJ.Position-aE.Position).Magnitude>ax+6
then continue end local aK=aJ:GetState'DrawItems'if type(aK)~='table'then
continue end for aL,aM in aJ.Interactables do local aN=aK[aL]local aO=aN and aF[
aN.Name]if not aO or aO.Type~='Ammo'or aN.BagEmpty~=nil or type(aM.
InteractAction)~='function'then continue end if aG-(ay[aM.Id]or 0)<3 then
continue end local aP,aQ=pcall(aM.GetPosition,aM)if not aP or typeof(aQ)~=
'Vector3'or(aQ-aE.Position).Magnitude>ax then continue end local aR,aS=pcall(aD.
ItemPickupCheck,aD,aD:FindItem(aL)or aO)if aR and aS then aH=aM break end end if
aH then break end end if aH then ay[aH.Id]=aG local aI=table.pack(pcall(aH.
InteractAction,aC,false))if aI[1]then local aJ=ag.Libraries.Network pcall(aJ.
Send,aJ,'Client Interacted',aH.Id,false,nil,table.unpack(aI,2,aI.n))end end end
end)ae.OnCleanup(function()for aA,aB in am do aA.FireModes=aB.Modes end table.
clear(am)av()end)end end function a.A()local aa,ab,ac,ad=game:GetService
'Players',a.load'd',a.load't',a.load'o'local ae,af,ag,ah,ai,aj=ab.Flags,aa.
LocalPlayer,game:GetService'Stats',100,30,10 return function(ak)local al for am,
an in debug.getupvalues(ad.Libraries.Network.Add)do if type(an)=='table'and
rawget(an,'Bullet Damage')then al=an break end end if not al then warn
[[[ModzAR2] hit notifications: could not find the network handlers]]return end
local am,an,ao={},function(am)local an,ao=aj for ap,aq in aa:GetPlayers()do
local ar=aq~=af and aq.Character and aq.Character:FindFirstChild
'HumanoidRootPart'if ar then local as=(ar.Position-am).Magnitude if as<an then
ao,an=aq,as end end end return ao end,function()local am=ad.Classes.Players.get(
)local an=am and am.Character and am.Character.Health return an and an.Max or ah
end local ap=function(ap)local aq=am[ap]if aq and(os.clock()-aq.Time>ai or aq.
Character~=ap.Character)then am[ap]=nil return nil end return aq end ad.
EstimateHealth=function(aq)local ar=ap(aq)return math.clamp(1-(if ar then ar.
Damage else 0)/ao(),0,1)end local aq,ar,as,at,au,av,aw=function(aq,ar)if type(ar
)~='number'or ar<=0 then return end local as=an(aq)if not as then return end
local at=ap(as)if not at then at={Damage=0,Time=os.clock(),Character=as.
Character}am[as]=at end at.Damage+=ar at.Time=os.clock()if not ae[
'Combat/Visuals/HitNotify'].Value then return end local au,av=af.Character and
af.Character:FindFirstChild'HumanoidRootPart',as.Character and as.Character:
FindFirstChild'HumanoidRootPart'local aw=au and av and(au.Position-av.Position).
Magnitude or 0 ab.Notify{Text=string.format(
'Hit %s for %d  |  %d left  |  %d studs',as.Name,math.round(ar),math.max(math.
round(ao()-at.Damage),0),math.round(aw)),Icon='target'}end,{},{},{},15,7,2 ad.
ShotSent=function(ax)if typeof(ax)~='Vector3'or not ae[
'Combat/Visuals/RejectNotify'].Value then return end local ay,az=av for aA,aB in
aa:GetPlayers()do local aC=aB~=af and aB.Character and aB.Character:
FindFirstChild'HumanoidRootPart'local aD=aC and(aC.Position-ax).Magnitude if aD
and aD<ay then az,ay=aB,aD end end if not az then return end local aA=false
pcall(function()aA=ad.Interface.PlayerList:IsSquadCharacter(az.Character)end)if
aA then return end local aB=af.Character and af.Character:FindFirstChild
'HumanoidRootPart'table.insert(ar,{Time=os.clock(),Position=ax,Player=az,
Distance=aB and(aB.Position-ax).Magnitude or 0})if#ar>60 then table.remove(ar,1)
end end local ax=function(ax)local ay,az=au for aA,aB in ar do local aC=(aB.
Position-ax).Magnitude if aC<ay then az,ay=aA,aC end end if az then table.
remove(ar,az)end end ac.NewThread(function()while true do task.wait(0.25)local
ay,az=pcall(function()return ag.Network.ServerStatsItem['Data Ping']:GetValue()
end)local aA,aB=1+(ay and az or 100)*2/1000,os.clock()for aC=#ar,1,-1 do local
aD=ar[aC]if aB-aD.Time>aA then table.remove(ar,aC)local aE=as[aD.Player]if not
aE then aE={Count=0,Distance=0}as[aD.Player]=aE end aE.Count+=1 aE.Distance=aD.
Distance end end for aC,aD in as do if not aC.Parent then as[aC]=nil elseif aB>=
(at[aC]or 0)then at[aC]=aB+aw as[aC]=nil if ae['Combat/Visuals/RejectNotify'].
Value then ab.Notify{Text=string.format('Server rejected %s on %s  |  %d studs',
if aD.Count>1 then`{aD.Count} hits`else'your hit',aC.Name,math.round(aD.Distance
)),Icon='bullet'}end end end end end)local ay=al['Bullet Damage']local az=
function(az,aA,aB,aC)local aD=table.pack(ay(az,aA,aB,aC))if typeof(aA)==
'Vector3'then pcall(ax,aA)end pcall(aq,aA,aB)return table.unpack(aD,1,aD.n)end
al['Bullet Damage']=az ac.Connection(aa.PlayerRemoving:Connect(function(aA)am[aA
]=nil end))ab.OnCleanup(function()ad.ShotSent=nil ad.EstimateHealth=nil if al[
'Bullet Damage']==az then al['Bullet Damage']=ay end end)end end function a.B()
local aa,ab,ac,ad=game:GetService'Players',a.load'd',a.load't',a.load'o'local ae
,af,ag=ab.Flags,aa.LocalPlayer,{Neon=Enum.Material.Neon,Glass=Enum.Material.
Glass,Flat=Enum.Material.SmoothPlastic}return function(ah)local ai,aj,ak,al,am,
an=ad.Classes.Animators,{},{},setmetatable({},{__mode='k'}),false,setmetatable({
},{__mode='k'})ad.HitboxRealSizes=an local ao,ap,aq=function(ao,ap)local aq=al[
ao]if aq~=nil then return aq end local ar=ai.find(ao)local as=ar and rawget(ar,
'Maid')local at=as and rawget(as,'Items')if type(at)~='table'then return nil end
for au,av in at do local aw=type(av)=='table'and rawget(av,'Action')if type(aw)
=='function'then for ax,ay in debug.getupvalues(aw)do if type(ay)=='table'and
type(rawget(ay,ap))=='number'then al[ao]=ay return ay end end end end al[ao]=
false return false end,function(ao)local ap=ak[ao]if not ap then return end ak[
ao]=nil local aq=ap.Head an[aq]=nil if ap.Visual then ap.Visual:Destroy()end
pcall(function()if ap.Baseline then ap.Baseline[aq]=ap.BaselineValue end aq.Size
=ap.Size aq.CanCollide=ap.CanCollide aq.Massless=ap.Massless aq.
LocalTransparencyModifier=ap.LocalTransparency if ap.Mesh then ap.Mesh.Scale=ap.
MeshScale end end)end,function(ao,ap)local aq=ae['Combat/Hitbox/Enabled']if not
ae['Combat/Hitbox/Visualize'].Value then if ao.Visual then ao.Visual:Destroy()ao
.Visual=nil end return end local ar=ao.Visual if not ar or not ar.Parent then ar
=Instance.new'Part'ar.Name='Hitbox'ar.Anchored=false ar.CanCollide=false ar.
CanQuery=false ar.CanTouch=false ar.Massless=true ar.CastShadow=false ar.CFrame=
ao.Head.CFrame ar.Size=ap local as=Instance.new'WeldConstraint'as.Part0=ar as.
Part1=ao.Head as.Parent=ar ar.Parent=ao.Head ao.Visual=ar end ar.Size=ap ar.
Material=ag[ae['Combat/Hitbox/Material'].Value]or Enum.Material.Glass ar.Color=
aq.Color.Value ar.Transparency=aq.Color.Alpha end local ar,as=function(ar,as,at,
au)local av=ak[ar]if av and av.Head~=as then ap(ar)av=nil end if not av then
local aw=as:FindFirstChildOfClass'SpecialMesh'av={Head=as,Size=as.Size,
CanCollide=as.CanCollide,Massless=as.Massless,LocalTransparency=as.
LocalTransparencyModifier,Mesh=aw,MeshScale=aw and aw.Scale,Baseline=au or nil,
BaselineValue=au and au[as]}ak[ar]=av an[as]=av.Size end local aw=av.Size local
ax=Vector3.new(math.max(at,aw.X),math.max(at,aw.Y),math.max(at,aw.Z))if as.Size
~=ax then if av.Baseline then av.Baseline[as]=ax.Magnitude end as.Size=ax end as
.CanCollide=false as.Massless=true if av.Mesh then if av.Mesh.MeshType~=Enum.
MeshType.FileMesh then av.Mesh.Scale=av.MeshScale*aw/ax end elseif as:IsA
'MeshPart'then as.LocalTransparencyModifier=1 end aq(av,ax)end,function(ar,as,at
,au,av,aw)local ax=ar:FindFirstChild'Head'if not ax or not ax:IsA'BasePart'or ax
.Transparency>=1 then return nil end local ay=ak[ar]and ak[ar].Size or ax.Size
if aw<=math.max(ay.X,ay.Y,ay.Z)then return nil end if(ax.Position-au).Magnitude>
av then return nil end if as=='Zombie'then return at.Zombies and ax or nil end
if ar==af.Character then return nil end local az=ar:FindFirstChildOfClass
'Humanoid'if az and az.Health<=0 then return nil end local aA,aB=pcall(ad.
Interface.PlayerList.IsSquadCharacter,ad.Interface.PlayerList,ar)if aA and aB
then return at.Teammates and ax or nil end return at.Players and ax or nil end
local at,au=function()local at=ae['Combat/Hitbox/Multiplier'].Value if not ae[
'Combat/Hitbox/Enabled'].Value or at<=0 then for au in ak do ap(au)end return
end local au,av,aw=ae['Combat/Hitbox/Targets'].Value,ae['Combat/Hitbox/Range'].
Value,af.Character and af.Character:FindFirstChild'HumanoidRootPart'local ax=if
aw then aw.Position else workspace.CurrentCamera.CFrame.Position for ay,az in aj
do local aA,aB=(as(ay,az,au,ax,av,at))if aA and az=='Player'then aB=ao(ay,aA)if
aB==false and not am then am=true warn
[[[ModzAR2] hitbox expander: could not find the body part size check, players are left alone]]
end if not aB then aA=nil end end if aA then ar(ay,aA,at,aB)elseif ak[ay]then
ap(ay)end end end,function(at,au)local av=function(av)if av:IsA'Model'then aj[av
]=au end end ac.Connection(at.ChildAdded:Connect(av))ac.Connection(at.
ChildRemoved:Connect(function(aw)aj[aw]=nil al[aw]=nil ap(aw)end))for aw,ax in
at:GetChildren()do av(ax)end end ac.NewThread(function()au(workspace:
WaitForChild'Characters','Player')au(workspace:WaitForChild'Zombies','Zombie')
while true do task.wait(math.max(ae['Combat/Hitbox/Rate'].Value,0)/1000)local av
,aw=pcall(at)if not av then warn('[ModzAR2] hitbox expander: '..tostring(aw))
end end end)ab.OnCleanup(function()for av in ak do ap(av)end if ad.
HitboxRealSizes==an then ad.HitboxRealSizes=nil end end)end end function a.C()
local aa,ab,ac,ad,ae=game:GetService'Players',a.load'd',a.load't',a.load'n',a.
load'o'local af,ag,ah,ai,aj,ak,al,am,an=ab.Flags,aa.LocalPlayer,5,4.5,0.9,{
'UpperTorso','Head','HumanoidRootPart'},function(af,ag,ah,ai,...)local aj,ak=ae.
Libraries.Packets,ae.Libraries.Network local al,am=pcall(aj.Encode,aj,ag,ah,ai)
if al and am then pcall(ak.Send,ak,af,am,...)end end,function()local af=ae.
Classes.Players.get()return af and af.Character end,function(af)local ag=af:
FindFirstChildOfClass'Humanoid'return ag==nil or ag.Health>0 end local ao,ap,aq,
ar,as,at=function(ao,ap)local aq=ao.RootPart if not aq then return{}end local ar
=af['Combat/Selection/Checks'].Value local as,at=ad.BuildFilters(ae.Checks,ar),{
}local au=function(au,av)if not av or av==ao.Instance or not an(av)then return
end local aw for ax,ay in ak do aw=av:FindFirstChild(ay)if aw and aw:IsA
'BasePart'then break end aw=nil end if not aw then return end local ax=(aw.
Position-aq.Position).Magnitude if ax>ap then return end for ay,az in as do if
not az(au,av,aw)then return end end table.insert(at,{Model=av,Part=aw,Distance=
ax})end for av,aw in aa:GetPlayers()do if aw~=ag then au(aw,aw.Character)end end
if ar['Include Zombies']then local av=workspace:FindFirstChild'Zombies'for aw,ax
in(av and av:GetChildren()or{})do au(nil,ax)end end table.sort(at,function(av,aw
)return av.Distance<aw.Distance end)return at end,function(ao,ap)local aq=ao.
Position-ap if aq.Magnitude<1e-3 then return ao.Position end local ar,as=aq.Unit
,RaycastParams.new()as.FilterType=Enum.RaycastFilterType.Include as.
FilterDescendantsInstances={ao}local at=ao.Position-ar*(ao.Size.Magnitude+1)
local au=workspace:Raycast(at,ar*(ao.Size.Magnitude+2),as)return if au then au.
Position else ao.Position end,function(ao,ap)local aq=ae.Libraries.Resources:
Search('ReplicatedStorage.Assets.Animations.'..ao)local ar=aq and aq:
GetAttribute'Length'return if ar then ar/(ap or 1)else 0 end,function(ao)local
ap=0 for aq,ar in ao:GetDescendants()do if ar.Name=='Hitbox'and ar:IsA'BasePart'
then ap=math.max(ap,ar.Size.Z)end end return if ap>0 then ap else 2 end,function
(ao,ap)local aq=ao.Instance and ao.Instance:FindFirstChild'Equipped'return aq
and aq:FindFirstChild(ap.Name)end,function(ao)if af['Combat/Melee/Reach'].Value
then return af['Combat/Melee/ReachStuds'].Value,af['Combat/Melee/ReportedGap'].
Value end return ah,ao end local au=function(au,av,aw,ax,ay)local az=au.RootPart
local aA=ap(ax.Part,az.Position)local aB=aA-az.Position if aB.Magnitude<1e-3
then return end local aC,aD,aE=aB.Unit,at(ay)aE=math.min(aE,aB.Magnitude)local
aF=aA-aC*aE al('Melee Hit Register','MeleeHit',{WeaponId=av.Id,AttackId=aw,
RayOrigin=aF,RayDirection=aC*math.max(ay,aE+0.5),Position=aA},au.PacketKey,ax.
Part)end local av,aw,ax=function(av,aw)local ax,ay=as(av,aw),aw.AttackConfig if
not ax or type(ay)~='table'or#ay==0 or not av.Animator or not av.RootPart then
return false end if os.clock()<(av.MeleeEndsAt or 0)then return false end local
az=os.clock()if aw.ComboAfter<=az and az<=aw.ComboLimit then aw.ComboIndex+=1 if
aw.ComboIndex>#ay then aw.ComboIndex=1 end elseif aw.ComboAfter<az then aw.
ComboIndex=1 else return false end local aA=aw.ComboIndex local aB=ay[aA]local
aC,aD,aE=aq(aB.Animation,aB.PlaybackSpeedMod),workspace:GetServerTimeNow(),ar(ax
)aw.Animating=true aw.ComboAfter=az+aC-1 aw.ComboLimit=az+aC+0.4 av.MeleeEndsAt=
az+aC al('Melee Swing','MeleeSwing',{AttackId=aD,WeaponId=aw.Id,ComboIndex=aA},
av.PacketKey)local aF,aG,aH,aI=false,false,false,{}table.insert(aI,av.
EquipmentChanged:Connect(function()if av.EquippedItem==nil or av.EquippedItem.Id
~=aw.Id then aF=true pcall(av.Animator.RunAction,av.Animator,
'Cancel Melee Animation',aw.Name)end end))local aJ,aK=av.Animator:RunAction(
'Play Melee Animation',aw.Name,aA)if aJ then table.insert(aI,aJ:Connect(function
()aG=true end))end if aK then table.insert(aI,aK:GetMarkerReachedSignal'Swing':
Connect(function(aL)if aL~='Begin'or aH or aF then return end aH=true if av.
MoveImpulses and aB.MoveImpulse and av.RootPart then local aM,aN=unpack(aB.
MoveImpulse)table.insert(av.MoveImpulses,{Direction=av.RootPart.CFrame:
VectorToWorldSpace(aM),Durration=aN})end local aM=at(aE)local aN=ao(av,aM)local
aO=if aB.CanHitMultipleTargets then#aN else math.min(#aN,1)for aP=1,aO do au(av,
aw,aD,aN[aP],aE)end end))end local aL=os.clock()+aC+1 while not aG and not aF
and os.clock()<aL do task.wait()end for aM,aN in aI do pcall(function()aN:
Disconnect()end)end aw.Animating=false return true end,function()local av=am()
local aw=av and av.EquippedItem if aw and aw.Type=='Melee'then return av,aw end
return av,nil end,function(av)return av.RootPart~=nil and not av.Sitting and not
av.Climbing and not(av.Health and av.Health:Get()<=0)end return function(ay)
local az,aA=false,setmetatable({},{__mode='k'})local aB,aC,aD=function()for aB,
aC in aA do pcall(rawset,aB,'OnUse',aC)end table.clear(aA)end,function(aB)local
aC=rawget(aB,'__item')local aD=aC and rawget(aC,'OnUse')if not aC or aA[aC]or
type(aD)~='function'then return end aA[aC]=aD rawset(aC,'OnUse',function(aE,aF,
...)local aG=af['Combat/Melee/Reach'].Value and not az and aF and aF.
EquippedItem==aE and#ao(aF,af['Combat/Melee/ReachStuds'].Value)>0 if not aG then
return aD(aE,aF,...)end az=true pcall(av,aF,aE)az=false return false end)end,0
ac.NewThread(function()while true do task.wait(0.1)local aE,aF=aw()if af[
'Combat/Melee/Reach'].Value then if aF then aC(aF)end elseif next(aA)then aB()
end if not aE or not ax(aE)then continue end if af['Combat/Melee/Aura'].Value
and aF and not az and not aE.UsingItem then local aG=as(aE,aF)local aH=at(aG and
ar(aG)or 2)if#ao(aE,aH)>0 then az=true task.spawn(function()pcall(av,aE,aF)az=
false end)end end if af['Combat/Melee/ShoveAura'].Value and not aE.Shoving and
os.clock()-aD>aj then local aG,aH,aI=ao(aE,ai)[1],ae.Framework.Interface.Reticle
,aE.Actions and aE.Actions.Shove if aG and aH and type(aI)=='function'then aD=os
.clock()local aJ=aH.GetMeleeTargetInfo aH.GetMeleeTargetInfo=function(aK,aL,aM,
...)local aN=aJ(aK,aL,aM,...)local aO=aG.Part.Position-aN if aO.Magnitude<1e-3
then return aJ(aK,aL,aM,...)end return aN,aO.Unit end pcall(aI,aE,'Begin')aH.
GetMeleeTargetInfo=aJ end end end end)ab.OnCleanup(aB)end end function a.D()
local aa,ab,ac,ad=game:GetService'RunService',a.load'd',a.load't',a.load'o'local
ae,af,ag,ah,ai,aj,ak,al,am,an,ao,ap,aq=ab.Flags,0.1,40,3,2,80,8,45,3,0.5,4,
Color3.new(1,1,1),function(ae,af)local ag=af-ae local ah=ag.Magnitude if ah<2
then return{ae,af}end local ai=ag.Unit local aj=ai:Cross(Vector3.yAxis)if aj.
Magnitude<0.01 then aj=Vector3.xAxis end aj=aj.Unit local ak,al,am,an=aj:Cross(
ai),8,math.clamp(ah*0.02,0.2,2),{ae}for ao=1,al-1 do local ap=ao/al local aq=
math.sin(ap*math.pi)local ar=(aj*(math.random()*2-1)+ak*(math.random()*2-1))*am*
aq table.insert(an,ae+ag*ap+ar)end table.insert(an,af)return an end local ar=
function(ar,as,at)local au,av=ar.CFrame.Position,ar.CFrame.LookVector local aw,
ax=(as-au):Dot(av),(at-au):Dot(av)if aw<=af and ax<=af then return nil,nil end
if aw<=af then as=as:Lerp(at,(af-aw)/(ax-aw))elseif ax<=af then at=at:Lerp(as,(
af-ax)/(aw-ax))end local ay,az=ar:WorldToViewportPoint(as),ar:
WorldToViewportPoint(at)return Vector2.new(ay.X,ay.Y),Vector2.new(az.X,az.Y)end
return function(as)local at,au,av,aw=ad.Libraries.Bullets,ad.Libraries.
Raycasting,{},{}for ax=1,am do aw[ax]=ab.Icons['lightning_'..ax]end local ax,ay,
az,aA=#aw==am,function(ax)local ay=Drawing.new'Line'ay.Visible=false ay.
Thickness=ax return ay end,function(ax,ay,az)local aA=Instance.new'Beam'aA.
Attachment0,aA.Attachment1=ax.Start,ax.End aA.Width0,aA.Width1=ay,az aA.Segments
=1 aA.FaceCamera=true aA.LightEmission=1 aA.LightInfluence=0 aA.Transparency=
NumberSequence.new(1)aA.Parent=workspace.Terrain table.insert(ax.Instances,aA)
return aA end,function(ax)for ay,az in ax.Objects do pcall(function()az:Remove()
end)end for ay,az in ax.Instances do pcall(function()az:Destroy()end)end table.
clear(ax.Objects)table.clear(ax.Instances)end local aB=function(aB,aC,aD)local
aE,aF,aG,aH=ae['Combat/Tracers/Enabled'],ae['Combat/Tracers/Style'].Value,ae[
'Combat/Tracers/Thickness'].Value,aC-aB local aI=aH.Magnitude if aI<0.5 then
return end local aJ,aK={Style=aF,Born=os.clock(),Lifetime=ae[
'Combat/Tracers/Lifetime'].Value,Fade=ae['Combat/Tracers/Fade'].Value,Thickness=
aG,From=aB,To=aC,Direction=aH.Unit,Length=aI,Objects={},Instances={},Segments={}
},ae['Combat/Tracers/HitColor']if aD and aK.Value then aJ.Color,aJ.Alpha=aK.
Color.Value,aK.Color.Alpha end if aF=='Beam'or(aF=='Lightning'and ax)then aJ.
Start,aJ.End=Instance.new'Attachment',Instance.new'Attachment'aJ.Start.Parent,aJ
.End.Parent=workspace.Terrain,workspace.Terrain aJ.Start.WorldPosition,aJ.End.
WorldPosition=aB,aC table.insert(aJ.Instances,aJ.Start)table.insert(aJ.Instances
,aJ.End)end if aF=='Beam'then local aL,aM=aG*0.3,ae['Combat/Tracers/Taper'].
Value aJ.Glow=az(aJ,if aM then aL*0.2 else aL*2.4,aL*2.4)aJ.Core=az(aJ,if aM
then aL*0.08 else aL*0.8,aL*0.8)elseif aF=='Lightning'and ax then local aL=aG*an
local aM=az(aJ,aL,aL)aM.Texture=aw[1]aM.TextureMode=Enum.TextureMode.Wrap aM.
TextureLength=aL*ao aJ.Lightning,aJ.Width=aM,aL elseif aF=='Lightning'then aJ.
Points=aq(aB,aC)for aL=1,#aJ.Points-1 do table.insert(aJ.Objects,ay(aG))end
elseif aF=='Dashed'then for aL=1,math.min(math.ceil(aI/(ah+ai))+1,aj)do table.
insert(aJ.Objects,ay(aG))end aJ.Speed=ae['Combat/Tracers/DashSpeed'].Value
elseif aF=='Comet'then aJ.Speed=ae['Combat/Tracers/Speed'].Value aJ.Fade=0.3 aJ.
Lifetime=aI/aJ.Speed+0.3 for aL=1,ak do table.insert(aJ.Objects,ay(aG*(1.6-aL/ak
)))end else table.insert(aJ.Objects,ay(aG))end if ae['Combat/Tracers/Impact'].
Value then aJ.Marker=Drawing.new'Circle'aJ.Marker.Visible=false aJ.Marker.
NumSides=20 aJ.Marker.Thickness=1.5 aJ.Marker.Filled=false aJ.Marker.Radius=ae[
'Combat/Tracers/ImpactSize'].Value table.insert(aJ.Objects,aJ.Marker)end table.
insert(av,aJ)while#av>ag do aA(table.remove(av,1))end end ac.Connection(at.
LocalHit:Connect(function(aC,aD,aE,aF)if not ae['Combat/Tracers/Enabled'].Value
then return end local aG=(au:IsHitCharacter(aC)or au:IsHitZombie(aC))and true or
false if ae['Combat/Tracers/HitOnly'].Value and not aG then return end local aH=
aE if ae['Combat/Tracers/Origin'].Value=='Camera'then aH=workspace.CurrentCamera
.CFrame:PointToWorldSpace(Vector3.new(0,-1,0))end aB(aH,aF,aG)end))local aC=
function(aC,aD,aE,aF,aG,aH)local aI,aJ=ar(aC,aE,aF)if aI then aD.From,aD.To=aI,
aJ aD.Color,aD.Transparency,aD.Visible=aG,aH,true else aD.Visible=false end end
ac.Connection(aa.RenderStepped:Connect(function()local aD,aE,aF=workspace.
CurrentCamera,ae['Combat/Tracers/Enabled'],os.clock()for aG=#av,1,-1 do local aH
=av[aG]local aI=aF-aH.Born if aI>=aH.Lifetime then aA(aH)table.remove(av,aG)
continue end local aJ,aK=if aH.Fade>0 then math.clamp((aH.Lifetime-aI)/aH.Fade,0
,1)else 1,aH.Color or aE.Color.Value local aL,aM=(1-(aH.Alpha or aE.Color.Alpha)
)*aJ,aH.Style if aM=='Beam'then aH.Glow.Color=ColorSequence.new(aK)aH.Core.Color
=ColorSequence.new(aK:Lerp(ap,0.75))aH.Glow.Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.3,1-aL*0.55),
NumberSequenceKeypoint.new(1,1-aL*0.8)}aH.Core.Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.3,1-aL*0.8),
NumberSequenceKeypoint.new(1,1-aL)}elseif aM=='Lightning'and aH.Lightning then
local aN=math.floor(aI*18)local aO=aH.Width*(1+math.noise(aN*1.7,aH.Born)*0.35)
aH.Lightning.Texture=aw[aN%am+1]aH.Lightning.Width0,aH.Lightning.Width1=aO,aO aH
.Lightning.TextureLength=aO*ao aH.Lightning.Color=ColorSequence.new(aK)aH.
Lightning.Transparency=NumberSequence.new(1-aL)elseif aM=='Lightning'then for aN
,aO in aH.Objects do if aH.Points[aN+1]then aC(aD,aO,aH.Points[aN],aH.Points[aN+
1],aK,aL)end end elseif aM=='Dashed'then local aN=ah+ai local aO=(aI*aH.Speed)%
aN for aP,aQ in aH.Objects do if aQ~=aH.Marker then local aR=(aP-2)*aN+aO local
aS=aR+ah if aS>0 and aR<aH.Length then aC(aD,aQ,aH.From+aH.Direction*math.max(aR
,0),aH.From+aH.Direction*math.min(aS,aH.Length),aK,aL)else aQ.Visible=false end
end end elseif aM=='Comet'then local aN=math.min(aI*aH.Speed,aH.Length)local aO=
math.min(aN,al)/ak for aP=1,ak do local aQ,aR,aS=aH.Objects[aP],aN-aP*aO,aN-(aP-
1)*aO if aO>0 then aC(aD,aQ,aH.From+aH.Direction*aR,aH.From+aH.Direction*aS,if
aP==1 then aK:Lerp(ap,0.6)else aK,aL*(1-(aP-1)/ak))else aQ.Visible=false end end
else aC(aD,aH.Objects[1],aH.From,aH.To,aK,aL)end if aH.Marker then local aN=aD:
WorldToViewportPoint(aH.To)aH.Marker.Visible=aN.Z>0 aH.Marker.Position=Vector2.
new(aN.X,aN.Y)aH.Marker.Color=aK aH.Marker.Transparency=aL end end end))ab.
OnCleanup(function()for aD,aE in av do aA(aE)end table.clear(av)end)end end
function a.E()local aa,ab,ac,ad,ae,af=game:GetService'RunService',game:
GetService'Players',game:GetService'CoreGui',a.load'd',a.load't',a.load'o'local
ag,ah,ai,aj,ak,al,am,an,ao,ap,aq,ar=ad.Flags,ab.LocalPlayer,0.1,6,1,6,12,Color3.
new(0,0,0),Color3.fromRGB(230,60,60),Color3.fromRGB(90,220,90),{Small=13,Medium=
15,Large=18},DrawingImmediate local as=(ar and ar.Fonts)or(Drawing and Drawing.
Fonts)or{}local at,au,av,aw,ax,ay,az,aA=as.Plex or as.UI or 2,2,1.04,0.12,{
'Head','UpperTorso','LowerTorso','LeftUpperArm','LeftLowerArm','LeftHand',
'RightUpperArm','RightLowerArm','RightHand','LeftUpperLeg','LeftLowerLeg',
'LeftFoot','RightUpperLeg','RightLowerLeg','RightFoot'},{Neck={'Head','Neck'},
Waist={'UpperTorso','Waist'},LeftShoulder={'LeftUpperArm','LeftShoulder'},
LeftElbow={'LeftLowerArm','LeftElbow'},LeftWrist={'LeftHand','LeftWrist'},
RightShoulder={'RightUpperArm','RightShoulder'},RightElbow={'RightLowerArm',
'RightElbow'},RightWrist={'RightHand','RightWrist'},LeftHip={'LeftUpperLeg',
'LeftHip'},LeftKnee={'LeftLowerLeg','LeftKnee'},LeftAnkle={'LeftFoot',
'LeftAnkle'},RightHip={'RightUpperLeg','RightHip'},RightKnee={'RightLowerLeg',
'RightKnee'},RightAnkle={'RightFoot','RightAnkle'}},{{'Head','Neck'},{'Neck',
'Waist'},{'Neck','LeftShoulder'},{'LeftShoulder','LeftElbow'},{'LeftElbow',
'LeftWrist'},{'LeftWrist','LeftHand'},{'Neck','RightShoulder'},{'RightShoulder',
'RightElbow'},{'RightElbow','RightWrist'},{'RightWrist','RightHand'},{'Waist',
'LeftHip'},{'LeftHip','LeftKnee'},{'LeftKnee','LeftAnkle'},{'LeftAnkle',
'LeftFoot'},{'Waist','RightHip'},{'RightHip','RightKnee'},{'RightKnee',
'RightAnkle'},{'RightAnkle','RightFoot'}},{Head='Head',LeftHand='LeftHand',
RightHand='RightHand',LeftFoot='LeftFoot',RightFoot='RightFoot'}return function(
aB)local aC,aD,aE=af.Classes.Animators,(af.Interface.PlayerList)pcall(function()
aE=af.Configs.ItemData end)local aF=ac if typeof(gethui)=='function'then pcall(
function()aF=gethui()end)end local aG,aH,aI,aJ={},{},{},0 local aK,aL=function(
aK,aL,aM,aN,aO,aP,aQ,aR,aS,aU)aJ+=1 local aV=aI[aJ]if not aV then aV={}aI[aJ]=aV
end aV[1],aV[2],aV[3],aV[4],aV[5]=aK,aL,aM,aN,aO aV[6],aV[7],aV[8],aV[9],aV[10]=
aP,aQ,aR,aS,aU end,{Line=5,Circle=6,FilledCircle=5,Triangle=6,FilledTriangle=5,
Rectangle=6,FilledRectangle=5,Text=7,OutlinedText=9}if ar then local aM=ar.
GetPaint(au):Connect(function()for aM=1,aJ do local aN=aI[aM]local aO=aN[1]ar[aO
](table.unpack(aN,2,aL[aO]+1))end end)ad.OnCleanup(function()aJ=0 pcall(function
()aM:Disconnect()end)end)else warn
[[[ModzAR2] player ESP: this executor has no DrawingImmediate, only chams will show]]
end local aM,aN=function(aM)if aM.ChamsShown then for aN,aO in aM.Chams do aO.
Visible=false end aM.ChamsShown=false end end,function(aM)for aN,aO in aM.Chams
do pcall(function()aO:Destroy()end)end table.clear(aM.Chams)aM.ChamsShown=false
end local aO,aP,aQ,aR=function(aO)for aP,aQ in aO.Connections do aQ:Disconnect()
end aN(aO)aG[aO.Model]=nil end,function(aO)local aP,aQ,aR=aO.Model,{},{}for aS,
aU in ax do local aV=aP:FindFirstChild(aU)if aV and aV:IsA'BasePart'then table.
insert(aQ,aV)aR[aU]=aV end end if#aQ==0 then for aS,aU in aP:GetChildren()do if
aU:IsA'BasePart'and aU.Name~='HumanoidRootPart'then table.insert(aQ,aU)end end
end local aS={}for aU,aV in ay do local aW=aR[aV[1] ]local aX=aW and aW:
FindFirstChild(aV[2])if aX and aX:IsA'Motor6D'then aS[aU]=aX end end local aU=aO
.Parts local aV=aU~=nil and#aU==#aQ if aV then for aW,aX in aQ do if aU[aW]~=aX
then aV=false break end end end aO.Parts=if aV then aU else aQ aO.Named=aR aO.
Motors=aS aO.Root=aP:FindFirstChild'HumanoidRootPart'or aP.PrimaryPart or aQ[1]
aO.Humanoid=aP:FindFirstChildOfClass'Humanoid'aO.Dirty=#aQ<#ax aO.NextRebuild=os
.clock()+ak end,function(aO,aP,aQ)local aR=aG[aO]if aR then aR.Player=aP return
aR end aR={Model=aO,Player=aP,Dead=aQ,Chams={},ChamsShown=false,Connections={},
Dirty=true,NextRebuild=0}local aS=function()aR.Dirty=true aR.NextRebuild=0 end
table.insert(aR.Connections,aO.ChildAdded:Connect(aS))table.insert(aR.
Connections,aO.ChildRemoved:Connect(aS))aG[aO]=aR return aR end,function(aO)for
aP,aQ in aO:GetChildren()do if aQ:IsA'Model'then aH[aQ]=true end end ae.
Connection(aO.ChildAdded:Connect(function(aP)if aP:IsA'Model'then aH[aP]=true
end end))ae.Connection(aO.ChildRemoved:Connect(function(aP)aH[aP]=nil end))end
ae.NewThread(function()local aS=workspace:WaitForChild('Corpses',30)if aS then
aR(aS)end end)local aS=function(aS,aU)local aV=aS.Animator if aV and aV.States
and not aV.Destroyed then return aV end if aU<(aS.NextAnimator or 0)then return
nil end aS.NextAnimator=aU+ak local aW,aX=pcall(aC.find,aS.Model)aS.Animator=if
aW then aX else nil return aS.Animator end local aU,aV,aW,aX,aY,aZ,a_,a0,a1,a2,
a3=function(aU,aV)local aW=aS(aU,aV)local aX=aW and aW.States and aW.States.
EquippedItem local aY=type(aX)=='table'and aX.ItemName or nil if not aY then
local aZ=aU.Model:FindFirstChild'Equipped'local a_=aZ and aZ:
FindFirstChildWhichIsA'Model'aY=a_ and a_.Name end if not aY then return nil end
local aZ=aE and aE[aY]return if type(aZ)=='table'and aZ.DisplayName then aZ.
DisplayName else aY end,function(aU,aV,aW)local aX=aS(aU,aV)local aY=aX and aX.
States and aX.States.LookDirection if typeof(aY)=='Vector3'and aY.Magnitude>0.01
then return aY.Unit end return aW.CFrame.LookVector end,function(aU)local aV,aW=
pcall(aD.IsSquadCharacter,aD,aU)return aV and aW==true end,CFrame.identity,0,0,1
,1,1,1,1 local a4=function(a4)local a5=-a4.Z return Vector2.new(aY+a4.X/a5*a_,aZ
-a4.Y/a5*a_)end local a5,a6,a7,a8,a9,b,ba=function(a5,a6)local a7,a8=aX*a5,aX*a6
local a9,b=-a7.Z,-a8.Z if a9<=ai and b<=ai then return nil,nil end if a9<=ai
then a7=a7:Lerp(a8,(ai-a9)/(b-a9))elseif b<=ai then a8=a8:Lerp(a7,(ai-b)/(a9-b))
end return a4(a7),a4(a8)end,function(a5)local a6=-a5.Z if a6<-aj then return
false end return math.abs(a5.X)<=a6*a0+aj*a2 and math.abs(a5.Y)<=a6*a1+aj*a3 end
,function(a5)local a6,a7,a8,a9=math.huge,math.huge,-math.huge,-math.huge for b,
ba in a5 do local bb,bc=aX*ba.CFrame,af.HitboxRealSizes and af.HitboxRealSizes[
ba]local bd,be=(bc or ba.Size)*0.5,bb.Position local bf,bg,bh=bb.XVector*bd.X,bb
.YVector*bd.Y,bb.ZVector*bd.Z for bi=0,7 do local bj=be+(if bi%2==0 then bf else
-bf)+(if bi%4<2 then bg else-bg)+(if bi<4 then bh else-bh)local bk=-bj.Z if bk<=
ai then return nil end local bl,bm=aY+bj.X/bk*a_,aZ-bj.Y/bk*a_ if bl<a6 then a6=
bl end if bl>a8 then a8=bl end if bm<a7 then a7=bm end if bm>a9 then a9=bm end
end end if a6==math.huge then return nil end return a6,a7,a8,a9 end,function(a5)
local a6=ag[a5]return a6.Color.Value,1-a6.Color.Alpha end,function(a5,a6,a7,a8)
return if a5 then a6.SquadColor else a7,a8 end,function(a5,a6,a7,a8,a9)if a9.
Outline then aK('OutlinedText',a6,at,a9.TextSize,a7,a8,an,a8,a5,true)else aK(
'Text',a6,at,a9.TextSize,a7,a8,a5,true)end end,function(a5,a6,a7,a8,a9)aK('Line'
,a5,a6,a7,a8,a9)end local bb,bc,bd,be=function(bb,bc,bd,be,bf,bg,bh)local bi,bj=
bd-bb,be-bc if bh=='Corners'then local bk,bl=math.max(math.floor(math.min(bi,bj)
*0.25),3),{{Vector2.new(bb,bc),Vector2.new(1,0),Vector2.new(0,1)},{Vector2.new(
bd,bc),Vector2.new(-1,0),Vector2.new(0,1)},{Vector2.new(bb,be),Vector2.new(1,0),
Vector2.new(0,-1)},{Vector2.new(bd,be),Vector2.new(-1,0),Vector2.new(0,-1)}}for
bm,bn in bl do local bo,bp,bq=bn[1],bn[2],bn[3]ba(bo-bp,bo+bp*(bk+1),an,bg*0.8,3
)ba(bo-bq,bo+bq*(bk+1),an,bg*0.8,3)end for bm,bn in bl do local bo,bp,bq=bn[1],
bn[2],bn[3]ba(bo,bo+bp*bk,bf,bg,1)ba(bo,bo+bq*bk,bf,bg,1)end else local bk,bl=
Vector2.new(bb,bc),Vector2.new(bi,bj)aK('Rectangle',bk,bl,an,bg*0.8,0,3)aK(
'Rectangle',bk,bl,bf,bg,0,1)end end,function(bb,bc)local bd=af.Interface.
PlayerList local be,bf,bg=bd and bd.IsSquadCharacter,false if typeof(be)==
'function'then bf,bg=pcall(debug.getupvalue,be,1)end if bf and type(bg)=='table'
then for bh,bi in bg do if type(bi)=='table'and bi.Character==bc and type(bi.
Health)=='table'then local bj=bi.Health[1]if type(bj)=='number'then return math.
clamp(bj/100,0,1)end end end end local bh=bb.Humanoid if bh and bh.Parent and bh
.MaxHealth>0 and bh.Health<bh.MaxHealth then return math.clamp(bh.Health/bh.
MaxHealth,0,1)end if bb.Player and af.EstimateHealth then return af.
EstimateHealth(bb.Player)end return nil end,function(bb,bc,bd,be)local bf=bd-bc
local bg=math.floor(bf*be+0.5)aK('FilledRectangle',Vector2.new(bb-6,bc-1),
Vector2.new(4,bf+2),an,0.8,0)aK('FilledRectangle',Vector2.new(bb-5,bd-bg),
Vector2.new(2,bg),ao:Lerp(ap,be),1,0)end,function(bb,bc)local bd=aA[bc]if bd
then local be=bb.Named[bd]return be and be.Position end local be=bb.Motors[bc]
local bf=be and be.Part1 if bf then return bf.CFrame*be.C1.Position end local bg
=bb.Named[ay[bc][1] ]return bg and bg.Position end local bf,bg,bh=function(bf,bg
,bh)local bi={}for bj,bk in az do local bl,bm=bi[bk[1] ]or be(bf,bk[1]),bi[bk[2]
]or be(bf,bk[2])bi[bk[1] ],bi[bk[2] ]=bl,bm if bl and bm then local bn,bo=a5(bl,
bm)if bn then ba(bn,bo,bg,bh,1)end end end end,function(bf,bg,bh)local bi=
Vector2.new(bf.X,-bf.Y)bi=if bi.Magnitude>0.001 then bi.Unit else Vector2.new(0,
1)local bj,bk=Vector2.new(-bi.Y,bi.X),math.min(aY,aZ)*0.8 local bl=Vector2.new(
aY,aZ)+bi*bk local bm,bn,bo=bl+bi*am,bl+bj*am*0.6,bl-bj*am*0.6 aK(
'FilledTriangle',bm,bn,bo,bg,bh)aK('Triangle',bm,bn,bo,an,bh*0.8,1)end,
RaycastParams.new()bh.FilterType=Enum.RaycastFilterType.Exclude bh.IgnoreWater=
true local bi=function(bi,bj,bk)if bk<(bi.NextSight or 0)then return bi.Seen end
bi.NextSight=bk+aw local bl,bm,bn=bi.Named.Head or bi.Root,bj.CFrame.Position,{
bi.Model,bj}if ah.Character then table.insert(bn,ah.Character)end local bo=
workspace:FindFirstChild'Characters'if bo then table.insert(bn,bo)end bh.
FilterDescendantsInstances=bn bi.Seen=workspace:Raycast(bm,bl.Position-bm,bh)==
nil return bi.Seen end local bj=function(bj,bk,bl,bm,bn,bo)if not bk or not bl.
Chams then aM(bj)return end if bj.ChamsFor~=bj.Parts then aN(bj)bj.ChamsFor=bj.
Parts for bp,bq in bj.Parts do local br=Instance.new'BoxHandleAdornment'br.
Adornee=bq br.ZIndex=5 br.Visible=false br.Parent=aF bj.Chams[bq]=br end end
local bp if bm then bp=bl.SquadColor elseif bl.Rainbow then bp=bl.RainbowColor
elseif bl.VisibleCheck and bi(bj,bn,bo)then bp=bl.VisibleColor else bp=bl.
ChamsColor end local bq=1-bl.Fill*bl.ChamsOpacity*bl.Pulse for br,bs in bj.Chams
do local bt=((af.HitboxRealSizes and af.HitboxRealSizes[br])or br.Size)*av if bs
.Size~=bt then bs.Size=bt end if bs.Color3~=bp then bs.Color3=bp end if bs.
AlwaysOnTop~=bl.Walls then bs.AlwaysOnTop=bl.Walls end if math.abs(bs.
Transparency-bq)>0.004 then bs.Transparency=bq end if not bs.Visible then bs.
Visible=true end end bj.ChamsShown=true end local bk,bl,bm,bn=function(bk,bl,bm,
bn,bo)local bp=bk.Model if bk.Dirty and bn>=bk.NextRebuild then aP(bk)end local
bq=bk.Root if not bq or not bq.Parent or#bk.Parts==0 then aM(bk)return end local
br=bk.Dead local bs=not br and aW(bp)local bt,bu=if br then bl.Show[
'Dead Players']elseif bs then bl.Show['Squad Members']else bl.Show.Enemies,(bq.
Position-bm).Magnitude bt=bt==true and bu<=bl.MaxDistance bj(bk,bt,bl,bs,bo,bn)
if not bt or not bl.Enabled then return end local bv,bw,bx,by,bz=(aX*bq.Position
)local bA=not a6(bv)if not bA then bw,bx,by,bz=a7(bk.Parts)if bw and(by<0 or bw>
aY*2 or bz<0 or bx>aZ*2)then bw,bA=nil,true end end if not bw then if bA and bl.
Arrows then local bB,bC=a9(bs,bl,bl.ArrowColor,bl.ArrowOpacity)bg(bv,bB,bC)end
return end bw,bx=math.floor(bw)-1,math.floor(bx)-1 by,bz=math.ceil(by)+1,math.
ceil(bz)+1 local bB=(bw+by)/2 if bl.Boxes then local bC,bD=a9(bs,bl,bl.BoxColor,
bl.BoxOpacity)bb(bw,bx,by,bz,bC,bD,bl.BoxStyle)end if bl.Skeleton then local bC,
bD=a9(bs,bl,bl.SkeletonColor,bl.SkeletonOpacity)bf(bk,bC,bD)end local bC=bk.
Named.Head if bl.HeadDot and bC then local bD=aX*bC.Position local bE=-bD.Z if
bE>ai then local bF,bG=a9(bs,bl,bl.HeadDotColor,bl.HeadDotOpacity)local bH=math.
clamp(((af.HitboxRealSizes and af.HitboxRealSizes[bC])or bC.Size).Y*0.5/bE*a_,2,
60)aK('Circle',a4(bD),bH,bF,bG,20,1)end end if bl.Look and bC and not br then
local bD,bE=a5(bC.Position,bC.Position+aV(bk,bn,bC)*al)if bD then local bF,bG=
a9(bs,bl,bl.LookColor,bl.LookOpacity)ba(bD,bE,bF,bG,1)end end if bl.Health and
not br then local bD=bc(bk,bp)if bD then bd(bw,bx,bz,bD)end end local bD=bl.
TextSize if bl.Names then local bE,bF,bG=if br then'Corpse'elseif bk.Player then
(if bl.DisplayName then bk.Player.DisplayName else bk.Player.Name)else bp.Name,
a9(bs,bl,bl.NameColor,bl.NameOpacity)b(bE,Vector2.new(bB,bx-bD-2),bF,bG,bl)end
local bE=bz+2 if bl.Distance then local bF=string.format('%d studs',math.round(
bu))b(bF,Vector2.new(bB,bE),bl.TextColor,1,bl)bE+=bD end if bl.Item and not br
then local bF=aU(bk,bn)if bF then b(bF,Vector2.new(bB,bE),bl.TextColor,1,bl)end
end end,{},{},false ae.Connection(aa.RenderStepped:Connect(function()local bo,bp
=ag['Visuals/Players/Enabled'].Value,ag['Visuals/Chams/Enabled'].Value aJ=0 if
not bo and not bp then if not bn then for bq,br in aG do aM(br)end bn=true end
return end bn=false local bq=workspace.CurrentCamera if not bq then return end
local br=bq.ViewportSize aX=bq.CFrame:Inverse()aY,aZ=br.X/2,br.Y/2 a1=math.tan(
math.rad(bq.FieldOfView)/2)a0=a1*br.X/math.max(br.Y,1)a2,a3=math.sqrt(1+a0*a0),
math.sqrt(1+a1*a1)a_=aZ/a1 bl.Enabled=bo bl.Show=ag['Visuals/Players/Show'].
Value or{}bl.MaxDistance=ag['Visuals/Players/MaxDistance'].Value bl.SquadColor=
ag['Visuals/Players/SquadColor'].Value bl.Boxes=ag['Visuals/Players/Boxes'].
Value bl.BoxColor,bl.BoxOpacity=a8'Visuals/Players/Boxes'bl.BoxStyle=ag[
'Visuals/Players/BoxStyle'].Value bl.Names=ag['Visuals/Players/Names'].Value bl.
NameColor,bl.NameOpacity=a8'Visuals/Players/Names'local bs=ag[
'Visuals/Players/Info'].Value or{}bl.Health=bs['Health Bar']==true bl.Distance=
bs.Distance==true bl.Item=bs['Held Item']==true bl.Skeleton=ag[
'Visuals/Players/Skeleton'].Value bl.SkeletonColor,bl.SkeletonOpacity=a8
'Visuals/Players/Skeleton'bl.Arrows=ag['Visuals/Players/Arrows'].Value bl.
ArrowColor,bl.ArrowOpacity=a8'Visuals/Players/Arrows'bl.HeadDot=ag[
'Visuals/Players/HeadDot'].Value bl.HeadDotColor,bl.HeadDotOpacity=a8
'Visuals/Players/HeadDot'bl.Look=ag['Visuals/Players/Look'].Value bl.LookColor,
bl.LookOpacity=a8'Visuals/Players/Look'bl.TextSize=aq[ag[
'Visuals/Players/TextSize'].Value]or aq.Medium bl.Outline=ag[
'Visuals/Players/TextOutline'].Value bl.DisplayName=ag[
'Visuals/Players/NameSource'].Value=='Display Name'bl.TextColor=Color3.new(1,1,1
)bl.Chams=bp bl.ChamsColor,bl.ChamsOpacity=a8'Visuals/Chams/Enabled'bl.Walls=ag[
'Visuals/Chams/Walls'].Value bl.Fill=ag['Visuals/Chams/Fill'].Value bl.
VisibleCheck=ag['Visuals/Chams/Visible'].Value bl.VisibleColor=ag[
'Visuals/Chams/Visible'].Color.Value local bt=ag['Visuals/Chams/Effect'].Value
bl.Pulse=if bt=='Pulse'then 0.55+0.45*math.sin(os.clock()*4)else 1 bl.Rainbow=bt
=='Rainbow'bl.RainbowColor=Color3.fromHSV((os.clock()*0.25)%1,0.75,1)local bu=ah
.Character and ah.Character:FindFirstChild'HumanoidRootPart'local bv,bw=if bu
then bu.Position else bq.CFrame.Position,os.clock()table.clear(bm)for bx,by in
ab:GetPlayers()do local bz=by~=ah and by.Character if bz and bz.Parent then bm[
bz]=true bk(aQ(bz,by,false),bl,bv,bw,bq)end end if bl.Show['Dead Players']then
for bx in aH do if bx.Parent then bm[bx]=true bk(aQ(bx,nil,true),bl,bv,bw,bq)end
end end for bx,by in aG do if not bm[bx]then aO(by)end end end))ad.OnCleanup(
function()for bo,bp in aG do aO(bp)end table.clear(aG)table.clear(aH)end)end end
function a.F()local aa,ab,ac,ad,ae,af=game:GetService'RunService',game:
GetService'Players',game:GetService'CoreGui',a.load'd',a.load't',a.load'o'local
ag,ah,ai,aj,ak,al,am,an,ao,ap,aq,ar,as,at=ad.Flags,ab.LocalPlayer,0.1,6,1,1.04,
0.5,20,30,Color3.new(0,0,0),Color3.new(1,1,1),Color3.fromRGB(255,90,60),{Small=
13,Medium=15,Large=18},DrawingImmediate local au=(at and at.Fonts)or(Drawing and
Drawing.Fonts)or{}local av,aw,ax,ay,az,aA,aB=au.Plex or au.UI or 2,2,{'Head',
'UpperTorso','LowerTorso','LeftUpperArm','LeftLowerArm','LeftHand',
'RightUpperArm','RightLowerArm','RightHand','LeftUpperLeg','LeftLowerLeg',
'LeftFoot','RightUpperLeg','RightLowerLeg','RightFoot'},{Neck={'Head','Neck'},
Waist={'UpperTorso','Waist'},LeftShoulder={'LeftUpperArm','LeftShoulder'},
LeftElbow={'LeftLowerArm','LeftElbow'},LeftWrist={'LeftHand','LeftWrist'},
RightShoulder={'RightUpperArm','RightShoulder'},RightElbow={'RightLowerArm',
'RightElbow'},RightWrist={'RightHand','RightWrist'},LeftHip={'LeftUpperLeg',
'LeftHip'},LeftKnee={'LeftLowerLeg','LeftKnee'},LeftAnkle={'LeftFoot',
'LeftAnkle'},RightHip={'RightUpperLeg','RightHip'},RightKnee={'RightLowerLeg',
'RightKnee'},RightAnkle={'RightFoot','RightAnkle'}},{{'Head','Neck'},{'Neck',
'Waist'},{'Neck','LeftShoulder'},{'LeftShoulder','LeftElbow'},{'LeftElbow',
'LeftWrist'},{'LeftWrist','LeftHand'},{'Neck','RightShoulder'},{'RightShoulder',
'RightElbow'},{'RightElbow','RightWrist'},{'RightWrist','RightHand'},{'Waist',
'LeftHip'},{'LeftHip','LeftKnee'},{'LeftKnee','LeftAnkle'},{'LeftAnkle',
'LeftFoot'},{'Waist','RightHip'},{'RightHip','RightKnee'},{'RightKnee',
'RightAnkle'},{'RightAnkle','RightFoot'}},{Head='Head',LeftHand='LeftHand',
RightHand='RightHand',LeftFoot='LeftFoot',RightFoot='RightFoot'},{'Rare',
'Special','Legacy','Event'}return function(aC)local aD,aE pcall(function()aD=af.
Configs.Zombies end)pcall(function()aE=af.Interface.Inspect end)local aF=ac if
typeof(gethui)=='function'then pcall(function()aF=gethui()end)end local aG,aH,aI
,aJ={},{},{},0 local aK,aL=function(aK,aL,aM,aN,aO,aP,aQ,aR,aS,aU)aJ+=1 local aV
=aI[aJ]if not aV then aV={}aI[aJ]=aV end aV[1],aV[2],aV[3],aV[4],aV[5]=aK,aL,aM,
aN,aO aV[6],aV[7],aV[8],aV[9],aV[10]=aP,aQ,aR,aS,aU end,{Line=5,Circle=6,
FilledCircle=5,Triangle=6,FilledTriangle=5,Rectangle=6,FilledRectangle=5,Text=7,
OutlinedText=9}if at then local aM=at.GetPaint(aw):Connect(function()for aM=1,aJ
do local aN=aI[aM]local aO=aN[1]at[aO](table.unpack(aN,2,aL[aO]+1))end end)ad.
OnCleanup(function()aJ=0 pcall(function()aM:Disconnect()end)end)else warn
[[[ModzAR2] zombie ESP: this executor has no DrawingImmediate, only the highlight and alerts will work]]
end local aM={}local aN,aO,aP,aQ,aR=function(aN)local aO=aM[aN]if aO then return
aO end local aP={}if aD then local aQ,aR=pcall(aD.Get,aD,aN)if aQ and type(aR)==
'table'then for aS,aU in aB do local aV,aW=pcall(function()return aR[aU..'Tag']
end)if aV and aW then table.insert(aP,aU)end end end end aO={Tags=aP,Label=if#aP
>0 then string.format('%s [%s]',aN,table.concat(aP,', '))else aN}aM[aN]=aO
return aO end,function(aN)if aE and aE.GetKnownName then local aO,aP=pcall(aE.
GetKnownName,aE,aN)if aO and type(aP)=='string'then return aP end end return
'Infected'end,function(aN)local aO=aN.StateFolder if not aO or not aO.Parent
then aO=aN.Model:FindFirstChild'Animator'aN.StateFolder=aO end local aP=aO and
aO:FindFirstChild'Buried'return aP~=nil and aP:IsA'ValueBase'and(aP).Value==true
end,function(aN)if aN.ChamsShown then for aO,aP in aN.Chams do aP.Visible=false
end aN.ChamsShown=false end end,function(aN)for aO,aP in aN.Chams do pcall(
function()aP:Destroy()end)end table.clear(aN.Chams)aN.ChamsShown=false aN.
ChamsFor=nil end local aS,aU,aV,aW=function(aS)for aU,aV in aS.Connections do aV
:Disconnect()end aR(aS)aH[aS.Model]=nil end,function(aS,aU)if aS.ChamsFor~=aS.
Parts then aR(aS)aS.ChamsFor=aS.Parts for aV,aW in aS.Parts do local aX=Instance
.new'BoxHandleAdornment'aX.Adornee=aW aX.ZIndex=5 aX.AlwaysOnTop=true aX.Visible
=false aX.Parent=aF aS.Chams[aW]=aX end end local aV,aW=aU.HighlightColor,1-aU.
HighlightOpacity*0.5 for aX,aY in aS.Chams do local aZ=((af.HitboxRealSizes and
af.HitboxRealSizes[aX])or aX.Size)*al if aY.Size~=aZ then aY.Size=aZ end if aY.
Color3~=aV then aY.Color3=aV end if math.abs(aY.Transparency-aW)>0.004 then aY.
Transparency=aW end if not aY.Visible then aY.Visible=true end end aS.ChamsShown
=true end,function(aS)local aU,aV,aW=aS.Model,{},{}for aX,aY in ax do local aZ=
aU:FindFirstChild(aY)if aZ and aZ:IsA'BasePart'then table.insert(aV,aZ)aW[aY]=aZ
end end local aX={}for aY,aZ in ay do local a_=aW[aZ[1] ]local a0=a_ and a_:
FindFirstChild(aZ[2])if a0 and a0:IsA'Motor6D'then aX[aY]=a0 end end local aY=aS
.Parts local aZ=aY~=nil and#aY==#aV if aZ then for a_,a0 in aV do if aY[a_]~=a0
then aZ=false break end end end aS.Parts=if aZ then aY else aV aS.Named=aW aS.
Motors=aX aS.Root=aU:FindFirstChild'HumanoidRootPart'or aU.PrimaryPart or aV[1]
aS.Dirty=#aV<#ax aS.NextRebuild=os.clock()+ak end,function(aS)local aU=aH[aS]if
aU then return aU end aU={Model=aS,Type=aN(aS.Name),Parts={},Named={},Motors={},
Chams={},ChamsShown=false,Connections={},Dirty=true,NextRebuild=0,Distance=0}
local aV=function()aU.Dirty=true aU.NextRebuild=0 end table.insert(aU.
Connections,aS.ChildAdded:Connect(aV))table.insert(aU.Connections,aS.
ChildRemoved:Connect(aV))aH[aS]=aU return aU end local aX=function(aX)for aY,aZ
in aX:GetChildren()do if aZ:IsA'Model'then aG[aZ]=true end end ae.Connection(aX.
ChildAdded:Connect(function(aY)if aY:IsA'Model'then aG[aY]=true end end))ae.
Connection(aX.ChildRemoved:Connect(function(aY)aG[aY]=nil local aZ=aH[aY]if aZ
then aS(aZ)end end))end ae.NewThread(function()local aY=workspace:WaitForChild(
'Zombies',30)if aY then aX(aY)end end)local aY,aZ,a_,a0,a1,a2,a3,a4=CFrame.
identity,0,0,1,1,1,1,1 local a5=function(a5)local a6=-a5.Z return Vector2.new(aZ
+a5.X/a6*a0,a_-a5.Y/a6*a0)end local a6,a7,a8,a9,b,ba=function(a6,a7)local a8,a9=
aY*a6,aY*a7 local b,ba=-a8.Z,-a9.Z if b<=ai and ba<=ai then return nil,nil end
if b<=ai then a8=a8:Lerp(a9,(ai-b)/(ba-b))elseif ba<=ai then a9=a9:Lerp(a8,(ai-
ba)/(b-ba))end return a5(a8),a5(a9)end,function(a6)local a7=-a6.Z if a7<-aj then
return false end return math.abs(a6.X)<=a7*a1+aj*a3 and math.abs(a6.Y)<=a7*a2+aj
*a4 end,function(a6)local a7,a8,a9,b=math.huge,math.huge,-math.huge,-math.huge
for ba,bb in a6 do local bc,bd=aY*bb.CFrame,af.HitboxRealSizes and af.
HitboxRealSizes[bb]local be,bf=(bd or bb.Size)*0.5,bc.Position local bg,bh,bi=bc
.XVector*be.X,bc.YVector*be.Y,bc.ZVector*be.Z for bj=0,7 do local bk=bf+(if bj%2
==0 then bg else-bg)+(if bj%4<2 then bh else-bh)+(if bj<4 then bi else-bi)local
bl=-bk.Z if bl<=ai then return nil end local bm,bn=aZ+bk.X/bl*a0,a_-bk.Y/bl*a0
if bm<a7 then a7=bm end if bm>a9 then a9=bm end if bn<a8 then a8=bn end if bn>b
then b=bn end end end if a7==math.huge then return nil end return a7,a8,a9,b end
,function(a6)local a7=ag[a6]return a7.Color.Value,1-a7.Color.Alpha end,function(
a6,a7,a8,a9,b,ba)ba=ba or b.TextSize if b.Outline then aK('OutlinedText',a7,av,
ba,a8,a9,ap,a9,a6,true)else aK('Text',a7,av,ba,a8,a9,a6,true)end end,function(a6
,a7,a8,a9,b)aK('Line',a6,a7,a8,a9,b)end local bb,bc=function(bb,bc,bd,be,bf,bg,
bh)local bi,bj=bd-bb,be-bc if bh=='Corners'then local bk,bl=math.max(math.floor(
math.min(bi,bj)*0.25),3),{{Vector2.new(bb,bc),Vector2.new(1,0),Vector2.new(0,1)}
,{Vector2.new(bd,bc),Vector2.new(-1,0),Vector2.new(0,1)},{Vector2.new(bb,be),
Vector2.new(1,0),Vector2.new(0,-1)},{Vector2.new(bd,be),Vector2.new(-1,0),
Vector2.new(0,-1)}}for bm,bn in bl do local bo,bp,bq=bn[1],bn[2],bn[3]ba(bo-bp,
bo+bp*(bk+1),ap,bg*0.8,3)ba(bo-bq,bo+bq*(bk+1),ap,bg*0.8,3)end for bm,bn in bl
do local bo,bp,bq=bn[1],bn[2],bn[3]ba(bo,bo+bp*bk,bf,bg,1)ba(bo,bo+bq*bk,bf,bg,1
)end else local bk,bl=Vector2.new(bb,bc),Vector2.new(bi,bj)aK('Rectangle',bk,bl,
ap,bg*0.8,0,3)aK('Rectangle',bk,bl,bf,bg,0,1)end end,function(bb,bc)local bd=aA[
bc]if bd then local be=bb.Named[bd]return be and be.Position end local be=bb.
Motors[bc]local bf=be and be.Part1 if bf then return bf.CFrame*be.C1.Position
end local bg=bb.Named[ay[bc][1] ]return bg and bg.Position end local bd=function
(bd,be,bf)local bg={}for bh,bi in az do local bj,bk=bg[bi[1] ]or bc(bd,bi[1]),bg
[bi[2] ]or bc(bd,bi[2])bg[bi[1] ],bg[bi[2] ]=bj,bk if bj and bk then local bl,bm
=a6(bj,bk)if bl then ba(bl,bm,be,bf,1)end end end end local be,bf,bg,bh=function
(be,bf)local bg=aY*be.Root.Position if not a7(bg)then return end local bh,bi,bj,
bk=a8(be.Parts)if not bh or bj<0 or bh>aZ*2 or bk<0 or bi>a_*2 then return end
bh,bi=math.floor(bh)-1,math.floor(bi)-1 bj,bk=math.ceil(bj)+1,math.ceil(bk)+1
local bl=(bh+bj)/2 if bf.Boxes then bb(bh,bi,bj,bk,bf.BoxColor,bf.BoxOpacity,bf.
BoxStyle)end if bf.Skeleton then bd(be,bf.SkeletonColor,bf.SkeletonOpacity)end
local bm=bf.TextSize if bf.Names then b(aO(be.Model),Vector2.new(bl,bi-bm-2),bf.
NameColor,bf.NameOpacity,bf)end local bn=bk+2 if bf.Type then local bo=be.Type.
Label if aP(be)then bo..=' (buried)'end b(bo,Vector2.new(bl,bn),aq,1,bf)bn+=bm
end if bf.Distance then b(string.format('%d studs',math.round(be.Distance)),
Vector2.new(bl,bn),aq,1,bf)end end,{},0,-math.huge local bi,bj,bk,bl,bm,bn=
function(bi,bj)table.clear(bf)local bk=#bi local bl=table.create(bk,0)for bm=1,
bk do bl[bm]=bm end local bm,bn=function(bm)while bl[bm]~=bm do bl[bm]=bl[bl[bm]
]bm=bl[bm]end return bm end,table.create(bk)for bo,bp in bi do bn[bo]=bp.Root.
Position end local bo=an*an for bp=1,bk-1 do local bq=bn[bp]for br=bp+1,bk do
local bs=bn[br]-bq if bs:Dot(bs)<=bo then local bt,bu=bm(bp),bm(br)if bt~=bu
then bl[bt]=bu end end end end local bp={}for bq,br in bi do local bs=bm(bq)
local bt=bp[bs]if not bt then bt={}bp[bs]=bt end table.insert(bt,br)end for bq,
br in bp do if#br>=bj then table.insert(bf,br)end end end,function(bi,bj)local
bk,bl=math.huge,0 for bm,bn in bf do local bo,bp=Vector3.zero,0 for bq,br in bn
do local bs=br.Root if bs and bs.Parent then bo+=bs.Position bp+=1 end end if bp
>0 then local bq=bo/bp local br=(bq-bj).Magnitude if br<bk then bk,bl=br,bp end
local bs=aY*(bq+Vector3.new(0,4,0))if-bs.Z>ai then local bt,bu=a5(bs),string.
format('HORDE  %d  |  %d studs',bp,math.round(br))b(bu,bt,ar,1,bi,bi.TextSize+2)
end end end return bk,bl end,{},{},false,function(bi,bj)return bi.Distance<bj.
Distance end ae.Connection(aa.RenderStepped:Connect(function()local bo,bp,bq,br=
ag['Visuals/Zombies/Enabled'].Value,ag['Visuals/Zombies/Highlight'].Value,ag[
'Visuals/Zombies/Horde'].Value,ag['Visuals/Zombies/Special'].Value aJ=0 if not
bo and not bp and not bq and not br then if not bm then for bs,bt in aH do aQ(bt
)end table.clear(bf)bm=true end return end bm=false local bs=workspace.
CurrentCamera if not bs then return end local bt=bs.ViewportSize aY=bs.CFrame:
Inverse()aZ,a_=bt.X/2,bt.Y/2 a2=math.tan(math.rad(bs.FieldOfView)/2)a1=a2*bt.X/
math.max(bt.Y,1)a3,a4=math.sqrt(1+a1*a1),math.sqrt(1+a2*a2)a0=a_/a2 bk.
MaxDistance=ag['Visuals/Zombies/MaxDistance'].Value bk.MaxCount=ag[
'Visuals/Zombies/MaxCount'].Value bk.Boxes=ag['Visuals/Zombies/Boxes'].Value bk.
BoxColor,bk.BoxOpacity=a9'Visuals/Zombies/Boxes'bk.BoxStyle=ag[
'Visuals/Zombies/BoxStyle'].Value bk.Names=ag['Visuals/Zombies/Names'].Value bk.
NameColor,bk.NameOpacity=a9'Visuals/Zombies/Names'bk.Skeleton=ag[
'Visuals/Zombies/Skeleton'].Value bk.SkeletonColor,bk.SkeletonOpacity=a9
'Visuals/Zombies/Skeleton'bk.HighlightColor,bk.HighlightOpacity=a9
'Visuals/Zombies/Highlight'bk.Type=ag['Visuals/Zombies/Type'].Value bk.Distance=
ag['Visuals/Zombies/Distance'].Value bk.TextSize=as[ag[
'Visuals/Players/TextSize'].Value]or as.Medium bk.Outline=ag[
'Visuals/Players/TextOutline'].Value local bu=ah.Character and ah.Character:
FindFirstChild'HumanoidRootPart'local bv,bw=if bu then bu.Position else bs.
CFrame.Position,os.clock()table.clear(bl)for bx in aG do if not bx.Parent then
continue end local by=aW(bx)if by.Dirty and bw>=by.NextRebuild then aV(by)end
local bz=by.Root if bz and bz.Parent and#by.Parts>0 then by.Distance=(bz.
Position-bv).Magnitude if by.Distance<=bk.MaxDistance then table.insert(bl,by)
continue end end aQ(by)end if br then for bx,by in bl do if not by.Announced and
#by.Type.Tags>0 then by.Announced=true ad.Notify{Text=string.format(
'%s zombie nearby: %s  |  %d studs',table.concat(by.Type.Tags,', '),by.Model.
Name,math.round(by.Distance)),Icon='info'}end end end if bq then if bw>=bg then
bg=bw+am local bx=#bf>0 bi(bl,ag['Visuals/Zombies/HordeSize'].Value)if not bx
and#bf>0 and bw-bh>=ao then bh=bw local by=0 for bz,bA in bf do by=math.max(by,#
bA)end ad.Notify{Text=string.format('Horde nearby: %d zombies close together',by
),Icon='info'}end end bj(bk,bv)elseif#bf>0 then table.clear(bf)end table.sort(bl
,bn)for bx,by in bl do if bx>bk.MaxCount then aQ(by)continue end if bp then aU(
by,bk)else aQ(by)end if bo then be(by,bk)end end end))ad.OnCleanup(function()for
bo,bp in aH do aS(bp)end table.clear(aH)table.clear(aG)table.clear(bf)end)end
end function a.G()local aa,ab,ac,ad,ae,af=game:GetService'RunService',game:
GetService'Players',game:GetService'CoreGui',a.load'd',a.load't',a.load'o'local
ag,ah,ai,aj,ak,al,am,an=ad.Flags,ab.LocalPlayer,0.1,25,Color3.new(0,0,0),Color3.
new(1,1,1),{Small=13,Medium=15,Large=18},DrawingImmediate local ao=(an and an.
Fonts)or(Drawing and Drawing.Fonts)or{}local ap,aq=ao.Plex or ao.UI or 2,2
return function(ar)local as=ac if typeof(gethui)=='function'then pcall(function(
)as=gethui()end)end local at,au={},0 local av,aw=function(av,aw,ax,ay,az,aA,aB,
aC,aD,aE)au+=1 local aF=at[au]if not aF then aF={}at[au]=aF end aF[1],aF[2],aF[3
],aF[4],aF[5]=av,aw,ax,ay,az aF[6],aF[7],aF[8],aF[9],aF[10]=aA,aB,aC,aD,aE end,{
Line=5,Circle=6,FilledCircle=5,Triangle=6,FilledTriangle=5,Rectangle=6,
FilledRectangle=5,Text=7,OutlinedText=9}if an then local ax=an.GetPaint(aq):
Connect(function()for ax=1,au do local ay=at[ax]local az=ay[1]an[az](table.
unpack(ay,2,aw[az]+1))end end)ad.OnCleanup(function()au=0 pcall(function()ax:
Disconnect()end)end)else warn
[[[ModzAR2] vehicle ESP: this executor has no DrawingImmediate, only the highlight will work]]
end local ax=setmetatable({},{__mode='k'})local ay,az=function(ay)local az=ax[ay
]if not az then local aA,aB=pcall(function()return af.Interface.Vehicle:
GetDisplayName(ay)end)az=if aA and type(aB)=='string'then aB else ay.Name ax[ay]
=az end return az end,setmetatable({},{__mode='k'})local aA,aB,aC,aD,aE,aF=
function(aA,aB,aC)local aD=az[aA]if not aD or not aD.Parent then aD=Instance.new
'Highlight'aD.Name='ModzAR2Vehicle'aD.DepthMode=Enum.HighlightDepthMode.
AlwaysOnTop aD.OutlineTransparency=0 aD.Parent=as az[aA]=aD end aD.Adornee=aA aD
.FillColor=aB aD.OutlineColor=aB aD.FillTransparency=1-aC*0.35 aD.Enabled=true
end,function(aA)local aB=az[aA]if aB then aB.Enabled=false end end,CFrame.
identity,0,0,1 local aG,aH,aI,aJ,aK=function(aG,aH)local aI,aJ=aC*aG,aH*0.5
local aK,aL,aM,aN,aO,aP,aQ,aR=aI.Position,aI.XVector*aJ.X,aI.YVector*aJ.Y,aI.
ZVector*aJ.Z,math.huge,math.huge,-math.huge,-math.huge for aS=0,7 do local aU=aK
+(if aS%2==0 then aL else-aL)+(if aS%4<2 then aM else-aM)+(if aS<4 then aN else-
aN)local aV=-aU.Z if aV<=ai then return nil end local aW,aX=aD+aU.X/aV*aF,aE-aU.
Y/aV*aF if aW<aO then aO=aW end if aW>aQ then aQ=aW end if aX<aP then aP=aX end
if aX>aR then aR=aX end end return aO,aP,aQ,aR end,function(aG)local aH=aC*aG
local aI=-aH.Z if aI<=ai then return nil end return Vector2.new(aD+aH.X/aI*aF,aE
-aH.Y/aI*aF)end,function(aG)local aH=ag[aG]return aH.Color.Value,1-aH.Color.
Alpha end,function(aG,aH,aI,aJ,aK)if aK.Outline then av('OutlinedText',aH,ap,aK.
TextSize,aI,aJ,ak,aJ,aG,true)else av('Text',aH,ap,aK.TextSize,aI,aJ,aG,true)end
end,function(aG,aH,aI,aJ,aK,aL,aM)local aN,aO=aI-aG,aJ-aH if aM=='Corners'then
local aP,aQ=math.max(math.floor(math.min(aN,aO)*0.25),3),{{Vector2.new(aG,aH),
Vector2.new(1,0),Vector2.new(0,1)},{Vector2.new(aI,aH),Vector2.new(-1,0),Vector2
.new(0,1)},{Vector2.new(aG,aJ),Vector2.new(1,0),Vector2.new(0,-1)},{Vector2.new(
aI,aJ),Vector2.new(-1,0),Vector2.new(0,-1)}}for aR,aS in aQ do local aU,aV,aW=aS
[1],aS[2],aS[3]av('Line',aU-aV,aU+aV*(aP+1),ak,aL*0.8,3)av('Line',aU-aW,aU+aW*(
aP+1),ak,aL*0.8,3)end for aR,aS in aQ do local aU,aV,aW=aS[1],aS[2],aS[3]av(
'Line',aU,aU+aV*aP,aK,aL,1)av('Line',aU,aU+aW*aP,aK,aL,1)end else local aP,aQ=
Vector2.new(aG,aH),Vector2.new(aN,aO)av('Rectangle',aP,aQ,ak,aL*0.8,0,3)av(
'Rectangle',aP,aQ,aK,aL,0,1)end end local aL,aM,aN,aO,aP,aQ=function(aL,aM,aN,aO
,aP)local aQ,aR,aS,aU=aG(aM,aN)if not aQ then local aV=aH(aM.Position)if aV and
aP.Names then aJ(ay(aL),aV,aP.NameColor,aP.NameOpacity,aP)end return end if aS<0
or aQ>aD*2 or aU<0 or aR>aE*2 then return end aQ,aR=math.floor(aQ)-1,math.floor(
aR)-1 aS,aU=math.ceil(aS)+1,math.ceil(aU)+1 local aV=(aQ+aS)/2 if aP.Boxes then
aK(aQ,aR,aS,aU,aP.BoxColor,aP.BoxOpacity,aP.BoxStyle)end if aP.Tracers then av(
'Line',Vector2.new(aD,aE*2),Vector2.new(aV,aU),aP.TracerColor,aP.TracerOpacity,1
)end if aP.Names then aJ(ay(aL),Vector2.new(aV,aR-aP.TextSize-2),aP.NameColor,aP
.NameOpacity,aP)end if aP.Distance then aJ(string.format('%d studs',math.round(
aO)),Vector2.new(aV,aU+2),al,1,aP)end end,{},{},false,function(aL,aM)return aL.
Distance<aM.Distance end,function()for aL,aM in az do aM.Enabled=false end end
ae.Connection(aa.RenderStepped:Connect(function()au=0 if not ag[
'Visuals/Vehicles/Enabled'].Value then if not aO then aQ()aO=true end return end
aO=false local aR,aS=workspace.CurrentCamera,workspace:FindFirstChild'Vehicles'
if not aR or not aS then return end local aU=aR.ViewportSize aC=aR.CFrame:
Inverse()aD,aE=aU.X/2,aU.Y/2 aF=aE/math.tan(math.rad(aR.FieldOfView)/2)aM.Boxes=
ag['Visuals/Vehicles/Boxes'].Value aM.BoxColor,aM.BoxOpacity=aI
'Visuals/Vehicles/Boxes'aM.BoxStyle=ag['Visuals/Vehicles/BoxStyle'].Value aM.
Names=ag['Visuals/Vehicles/Names'].Value aM.NameColor,aM.NameOpacity=aI
'Visuals/Vehicles/Names'aM.Distance=ag['Visuals/Vehicles/Distance'].Value aM.
Tracers=ag['Visuals/Vehicles/Tracers'].Value aM.TracerColor,aM.TracerOpacity=aI
'Visuals/Vehicles/Tracers'local aV,aW,aX=ag['Visuals/Vehicles/Highlight'].Value,
aI'Visuals/Vehicles/Highlight'local aY=ag['Visuals/Vehicles/MaxDistance'].Value
aM.TextSize=am[ag['Visuals/Players/TextSize'].Value]or am.Medium aM.Outline=ag[
'Visuals/Players/TextOutline'].Value local aZ=ah.Character and ah.Character:
FindFirstChild'HumanoidRootPart'local a_=if aZ then aZ.Position else aR.CFrame.
Position table.clear(aN)for a0,a1 in aS:GetChildren()do if a1:IsA'Model'then
local a2,a3=a1:GetBoundingBox()local a4=(a2.Position-a_).Magnitude if a4<=aY
then table.insert(aN,{Model=a1,Frame=a2,Size=a3,Distance=a4})continue end end
aB(a1)end table.sort(aN,aP)for a0,a1 in aN do if aV and a0<=aj then aA(a1.Model,
aW,aX)else aB(a1.Model)end aL(a1.Model,a1.Frame,a1.Size,a1.Distance,aM)end end))
ad.OnCleanup(function()for aR,aS in az do pcall(aS.Destroy,aS)end table.clear(az
)end)end end function a.H()local aa,ab,ac,ad,ae,af=game:GetService'RunService',
game:GetService'Players',game:GetService'CollectionService',a.load'd',a.load't',
a.load'o'local ag,ah,ai,aj,ak,al,am,an,ao=ad.Flags,ab.LocalPlayer,0.25,250,3,3,
Color3.new(0,0,0),{Small=13,Medium=15,Large=18},DrawingImmediate local ap=(ao
and ao.Fonts)or(Drawing and Drawing.Fonts)or{}local aq,ar,as,at,au,av,aw,ax=ap.
Plex or ap.UI or 2,2,'Entity Loot Node','Entity Loot Group','Entity Deployable',
{Firearm='Weapons',Melee='Weapons',Explosive='Weapons',['Placed Explosive']=
'Weapons',Detonator='Weapons',Ammo='Ammo',Attachment='Attachments',Medical=
'Medical',Consumable='Food',Backpack='Clothing'},{Accessory=true,Belt=true,
Bottom=true,Hat=true,Top=true,Vest=true},{Rare='RareItem',Special='SpecialItem',
Legacy='LegacyItem',Event='EventItem'}return function(ay)local az,aA=(af.
Libraries.Entities)pcall(function()aA=af.Configs.ItemData end)local aB=function(
aB)if not aB then return'Other'end if aB.SubType=='Magazine'then return'Ammo'end
if aB.EquipSlot and aw[aB.EquipSlot]then return'Clothing'end return av[aB.Type]
or'Other'end local aC,aD=function(aC,aD,aE)if not aE[aB(aC)]then return false
end local aF=false if aC then for aG,aH in ax do if aC[aH]then aF=true if aD[aG]
then return true end end end end return not aF and aD.Normal==true end,{[as]={},
[at]={},[au]={}}for aE,aF in aD do local aG=function(aG)if aG:IsDescendantOf(
workspace)then aF[aG]=true end end for aH,aI in ac:GetTagged(aE)do aG(aI)end ae.
Connection(ac:GetInstanceAddedSignal(aE):Connect(aG))ae.Connection(ac:
GetInstanceRemovedSignal(aE):Connect(function(aH)aF[aH]=nil end))end local aE,aF
,aG,aH=function(aE)local aF=az:Find(aE)if aF and not aF.Destroyed and aF.
GetState then return aF end return nil end,function(aE)if aE:IsA'BasePart'then
return aE end if aE:IsA'Model'then return aE.PrimaryPart or aE:
FindFirstChildWhichIsA('BasePart',true)end return nil end,function(aE)local aF=
aA and aA[aE]return aF and aF.DisplayName or aE,aF end,{}pcall(function()for aI,
aJ in aA do if type(aJ)=='table'and type(aJ.DeployableModelName)=='string'and aJ
.DisplayName then aH[aJ.DeployableModelName]=aJ.DisplayName end end end)local aI
,aJ,aK={},0,{}local aL,aM=function(aL,aM,aN,aO,aP,aQ)aJ+=1 local aR=aI[aJ]if not
aR then aR={}aI[aJ]=aR end aR.Part,aR.Label,aR.Color,aR.Opacity,aR.Distance,aR.
Loot=aL,aM,aN,aO,aP,aQ end,function(aL)local aM=ag[aL]return aM.Color.Value,1-aM
.Color.Alpha end local aN=function()aJ=0 local aN=ag['World/Loot/Enabled'].Value
local aO,aP,aQ,aR=aN and ag['World/Loot/Containers'].Value,aN and ag[
'World/Loot/Items'].Value,ag['World/Deployables'].Value,ag['World/Loot/Alert'].
Value if not(aO or aP or aQ or aR)then return end local aS,aU=workspace.
CurrentCamera,ah.Character and ah.Character:FindFirstChild'HumanoidRootPart'
local aV=if aU then aU.Position elseif aS then aS.CFrame.Position else nil if
not aV then return end local aW,aX,aY,aZ=ag['World/Loot/MaxDistance'].Value,ag[
'World/Loot/AlertRange'].Value,ag['World/Loot/Rarity'].Value or{},ag[
'World/Loot/Category'].Value or{}if aP or aR then local a_,a0,a1=math.max(if aP
then aW else 0,if aR then aX else 0),aM'World/Loot/Items'local a2,a3={},0 for a4
in aD[as]do if not a4:IsA'BasePart'or(a4.Position-aV).Magnitude>a_+10 then
continue end local a5=aE(a4)local a6=a5 and a5:GetState'DrawItems'if type(a6)~=
'table'then continue end local a7=a5.LootModels or{}for a8,a9 in a6 do if type(
a9)~='table'or type(a9.Name)~='string'then continue end local b=a7[a8]if b and
not b.Parent then continue end local ba=b and b.PrimaryPart or a4 local bb,bc,bd
=(ba.Position-aV).Magnitude,aG(a9.Name)if not aC(bd,aY,aZ)then continue end if
aP and bb<=aW then aL(ba,if a9.BagEmpty==true then bc..' (empty)'else bc,a0,a1,
bb,true)end if aR and bb<=aX then local be=tostring(a5.Id)..tostring(a8)if not
aK[be]then aK[be]=true if#a2<ak then table.insert(a2,`{bc} nearby ({math.floor(
bb)} studs)`)else a3+=1 end end end end end for a4,a5 in a2 do ad.Notify{Text=a5
,Icon='search'}end if a3>0 then ad.Notify{Text=`{a3} more items nearby`,Icon=
'search'}end end if aO then local a_,a0=aM'World/Loot/Containers'for a1 in aD[at
]do local a2=a1:IsA'Model'and a1.PrimaryPart if not a2 then continue end local
a3=(a2.Position-aV).Magnitude local a4=a3<=aW and aE(a1)if not a4 then continue
end local a5=a4.Interactable local a6=a5 and a5.VicinityTitle or'Container'if a4
:GetState'Locked'==true then a6 ..=' (locked)'end aL(a2,a6,a_,a0,a3,true)end end
if aQ then local a_,a0=aM'World/Deployables'for a1 in aD[au]do local a2=aF(a1)if
not a2 then continue end local a3=(a2.Position-aV).Magnitude if a3<=aW and aE(a1
)then aL(a2,aH[a1.Name]or(aG(a1.Name)),a_,a0,a3)end end end for a_=aJ+1,#aI do
aI[a_].Part=nil end if aJ>aj then local a_=table.move(aI,1,aJ,1,{})table.sort(a_
,function(a0,a1)return a0.Distance<a1.Distance end)table.move(a_,1,aJ,1,aI)end
end ae.NewThread(function()while true do local aO,aP=pcall(aN)if not aO then aJ=
0 warn('[ModzAR2] loot ESP:',aP)end task.wait(ai)end end)local aO,aP={},0
local aQ,aR=function(aQ,aR,aS,aU,aV,aW,aX,aY,aZ,a_)aP+=1 local a0=aO[aP]if not
a0 then a0={}aO[aP]=a0 end a0[1],a0[2],a0[3],a0[4],a0[5]=aQ,aR,aS,aU,aV a0[6],a0
[7],a0[8],a0[9],a0[10]=aW,aX,aY,aZ,a_ end,{FilledCircle=5,Circle=6,Text=7,
OutlinedText=9}if not ao then warn
[[[ModzAR2] loot ESP: this executor has no DrawingImmediate, nothing will be drawn]]
return end local aS=ao.GetPaint(ar):Connect(function()for aS=1,aP do local aU=aO
[aS]local aV=aU[1]ao[aV](table.unpack(aU,2,aR[aV]+1))end end)ad.OnCleanup(
function()aP=0 aJ=0 table.clear(aI)pcall(function()aS:Disconnect()end)end)ae.
Connection(aa.RenderStepped:Connect(function()aP=0 local aU=workspace.
CurrentCamera if aJ==0 or not aU then return end local aV,aW,aX,aY=ag[
'World/Loot/Names'].Value,an[ag['Visuals/Players/TextSize'].Value]or an.Medium,
ag['Visuals/Players/TextOutline'].Value,ah.Character and ah.Character:
FindFirstChild'HumanoidRootPart'local aZ=if aY then aY.Position else aU.CFrame.
Position for a_=1,math.min(aJ,aj)do local a0=aI[a_]local a1=a0.Part if not a1 or
not a1:IsDescendantOf(workspace)then continue end local a2=a1.Position local a3,
a4=aU:WorldToViewportPoint(a2)if not a4 then continue end local a5=Vector2.new(
a3.X,a3.Y)aQ('FilledCircle',a5,al+1,am,a0.Opacity,12)aQ('FilledCircle',a5,al,a0.
Color,a0.Opacity,12)if aV or not a0.Loot then local a6,a7=`{a0.Label} [{math.
floor((a2-aZ).Magnitude)}]`,Vector2.new(a3.X,a3.Y-al-aW-1)if aX then aQ(
'OutlinedText',a7,aq,aW,a0.Color,a0.Opacity,am,a0.Opacity,a6,true)else aQ('Text'
,a7,aq,aW,a0.Color,a0.Opacity,a6,true)end end end end))end end function a.I()
local aa,ab,ac,ad,ae,af=game:GetService'RunService',game:GetService
'UserInputService',game:GetService'Players',a.load'd',a.load't',a.load'o'local
ag,ah,ai,aj,ak=ad.Flags,Color3.new(0,0,0),DrawingImmediate,4,{Cross={0,90,180,
270},Star={0,45,90,135,180,225,270,315},Triangle={0,120,240},Circle={}}return
function(al)local am,an,ao,ap=af.Libraries.Bullets,af.Libraries.Raycasting,{},0
local aq,ar=function(aq,ar,as,at,au,av,aw)ap+=1 local ax=ao[ap]if not ax then ax
={}ao[ap]=ax end ax[1],ax[2],ax[3],ax[4],ax[5],ax[6],ax[7]=aq,ar,as,at,au,av,aw
end,{Line=5,Circle=6,FilledCircle=5}if ai then local as=ai.GetPaint(aj):Connect(
function()for as=1,ap do local at=ao[as]local au=at[1]ai[au](table.unpack(at,2,
ar[au]+1))end end)ad.OnCleanup(function()ap=0 pcall(function()as:Disconnect()end
)end)else warn[[[ModzAR2] crosshair: this executor has no DrawingImmediate]]
end local as=-math.huge ae.Connection(am.LocalHit:Connect(function(at)if an:
IsHitCharacter(at)or an:IsHitZombie(at)then as=os.clock()end end))local at,au,av
,aw,ax=0,0,0,0,function(at)local au=af.Classes.Players.get()local av,aw=au and
au.Character,af.Libraries.Cameras:GetCamera'Character'if not av or not aw then
return 0 end local ax,ay=am:GetSpreadAngle(av,aw),math.tan(math.rad(at.
FieldOfView)/2)return math.tan(ax)/ay*(at.ViewportSize.Y/2)end ae.Connection(aa.
RenderStepped:Connect(function(ay)local az=ag['Visuals/Crosshair/Enabled']ap=0
local aA=workspace.CurrentCamera if not az.Value or not aA then return end local
aB,aC,aD,aE,aF,aG,aH,aI,aJ=os.clock(),ag['Visuals/Crosshair/Length'].Value,ag[
'Visuals/Crosshair/Thickness'].Value,ag['Visuals/Crosshair/Style'].Value,ag[
'Visuals/Crosshair/Outline'].Value,ag['Visuals/Crosshair/Gap'].Value,if ag[
'Visuals/Crosshair/Position'].Value=='Mouse'then ab:GetMouseLocation()else aA.
ViewportSize/2,1-math.exp(-ay*14),0 if ag['Visuals/Crosshair/Spread'].Value then
local aK,aL=pcall(ax,aA)aJ=if aK and type(aL)=='number'then aL else 0 end av+=(
aJ-av)*aI local aK=0 if ag['Visuals/Crosshair/Moving'].Value then local aL=ac.
LocalPlayer.Character and ac.LocalPlayer.Character:FindFirstChild
'HumanoidRootPart'if aL then aK=math.clamp(Vector3.new(aL.AssemblyLinearVelocity
.X,0,aL.AssemblyLinearVelocity.Z).Magnitude/16,0,1.5)*6 end end aw+=(aK-aw)*aI
local aL=false if ag['Visuals/Crosshair/Kick'].Value or ag[
'Visuals/Crosshair/Rotation'].Value=='On Shoot'then local aM=af.Classes.Players.
get()local aN=aM and aM.Character and aM.Character.EquippedItem aL=ab:
IsMouseButtonPressed(Enum.UserInputType.MouseButton1)and aN~=nil and aN.Type==
'Firearm'end au=if aL then 1 else math.max(au-ay*5,0)local aM,aN=if ag[
'Visuals/Crosshair/Kick'].Value then au*5 else 0,if ag['Visuals/Crosshair/Pulse'
].Value then math.sin(aB*5)*2.5 else 0 aG=math.max(aG+av+aw+aM+aN,0)local aO,aP=
ag['Visuals/Crosshair/Rotation'].Value,ag['Visuals/Crosshair/Speed'].Value if aO
=='Constant'then at=(at+aP*ay)%360 elseif aO=='On Shoot'then at=(at+aP*ay*au)%
360 elseif aO=='Swing'then at=math.sin(aB*2)*aP/6 else at=0 end local aQ,aR=az.
Color.Value,1-az.Color.Alpha if ag['Visuals/Crosshair/Rainbow'].Value then aQ=
Color3.fromHSV((aB*0.25)%1,1,1)end local aS,aU=ag['Visuals/Crosshair/HitMarker']
,math.max(ag['Visuals/Crosshair/HitTime'].Value,0.05)local aV=(aB-as)/aU if aS.
Value and ag['Visuals/Crosshair/Flash'].Value and aV<1 then aQ=aS.Color.Value:
Lerp(aQ,math.clamp(aV,0,1))end local aW,aX,aY=ak[aE]or ak.Cross,{},{}for aZ,a_
in aW do if aE=='Cross'and a_==0 and ag['Visuals/Crosshair/TStyle'].Value then
continue end local a0=math.rad(a_+at)local a1=Vector2.new(math.sin(a0),-math.
cos(a0))local a2,a3=aH+a1*aG,aH+a1*(aG+aC)table.insert(aY,{a2,a3})table.insert(
aX,{a2-a1,a3+a1})end if aF then for aZ,a_ in aX do aq('Line',a_[1],a_[2],ah,aR*
0.8,aD+2)end end for aZ,a_ in aY do aq('Line',a_[1],a_[2],aQ,aR,aD)end if aE==
'Circle'then local aZ=aG+aC/2 if aF then aq('Circle',aH,aZ,ah,aR*0.8,48,aD+2)end
aq('Circle',aH,aZ,aQ,aR,48,aD)end if ag['Visuals/Crosshair/Dot'].Value then if
aF then aq('FilledCircle',aH,aD+1,ah,aR*0.8,16)end aq('FilledCircle',aH,aD,aQ,aR
,16)end if aS.Value and aV<1 then local aZ,a_=1-math.clamp(aV,0,1),aG+4+aV*14
for a0=1,4 do local a1=math.rad(45+(a0-1)*90)local a2=Vector2.new(math.sin(a1),-
math.cos(a1))aq('Line',aH+a2*a_,aH+a2*(a_+6),aS.Color.Value,aZ,aD)end end end))
end end function a.J()local aa,ab,ac,ad=game:GetService'RunService',game:
GetService'Lighting',a.load'd',a.load'o'local ae,af=ac.Flags,Color3.fromRGB(178,
178,178)return function(ag)local ah,ai,aj,ak,al=ad.Libraries.Lighting,ad.
Libraries.Cameras,ad.Libraries.UserSettings,{},0 local am,an=function(am,an,ao)
local ap=ak[am]if not ap then ap={}ak[am]=ap end local aq,ar=am[an],ap[an]if not
ar then ar={Original=aq}ap[an]=ar elseif aq~=ar.Written then ar.Original=aq end
if type(ao)=='function'then ao=ao(ar.Original)end if aq~=ao then am[an]=ao end
ar.Written=am[an]ar.Frame=al end,function(am,an,ao)pcall(function()if am[an]==ao
.Written then am[an]=ao.Original end end)ak[am][an]=nil if next(ak[am])==nil
then ak[am]=nil end end local ao,ap,aq,ar,as,at=function()for ao,ap in ak do for
aq,ar in ap do if ar.Frame~=al then an(ao,aq,ar)end end end end,function()for ao
,ap in ak do for aq,ar in ap do an(ao,aq,ar)end end end,function(ao,ap)for aq,ar
in{ab,workspace.CurrentCamera}do if ar then for as,at in ar:GetChildren()do if
at:IsA(ao)then ap(at)end end end end end,function(ao)am(ao,'Enabled',false)end,
function()local ao,ap,aq=pcall(function()return debug.getupvalue(ah.SetMode,1),
debug.getupvalue(ah.SetMode,2)end)if ao and(ap==nil or type(ap)=='number')and(aq
==nil or type(aq)=='string')then return true,ap,aq end return false end local au
,av,aw,ax=function()local au,av,aw=as()local ax=ae['World/CustomTime'].Value and
(ae['World/TimeOfDay'].Value*60)%1440 or nil if not au or aw~=nil then at=nil
return end if ax and av~=ax then ah:SetMode(nil,ax)at=ax elseif not ax and at
and av==at then ah:SetMode(nil,nil)at=nil end end,function()local au=ai:
GetCamera'Character'if not au then return end local av,aw,ax,ay=nil,nil,pcall(
debug.getupvalue,au.GetAnimationSpringValue,1)if ax and type(ay)=='table'and
type(ay.SnapTo)=='function'then av=ay end local az,aA=pcall(debug.getupvalues,au
.Flinch)if az then for aB,aC in aA do if type(aC)=='table'and typeof(rawget(aC,
'p'))=='Vector3'and typeof(rawget(aC,'v'))=='Vector3'then aw=aC end end end
return av,aw end aa:BindToRenderStep('ModzAR2 No Shake',9,function()if not ae[
'World/NoShake'].Value then return end if not aw or not ax then aw,ax=av()end if
aw then aw:SnapTo()end if ax then ax.p=Vector3.zero ax.v=Vector3.zero end end)aa
:BindToRenderStep('ModzAR2 Lighting',Enum.RenderPriority.Last.Value,function()
al+=1 pcall(au)local ay,az=ab:FindFirstChildOfClass'Atmosphere',ab:
FindFirstChild'ColorCorrection'if ae['World/Fullbright'].Value then am(ab,
'Ambient',af)am(ab,'OutdoorAmbient',af)am(ab,'Brightness',function(aA)return
math.max(aA,2)end)am(ab,'ExposureCompensation',function(aA)return math.max(aA,0)
end)if az then am(az,'Brightness',function(aA)return math.max(aA,0)end)end end
if ae['World/NoFog'].Value then am(ab,'FogEnd',1e6)am(ab,'FogStart',1e6)if ay
then am(ay,'Density',0)am(ay,'Haze',0)end end if ae['World/NoShadows'].Value
then am(ab,'GlobalShadows',false)end if ae['World/NoClouds'].Value then local aA
=workspace.Terrain:FindFirstChildOfClass'Clouds'if aA then am(aA,'Enabled',false
)end end if ae['World/CustomTime'].Value and at then am(ab,'ClockTime',at/60)end
local aA=ae['World/SkyColor']if aA.Value and ay then am(ay,'Color',aA.Color.
Value)am(ay,'Decay',aA.Color.Value)end local aB=ae['World/Saturation'].Value if
aB~=0 and az then am(az,'Saturation',function(aC)return math.clamp(aC+aB,-1,1)
end)end if ae['World/NoBlur'].Value then aq('BlurEffect',ar)aq(
'DepthOfFieldEffect',ar)end if ae['World/NoBloom'].Value then aq('BloomEffect',
ar)end if ae['World/NoSunRays'].Value then aq('SunRaysEffect',ar)end if ae[
'World/NoWater'].Value then for aC,aD in{'WaterBlur','UnderWater'}do local aE=ab
:FindFirstChild(aD)if aE and aE:IsA'PostEffect'then ar(aE)end end end if ae[
'World/FOV/Enabled'].Value then local aC=ae['World/FOV/Amount'].Value for aD,aE
in{'FP Camera FoV','TP Camera FoV'}do local aF=aj:GetSettingConfig(aE)if type(aF
)=='table'and type(aF.Value)=='number'then am(aF,'Value',aC)end end end ao()end)
local ay,az=1 aa:BindToRenderStep('ModzAR2 Zoom Restore',Enum.RenderPriority.
First.Value,function()if az then az.Camera.FieldOfView=az.FieldOfView az=nil ad.
ZoomReal=nil end end)aa:BindToRenderStep('ModzAR2 Zoom',Enum.RenderPriority.
Last.Value,function(aA)local aB=if ae['World/Zoom/Enabled'].Value and not ad.
SpectateTarget then ae['World/Zoom/Amount'].Value else 1 ay+=(aB-ay)*(1-math.
exp(-14*aA))if math.abs(aB-ay)<0.005 then ay=aB end local aC=workspace.
CurrentCamera if ay>1.001 and aC then az={Camera=aC,FieldOfView=aC.FieldOfView}
ad.ZoomReal=aC.FieldOfView aC.FieldOfView=math.deg(2*math.atan(math.tan(math.
rad(aC.FieldOfView)/2)/ay))end end)ac.OnCleanup(function()aa:
UnbindFromRenderStep'ModzAR2 Zoom Restore'aa:UnbindFromRenderStep
'ModzAR2 Zoom'if az then az.Camera.FieldOfView=az.FieldOfView az=nil end ad.
ZoomReal=nil end)ac.OnCleanup(function()aa:UnbindFromRenderStep
'ModzAR2 Lighting'aa:UnbindFromRenderStep'ModzAR2 No Shake'ap()local aA,aB,
aC=as()if at and aA and aC==nil and aB==at then pcall(ah.SetMode,ah,nil,nil)end
at=nil end)end end function a.K()local aa,ab,ac,ad,ae=game:GetService'Players',
game:GetService'RunService',a.load'd',a.load't',a.load'o'local af,ag,ah=ac.Flags
,4,'ModzAR2 Third Person'return function(ai)local aj for ak,al in debug.
getupvalues(ae.Libraries.Network.Add)do if type(al)=='table'and rawget(al,
'Teleport Sequence')then aj=al break end end local ak,al,am,an,ao,ap,aq,ar,as,at
,au,av,aw=aj and aj['Teleport Sequence'],150,false,false,false,1.5,6,false,0,
false if aj then aj['Teleport Sequence']=function(ax,...)if aw and typeof(ax)==
'Vector3'then local ay=aw()aw=nil if ay then ax,at=ay,true end end local ay=
table.pack(ak(ax,...))if ar then as=os.clock()+ap end return table.unpack(ay,1,
ay.n)end ac.OnCleanup(function()aj['Teleport Sequence']=ak end)end local ax,ay=0
,aj and aj.Rubberbanding if ay then aj.Rubberbanding=function(az,...)if az then
ax=os.clock()end return ay(az,...)end ac.OnCleanup(function()aj.Rubberbanding=ay
end)end local az,aA,aB,aC,aD=function(az)if an then return end local aA=ae.
Classes.Players.get()local aB=aA and aA.Character if not aB or not aB.RootPart
then ac.Notify('Spawn in first.','info')return end if not ak then ac.Notify(
"The game's teleport was not found.",'info')return end an=true local aC,aD=
pcall(ak,az,true,true)an=false if not aC then warn('[ModzAR2] teleport:',aD)
end end,10,false,function(az)local aA=ae.Classes.Players.get()return aA.
Character~=az or az.Health:Get()<=0 end local aE=function(aE,aF)local aG,aH,aI=
aF.Position,(os.clock())if af['Misc/Kill/Method'].Value=='Void'then aF.CFrame=
CFrame.new(aG.X,workspace.FallenPartsDestroyHeight-100,aG.Z)aF.
AssemblyLinearVelocity=Vector3.zero else aF.CFrame=aF.CFrame+Vector3.new(0,af[
'Misc/Kill/Height'].Value,0)aF.AssemblyLinearVelocity=Vector3.new(0,-al,0)aE.
FallingStarted=aF.Position.Y end while os.clock()-aH<9 do task.wait()if aC(aE)
then return true end if not aF.Parent then local aJ=os.clock()while os.clock()-
aJ<4 do if aC(aE)then return true end task.wait(0.1)end return false end if ax>=
aH then return false end if aF.Position.Y<aG.Y+25 and os.clock()-aH>0.5 then aI=
aI or os.clock()if os.clock()-aI>1.5 then return false end end end return false
end local aF=function()if aB then return nil end local aF=ae.Classes.Players.
get()local aG=aF and aF.Character local aH=aG and aG.RootPart if not aH then ac.
Notify('Spawn in first.','info')return false elseif aG.Sitting then ac.Notify(
'Get out of the vehicle first.','info')return false elseif af[
'Misc/Float/Enabled'].Value then ac.Notify('Turn Float off first.','info')return
false end aB=true au,ao=aH.Position,true task.delay(150,function()ao=false end)
local aI=false for aJ=1,aA do aH=aG.RootPart if aC(aG)then aI=true break end if
not aH or not aH.Parent then break end if aJ>1 then ac.Notify(`Force kill: try {
aJ} of {aA}`,'info')end if aE(aG,aH)then aI=true break end local aK=os.clock()
while aG.Rubberbanding and os.clock()-aK<5 and not aC(aG)do task.wait(0.1)end if
aC(aG)then aI=true break end task.wait(0.5)end aB=false if not aI then ao=false
ac.Notify('Force kill did not work.','info')end return aI end ae.Teleport={Death
=function()if av then task.spawn(az,av+Vector3.new(0,1,0))else ac.Notify(
'You have not died yet.','info')end end,Kill=function()task.spawn(aF)end,Visit=
function(aG)if not aG or aG.Parent~=aa then ac.Notify(
'That player is not here anymore.','info')return end aD=aG task.spawn(function()
if aF()==false then aD=nil end end)end}ac.OnCleanup(function()ae.Teleport=nil ae
.SpawnDestination,ae.SpawnMoved=nil,nil end)local aG=ae.Classes.Players.get()ad.
Connection(ab.Heartbeat:Connect(function()local aH=aG.Character local aI=aH and
aH.RootPart if not ao and aI and aI.Parent and aH.Health:Get()>0 then au=aI.
Position end end))ad.Connection(aG.CharacterRemoving:Connect(function(aH)if au
and aH.Health and aH.Health:Get()<=0 then av,am=au,true local aI,aJ=aD,av ae.
SpawnMoved=false if aI then ae.SpawnDestination=function()local aK=aI.Parent==aa
and aI.Character and aI.Character:FindFirstChild'HumanoidRootPart'return aK and
aK.Position+Vector3.new(0,3,0)end elseif af['Misc/Respawn/Enabled'].Value then
ae.SpawnDestination=function()return aJ+Vector3.new(0,1,0)end end end end))ad.
Connection(aG.CharacterAdded:Connect(function(aH)ao=false ae.SpawnDestination=
nil if ae.SpawnMoved then ae.SpawnMoved=false local aI=aD aD,am=nil,false ac.
Notify(if aI then`Spawned next to {aI.DisplayName}.`else
'Spawned where you died.','info')return end local aI=aD aD=nil local aJ if aI
then aJ=function()local aK=aI.Parent==aa and aI.Character and aI.Character:
FindFirstChild'HumanoidRootPart'return aK and aK.Position+Vector3.new(0,3,0)end
elseif am and af['Misc/Respawn/Enabled'].Value and av then aJ=function()return
av+Vector3.new(0,1,0)end end am=false if not aJ then return end local aK=os.
clock()ar,as,at,aw=true,aK+ap,false,aJ ad.NewThread(function()while not at and(
os.clock()-aK<aq or os.clock()<as)do task.wait(0.1)end ar,aw=false,nil local aL=
if aI then aI.DisplayName else nil if at then ac.Notify(if aL then`Sent to {aL}.`
else'Sent back to where you died.','info')return end if aG.Character~=aH or(not
aI and not af['Misc/Respawn/Enabled'].Value)then return end local aM=aJ()if not
aM then ac.Notify('They are not in the server anymore.','info')return end ac.
Notify(if aL then`Teleporting to {aL}.`else'Teleporting back to where you died.'
,'info')az(aM)end)end))local aH=false ad.Connection(ab.PreSimulation:Connect(
function()local aI=af['Misc/Float/Enabled'].Value if not aI and not aH then
return end local aJ=ae.Classes.Players.get()local aK=aJ and aJ.Character local
aL=aK and aK.RootPart if not aL or aK.Destroyed or aK.Sitting or aK.Climbing
then aH=false return end local aM=aL.AssemblyLinearVelocity if aI then aL.
AssemblyLinearVelocity=Vector3.new(aM.X,af['Misc/Float/Speed'].Value,aM.Z)aK.
FallingStarted=aL.Position.Y aH=af['Misc/Float/SlowFall'].Value elseif aK.
MoveState~='Falling'then aH=false else local aN=-af['Misc/Float/FallSpeed'].
Value if aM.Y<aN then aL.AssemblyLinearVelocity=Vector3.new(aM.X,aN,aM.Z)end aK.
FallingStarted=aL.Position.Y end end))local aI,aJ,aK=0,0 local aL=function()if
aK then if aK.Parent then aK.CFrame=aK.CFrame*CFrame.Angles(0,-aI,0)end aK,aI=
nil,0 end end ab:BindToRenderStep('ModzAR2 Spin Restore',Enum.RenderPriority.
First.Value,aL)ad.Connection(ab.PreSimulation:Connect(function(aM)if not af[
'Misc/Spin/Enabled'].Value then return end local aN=ae.Classes.Players.get()
local aO=aN and aN.Character local aP=aO and aO.RootPart if not aP or aO.
Destroyed or aO.Sitting or aO.Climbing then return end aL()aJ=(aJ+math.rad(af[
'Misc/Spin/Speed'].Value)*aM)%(math.pi*2)aP.CFrame=aP.CFrame*CFrame.Angles(0,aJ,
0)aK,aI=aP,aJ end))ac.OnCleanup(function()pcall(ab.UnbindFromRenderStep,ab,
'ModzAR2 Spin Restore')aL()end)local aM,aN=(ae.Libraries.Cameras)repeat aN=aM:
GetCamera'Character'if not aN then task.wait(1)end until aN local aO local aP=
pcall(function()aO=debug.getupvalue(aN.Step,1)assert(typeof(aO)=='function'and
typeof(debug.getupvalue(aO,1))=='function'and rawequal(debug.getupvalue(aO,11),
aO)and type(debug.getupvalue(aO,2))=='boolean'and type(debug.getupvalue(aO,3))==
'number'and type(debug.getupvalue(aO,8))=='number')end)if aP then ab:
BindToRenderStep(ah,9,function()if not af['Misc/ThirdPerson'].Value or not aN.
Enabled or aN.VehicleBase then return end local aQ=aN.Character if not aQ or aQ.
Destroyed then return end aQ.AimSnapRequested=false aN.AimSnapped=false local aR
=debug.getupvalue(aO,3)if aN.FirstPerson or aN.FirstPersonReturn or aR<ag then
local aS=debug.getupvalue(aO,8)aN.FirstPerson=false aN.FirstPersonReturn=nil
debug.setupvalue(aO,3,math.max(aS,ag))end end)ac.OnCleanup(function()ab:
UnbindFromRenderStep(ah)end)else warn
[[[ModzAR2] third person lock: the camera's setCameraOffsets did not match]]
end end end function a.L()local aa,ab,ac,ad,ae=game:GetService'RunService',game:
GetService'UserInputService',a.load'd',a.load't',a.load'o'local af,ag,ah,ai,aj=
ac.Flags,1.6666666666666665E-2,function()local af=ae.Classes.Players.get()local
ag=af and af.Character if not ag or not ag.Sitting or not ag.IsVehicleDriver or
not ag.Vehicle then return nil end local ah=ae.Classes.VehicleControler.get(ag.
Vehicle)if ah and not ah.Destroyed and ah.DriverSeat and ah.Config then return
ah end return nil end,function(af,ag,ah)local ai=Vector3.new(ag.X,0,ag.Z)if ai.
Magnitude<1e-3 then ai=Vector3.new(af.CFrame.LookVector.X,0,af.CFrame.LookVector
.Z)end if ai.Magnitude<1e-3 then ai=Vector3.new(0,0,-1)end return CFrame.lookAt(
ah or Vector3.zero,(ah or Vector3.zero)+ai.Unit)end,function(af,ag,ah)local ai,
aj=(ag.Rotation*af.CFrame.Rotation:Inverse()):ToAxisAngle()if aj~=aj or ai.
Magnitude<1e-3 then return Vector3.zero end return ai.Unit*aj*ah end return
function(ak)local al,am,an={},0 local ao,ap=function(ao)if an~=ao.Instance or os
.clock()-am>1 then an,am=ao.Instance,os.clock()table.clear(al)local ap={}for aq,
ar in ao.Instance:GetDescendants()do if ar:IsA'BasePart'and not ar.Anchored then
local as=ar.AssemblyRootPart if as and not ap[as]then ap[as]=true table.insert(
al,as)end end end end return al end,setmetatable({},{__mode='k'})local aq,ar,as=
function(aq,ar,as)local at=ap[aq]if not at then at={}ap[aq]=at end if at[ar]==
nil then at[ar]=aq[ar]end if aq[ar]~=as then aq[ar]=as end end,function(aq,ar)
local as=ap[aq]if as and as[ar]~=nil then return as[ar]end return aq[ar]end,
function()for aq,ar in ap do for as,at in ar do pcall(function()aq[as]=at end)
end end table.clear(ap)end ac.OnCleanup(as)local at,au=function(at)local au=at.
Config.Physics if type(au)~='table'then return end local av=af[
'Misc/Vehicle/Speed'].Value aq(au,'DriveSpeed',ar(au,'DriveSpeed')*av)aq(au,
'ReverseSpeed',ar(au,'ReverseSpeed')*av)local aw=af['Misc/Vehicle/FullSteering']
.Value aq(au,'FullSteeringUntil',if aw then 1e5 else ar(au,'FullSteeringUntil'))
aq(au,'NoSteeringAfter',if aw then 100001 else ar(au,'NoSteeringAfter'))local ax
=af['Misc/Vehicle/Grip'].Value if type(au.Wheels)=='table'then for ay,az in au.
Wheels do if type(az)=='table'and type(az.Friction)=='number'then aq(az,
'Friction',ar(az,'Friction')*ax)end end end local ay,az=af[
'Misc/Vehicle/AllTerrain'].Value,au.MaterialGrip if type(az)=='table'and type(az
.Default)=='table'then local aA=az.Default for aB,aC in az do if aB~='Default'
and type(aC)=='table'then aq(aC,'Friction',if ay then ar(aA,'Friction')else ar(
aC,'Friction'))aq(aC,'Speed',if ay then ar(aA,'Speed')else ar(aC,'Speed'))end
end end local aA=af['Misc/Vehicle/Torque'].Value for aB,aC in at.Wheels:
GetChildren()do local aD=aC:FindFirstChild'Drive Motor'if aD and aD:IsA
'HingeConstraint'then aq(aD,'MotorMaxTorque',ar(aD,'MotorMaxTorque')*aA)end end
if af['Misc/Vehicle/AlwaysDrivable'].Value then at.Drivable=true end end,
function()local at=ah()if not at then ac.Notify(
"Get in the driver's seat first.",'info')return end local au=at.DriverSeat local
av,aw=ai(au,au.CFrame.LookVector,au.Position+Vector3.new(0,4,0)),at.Instance aw:
PivotTo(av*au.CFrame:ToObjectSpace(aw:GetPivot()))for ax,ay in ao(at)do ay.
AssemblyLinearVelocity=Vector3.zero ay.AssemblyAngularVelocity=Vector3.zero end
end ae.Vehicle={FlipUpright=au}local av=function(av)return ab:IsKeyDown(av)and
ab:GetFocusedTextBox()==nil end ad.Connection(aa.RenderStepped:Connect(function(
)local aw=ah()if aw then pcall(at,aw)end end))local aw,ax,ay,az,aA,aB,aC,aD,aE=
90,140,10,2.5,Vector3.zero,false,false,0,RaycastParams.new()aE.FilterType=Enum.
RaycastFilterType.Exclude local aF,aG,aH,aI,aJ=function(aF,aG)local aH=ae.
Classes.Players.get()local aI=aH and aH.Character aE.FilterDescendantsInstances=
{aF.Instance,aI and aI.Instance or nil}aE.CollisionGroup=aF.DriverSeat.
CollisionGroup local aJ,aK=aF.Instance:GetBoundingBox()local aL,aM=pcall(
workspace.Blockcast,workspace,aJ,aK,aG,aE)return if aL then aM else nil end,
function()local aF=workspace.CurrentCamera local aG,aH,aI=aF.CFrame.LookVector,
aF.CFrame.RightVector,Vector3.zero if av(Enum.KeyCode.W)then aI+=aG end if av(
Enum.KeyCode.S)then aI-=aG end if av(Enum.KeyCode.D)then aI+=aH end if av(Enum.
KeyCode.A)then aI-=aH end if av(Enum.KeyCode.Space)then aI+=Vector3.yAxis end if
av(Enum.KeyCode.LeftControl)then aI-=Vector3.yAxis end if aI.Magnitude>0 then aI
=aI.Unit*af['Misc/Vehicle/Fly/Speed'].Value end return aI,aG end,0 ad.
Connection(aa.Heartbeat:Connect(function()local aK=ah()local aL=aK and aK.
Instance.PrimaryPart local aM=aL and aL:GetAttribute'Health'if typeof(aM)~=
'Vector2'then aI,aJ=nil,nil return end if aI==aL and aJ and aM.X<aJ-0.5 and(aB
or aC)and os.clock()-aH>2 then aH=os.clock()local aN=aL.AssemblyLinearVelocity
ac.Notify{Text=string.format(
'Vehicle lost %d health (%d left)  |  %d st/s, %d up',math.round(aJ-aM.X),math.
round(aM.X),math.round(aN.Magnitude),math.round(aN.Y)),Icon='info'}end aI,aJ=aL,
aM.X end))ad.Connection(aa.PreSimulation:Connect(function(aK)local aL=ah()if not
aL then aA,aB,aC=Vector3.zero,false,false return end if af[
'Misc/Vehicle/AlwaysDrivable'].Value then aL.Drivable=true end local aM,aN,aO=aL
.DriverSeat,af['Misc/Vehicle/Fly/Enabled'].Value,af['Misc/Vehicle/Fly/Safe'].
Value if aN and not aO then local aP,aQ=aG()local aR=aP+Vector3.new(0,workspace.
Gravity*(aK or ag),0)for aS,aU in ao(aL)do aU.AssemblyLinearVelocity=aR end aM.
AssemblyAngularVelocity=aj(aM,ai(aM,aQ),8)aB,aC=true,false return end if aB and
not aN and aO then aC,aD=true,os.clock()end if aN and not aB then aA=aM.
AssemblyLinearVelocity end if aN then aC=false end aB=aN if aN or aC then local
aP,aQ=aG()if aC then aP=Vector3.new(0,-ay,0)aQ=aM.CFrame.LookVector end local aR
,aS=aP-aA,(if aP.Magnitude<aA.Magnitude then ax else aw)*aK aA=if aR.Magnitude<=
aS then aP else aA+aR.Unit*aS local aU=aA.Magnitude if aU>0.5 then local aV=aU*
0.4+2 local aW=aF(aL,aA.Unit*aV)if aW and aW.Normal.Magnitude>0.5 then local aX,
aY=1-math.clamp(aW.Distance/aV,0,1),aA:Dot(aW.Normal)if aY<0 then aA-=aW.Normal*
aY*aX end end end local aV=aA+Vector3.new(0,workspace.Gravity*aK,0)for aW,aX in
ao(aL)do aX.AssemblyLinearVelocity=aV end local aW=aj(aM,ai(aM,aQ),8)aM.
AssemblyAngularVelocity=if aW.Magnitude>az then aW.Unit*az else aW if aC and(aF(
aL,Vector3.new(0,-3,0))or os.clock()-aD>25)then aC=false end return end if af[
'Misc/Vehicle/Upright'].Value then local aP=aM.CFrame.UpVector if aP.Y<0.5 then
aM.AssemblyAngularVelocity=aj(aM,ai(aM,aM.CFrame.LookVector),4)end end end))end
end function a.M()local aa,ab,ac,ad,ae,af=game:GetService'Lighting',game:
GetService'RunService',game:GetService'CollectionService',a.load'd',a.load't',a.
load'o'local ag,ah=ad.Flags,function()local ag=af.Classes.Players.get()return ag
and ag.Character end local ai,aj=function()local ai=ah()return ai,ai and ai.
Inventory end,ad.Notify return function(ak)local al,am=af.Classes.Interactables,
{}af.Inventory=am local an,ao=setmetatable({},{__mode='k'}),function(an)return
table.find(al.getRanged(),an)~=nil end local ap,aq=function(ap)local aq=an[ap]if
not aq then return end an[ap]=nil pcall(function()ap.MaxDistance=aq.Distance ap.
SightParts=aq.Sight if aq.Ranged and not aq.WasRanged then ap:SetRanged(false)
end end)end,function(ap,aq,ar,as,at)local au=an[ap]if not au then au={Distance=
rawget(ap,'MaxDistance'),Default=ap.MaxDistance or 10,Sight=rawget(ap,
'SightParts'),Ranged=false,WasRanged=ao(ap)}an[ap]=au end if ar then ap.
MaxDistance=math.max(as,au.Default)if not au.Ranged then au.Ranged=true ap:
SetRanged(true)end else ap.MaxDistance=au.Distance if au.Ranged then au.Ranged=
false if not au.WasRanged then ap:SetRanged(false)end end end ap.SightParts=if
at then{aq}else au.Sight end ae.NewThread(function()while true do task.wait(0.5)
local ar,as,at=ag['Misc/Interact/Long'].Value,ag['Misc/Interact/Walls'].Value,
ah()local au=at and at.RootPart au=au or(at and at.Instance and at.Instance:
FindFirstChild'HumanoidRootPart')if(ar or as)and au then local av=ag[
'Misc/Interact/Reach'].Value for aw,ax in ac:GetTagged'__Interactable'do local
ay=al.find(ax)if ay then local az,aA=pcall(ay.GetPosition,ay)if az and aA and(aA
-au.Position).Magnitude<=math.max(av,13)+10 then pcall(aq,ay,au,ar,av,as)else
ap(ay)end end end elseif next(an)then for av in an do ap(av)end end end end)
local ar local as=function()local as=aa:FindFirstChild'GameMenuBlur'if as and ar
then as.Size=ar end ar=nil end ae.Connection(ab.RenderStepped:Connect(function()
if ag['Misc/Interact/NoBlur'].Value then local at=aa:FindFirstChild
'GameMenuBlur'if at and at.Size~=0 then ar=at.Size at.Size=0 end elseif ar then
as()end end))local at,au=0,function(at,au,av)local aw,ax for ay,az in at.
Containers do if az.IsCarried then for aA,aB in az.Occupants do local aC,aD=aB.
UseValue and aB.UseValue[au],aB.UseRestore and aB.UseRestore[au]if aB.
ConsumeConfig and(aB.Type=='Consumable'or(av and aB.Type=='Medical'))then local
aE=(if type(aC)=='number'then aC else 0)+(if type(aD)=='table'and type(aD.Amount
)=='number'then aD.Amount else 0)if aE>0 and(not aw or aE<ax)then aw,ax=aB,aE
end end end end end return aw end ae.NewThread(function()while true do task.
wait(1)if not ag['Misc/Consume/Enabled'].Value or os.clock()-at<4 then continue
end local av,aw=ai()if not av or not aw or av.UsingItem~=false or av.Sitting
then continue end if not av.Health or av.Health:Get()<=0 then continue end local
ax=ag['Misc/Consume/Medical'].Value local ay={{Stat='Hydration',Below=ag[
'Misc/Consume/Drink'].Value,Medical=false},{Stat='Energy',Below=ag[
'Misc/Consume/Eat'].Value,Medical=false},{Stat='Health',Below=ag[
'Misc/Consume/Heal'].Value,Medical=ax}}for az,aA in ay do local aB=av[aA.Stat]if
aB and aB:Get(true)*100<aA.Below then local aC=au(aw,aA.Stat,aA.Medical)if aC
then at=os.clock()task.spawn(function()local aD,aE=pcall(av.
EquipOverwriteUseSequence,av,aC)if aD and aE and ag['Misc/Consume/Notify'].Value
then aj(string.format('Used %s (%s at %d%%)',aC.DisplayName or aC.Name,aA.Stat,
math.round(aB:Get(true)*100)),'check')end end)break end end end end end)local av
=function(av,...)pcall(av.Request,av,...)end function am.DumpAll()local aw,ax=
ai()if not ax then return end task.spawn(function()local ay=0 for az,aA in table
.clone(ax.Containers)do if aA.IsCarried then for aB,aC in table.clone(aA.
Occupants)do if not aC.Destroyed then av(ax,'Drop',aC.Id,aC.Rotated)ay+=1 task.
wait(0.2)end end end end aj(ay..' items dropped','check')end)end ad.OnCleanup(
function()for aw in an do ap(aw)end as()end)end end function a.N()local aa,ab,ac
,ad,ae,af,ag,ah=game:GetService'Players',game:GetService'RunService',game:
GetService'Stats',game:GetService'GuiService',game:GetService'VirtualUser',a.
load'd',a.load't',a.load'o'local ai,aj,ak,al=af.Flags,aa.LocalPlayer,af.Notify,
function(ai)return if ai.DisplayName~=ai.Name then`{ai.DisplayName} (@{ai.Name})`
else ai.Name end return function(am)local an,ao=false ag.NewThread(function()
while true do local ap,aq=pcall(function()local ap=ah.Interface.Hotbar local aq=
ap:GetTop()if not aq then return nil end local ar=ap.Gui:
FindFirstAncestorWhichIsA'ScreenGui'return aq+(if ar and not ar.IgnoreGuiInset
then ad:GetGuiInset().Y else 0)end)if ap then ao=aq elseif not an then an=true
warn(`[ModzAR2] notification position: {aq}`)end task.wait(0.2)end end)af.
Window.NotifyLimit=function()return ao end af.OnCleanup(function()af.Window.
NotifyLimit=nil end)ag.NewThread(function()local ap=false while true do task.
wait(0.25)local aq,ar,as=pcall(function()local aq=ah.Classes.Players.get()local
ar=aq and aq.Character and aq.Character.Health local as=ar and ar:Get()return as
and as/math.max(ar.Max or 100,1),as end)if aq and ar and ar>0 then local at=ai[
'Misc/LowHealth/Threshold'].Value/100 if ar>=at+0.1 then ap=false elseif ar<at
and not ap and ai['Misc/LowHealth'].Value then ap=true ak{Text=`Low health: {
math.round(as)} left`,Icon='info'}end else ap=false end end end)ag.NewThread(
function()local ap,aq={},{}while true do task.wait(0.5)local ar,as,at=aj.
Character and aj.Character:FindFirstChild'HumanoidRootPart',ai[
'Misc/NearbyPlayer/Range'].Value,os.clock()for au,av in aa:GetPlayers()do local
aw=av~=aj and ar and av.Character and av.Character:FindFirstChild
'HumanoidRootPart'local ax=aw and(aw.Position-ar.Position).Magnitude if ax and
ax<=as then if not ap[av]then ap[av]=true local ay=false pcall(function()ay=ah.
Interface.PlayerList:IsSquadCharacter(av.Character)end)if ai['Misc/NearbyPlayer'
].Value and not ay and at-(aq[av]or-math.huge)>30 then aq[av]=at ak{Text=`{al(av
)} is nearby  |  {math.round(ax)} studs`,Icon='user'}end end else ap[av]=nil end
end end end)ag.Connection(aj.Idled:Connect(function()if ai['Misc/AntiAFK'].Value
then pcall(function()ae:CaptureController()ae:ClickButton2(Vector2.zero)end)end
end))ag.Connection(aa.PlayerAdded:Connect(function(ap)if ai['Misc/JoinAlerts'].
Value then ak(`{al(ap)} joined`,'user')end end))ag.Connection(aa.PlayerRemoving:
Connect(function(ap)if ai['Misc/JoinAlerts'].Value and ap~=aj then ak(`{al(ap)} left`
,'user')end end))local ap,aq,ar,as,at,au={},{},{},{},{},4 ah.StaffRanks=ap local
av=function()if not ai['Misc/Staff/Alert'].Value then return end for av,aw in ap
do if not as[av]then as[av]=true ak{Text=`Staff in the server: {al(av)}, {aw}`,
Icon='user'}if ai['Misc/Staff/Leave'].Value then aj:Kick(`Left because a staff member is here: {
al(av)}, {aw}`)end end end end local aw=function(aw)if aw==aj or aq[aw]or ar[aw]
or os.clock()-(at[aw]or-math.huge)<au then return end ar[aw]=true local ax,ay=
pcall(ah.Configs.Staff,aw)ar[aw]=nil if not ax or not aw.Parent then at[aw]=os.
clock()return end aq[aw]=true if ay then ap[aw]=ay local az=ah.StaffList if az
then az:SetTag(aw,ay,true,true)az:Refresh()end end av()end ah.StaffCheck=
function()table.clear(as)for ax,ay in aa:GetPlayers()do task.spawn(aw,ay)end av(
)end af.OnCleanup(function()ah.StaffCheck=nil end)ag.Connection(aa.PlayerAdded:
Connect(function(ax)task.spawn(aw,ax)end))ag.Connection(aa.PlayerRemoving:
Connect(function(ax)aq[ax],ar[ax],ap[ax],as[ax],at[ax]=nil,nil,nil,nil,nil end))
ag.NewThread(function()while true do for ax,ay in aa:GetPlayers()do task.spawn(
aw,ay)end av()task.wait(1)end end)ag.NewThread(function()while true do task.
wait(0.25)local ax=ah.StaffList if ax then local ay=false for az,aA in ap do if
az.Parent and ax:SetTag(az,aA,true,true)then ay=true end end if ay then ax:
Refresh()end end end end)local ax=ah.Interface.DeathScreen local ay,az=ax.Start,
12 local aA=function(aA,...)local aB,aC=ah.Classes.Players.get(),table.pack(...)
pcall(function()ah.Interface.DamageCorners:Clear()end)pcall(function()ah.
Interface.Unlock:ClearQueue()end)pcall(function()ah.Interface.Fade:Fade(0,0.3):
Wait()end)pcall(function()ah.Libraries.Network:Fetch'Death Sequence Complete'end
)task.delay(az,function()if not aB.Character and ax.Start~=ay then ak(
'Respawning took too long, here is the death screen.','info')ay(aA,table.unpack(
aC,1,aC.n))end end)ah.Classes.Players.playButtonPress()end ax.Start=function(aB,
...)if not ai['Misc/FastRespawn'].Value then return ay(aB,...)end task.spawn(aA,
aB,...)end af.OnCleanup(function()if ax.Start~=ay then ax.Start=ay end end)ag.
Connection(ab.Heartbeat:Connect(function()if not ai['Misc/FastRespawn'].Value
then return end local aB,aC=pcall(ah.Libraries.Cameras.GetCamera,ah.Libraries.
Cameras,'Corpse')if aB and aC and aC.Enabled and aC.StartTime then local aD=ah.
Configs.Globals.QuickRespawn and 1 or 10 local aE=os.clock()-aD+ai[
'Misc/FastRespawn/Delay'].Value if aC.StartTime>aE then aC.StartTime=aE end end
end))local aB,aC,aD=0,0,ac.Network.ServerStatsItem:FindFirstChild'Data Ping'ag.
Connection(ab.RenderStepped:Connect(function(aE)aB+=1 aC+=aE if aC<0.5 then
return end local aF=math.round(aB/aC)aB,aC=0,0 local aG={}if ai['Misc/FrameRate'
].Value then table.insert(aG,`{aF} fps`)end if ai['Misc/Ping'].Value then local
aH,aI=pcall(function()return if aD then aD:GetValue()else aj:GetNetworkPing()*
2000 end)table.insert(aG,`{if aH then math.round(aI)else 0} ms`)end af.Window:
SetWatermarkStats(table.concat(aG,'  |  '))end))af.OnCleanup(function()af.Window
:SetWatermarkStats''end)end end function a.O()local aa,ab,ac,ad,ae,af=game:
GetService'Players',game:GetService'RunService',game:GetService
'UserInputService',a.load'd',a.load't',a.load'o'local ag,ah,ai=ad.Flags,aa.
LocalPlayer,0.004 return function(aj)local ak,al,am,an,ao,ap=0,-0.25,{},function
()local ak=af.Libraries.Cameras:GetCurrent()return ak and ak.Instance end local
aq,ar,as=function()for aq in am do aq.LocalTransparencyModifier=0 end table.
clear(am)end,function(aq)for ar,as in aq:GetChildren()do local at=if as.Name==
'Head'then as elseif as:IsA'Accessory'then as:FindFirstChild'Handle'else nil if
at and not am[at]then am[at]=true at.LocalTransparencyModifier=1 end end end,
function()if ap then local aq=ap.Camera aq.CFrame,aq.Focus,aq.FieldOfView=ap.
CFrame,ap.Focus,ap.FieldOfView ap=nil af.RealView=nil end end local at=function(
)aq()as()ao=nil af.SpectatePosition=nil local at=an()if at then pcall(af.
Libraries.World.Set,af.Libraries.World,at.CFrame.Position,'Camera',1)end end ae.
Connection(ac.InputChanged:Connect(function(au)if au.UserInputType~=Enum.
UserInputType.MouseMovement or not ao then return end ak-=au.Delta.X*ai al=math.
clamp(al-au.Delta.Y*ai,-1.4,1.4)end))ab:BindToRenderStep(
'ModzAR2 Spectate Restore',Enum.RenderPriority.First.Value,as)ab:
BindToRenderStep('ModzAR2 Spectate',Enum.RenderPriority.Last.Value,function()
local au,av=an(),af.SpectateTarget av=av and av.Parent==aa and av or nil local
aw=av and av~=ah and av.Character local ax,ay=aw and aw:FindFirstChild
'HumanoidRootPart',aw and aw:FindFirstChild'Head'if not au or not ax or not ay
then if ao then at()end return end if ao~=av then aq()ao=av local az,aA=ax.
CFrame:ToOrientation()ak,al=aA,-0.25 end local az,aA if ag['Misc/Spectate/View']
.Value=='First Person'then ar(aw)az=ay.CFrame*CFrame.new(0,0.15,-0.6)aA=80 else
aq()local aB,aC,aD,aE=ax.Position+Vector3.new(0,1.5,0),CFrame.fromOrientation(al
,ak,0),ag['Misc/Spectate/Distance'].Value,RaycastParams.new()aE.FilterType=Enum.
RaycastFilterType.Exclude aE.FilterDescendantsInstances={aw,ah.Character,
workspace:FindFirstChild'Effects'}local aF=workspace:Raycast(aB,aC.LookVector*-
aD,aE)if aF then aD=math.max(1,(aF.Position-aB).Magnitude-0.5)end az=CFrame.new(
aB)*aC*CFrame.new(0,0,aD)aA=70 end if not ap then ap={Camera=au,CFrame=au.CFrame
,Focus=au.Focus,FieldOfView=au.FieldOfView}af.RealView=ap end af.
SpectatePosition=ax.Position au.CFrame=az au.FieldOfView=aA end)ad.OnCleanup(
function()ab:UnbindFromRenderStep'ModzAR2 Spectate'ab:UnbindFromRenderStep
'ModzAR2 Spectate Restore'at()end)end end function a.P()return{Interface={{
Category='Combat',Load=a.load'e'},{Category='Combat',Load=a.load'f'},{Category=
'Visuals',Load=a.load'g'},{Category='Visuals',Load=a.load'h'},{Category=
'Visuals',Load=a.load'i'},{Category='Visuals',Load=a.load'j'},{Category=
'Visuals',Load=a.load'k'},{Category='Visuals',Load=a.load'l'},{Category=
'Visuals',Load=a.load'm'},{Category='Misc',Load=a.load'p'},{Category='Misc',Load
=a.load'q'},{Category='Misc',Load=a.load'r'},{Category='Misc',Load=a.load's'}},
Features={{Category='Combat',Load=a.load'w'},{Category='Combat',Load=a.load'x'},
{Category='Combat',Load=a.load'y'},{Category='Combat',Load=a.load'z'},{Category=
'Combat',Load=a.load'A'},{Category='Combat',Load=a.load'B'},{Category='Combat',
Load=a.load'C'},{Category='Combat',Load=a.load'D'},{Category='Visuals',Load=a.
load'E'},{Category='Visuals',Load=a.load'F'},{Category='Visuals',Load=a.load'G'}
,{Category='Visuals',Load=a.load'H'},{Category='Visuals',Load=a.load'I'},{
Category='Visuals',Load=a.load'J'},{Category='Misc',Load=a.load'K'},{Category=
'Misc',Load=a.load'L'},{Category='Misc',Load=a.load'M'},{Category='Misc',Load=a.
load'N'},{Category='Misc',Load=a.load'O'}}}end function a.Q()local aa,ab=a.load
'd',{Live={}}ab.__index=ab function ab.new(ac,ad)assert(typeof(ac)=='function',
'function_to_hook must be a function.')assert(typeof(ad)=='function',
'hook must be a function.')local ae=setmetatable({Function=ac,Hook=ad,Reference=
nil},ab)ae:Enable()return ae end function ab:IsActive()return ab.Live[self.
Function]==self end function ab:Enable()if self:IsActive()then return end if
isfunctionhooked(self.Function)then restorefunction(self.Function)end self.
Reference=hookfunction(self.Function,self.Hook)ab.Live[self.Function]=self end
function ab:Disable()if not self:IsActive()then return end ab.Live[self.Function
]=nil restorefunction(self.Function)end function ab.Cleanup()local ac={}for ad,
ae in pairs(ab.Live)do table.insert(ac,ae)end local ad,ae=0,{}for af,ag in
ipairs(ac)do local ah,ai=pcall(ag.Disable,ag)if ah then ad+=1 else table.insert(
ae,string.format('%s: %s',tostring(ag.Function),tostring(ai)))end end if#ae>0
then warn(string.format('Hooks.Cleanup: %d hook(s) failed to restore:\n%s',#ae,
table.concat(ae,'\n')))end return ad,ae end function ab.FetchUpvalue(ac,ad)for
ae,af in debug.getupvalues(ac)do if typeof(af)=='function'and debug.getinfo(af).
name==ad then return ae end end return nil end aa.OnCleanup(function()ab.
Cleanup()end)return ab end function a.R()local aa,ab,ac,ad,ae,af,ag,ah=a.load'd'
,a.load'Q',a.load'u',a.load'v',a.load't',game:GetService'RunService',game:
GetService'CollectionService',a.load'o'local ai=aa.Flags return function(aj)do
local ak,al,am=ah.Libraries.Packets,ah.Libraries.Telemetry,0 pcall(function()am=
al:Digest()end)pcall(function()local an=ak.CanaryCode or 16 for ao,ap in debug.
getupvalues(ak.Note)do if type(ap)=='table'then local aq=#ap>0 for ar,as in ap
do if type(as)~='number'then aq=false break end end if aq and table.find(ap,an)
then table.clear(ap)table.insert(ap,an)end elseif type(ap)=='number'then debug.
setupvalue(ak.Note,ao,an*7+1)end end end)ab.new(ak.Note,function()end)ab.new(al.
Digest,function()return am end)end local ak=ah.Libraries.Bullets local al=ab.
FetchUpvalue(ak.Fire,'getSpredAngle')or 3 local am=debug.getupvalue(ak.Fire,al)
if typeof(am)=='function'then local an an=ab.new(am,function(ao,ap,aq,ar)if not
ai['Combat/Guns/NoSpread'].Value or not ao or not ap then return an(ao,ap,aq,ar)
end local as,at=setmetatable({Zooming=true},{__index=ao}),setmetatable({
FirstPerson=true},{__index=ap})return an(as,at,aq,ar)end).Reference else warn
[[[ModzAR2] no spread: could not find getSpredAngle in Bullets.Fire]]end local
an,ao=false,0.4 do local ap=ab.FetchUpvalue(ak.Fire,'castLocalBullet')or 6 local
aq,ar=(debug.getupvalue(ak.Fire,ap))if typeof(aq)=='function'then for as,at in
debug.getupvalues(aq)do if rawequal(at,af)then ar=as break end end end if ar
then local as=af.Heartbeat local at=setmetatable({Heartbeat={Wait=function()
local at=as:Wait()return if ai['Combat/Guns/InstantHit'].Value then math.max(at,
ao)else at end}},{__index=function(at,au)return af[au]end})debug.setupvalue(aq,
ar,at)aa.OnCleanup(function()pcall(debug.setupvalue,aq,ar,af)end)an=true else
warn
[[[ModzAR2] instant hit: could not find castLocalBullet's RunService in Bullets.Fire]]
end end local ap,aq,ar=ah.Libraries.Raycasting,'Bullets Penetrate',{}local as=
function(as)for at,au in as do ar[au]-=1 if ar[au]<=0 then ar[au]=nil pcall(ag.
RemoveTag,ag,au,aq)end end end aa.OnCleanup(function()for at in ar do pcall(ag.
RemoveTag,ag,at,aq)end table.clear(ar)end)local at,au=8,{'Characters','Zombies'}
local av=function(av,aw,ax,ay)local az,aA=(ax:Dot(ax))for aB,aC in au do local
aD=workspace:FindFirstChild(aC)if aD then for aE,aF in aD:GetChildren()do local
aG=aF~=av.Instance and aF:FindFirstChild'HumanoidRootPart'if aG then local aH=aG
.Position local aI=math.max((aH-aw):Dot(ax)/az,0)for aJ=1,3 do local aK,aL=ax+2*
ay*aI,aw+ax*aI+ay*aI^2 aI=math.max(aI+(aH-aL):Dot(aK)/math.max(aK:Dot(aK),1),0)
end local aJ=aw+ax*aI+ay*aI^2 if(aH-aJ).Magnitude<at and(not aA or aI>aA)then aA
=aI end end end end end return aA end local aw,ax,ay,az=function(aw,ax,ay,az)
local aA=ah.Configs.Globals local aB,aC,aD,aE=az.Unit*ax.FireConfig.
MuzzleVelocity*aA.MuzzleVelocityMod,Vector3.new(0,aA.ProjectileGravity,0),aA.
ShotMaxDistance or 3000,ai['Combat/Guns/Wallbang/Max'].Value local aF=av(aw,ay,
aB,aC)if not aF then return end local aG,aH=math.min(aF+0.25,aD/math.max(aB.
Magnitude,1)),RaycastParams.new()aH.FilterType=Enum.RaycastFilterType.Exclude aH
.FilterDescendantsInstances={aw.Instance,workspace:FindFirstChild'Effects'}if
typeof(aw.Vehicle)=='Instance'then aH:AddToFilter(aw.Vehicle)end local aI,aJ,aK,
aL={},false,ay,0 while not aJ and aL<aG do aL+=1.6666666666666665E-2 local aM=ay
+aB*aL+aC*aL^2 for aN=1,32 do local aO=workspace:Raycast(aK,aM-aK,aH)if not aO
then break end local aP=aO.Instance if ap:IsHitCharacter(aP)or ap:IsHitZombie(aP
)then aJ=true break end if aP==workspace.Terrain then return end if not ap.
bulletCastLightFilter(aP,true)then if#aI>=aE then return end table.insert(aI,aP)
end aH:AddToFilter(aP)end aK=aM end if not aJ or#aI==0 then return end for aM,aN
in aI do ar[aN]=(ar[aN]or 0)+1 if ar[aN]==1 then ag:AddTag(aN,aq)end end task.
delay(aL+0.5,as,aI)end,0,{}local aA,aB=function(aA,aB)local aC=aA.Vehicle if
typeof(aC)~='Instance'or not aC.Parent then return end if az~=aC or os.clock()-
ax>5 then local aD={}for aE,aF in aC:GetDescendants()do if aF:IsA'BasePart'and
not ap.bulletCastLightFilter(aF,true)then table.insert(aD,aF)end end az,ax,ay=aC
,os.clock(),aD end local aD=ay if#aD==0 then return end for aE,aF in aD do ar[aF
]=(ar[aF]or 0)+1 if ar[aF]==1 then ag:AddTag(aF,aq)end end local aE=ah.Configs.
Globals local aF=aB.FireConfig.MuzzleVelocity*aE.MuzzleVelocityMod local aG=math
.min((aE.ShotMaxDistance or 3000)/math.max(aF,1),5)+0.5 task.delay(aG,as,aD)end,
function(aA,aB)local aC,aD=ad.GetVelocity(aA),aA:FindFirstChild
'HumanoidRootPart'local aE=Vector3.new(aC.X,0,aC.Z)if not aD then return
function(aF)return aC*aF end end local aF=RaycastParams.new()aF.FilterType=Enum.
RaycastFilterType.Exclude aF.FilterDescendantsInstances={aA,aB.Instance,
workspace:FindFirstChild'Effects',workspace:FindFirstChild'Characters',workspace
:FindFirstChild'Zombies'}local aG=workspace:Raycast(aD.Position,Vector3.new(0,-
300,0),aF)local aH=if aG then aD.Position.Y-aG.Position.Y else math.huge if aH<
4.5 and aC.Y<20 then return function(aI)return aE*aI end end local aI,aJ=
workspace.Gravity,if aG then-(aH-3)else-math.huge return function(aK)local aL=aC
.Y*aK-0.5*aI*aK^2 return aE*aK+Vector3.new(0,math.max(aL,aJ),0)end end local aC=
function(aC)local aD=aC[1]if ai['Combat/Shots/AimOnly'].Value and not(type(aD)==
'table'and(aD.Zooming==true or aD.AimingInput==true))then return end if ai[
'Combat/Selection/Target'].Value=='Hit Chance'then local aE=ai[
'Combat/Selection/Chance'].Value local aF=aE[1]+math.random()*(aE[2]-aE[1])if
math.random()*100>=aF then return end end local aE,aF=ah.GetTarget()if not aE
then return end local aG,aH=aC[4],aF.Position if(aH-aG).Magnitude<ai[
'Combat/Shots/MinRange'].Value then return end local aI,aJ,aK,aL=(aH-aG).Unit,ai
['Combat/Silent/Prediction'].Value,ai['Combat/Silent/Drop'].Value,ah.Configs.
Globals local aM=aC[3].FireConfig.MuzzleVelocity*aL.MuzzleVelocityMod if aJ or
aK then local aN=an and ai['Combat/Guns/InstantHit'].Value local aO,aP=if aJ and
not aN then aB(aE,aC[1])else nil,if aK then Vector3.new(0,aL.ProjectileGravity,0
)else Vector3.zero aI=ac.Solve(aG,aH,aO,aM,aP)or aI end aC[5]=aI end do local aD
={'Characters','Zombies'}ae.Connection(af.Heartbeat:Connect(function()if not(ai[
'Combat/Silent/Enabled'].Value or ai['Combat/Aim/Enabled'].Value or ai[
'Combat/Grenades/ThrowAim'].Value)then return end local aE=ai[
'Combat/Selection/Checks'].Value local aF=type(aE)=='table'and aE[
'Include Zombies']for aG,aH in aD do if aH=='Zombies'and not aF then continue
end local aI=workspace:FindFirstChild(aH)if aI then for aJ,aK in aI:GetChildren(
)do local aL=aK:FindFirstChild'HumanoidRootPart'if aL then ad.Record(aK,aL.
Position)end end end end end))end do local aD aD=ab.new(ak.Fire,function(aE,...)
local aF,aG,aH,aI=ai['Combat/Silent/Enabled'].Value,ai['Combat/Guns/Suppressed']
.Value,ai['Combat/Guns/Wallbang'].Value,...local aJ=type(aI)=='table'and typeof(
rawget(aI,'Vehicle'))=='Instance'if not aF and not aG and not aH and not aJ then
return aD(aE,...)end local aK=table.pack(...)if aJ and type(aK[3])=='table'then
local aL,aM=pcall(aA,aK[1],aK[3])if not aL then warn('[ModzAR2] vehicle shot:'
,aM)end end if aF then aC(aK)end if aH and type(aK[1])=='table'and type(aK[3])==
'table'and typeof(aK[4])=='Vector3'and typeof(aK[5])=='Vector3'then local aL,aM=
pcall(aw,aK[1],aK[3],aK[4],aK[5])if not aL then warn('[ModzAR2] wallbang:',aM)
end end local aL,aM=(aK[3])if aG and type(aL)=='table'then aM=aL.
SuppressedByDefault pcall(function()aL.SuppressedByDefault=true end)end local aN
=table.pack(pcall(aD,aE,table.unpack(aK,1,aK.n)))if aG and type(aL)=='table'then
pcall(function()aL.SuppressedByDefault=aM end)end if not aN[1]then error(aN[2],0
)end return table.unpack(aN,2,aN.n)end).Reference end do local aD,aE=(ah.
Libraries.Raycasting)aE=ab.new(aD.CastWithWhiteList,function(aF,aG,aH)if ai[
'Combat/Guns/AlwaysHead'].Value and type(aH)=='table'then local aI=aH[1]if
typeof(aI)=='Instance'and aI.Name=='Head'and aI:IsA'BasePart'then local aJ,aK,aL
,aM=aE(aF,aG,aH)if aJ==aI then return aJ,aK,aL,aM end local aN=aG.Direction
local aO=math.clamp((aI.Position-aG.Origin):Dot(aN)/aN:Dot(aN),0,1)local aP=aG.
Origin+aN*aO local aQ,aR=aP-aI.Position,aI.Size.Y/2.5 if aQ.Magnitude>aR then aQ
=aQ.Unit*aR end return aI,aI.Position+aQ,-aN.Unit,aM or Enum.Material.Plastic
end end return aE(aF,aG,aH)end).Reference end do local aD,aE=(ah.Libraries.World
)aE=ab.new(aD.Set,function(aF,aG,aH,...)if aH=='Camera'and ah.SpectatePosition
then aG=ah.SpectatePosition end if aH=='Spawn'and ah.SpawnDestination and
typeof(aG)=='Vector3'then local aI=ah.SpawnDestination ah.SpawnDestination=nil
local aJ,aK=aI(),workspace:FindFirstChild'Characters'if aJ and aK then local aL,
aM=1 for aN,aO in aK:GetChildren()do local aP=aO:FindFirstChild
'HumanoidRootPart'local aQ=aP and(aP.Position-aG).Magnitude if aQ and aQ<aL then
aM,aL=aP,aQ end end if aM then aM.CFrame=CFrame.new(aJ)*aM.CFrame.Rotation aG=aM
.Position ah.SpawnMoved=true end end end return aE(aF,aG,aH,...)end).Reference
end do local aD,aE=(ah.Libraries.UserSettings)aE=ab.new(aD.GetSetting,function(
aF,aG,...)if aG=='Crosshair Behavior'and ai['Visuals/Crosshair/Enabled'].Value
and ai['Visuals/Crosshair/HideGame'].Value then return'Hidden'end return aE(aF,
aG,...)end).Reference end local aD=ah.Classes.Animators do local aE aE=ab.new(aD
.RunAction,function(aF,aG,...)if aG=='FireImpulse'then if ai[
'Combat/Guns/NoRecoil'].Value then return aE(aF,aG,Vector2.zero,0,0,0,0)end
local aH=ai['Combat/Guns/RecoilReduction'].Value if aH>0 then local aI,aJ=1-aH/
100,table.pack(...)for aK=1,aJ.n do local aL=aJ[aK]local aM=typeof(aL)if aM==
'number'or aM=='Vector2'or aM=='Vector3'then aJ[aK]=aL*aI end end return aE(aF,
aG,table.unpack(aJ,1,aJ.n))end end if aG=='Play Firearm Reload'and ai[
'Combat/Guns/InstantReload'].Value then local aH,aI=select(2,...)if type(aI)==
'function'then for aJ=1,(type(aH)=='table'and aH.LoopCount or 0)+1 do aI(
'Commit','Load')end aI('Commit','End')aI('Stopped','Natrually')return end end
return aE(aF,aG,...)end).Reference end local aE=ah.Classes.Interactables do
local aF aF=ab.new(aE.inputPrompt,function(...)local aG=aF(...)if ai[
'Misc/InstantUse'].Value then aG.Time=0 end return aG end).Reference end local
aF=ah.Libraries.Packets do local aG aG=ab.new(aF.Encode,function(aH,aI,aJ,aK)if
aI=='StateReport'and type(aJ)=='table'then if ai['Combat/Guns/NoSpread'].Value
then aJ.FirstPerson=true aJ.Zooming=true end local aL=ah.RealView if aL then aJ.
Camera=aL.CFrame aJ.FieldOfView=aL.FieldOfView elseif ah.ZoomReal then aJ.
FieldOfView=ah.ZoomReal end end if aI=='BulletImpact'and type(aJ)=='table'and ah
.HitboxRealSizes then local aL,aM=aJ.RelativeImpact,aJ.Position if typeof(aL)==
'Vector3'and typeof(aM)=='Vector3'then for aN,aO in ah.HitboxRealSizes do local
aP,aQ=aN.CFrame:PointToObjectSpace(aM),aN.Size/2 if(aP-aL).Magnitude<0.05 and
math.abs(aP.X)<=aQ.X+0.05 and math.abs(aP.Y)<=aQ.Y+0.05 and math.abs(aP.Z)<=aQ.Z
+0.05 then local aR=aO/2*0.9 local aS=Vector3.new(math.clamp(aL.X,-aR.X,aR.X),
math.clamp(aL.Y,-aR.Y,aR.Y),math.clamp(aL.Z,-aR.Z,aR.Z))aJ.RelativeImpact=aS aJ.
Position=aN.CFrame:PointToWorldSpace(aS)local aU,aV=aJ.RelativeOrigin,aJ.
RelativeDirection if typeof(aU)=='Vector3'and typeof(aV)=='Vector3'and(aS-aU).
Magnitude>0 then aJ.RelativeDirection=(aS-aU).Unit*aV.Magnitude end break end
end end end if aI=='BulletImpact'and type(aJ)=='table'and ah.ShotSent then
pcall(ah.ShotSent,aJ.Position)end return aG(aH,aI,aJ,aK)end).Reference end end
end function a.S()local aa,ab,ac=a.load'd',a.load'P',a.load'R'local ad=aa.Window
return function(ae)local af for ag,ah in ab.Interface do if ah.Category~=af then
af=ah.Category ad:Category(af)end ah.Load(ae)end aa.AddSettings()local ag=task.
spawn(ac,ae)aa.OnCleanup(function()task.cancel(ag)end)for ah,ai in ab.Features
do local aj=task.spawn(ai.Load,ae)aa.OnCleanup(function()task.cancel(aj)end)end
end end end local aa,ab,ac,ad=game:GetService'Players',a.load'a',a.load'b',{{
Name='Apocalypse Rising 2',Load=function()return a.load'S'end,UniverseId=
358276974}}for ae,af in ad do if af.UniverseId and af.UniverseId==game.GameId
then local ag task.spawn(function()ag=ac.Check()end)ab.WaitForCharacter()local
ah=os.clock()while not ag and os.clock()-ah<8 do task.wait(0.1)end if ag and ag.
Status=='Available'then local ai=ag.Latest local aj=ab.Ask{Title=
'Update available',Text=`{ai.Tag}{ai.Beta and' (beta)'or''} is out, and this is {
ag.Current}. Execute loads the new version now, Skip keeps going with this one.`
,Code=ag.Loadstring,Accent=Color3.fromRGB(104,150,222),Confirm='Execute',Cancel=
'Skip'}if aj then local ak,al=pcall(function()return loadstring(game:HttpGet(ai.
Url))end)if ak and al then task.spawn(al)return end warn
[[ModzAR2: the update could not be loaded, continuing with this version.]]end
end local ai=ab.Ask{Title='ModzAR2 is detected',Text=`{af.Name}'s anti-cheat can detect this script, and using it can get this account banned. Use an account you are willing to lose.\n\nPress Continue to load it, or Cancel to stop now. Nothing has been changed in the game yet.`
,Confirm='Continue',Cancel='Cancel',Delay=3}if not ai then return end local aj,
ak=af.Load()(af),ac.Summary(ag)if ak then a.load'd'.Notify{Text=ak,Icon='info'}
end return aj end end aa.LocalPlayer:Kick'ModzAR2 does not support this game.'
