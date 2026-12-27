"""Gilded palm lamps, reading table and desk clutter. Geometry-only custom details."""
from winter_room import *
turq=Finish('Peacock glaze','055251',.264,.12)
coffee=Finish('Coffee','502515',.211)
blue=Finish('Bottle green','082a23',.15,.19)
amber=Finish('Whisky','923823',.188,.17)
suede=Finish('Oxblood','65222e',.61)
light_green=Finish('Limeglass','c1eaab',.382,.0,emit=1.64)
glass=Finish('Lamp emerald','14816d',.183,.18,emit=.81)
iron=Finish('Teal ink','0b1e22',.226,.13)
def lamp(shaded=False):
    lathe(0,0,0,[(0,.184),(.019,.187),(.032,.181),(.047,.155),(.063,.129),(.109,.042),(.13,.058),(.143,.05),(.149,.038),(.483,.026),(.506,.05),(.537,.035),(.546,.028),(.721,.031)],gold)
    lathe(0,0,0,[(.044,.141),(.052,.14),(.077,.099),(.094,.058),(.139,.034),(.16,.085),(.21,.113),(.25,.107),(.334,.054),(.377,.047),(.407,.063),(.421,.056),(.433,.036)],turq)
    for a in [.166,.411]:
        lathe(0,a,0,[(0,.059),(.014,.061),(.017,.058)],edge)
    for i in range(12):
        a=i*pi/6
        tube([(.09*sin(a),.172,.09*cos(a)),(.117*sin(a),.221,.117*cos(a)),(.116*sin(a),.258,.116*cos(a)),(.062*sin(a),.333,.062*cos(a)),(.052*sin(a),.365,.052*cos(a))],.0023,gold,6)
    if shaded:
        # Bell-shaped Tiffany panels with copper ribs and a scalloped edge
        for p in range(14):
            angle=p*math.tau/14
            def xyz(i,j):
                t=i/10.
                a=angle+j*math.tau/14
                r=.327*cos(1.39*t)**.69
                return (r*sin(a),.528+.214*sin(1.58*t)-.057*sin(j*pi)*(1.-t)**4,r*cos(a))
            coords=[];faces=[]
            for row in range(11):
                for k in range(9):
                    coords.append(xyz(row,k/8))
                    i=row*9+k
                    if row and k:faces.append([i-10,i-9,i,i-1])
            write(coords,faces,glass,0,True)
            tube([xyz(i,0)for i in range(11)],.006,gold)
            tube([xyz(0,i/8)for i in range(9)],.007,edge)
            tube([xyz(1,i/8)for i in range(9)],.002,brass)
            bead(*xyz(0,.5),.011,glow,1.55)
        lathe(0,.737,0,[(0,.109),(.01,.084),(.03,.01)],brass)
        bead(0,.767,0,.018,gold)
        bead(0,.567,0,.068,glow)
    else:
        lathe(0,.43,0,[(.021,.347),(.153,.295),(.278,.221),(.412,.199),(.453,.198)],glow,64)
        for i in range(60):
            a=i*2*pi/60
            tube([(.347*sin(a),.451,.347*cos(a)),(.297*sin(a),.586,.297*cos(a)),(.225*sin(a),.713,.225*cos(a)),(.198*sin(a),.883,.198*cos(a))],.004,ivory,5)
        lathe(0,.497,0,[(-.047,.353),(-.037,.356),(-.026,.344),(-.021,.343)],gold,48)
        lathe(0,.85,0,[(.021,.208),(.033,.208),(.038,.199)],gold,48)
        for i in range(60):
            a=i*2*pi/60
            bead(.348*sin(a),.433,.348*cos(a),.006,gold,2.163)
        tube([(.104,.692,.101),(.104,.342,.101)],.002,brass)
        bead(.104,.34,.101,.018,gold,1.35)
def ledger(x,y,z,scale,c,yaw):
    with at(x,y,z,yaw):
        piece(0,.032,0,.225*scale,.052,.292*scale,pages)
        for j in [.003,.059]:
            piece(0,j,0,.237*scale,.009,.304*scale,c)
        piece(-.115*scale,.032,0,.014,.065,.307*scale,c)
        for j in [-.13,-.119,.095,.126]:
            piece(-.115*scale,.033,j*scale,.016,.067,.007,gold,0)
        for s in [-1,1]:
            piece(.094*scale*s,.065,0,.002,.001,.257*scale,edge,0)
            piece(0,.065,.127*scale*s,.19*scale,.001,.002,edge,0)
        with at(0,.065,.015,yaw=.78):
            piece(0,0,0,.045,.002,.045,brass,0)
            piece(0,.001,0,.03,.001,.03,c,0)
