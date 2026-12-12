# draws the mini map's own icons, every one made here from plain shapes (no game art, no characters):
# make_map_icons.py <folder>
import sys,os,math
from PIL import Image,ImageDraw,ImageFilter,ImageFont
out=sys.argv[1]; S=256; os.makedirs(out,exist_ok=True)
K=(45,32,28,255); W=(255,255,255,255)
def icon(name,draw):
    im=Image.new('RGBA',(S,S),(0,0,0,0)); draw(ImageDraw.Draw(im))
    # a white edge round it all, like a cut-out sticker
    a=im.getchannel('A').point(lambda v:255 if v>60 else 0); w=a.filter(ImageFilter.MaxFilter(17)).filter(ImageFilter.GaussianBlur(2))
    o=Image.new('RGBA',(S,S),(255,255,255,0)); o.putalpha(w); o.alpha_composite(im)
    o.resize((64,64),Image.LANCZOS).save(f'{out}/{name}.png',optimize=True)
def text(d,at,t,size,fill,width=0):
    d.text(at,t,font=ImageFont.load_default(size),fill=fill,anchor='mm',stroke_width=width,stroke_fill=fill)
def poly(d,points,fill,w=9):
    d.polygon(points,fill=fill); d.line(list(points)+[points[0],points[1]],fill=K,width=w,joint='curve')
def star(d,c,R,r,fill,w=9):
    poly(d,[(c[0]+(R if i%2==0 else r)*math.sin(i*math.pi/5),c[1]-(R if i%2==0 else r)*math.cos(i*math.pi/5)) for i in range(10)],fill,w)
def heart_at(d,c,s,fill):
    poly(d,[(c[0]+s*math.sin(t)**3,c[1]-s*(13*math.cos(t)-5*math.cos(2*t)-2*math.cos(3*t)-math.cos(4*t))/16) for t in[i*math.tau/60 for i in range(60)]],fill)
def badge(d,fill): d.ellipse([24,24,232,232],fill=fill,outline=K,width=10); d.ellipse([46,46,210,210],outline=W,width=10)
# you: a red badge w/ a star; the brother: a green one
def you(d): badge(d,(226,52,44)); star(d,(128,132),58,26,W,5)
def brother(d): badge(d,(52,168,76)); poly(d,[(128,74),(180,128),(128,182),(76,128)],W,5)
# someone to fight: a spiky, cross face
def enemy(d):
    poly(d,[(128+(104 if i%2==0 else 80)*math.cos(i*math.pi/10),130+(104 if i%2==0 else 80)*math.sin(i*math.pi/10)) for i in range(20)],(150,70,170))
    for x,s in((92,1),(164,-1)):
        d.ellipse([x-22,104,x+22,150],fill=W,outline=K,width=6); d.ellipse([x-9+s*6,120,x+9+s*6,142],fill=K); d.line([x-30*s,88,x+26*s,108],fill=K,width=13)
    d.arc([92,160,164,208],200,340,fill=K,width=11)
def hp_up(d): heart_at(d,(128,124),104,(238,66,92)); d.rectangle([114,78,142,166],fill=W); d.rectangle([84,108,172,136],fill=W)
def heart(d): heart_at(d,(128,124),88,(250,120,140)); d.ellipse([72,70,104,98],fill=(255,205,212))
def heart_block(d): d.rounded_rectangle([30,30,226,226],30,fill=(120,205,235),outline=K,width=10); heart_at(d,(128,126),66,(238,66,92))
def save_block(d):
    poly(d,[(34,34),(190,34),(222,66),(222,222),(34,222)],(64,110,215),10); d.rectangle([78,38,170,96],fill=(225,232,245),outline=K,width=6); d.rectangle([134,48,154,86],fill=(64,110,215)); d.rounded_rectangle([66,130,190,218],8,fill=W,outline=K,width=6); d.line([84,158,172,158],fill=(150,165,200),width=8); d.line([84,184,172,184],fill=(150,165,200),width=8)
def question(d): d.rounded_rectangle([32,32,224,224],34,fill=(246,178,40),outline=K,width=10); d.rounded_rectangle([50,50,206,206],22,outline=(255,220,130),width=8); text(d,(128,124),'?',150,K,4)
def hidden(d):
    d.rounded_rectangle([34,34,222,222],26,fill=(160,110,225,110))
    for i in range(0,8,2):
        a=34+i*24
        for b in((a,34,a+26,34),(a,222,a+26,222),(34,a,34,a+26),(222,a,222,a+26)): d.line(b,fill=(90,50,150),width=15)
    text(d,(128,124),'?',120,W,5)
