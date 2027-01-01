// Original 4x4 atlas. Run with Node and @resvg/resvg-js in NODE_PATH.
const fs = require('fs'), {Resvg} = require('@resvg/resvg-js')
const ink='#11141c', white='#fff', gold='#ffd21f', light='#fff6aa', amber='#f18c08'
const path=(d,f,w=4,s=ink)=>'<path d="'+d+'" fill="'+f+'" stroke="'+s+'" stroke-width="'+w+'"/>'
const line=(d,s=white,w=3)=>path(d,'none',w,s)
const o=(x,y,r,f,w=4,s=ink)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+f+'" stroke="'+s+'" stroke-width="'+w+'"/>'
const star='M50 25L57 41L75 43L62 55L65 73L50 64L35 73L38 55L25 43L43 41Z'
const icons=[
 o(50,52,43,amber)+o(50,48,40,gold,3)+o(50,48,31,'#ffb41b',3,'#d37209')+line('M18 40Q25 13 57 16',light,4)+path(star,light,3,'#ab5103'),
 path('M15 21H85V80H15Z',amber)+path('M27 33H73V46H27ZM27 56H73V69H27Z',ink,0)+[16,43,68].map(y=>path('M9 '+y+'h82v13H9Z',gold)+line('M14 '+(y+4)+'h72',light,2)).join(''),
 path('M46 10L7 42L46 75V57H59Q77 57 67 71Q61 77 43 77V91H61C107 91 102 31 61 31H46Z',white)+line('M52 84H63Q87 81 84 59','#a2b1d1',5),
 path('M18 31H82L76 84Q75 91 67 91H33Q25 91 24 84Z','#ff5a4f')+line('M35 43L38 77M50 43V77M65 43L62 77','#82263a',5)+path('M10 20H33L37 10H63L67 20H90V33H10Z','#ff756b')+line('M17 24H77','#ffd1aa'),
 line('M25 54V35C25 2 75 2 75 35V54',ink,21)+line('M25 54V35C25 2 75 2 75 35V54',white,11)+path('M14 43Q14 39 20 39H80Q86 39 86 45V85Q86 91 80 91H20Q14 91 14 85Z','#ff5a4f')+line('M21 46H73','#ffbaa3')+o(50,60,8,ink)+line('M50 65V74',ink,8),
 path('M16 78L6 26L33 44L50 12L67 44L94 26L84 78Z',gold)+path('M16 74H84V87H16Z',amber)+path('M50 41L60 54L50 66L40 54Z','#ff5a4f',3)+line('M17 42L22 65',light),
 o(50,50,43,'#282940')+path('M14 57A38 38 0 0 1 86 37Q68 27 56 48T14 57','#525474',0)+line('M23 35Q32 19 47 18','#b2b9d5',5)+o(52,33,6,ink,1)+o(70,39,6,ink,1)+o(54,53,7,ink,1)+line('M60 83Q75 79 82 65','#64628d',3),
 path('M15 55V23Q15 13 25 13H75Q85 13 85 23V55L91 79H9Z','#db303b')+line('M50 18V48','#8c1c39',3)+line('M23 28V22H72','#ff9372',4)+path('M16 64L24 48H76L84 64V78H16Z','#ff6758')+line('M50 50V76',ink,3)+path('M8 75V46Q8 40 14 40H21Q27 40 27 46V65H73V46Q73 40 79 40H86Q92 40 92 46V75Q92 81 86 81H14Q8 81 8 75Z','#ed4144')+line('M14 48H20M80 48H86','#ffaf7f')+path('M15 82H26V90H15ZM74 82H85V90H74Z','#bc6940',3),
 path('M5 25L91 13V39L74 43Q57 51 66 67L77 69V84L25 91V75L39 69Q45 52 32 48Q11 43 5 25Z','#697997')+path('M5 25L91 13V26L13 36Z','#becde1',3)+path('M29 78L72 73V81L29 86Z','#394462',0)+line('M18 28L84 19',white,2.5),
 path('M10 19L71 9L91 21V81L71 92L10 81Z','#465276')+path('M10 19L71 9V92L10 81Z','#8ea4be')+path('M19 27L62 21V79L19 73Z','#566383',3)+line('M12 37V29M12 70V62','#c2d1e5',6)+o(41,50,14,'#b9cee2',3)+line('M32 42L49 58M32 58L49 42',ink,5)+o(41,50,6,gold,2)+line('M79 26V69','#7483a0',3),
 path('M6 47L58 15Q63 12 69 16L93 31V52L41 87L6 68Z','#5793c1')+path('M6 47L58 15Q63 12 69 16L93 31L40 67Z','#ffffee')+line('M11 60L40 77L88 45','#c1e8fa',4)+line('M40 69V82',ink,3)+[30,45,60].map(x=>line('M'+x+' '+(62-.57*x)+'l11 6','#b0cce5',4)).join(''),
 line('M33 50C7 5 93 5 67 50',ink,21)+line('M33 50C7 5 93 5 67 50','#617195',12)+path('M26 86C-11 21 110 21 74 86Q50 93 26 86Z','#374265')+line('M27 64Q31 48 46 48','#96b2d3',5)+path('M51 54L64 54L57 65H65L47 81L51 69H43Z',gold,2),
 path('M6 52L20 38L39 56L80 11L95 26L39 88Z',white),
 Array.from({length:5},(_,i)=>path('M'+(5+i*18)+' 85l10 -70h9l-10 70Z',white,0)).join(''),
 path('M21 0H100L79 100H0Z',white,0),
 path('M21 0H100L79 100H0Z','url(#shine)',0)
]
const source='<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" stroke-linejoin="round" stroke-linecap="round"><defs><linearGradient id="shine" x2="0" y2="1"><stop stop-color="white" stop-opacity=".88"/><stop offset=".038" stop-color="white" stop-opacity=".7"/><stop offset=".04" stop-color="white" stop-opacity=".17"/><stop offset=".52" stop-color="white" stop-opacity="0"/><stop offset="1" stop-color="white" stop-opacity="0"/></linearGradient></defs>'+icons.map((x,i)=>'<g transform="translate('+(i%4*256+8)+' '+(Math.floor(i/4)*256+8)+') scale(2.4)">'+x+'</g>').join('')+'</svg>'
fs.writeFileSync(__dirname+'/Show.svg',source)
fs.writeFileSync(__dirname+'/Show.png',new Resvg(source).render().asPng())
// Standalone white mask for Roblox 9-slice. Atlas clipping shifts the corners in Studio.
fs.writeFileSync(__dirname+'/Plate.png',new Resvg('<svg xmlns="http://www.w3.org/2000/svg" width="240" height="240"><path d="M50 0H240L190 240H0Z" fill="white"/></svg>').render().asPng())
