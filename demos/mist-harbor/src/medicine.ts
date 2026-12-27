import { Group } from 'three'
import { Batch } from './paint.ts'

/** The carrying rig locates the centre of a .46 × .40 × .64 m case.
 * All fittings move with that origin. Only the seal and intake slip change
 * visibility as the case passes from courier to boat to cabinet. */
export function medicineCase() {
  const casework=new Batch(710)
  const wrap=new Batch(127)
  const clasp=new Batch(245)
  const cloth=0xb9ad90, brass=0x946536, iron=0x4b4e46, red=0x823327
  // Tuck the canvas into the lid, leaving just one painted top surface.
  casework.box(0,-.04,0,.45,.297,.627,cloth)
  casework.box(0,.146,0,.46,.085,.64,0xc6bdaa)
  casework.box(0,-.182,0,.458,.034,.632,iron)
  casework.box(0,.105,0,.465,.013,.645,0x594533)
  for (const sign of [-1,1]) {
    casework.box(.227*sign,-.021,0,.006,.052,.194,red)
    casework.box(.228*sign,-.021,0,.007,.188,.051,red)
    casework.beam([-.065,.007,.332*sign],[.065,.007,.332*sign],.025,iron,'pipe')
    for (const side of [-1,1]) {
      casework.box(.215*sign,-.004,.308*side,.036,.372,.028,iron)
      casework.box(.229*sign,.115,.127*side,.015,.051,.038,brass)
    }
    wrap.box(0,.002,.204*sign,.466,.398,.034,0x34534d)
    wrap.box(.236,.045,.204*sign,.01,.054,.053,brass)
  }
  casework.box(0,.19,0,.056,.008,.215,red)
  casework.box(0,.191,0,.215,.009,.055,red)
  wrap.tube([.234,.105,.108],[.255,.105,.108],.027,red,.028,11)
  clasp.box(.241,-.026,.143,.013,.109,.066,0xf0da94,.13,0,0,.1)
  clasp.box(.249,-.021,.148,.009,.038,.026,0x47665c)
  clasp.tube([.224,.011,.148],[.236,.011,.148],.007,brass)

  const box=new Group()
  const seal=wrap.mesh('Waterproof straps')
  const receipt=clasp.mesh('Intake slip')
  box.name='medicine_box'
  box.add(casework.mesh('Salt-stained canvas'),seal,receipt,fittings())
  return {box,seal,receipt}
}

/** Separate paint seed so the canvas and webbing keep their existing shades. */
function fittings() {
  const b=new Batch()
  const tape=0x36423c, wear=0x95683b, corner=0x575441
  for (const end of [-1,1]) {
    for (const side of [-1,1]) {
      for (const h of [-.141,.141]) {
        b.box(.227*end,h,.311*side,.027,.065,.048,corner)
        b.box(.201*end,h,.315*side,.047,.064,.027,corner)
        b.tube([.239*end,h,.304*side],[.242*end,h,.304*side],.0052,0xc9935d,.0052,8)
        b.tube([.193*end,h,.326*side],[.193*end,h,.334*side],.005,0xbca063,.005,8)
      }
    }
    for (const x of [-.061,.061]) {
      b.box(x,.015,.3245*end,.058,.062,.028,wear)
      b.tube([x,.015,.323*end],[x,.015,.352*end],.009,tape)
    }
    b.tube([-.065,.016,.352*end],[.065,.016,.352*end],.011,0x4a3b2b)
    b.box(0,-.075,.317*end,.201,.015,.01,0x9b9077)
    b.box(0,-.101,.317*end,.159,.012,.01,0x9b9077)
    b.box(.02,.193,.111*end,.133,.011,.025,0xb6aa89)
    for (let i=0;i<9;i++) b.box((i-4)*.0117,.200,.111*end,.0031,.004,.014,tape)
  }
  return b.mesh('Brass clasps and recessed carrying handles')
}
