# Renders the pixel-sun sprite into a 1024px macOS-style icon (pure Python, no PIL)
import zlib, struct, math
SUN = [
'.......YY.......','.......YY.......','..Y..........Y..','...Y.YYYYYY.Y...',
'....YYYYYYYY....','...YYYYYYYYYY...','...YYYYYYYYYY...','YY.YYYYYYYYYY.YY',
'YY.YYYYYYYYYY.YY','...YYYYYYYYYY...','...YYYYYYYYOO...','....YYYYYYOO....',
'...Y.YYYYOO.Y...','..Y..........Y..','.......YY.......','.......YY.......']
COL = {'Y':(255,207,63,255),'O':(255,154,60,255)}
BG = (27,29,62,255); SKY_TOP=(47,127,214,255); SKY_BOT=(143,203,243,255)
S = 1024; R = 230; CELL = 48; OFF = (S - 16*CELL)//2
def inside(x, y):
    cx = min(max(x, R), S-1-R); cy = min(max(y, R), S-1-R)
    return (x-cx)**2 + (y-cy)**2 <= R*R
rows = []
for y in range(S):
    row = []
    band = min(4, y*5//S)               # 5 flat sky bands, like the app
    t = band/4
    sky = tuple(int(SKY_TOP[i] + (SKY_BOT[i]-SKY_TOP[i])*t)//8*8 for i in range(3)) + (255,)
    for x in range(S):
        if not inside(x, y):
            row.append((0,0,0,0)); continue
        # 40px frame in ink navy, sky inside
        if x < 40 or y < 40 or x >= S-40 or y >= S-40:
            row.append(BG); continue
        px = (x - OFF)//CELL; py = (y - OFF)//CELL
        ch = SUN[py][px] if 0 <= px < 16 and 0 <= py < 16 else '.'
        row.append(COL.get(ch, sky))
    rows.append(row)
raw = b''.join(b'\x00' + bytes(v for p in r for v in p) for r in rows)
def chunk(t, d): return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t+d) & 0xffffffff)
png = b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', S, S, 8, 6, 0, 0, 0)) + chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b'')
open('icon_1024.png', 'wb').write(png)
print('wrote icon_1024.png')