def secret(d):
    d.rounded_rectangle([62,28,194,232],22,fill=(245,235,205))
    for i in range(0,9,2):
        a=28+i*24; b=min(a+22,232)
        d.line([62,a,62,b],fill=(90,50,150),width=14); d.line([194,a,194,b],fill=(90,50,150),width=14)
    for x in(62,110,158): d.line([x,28,x+30,28],fill=(90,50,150),width=14); d.line([x,232,x+30,232],fill=(90,50,150),width=14)
    d.ellipse([154,120,178,144],fill=(90,50,150)); star(d,(116,104),34,15,(160,110,225),4)
def comet(d):
    for k,c in((0,(255,170,60)),(26,(255,215,110)),(50,(255,243,200))): d.polygon([(34+k*.6,34+k*.6),(206-k*.2,104+k*.5),(104+k*.5,206-k*.2)],fill=c)
    star(d,(160,160),82,38,(255,222,70))
# a Thing: a light bulb, any real-world object
def thing(d):
    d.ellipse([56,24,200,168],fill=(255,232,110),outline=K,width=9); poly(d,[(92,152),(164,152),(156,186),(100,186)],(255,232,110)); d.rectangle([94,146,162,170],fill=(255,232,110))
    d.rounded_rectangle([94,184,162,232],10,fill=(150,158,172),outline=K,width=8); d.line([98,208,158,208],fill=K,width=6); d.line([104,96,118,122,138,122,152,96],fill=(215,130,30),width=9,joint='curve'); d.line([128,122,128,160],fill=(215,130,30),width=9)
def scrap(d):
    poly(d,[(40,60),(96,36),(128,62),(176,34),(220,74),(206,130),(226,176),(176,222),(120,202),(70,224),(34,170),(54,118)],(245,225,180)); [d.line(l,fill=(170,130,80),width=10) for l in([86,100,170,92],[84,136,176,134],[92,172,150,172])]
def sticker(d): d.rounded_rectangle([36,36,220,220],28,fill=(90,170,240),outline=K,width=10); d.polygon([(215,150),(215,180),(180,215),(150,215)],fill=(240,243,250)); d.line([215,148,148,215],fill=K,width=8); star(d,(116,114),58,26,(255,225,80),5)
def starry(d): star(d,(128,134),112,52,(255,220,60),11)
def coin(d): d.ellipse([34,24,222,232],fill=(250,200,50),outline=K,width=10); d.ellipse([62,52,194,204],outline=(205,140,20),width=10); d.rounded_rectangle([114,82,142,174],10,fill=(205,140,20))
def way_out(d): poly(d,[(30,96),(134,96),(134,44),(230,128),(134,212),(134,160),(30,160)],(80,200,110),10)
# a way down: a round opening w/ an arrow in
def pipe(d): d.ellipse([28,62,228,204],fill=(120,128,145),outline=K,width=10); d.ellipse([58,82,198,178],fill=(40,42,55),outline=K,width=7); poly(d,[(112,40),(144,40),(144,104),(172,104),(128,152),(84,104),(112,104)],(255,232,110),7)
def door(d):
    d.rounded_rectangle([58,24,198,232],18,fill=(150,95,55),outline=K,width=10); [d.rectangle(b,fill=(182,122,76),outline=K,width=5) for b in([80,50,176,120],[80,138,176,212])]; d.ellipse([158,120,182,144],fill=(250,210,60),outline=K,width=4)
# someone to talk to: a speech bubble
def talk(d): d.rounded_rectangle([26,40,230,176],46,fill=(255,250,238),outline=K,width=10); poly(d,[(96,166),(144,166),(84,228)],(255,250,238)); d.polygon([(98,150),(142,150),(140,172),(102,172)],fill=(255,250,238)); [d.ellipse([x-13,95,x+13,121],fill=(226,90,70)) for x in(80,128,176)]
def sign(d): d.rectangle([112,130,144,236],fill=(140,95,50),outline=K,width=8); d.rounded_rectangle([26,34,230,148],12,fill=(215,165,95),outline=K,width=10); [d.line([54,y,202,y],fill=(130,85,45),width=10) for y in(68,92,116)]
def switch(d): d.line([128,150,182,52],fill=K,width=30); d.line([128,150,182,52],fill=(170,178,195),width=14); d.ellipse([154,20,214,80],fill=(225,60,50),outline=K,width=9); d.rounded_rectangle([34,142,222,226],18,fill=(120,125,140),outline=K,width=10); d.ellipse([106,160,150,204],fill=(60,64,78))
for n,f in dict(mario=you,luigi=brother,enemy=enemy,hp_up=hp_up,heart=heart,heart_block=heart_block,save_block=save_block,question_block=question,hidden_block=hidden,secret_door=secret,comet_piece=comet,thing=thing,scrap=scrap,sticker=sticker,star=starry,coin=coin,exit=way_out,pipe=pipe,door=door,toad=talk,sign=sign,switch=switch).items(): icon(n,f)
