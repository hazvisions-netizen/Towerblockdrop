local hex=Color3.fromHex
local black,top,orange,yellow,green=hex("11141C"),hex("2A3040"),hex("FF6A13"),hex("FFD21F"),hex("35D07F")
return table.freeze({
 black=black,top=top,white=hex("FFFFFF"),grey=hex("9AA3B5"),red=hex("FF5A4F"),yellow=yellow,green=green,
 dark={top,black,black:Lerp(Color3.new(),.53)},
 hot={orange,hex("FF4A0A"),hex("A83200")},
 selected={yellow:Lerp(hex("FFFFFF"),.18),yellow,hex("BE8500")},
 confirmed={green,green:Lerp(black,.12),green:Lerp(black,.54)},
 body=Font.new(Font.fromEnum(Enum.Font.Oswald).Family,Enum.FontWeight.Bold),
 big=Font.fromEnum(Enum.Font.Bangers),
 mask="rbxassetid://74059216330890",
 atlas="rbxassetid://81570145458358",
 material={117974697444581,118037544353299,94257214044435,99050481353721,132085198838334,95847248369246},
 icon={coin=1,floors=2,undo=3,bin=4,lock=5,crown=6,firstObject=7,tick=13,stripes=14,plate=15,shine=16},
 size={label=19,small=19,number=30,time=61,ready=40,card=81,picture=50,price=23,compact=24,lip=5,heavy=8,tool=46,
  stats=48,band=85,settled=57,count=74,strip=45,dial=56,deck=820},
 time={down=.05,back=.2,arrive=.18,leave=.10,stagger=.014,count=.16,shake=.055,warn=.24,punch=.12,hold=.5,fade=.09,confirmed=.75},
})