def desk():
    w=2.26
    for s in [-1,1]:
        for u in [-1,1]:
            with at(s*.969,0,u*.395):
                lathe(0,0,0,[(.01,.053),(.025,.064),(.05,.065),(.084,.032),(.485,.058),(.522,.097),(.574,.091),(.648,.076)],wood,24)
                for h,r in [(.075,.061),(.484,.084),(.61,.106)]:
                    lathe(0,h,0,[(0,r),(.022,r),(.031,r*.791)],gold)
        with at(0,.645,s*.431,yaw=pi if s<0 else 0):
            for k in [-.691,0,.691]:
                panel(k,0,0,.67,.142,wood)
                bead(k,0,.058,.023,gold)
        piece(.993*s,.67,0,.05,.176,.91,walnut)
    piece(0,.747,0,w,.11,1.043,light,.022)
    piece(0,.77,0,w+.005,.013,1.05,brass,.006)
    piece(0,.808,0,w+.047,.035,1.066,wood,.011)
    piece(.012,.828,0,1.571,.01,.855,ink)
    for s in [-1,1]:
        piece(.754*s,.834,0,.006,.002,.815,gold,0)
        piece(0,.834,.403*s,1.51,.002,.006,gold,0)
    ledger(-.526,.839,-.067,1.25,iron,-.18)
    ledger(-.526,.907,-.067,1.1,suede,.1)
    ledger(-.517,.97,-.078,.96,wood,-.046)
    with at(.813,.833,-.104):lamp(True)
    for i in range(5):
        with at(-.107+i*.063,.841+i*.003,.029+i*.028,yaw=R.uniform(-.47,.39)):
            piece(0,0,0,.254,.002,.306,linens,0)
            for j in range(16):piece(0,.001,-.119+j*.013,R.uniform(.128,.21),.0007,.0016,pages,0)
    with at(.344,.841,-.16):
        lathe(0,0,0,[(0,.045),(.014,.053),(.08,.052),(.091,.039),(.1,.022),(.126,.023)],iron,12)
        lathe(0,.115,0,[(0,.025),(.022,.028)],gold,14)
        tube([(0,.129,0),(.081,.31,-.043)],.005,ebony)
        tube([(.05,.06,.335),(.206,.06,.428)],.007,walnut)
    with at(-.403,.842,.278,yaw=.49):
        for i in range(2):
            with at(0,.01+i*.006,0,pitch=pi/2):loop(0,0,0,.046,.046,.006,gold)
        piece(.115,.013,0,.15,.017,.015,ebony)
def stand():
    lathe(0,0,0,[(0,.315),(.021,.327),(.037,.294),(.072,.279),(.102,.174),(.153,.107),(.199,.086),(.255,.136),(.366,.082),(.466,.065),(.523,.089),(.61,.118),(.656,.199),(.679,.352)],wood,36)
    lathe(0,.674,0,[(0,.4),(.011,.43),(.059,.438),(.081,.456),(.106,.441),(.109,0)],light,48)
    for h,r in [(.105,.171),(.228,.146),(.476,.084),(.705,.439),(.742,.453)]:
        lathe(0,h,0,[(0,r),(.011,r+.005),(.014,r)],gold)
def assemble():
    with at(-3.761,.015,-1.291):stand()
    with at(-3.727,.798,-1.371):lamp()
    with at(3.32,.014,.844,yaw=-.72):desk()
    # Tabletop folios alongside the chessboard, and books laid flat in the library.
    ledger(-2.177,.431,-.345,.719,ink,.219)
    ledger(-2.182,.495,-.348,.696,suede,.054)
    batch('NORTH')
    ledger(2.521,.955,-3.342,1.06,ink,-.169)
    ledger(2.54,1.017,-3.335,1.,suede,.032)
    for x in (-3.12,3.17):
        with at(x,.953,-3.36):
            lathe(0,0,0,[(0,.061),(.01,.067),(.128,.087),(.226,.047),(.354,.023),(.381,.043)],ink)
            for n in range(6):
                a=n*2.4
                q=.21*sin(a);z=.141*cos(a);h=.627+R.random()*.239
                tube([(0,.277,0),(q*.37,h*.69,z*.33),(q,h,z)],.004,spruce,6)
                for i in range(6):bead(q+.032*sin(i*pi/3),h+.017*sin(i),z+.032*cos(i*pi/3),.036,ivory,1.13)
                bead(q,h+.023,z,.025,gold)
    output("furniture")
if __name__=='__main__':assemble()

