((T) => {
"use strict";

const stage = document.querySelector(".stage"),
  canvas = stage.querySelector("canvas");
const spots = [...stage.querySelectorAll(".spot")];
const points = [
  [-4.24, 4.52, 4.45],
  [-1.58, -1.11, 0.92],
  [4.1, 0.93, 6.92],
].map((a) => new T.Vector3(...a));
const reduce = matchMedia("(prefers-reduced-motion: reduce)");
const clamp = (a, min, max) => Math.min(max, Math.max(a, min));
const mix = (a, b, t) => a + (b - a) * t;
const ease = (t) => t * t * (3 - 2 * t);
const rad = Math.PI / 180;
const scene = new T.Scene();
const camera = new T.OrthographicCamera(-10, 10, 9, -9, 0.2, 95);
camera.up.set(0, 0, 1);
const parts = {};
const waterTime = { value: 0 };
const cut = { value: 1.01 };
const canvasWidth = { value: 1 };

// The export uses flat normals. Two triangles sharing indexed vertices across
// an edge belong to the same plane. Exclude that diagonal from the drawing.
function blueprint(g, material, water) {
  const ids = g.index.array, count = g.attributes.position.count;
  const keys = new Float64Array(ids.length), shared = new Set(), seen = new Set();
  const bary = new Float32Array(ids.length * 3);
  for (let i = 0; i < ids.length; i += 3) {
    for (let j = 0; j < 3; j++) {
      const a = ids[i + (j + 1) % 3], b = ids[i + (j + 2) % 3];
      const key = Math.min(a,b) * count + Math.max(a,b);
      keys[i+j] = key;
      if (seen.has(key)) shared.add(key);
      seen.add(key);
    }
  }
  for (let i = 0; i < ids.length; i += 3) {
    for (let j = 0; j < 3; j++) {
      for (let k = 0; k < 3; k++) {
        bary[(i+j)*3+k] = j === k || shared.has(keys[i+k]) ? 1 : 0;
      }
    }
  }
  const flat = g.toNonIndexed();
  flat.setAttribute("bary", new T.BufferAttribute(bary, 3));
  const compile = material.onBeforeCompile;
  material.customProgramCacheKey = () => water ? "sea-print" : "land-print";
  material.onBeforeCompile = (shader, engine) => {
    compile.call(material, shader, engine);
    Object.assign(shader.uniforms, { cut, canvasWidth });
    shader.vertexShader = "attribute vec3 bary; varying vec3 vBary, vPaint;\n" +
      shader.vertexShader.replace("#include <begin_vertex>", "#include <begin_vertex>\nvBary = bary; vPaint = position;");
    shader.fragmentShader = `
      varying vec3 vBary, vPaint;
      uniform float cut, canvasWidth;
      float paintHash(vec2 q) {
        vec3 p = fract(q.xyx * vec3(.1031,.1030,.0973));
        p += dot(p,p.yzx+33.33);
        return fract((p.x+p.y)*p.z);
      }
      float washNoise(vec2 q) {
        vec2 cell=floor(q), t=fract(q);
        t=t*t*(3.-2.*t);
        return mix(mix(paintHash(cell), paintHash(cell+vec2(1,0)), t.x),
                   mix(paintHash(cell+vec2(0,1)), paintHash(cell+1.), t.x),t.y);
      }
      ` +
      shader.fragmentShader.replace("#include <colorspace_fragment>", `
        #include <colorspace_fragment>
        vec3 dist = vBary / max(fwidth(vBary), vec3(.00001));
        // Paper tooth and broken bands of pigment in object coordinates.
        vec2 uv = vPaint.xy + vec2(.41,1.47)*vPaint.z;
        float wet = washNoise(uv*vec2(3.,8.))-.5;
        float dry = washNoise(uv*vec2(12.,43.)+wet)-.5;
        float pigment = wet*.088 + dry*.067 + (paintHash(gl_FragCoord.xy)-.5)*.042;
        gl_FragColor.rgb = mix(gl_FragColor.rgb,vec3(.89,.9,.92),.072) + pigment;
        if (gl_FragCoord.x >= cut * canvasWidth) {
          float line = 1.0 - smoothstep(.03, 1.14, min(min(dist.x, dist.y), dist.z));
          vec3 paper = ${water ? "vec3(.56,.71,.82)" : "mix(vec3(.69,.78,.84),vec3(1.,.98,.91),normal.y * .5 + .5)"};
          gl_FragColor.rgb = mix(paper, vec3(.08,.23,.39), line * .88) + pigment*.55;
        }`);
  };
  return flat;
}

async function meshFile() {
  if (!window.harborMesh && location.protocol !== "file:") return fetch("./assets/mist.mesh");
  // Local files cannot normally fetch sibling binary resources.
  if (!window.harborMesh) await new Promise((resolve, reject) => {
    const script = document.createElement("script");
    script.onload = resolve;
    script.onerror = reject;
    script.src = "./assets/mesh-local.js";
    document.head.append(script);
  });
  const data = Uint8Array.from(atob(window.harborMesh), c => c.charCodeAt(0));
  delete window.harborMesh;
  return new Response(data);
}

// Footprints from harbor.py in mesh coordinates. The two swatches on each
// line specify limewash and roof pigment. Keep baked light and contact shade.
const houses = [
  // x, y, floor, width, depth, height, plaster, roof
  [-5.90, -.36, .46, 1.36, 1.40, 1.06, 0xffda91, 0x526785],
  [-4.18, -.76, .46, 1.12, 1.61,  .84, 0xfff3dc, 0xcf613d],
  [-4.53, 2.45,1.58, 1.28, 1.35, 1.17, 0xf7ce92, 0x995046],
  [-6.12, 2.56,1.58, 1.28, 1.50, 1.65, 0xfff7e7, 0xc95c41],
  [-5.96, 4.74,1.58, 1.55, 1.47, 1.00, 0xe0ebef, 0x475f7a],
  [ 2.86, 3.86,2.20, 2.19, 2.50, 1.22, 0xffefd1, 0x96493f],
].map(([x,y,z,w,d,h,plaster,roof]) => {
  const linear = hex => [16,8,0].map(shift => (((hex >> shift) & 255)/255)**2.2);
  return {x,y,z,w,d,h,plaster:linear(plaster),roof:linear(roof)};
});

function paintHouse(x,y,z,normalZ,col,j) {
  for (const house of houses) {
    const u = Math.abs(x-house.x), v = Math.abs(y-house.y);
    const height = z-house.z;
    if (u>house.w*.56+.015 || v>house.d*.55+.015 ||
        height<-.001 || height>house.h+house.w*.34+.02) continue;
    const b = col[j+2];
    const cobalt = b>col[j]*2;
    const stone = !cobalt && b>col[j]*1.15;
    // The hospital sign and chimney share the roof volume, but not its slate.
    if (house.x>0 && !stone && height>house.h) return false;
    // Give a few upper windows warm lamplight. Select complete panes using
    // the spacing in house(), leaving sills, doors and signs untouched.
    if (cobalt && height<house.h && height>.18 && v<=house.d*.5+.02) {
      const front = y<house.y-house.d*.5+.024;
      const side = Math.abs(u-house.w*.5)<.017;
      const lit = (front && x>house.x+.2 && house.x< -4.4 && height>house.h*.55)
        || (side && x<house.x && y>house.y+house.d*.25 && house.x>0 && height>.7)
        || (front && x<house.x-.2 && house.y<0 && house.x> -5);
      if (lit) {
        col[j]=1.5; col[j+1]=.82; col[j+2]=.27;
        return true;
      }
    }
    const tile = height>=house.h-.012 && (stone || cobalt ||
      height>house.h+.01 || normalZ>.55 || v>house.d*.53);
    const wall = !stone && !cobalt && height<=house.h+.001 &&
      u<=house.w*.5+.001 && v<=house.d*.5+.001;
    if (!tile && !wall) continue;
    const tint = tile ? house.roof : house.plaster;
    const light = tile ? b/(stone ? .71 : .95) : col[j]*(1.05+.29*height/house.h);
    for (let k=0;k<3;k++) col[j+k]=light*tint[k];
    return true;
  }
  return false;
}
async function geometry() {
  const file = await meshFile();
  if (!file.ok) throw Error(file.status);
  const buffer = await new Response(file.body.pipeThrough(new DecompressionStream("gzip"))).arrayBuffer();
  const bytes = new Uint8Array(buffer);
  let offset = bytes.indexOf(10) + 1;
  const header = JSON.parse(new TextDecoder().decode(bytes.subarray(0, offset)));
  const data = new DataView(buffer);
  for (const [name, count, length] of header) {
    const g = new T.BufferGeometry(),
      xyz = new Float32Array(count * 3),
      col = new Float32Array(count * 3),
      normal = new Int8Array(count * 3);
    for (let i = 0; i < count; i++, offset += 12)
      for (let a = 0; a < 3; a++) {
        xyz[i * 3 + a] = data.getInt16(offset + 2 * a, true) / 3800;
        normal[i * 3 + a] = data.getInt8(offset + 6 + a);
        col[i * 3 + a] = (data.getUint8(offset + 9 + a) / 255) ** 2.2;
        if (name === "base")
          col[i * 3 + a] =
            [0.037, 0.143, 0.276][a] * Math.max(0.32, 1 + (data.getInt16(offset + 4, true) * 0.46) / 3800);
      }
    // Repaint the baked cobalt details, retaining their contact shading.
    if (name !== "base") for (let j = 0; j < col.length; j += 3) {
      if (name === "port" && paintHouse(xyz[j],xyz[j+1],xyz[j+2],normal[j+2]/127,col,j)) continue;
      const b = col[j+2];
      if (b > col[j+1]*1.65 && b > col[j]*2) {
        col[j] = b*.032;
        col[j+1] = b*.108;
        col[j+2] = b*.238;
      }
    }
    // The baked harbor groups terrain, foliage and buildings in one mesh.
    // Preserve ambient occlusion while tinting the distinct timberline and rock faces.
    if (name === "port") {
      for (let j = 0; j < col.length; j += 3) {
        const x = xyz[j], y = xyz[j+1], z = xyz[j+2];
        const slope = normal[j+2] / 127;
        const beacon = Math.hypot(x-4.1,y-.93);
        if (beacon < .48 && z > 6.55 && z < 7.19 && col[j+2] > 1.45*col[j]) {
          col[j] = 1.65; col[j+1] = .73; col[j+2] = .19;
          continue;
        }
        if (col[j+2] > 1.65*col[j]) continue;
        const woodland = (x>1 && z>2.24 && (x>4.28 && y>1.23 || y>5.06 || x<3.09 && y<2))
          || (x < -6.44 && y<1.84 && z>.51) || (x< -3.3 && y>5.4 && z>1.64);
        if (woodland && (slope > .26 && slope < .42 || slope < -.98)) {
          col[j] *= .058; col[j+1] *= .138; col[j+2] *= .152;
        } else if (x>1.28 && z<2.23 && (y<.1 || x>5.5 || z<2.08)) {
          col[j] *= .36; col[j+1] *= .39; col[j+2] *= .43;
        }
      }
    }
    const ids = new Uint32Array(length);
    for (let i = 0; i < length; i++, offset += 4) ids[i] = data.getUint32(offset, true);
    g.setIndex(new T.BufferAttribute(ids, 1));
    g.setAttribute("position", new T.BufferAttribute(xyz, 3));
    g.setAttribute("color", new T.BufferAttribute(col, 3));
    g.setAttribute("normal", new T.BufferAttribute(normal, 3, true));
    if (name === "launch") g.translate(1.65, 3.91, 0);
    const m = new T.MeshLambertMaterial({ vertexColors: true, side: T.DoubleSide });
    if (name === "sea" || name === "chamber") {
      m.onBeforeCompile = (shader) => {
        shader.uniforms.clock = waterTime;
        shader.fragmentShader =
          "uniform float clock;\n" +
          shader.fragmentShader.replace(
            "#include <color_fragment>",
            `
        vec2 p=vViewPosition.xy;
        float bands=sin(36.*p.y+sin(p.x*6.+clock)+1.8*sin(4.*p.x+9.*p.y+clock));
        float v=sin(p.y*19.+p.x*4.+cos(9.*p.x-2.*clock));
        float foam=smoothstep(1.68,2.,v+bands);
        float wash=sin(2.4*p.y+.7*sin(2.*p.x+clock*.4)+sin(6.*p.y+p.x));
        // World-space bay gradient keeps the shallows in place during orbit.
        float shoal = smoothstep(-6.5,1.5,vPaint.y);
        float lightWater = clamp(.14+.66*shoal+.06*bands+.085*wash,0.,1.);
        diffuseColor.rgb=mix(vec3(.032,.148,.306),vec3(.14,.399,.59),lightWater);
        diffuseColor.rgb+=vec3(.32,.32,.28)*foam;`,
          );
      };
    }
    const obj = new T.Mesh(blueprint(g, m, name === "sea" || name === "chamber"), m);
    obj.castShadow = name !== "sea" && name !== "base";
    obj.receiveShadow = true;
    parts[name] = obj;
    scene.add(obj);
  }
}

const poses = [
  [34, 30, 19.45, 0, 0, 1.14],
  [2, 53, 16.8, -0.7, -0.6, 0.55],
  [-42, 30, 19.6, 0.1, 0.5, 1.48],
  [89, 27, 17.8, 0.25, 0.3, 1.1],
];
const caseViews = [
  [8, 46, 16.6, -0.33, 0.37, 0.9],
  [3, 55, 16.6, -0.48, 0.45, 0.84],
  [-2, 40, 16.2, -0.58, 0.12, 1.14],
  [31, 34, 19.7, 0, 0, 1.1],
  [-25, 34, 19.1, 0, 0, 1.32],
  [7, 45, 16.5, -0.3, 0.55, 0.91],
  [-25, 34, 19.1, 0, 0, 1.32],
];
// A shared timeline drives the launch, the chamber, and the gate assemblies.
const states = [
  [0, 0, 0.27, 0],
  [0, 0, 0, 0],
  [1, 0, 0, 0],
  [0, 0, 0, 1],
  [0, 0, 0, 1],
  [1, 1, 0.55, 0],
  [0, 0, 0, 1],
];
let view = 0,
  step = -1,
  renderer,
  raf,
  start,
  software = false,
  playing = false,
  pose = poses[0],
  values = [0, 0, 0.27, 0],
  drag,
  shown = true;
function sluice(name, lift) {
  parts[name].position.z = -1.21 * lift;
  parts[name + "Balance"].position.z = 1.21 * lift;
  const signal = parts[name + "Signal"].material;
  signal.emissive.setHex(lift > 0.999 ? 0x04f9a0 : 0x710c01);
  signal.color.setHex(lift > 0.999 ? 0 : 0xffffff);
}
function draw() {
  const [angle, pitch, width, x, y, z] = pose,
    a = angle * rad,
    b = pitch * rad;
  stage.style.setProperty("--heading", (angle - poses[0][0]) + "deg");
  camera.position.set(
    x + 38 * Math.sin(a) * Math.cos(b),
    y - 38 * Math.cos(a) * Math.cos(b),
    z + 38 * Math.sin(b),
  );
  camera.left = -(camera.right = width / 2);
  camera.bottom = -(camera.top = width * 0.43);
  camera.lookAt(x, y, z);
  camera.updateProjectionMatrix();
  camera.updateMatrixWorld();
  const [east, west, level, at] = values;
  sluice("east", east);
  sluice("west", west);
  parts.chamber.position.z = level;
  parts.chamber.visible = level > 0.01;

  parts.launch.position.set(-1.575, 1.17 - 5.08 * at, at < 0.01 ? level : 0);
  parts.launch.rotation.z = -90 * rad;
  for (let i = 0; i < 3; i++) {
    const p = points[i].clone().project(camera);
    spots[i].style.left = (p.x + 1) * 50 + "%";
    spots[i].style.top = (1 - p.y) * 50 + "%";
  }

  if (step === 4 || step === 6) {
    const svg = stage.querySelector(".relay");
    svg.removeAttribute("hidden");
    const radio = new T.Vector3(-4.24, 4.52, 5.7).project(camera);
    const hospital = new T.Vector3(2.86, 3.86, 4.21).project(camera);
    const ax = (radio.x + 1) * 500,
      ay = (1 - radio.y) * 430,
      bx = (hospital.x + 1) * 500,
      by = (1 - hospital.y) * 430;
    const path =
      "M" +
      ax +
      " " +
      ay +
      " Q " +
      (ax + bx) * 0.5 +
      " " +
      Math.max(-55, Math.min(ay, by) - 180) +
      " " +
      bx +
      " " +
      by;
    svg.querySelectorAll("path").forEach((el) => el.setAttribute("d", path));
    svg.querySelectorAll("circle").forEach((el, i) => {
      el.setAttribute("cx", i ? bx : ax);
      el.setAttribute("cy", i ? by : ay);
    });
  }
  waterTime.value = performance.now() * 0.00092;
  renderer.render(scene, camera);
}
function transition(target, dest, duration = 1050) {
  if (!renderer) return;
  if (!playing && pose.every((p, i) => p === target[i]) && values.every((p, i) => p === dest[i])) return;
  cancelAnimationFrame(raf);
  const changed = values.some((v, i) => v !== dest[i]);
  playing = changed && !reduce.matches;
  const buttons = document.querySelectorAll("#proceed,#diverge");
  buttons.forEach((b) => (b.disabled = playing));
  const from = pose.slice(),
    was = values.slice();
  from[0] = target[0] + ((((from[0] - target[0]) % 360) + 540) % 360) - 180;
  start = performance.now();
  const exiting = dest[3] === 1 && was[3] === 0 && was[0] === 1;
  // A reset is a cut back to the start, never a reverse trip through a shut gate.
  if (was[3] > 0 && dest[3] === 0) was.splice(0, 4, ...dest);
  function tick(t) {
    const f = reduce.matches ? 1 : clamp((t - start) / duration, 0, 1);
    pose = from.map((p, i) => mix(p, target[i], ease(f)));
    values = was.map((p, i) =>
      mix(p, dest[i], ease(exiting ? (i === 0 ? clamp((f - 0.72) / 0.28, 0, 1) : clamp(f / 0.72, 0, 1)) : f)),
    );
    draw();
    if (f < 1) raf = requestAnimationFrame(tick);
    else {
      playing = false;
      buttons.forEach((b) => (b.disabled = false));
    }
  }
  raf = requestAnimationFrame(tick);
}
function update() {
  stage.querySelector(".restore").hidden = true;
  transition(
    step < 0 ? poses[view] : caseViews[step],
    step < 0 ? [0, 0, 0.27, 0] : states[step],
    step === 3 ? 1850 : 980,
  );
}
function resize() {
  if (!renderer) return;
  const w = Math.min(
    software ? 895 : 1600,
    Math.round(canvas.clientWidth * Math.max(software ? 1.24 : 1.6, devicePixelRatio)),
  );
  renderer.setSize(w, Math.round(w * 0.86), false);
  canvasWidth.value = w;
  draw();
}
function rotate(dx, dy) {
  if (!renderer || playing) return;
  cancelAnimationFrame(raf);
  values = step < 0 ? [0, 0, 0.27, 0] : states[step];
  pose = [pose[0] - dx, clamp(pose[1] + dy, 17, 70), ...pose.slice(2)];
  stage.querySelector(".restore").hidden = false;
  draw();
}
function dragEnd() {
  drag = null;
  stage.classList.remove("turning");
}
canvas.addEventListener("pointerdown", (e) => {
  if (!renderer || playing) return;
  drag = [e.clientX, e.clientY];
  canvas.setPointerCapture(e.pointerId);
  stage.classList.add("turning");
});
canvas.addEventListener("pointermove", (e) => {
  if (!drag) return;
  const [x, y] = drag;
  drag = [e.clientX, e.clientY];
  rotate((e.clientX - x) * 0.28, (e.clientY - y) * 0.18);
});
for (const ev of ["pointerup", "lostpointercapture", "pointercancel"]) canvas.addEventListener(ev, dragEnd);
canvas.onkeydown = (e) => {
  const delta = { ArrowRight: [12, 0], ArrowLeft: [-12, 0], ArrowUp: [0, 5], ArrowDown: [0, -5] }[e.key];
  if (delta) {
    e.preventDefault();
    rotate(...delta);
  }
  if (e.key === "Home") update();
};
stage.querySelector(".restore").onclick = update;
window.addEventListener("harbor-view", (e) => {
  view = e.detail.view;
  step = e.detail.step;
  update();
});
window.addEventListener("harbor-slice", ({ detail }) => {
  cut.value = detail;
  if (renderer && !document.hidden) renderer.render(scene, camera);
});
async function setup() {
  const ctx = canvas.getContext("webgl2", { antialias: true, alpha: true });
  if (!ctx) throw Error("WebGL unavailable");
  const info = ctx.getExtension("WEBGL_debug_renderer_info");
  software = info && /swiftshader|llvmpipe|software/i.test(ctx.getParameter(info.UNMASKED_RENDERER_WEBGL));
  await geometry();
  const sun = new T.DirectionalLight(0xffe5c2, 2.1);
  sun.position.set(-9, -8, 16);
  sun.castShadow = true;
  Object.assign(sun.shadow.camera, { left: -11, right: 11, top: 11, bottom: -11, near: 1, far: 37 });
  sun.shadow.mapSize.set(software ? 768 : 1536, software ? 768 : 1536);
  sun.shadow.bias = -0.00022;
  sun.shadow.normalBias = 0.023;
  sun.shadow.radius = 3;
  const ambient = new T.HemisphereLight(0xfffaf2, 0x91add3, 2.06);
  ambient.position.set(0, 0, 1);
  const rim = new T.DirectionalLight(0xd1e2fa, 1.08);
  rim.position.set(4, 5, 7);
  scene.add(sun, ambient, rim);
  renderer = new T.WebGLRenderer({ canvas, context: ctx, alpha: true, antialias: true });
  renderer.shadowMap.enabled = true;
  renderer.shadowMap.type = software ? T.PCFShadowMap : T.PCFSoftShadowMap;
  resize();
  stage.classList.add("live");
  new ResizeObserver(resize).observe(canvas);
  new IntersectionObserver(([e]) => {
    shown = e.isIntersecting;
  }).observe(stage);
  canvas.addEventListener("webglcontextlost", () => stage.classList.remove("live"));
  canvas.addEventListener("webglcontextrestored", () => {
    resize();
    stage.classList.add("live");
  });
  // Only hardware acceleration gets continuous ripples. Keep software renderers event-driven.
  if (!software) {
    let last = 0;
    const water = (now) => {
      if (now - last > 54 && !playing && !drag && shown && !reduce.matches && !document.hidden) {
        last = now;
        waterTime.value = now * 0.00092;
        renderer.render(scene, camera);
      }
      requestAnimationFrame(water);
    };
    requestAnimationFrame(water);
  }
  if (step !== -1 || view !== 0) update();
}
setup().catch((e) => {
  console.warn("Using the Blender still.", e);
  stage.classList.add("still");
  canvas.tabIndex = -1;
  window.dispatchEvent(new Event("harbor-poster"));
});
})(window.HarborThree);

