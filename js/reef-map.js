// The relief maps: snorkeling spots on Bali and Lombok (sea floor included), and
// every ride drawn as heat on the whole of Bali. Raw WebGL2, no library. The height grid is a PNG (metres + 4000, high byte in
// red, low byte in green) read straight by the vertex shader.
//
// It draws only when something changes. Without WebGL2, or if the context is
// lost, the still image already in the HTML stays and the controls stay hidden.
(function () {
  // aspect: map width over height; height is 1 unit, `metres` long.
  // u, v: position on the grid. ground: metres above the sea. stem: pin height. side: where the label hangs.
  var MAPS = {
    reef: {
      terrain: '/images/snorkeling-terrain.png', aspect: 1734 / 736, metres: 111000, minX: -.72,
      spots: {
        menjangan: { u: .0590, v: .1139, stem: .10, side: 'right' },
        amed: { u: .5385, v: .3560, stem: .13, side: 'left' },
        amuk: { u: .4745, v: .5380, stem: .07, side: 'left' },
        gili: { u: .7048, v: .3708, stem: .09, side: 'right' }
      }
    },
    // Both images come from ride-heatmap.py. Ride starts and ends are cut out of
    // the heat before it is saved, so the file itself does not hold them.
    rides: {
      // tall 1: true height, no exaggeration. Only the shading is strengthened.
      terrain: '/images/ride-terrain.png', heat: '/images/ride-heat.png', aspect: 151949 / 97962, metres: 97962, tall: 1,
      minX: -.6, fit: .56, near: .34, z: .03,
      spots: {
        kintamani: { u: 0.6848, v: 0.2475, ground: 1508, stem: 0.12, side: 'right' },
        bedugul: { u: 0.5696, v: 0.2952, ground: 1244, stem: 0.12, side: 'left' },
        besakih: { u: 0.7732, v: 0.4054, ground: 862, stem: 0.12, side: 'right' },
        ubud: { u: 0.6399, v: 0.5531, ground: 213, stem: 0.08, side: 'left' },
        padangbai: { u: 0.8174, v: 0.5804, ground: 6, stem: 0.05, side: 'right' },
        amlapura: { u: 0.8928, v: 0.4861, ground: 93, stem: 0.1, side: 'right' },
        tanahlot: { u: 0.5116, v: 0.6782, ground: 11, stem: 0.06, side: 'left' },
        pandawa: { u: 0.5841, v: 0.9374, ground: 14, stem: 0.06, side: 'left' }
      }
    }
  };

  [].forEach.call(document.querySelectorAll('[data-reef-map]'), function (box) {
  var map = MAPS[box.getAttribute('data-reef-map') || 'reef'];
  if (!map || !window.IntersectionObserver) return;
  var stage = box.querySelector('.reef-stage');
  var canvas = box.querySelector('canvas');
  var pinBox = box.querySelector('.reef-pins');
  var buttons = [].slice.call(box.querySelectorAll('[data-spot]'));
  var reduce = window.matchMedia('(prefers-reduced-motion: reduce)');

  var ASPECT = map.aspect;
  var TALL = (map.tall || 2.5) / map.metres;   // metres to units; the snorkeling map is drawn 2.5 times taller than life
  var SPOTS = map.spots;
  var pins = Object.keys(SPOTS).map(function (id) {
    var s = SPOTS[id];
    return { x: (s.u - .5) * ASPECT, z: s.v - .5, stem: s.stem, ground: (s.ground || 0) * TALL, side: s.side, el: pinBox.querySelector('[data-pin="' + id + '"]'), id: id };
  });

  var VERT = '#version 300 es\n' +
    'precision highp float; precision highp int; uniform sampler2D map; uniform mat4 vp; uniform float rise; uniform ivec2 grid;' +
    'out float h; out float wall; out vec3 n; out vec2 t;' +
    'float at(ivec2 p){ vec3 c = texelFetch(map, clamp(p, ivec2(0), grid - 1), 0).rgb; return floor(c.r * 255. + .5) * 256. + floor(c.g * 255. + .5) - 4000.; }' +
    'void main(){ int w = grid.x + 2; ivec2 q = ivec2(gl_VertexID % w, gl_VertexID / w) - 1; ivec2 p = clamp(q, ivec2(0), grid - 1);' +
    'wall = q == p ? 0. : 1.; h = at(p); float cell = 2. * ' + (map.metres * ASPECT).toFixed(1) + ' / float(grid.x);' +
    'n = normalize(vec3((at(p - ivec2(1,0)) - at(p + ivec2(1,0))) * 2.5 / cell, 1., (at(p - ivec2(0,1)) - at(p + ivec2(0,1))) * 2.5 / cell));' +
    't = (vec2(p) + .5) / vec2(grid); vec2 uv = vec2(p) / vec2(grid - 1) - .5; float y = wall > .5 ? -.12 : h * ' + TALL.toFixed(9) + ' * rise;' +
    'gl_Position = vp * vec4(uv.x * ' + ASPECT.toFixed(5) + ', y, uv.y, 1.); }';
  var FRAG = '#version 300 es\n' +
    'precision highp float; in float h; in float wall; in vec3 n; in vec2 t; uniform sampler2D heat; out vec4 color;' +
    'float line(float v, float px){ float w = fwidth(v); return (1. - smoothstep(px - .5, px + .5, abs(fract(v - .5) - .5) / max(w, 1e-5))) * (1. - smoothstep(.25, .6, w)); }' +
    'void main(){ vec3 c; if (wall > .001) { color = vec4(.035, .06, .13, 1.); return; }' +
    'if (h > 0.) { c = mix(vec3(.20,.30,.22), vec3(.52,.42,.27), smoothstep(0., 1100., h)); c = mix(c, vec3(.97,.80,.62), smoothstep(900., 3000., h)); }' +
    'else { c = mix(vec3(.16,.62,.66), vec3(.06,.30,.47), smoothstep(0., 220., -h)); c = mix(c, vec3(.04,.10,.25), smoothstep(200., 1500., -h)); }' +
    'float lit = dot(normalize(n), normalize(vec3(.65, .62, -.42))); c *= .5 + .85 * max(lit, 0.);' +
    'if (h > 0.) c = mix(c, vec3(1., .93, .82), .22 * line(h / 250., .5) + .3 * line(h / 1000., .8));' +
    'else c = mix(c, vec3(.55, .85, .95), .22 * line(h / 250., .5));' +
    'c = mix(c, vec3(1., .95, .86), .75 * (1. - smoothstep(.4, 1.5, abs(h) / max(fwidth(h), 1e-4))) * step(abs(h), 60.));' +
    // heat: red is the road, green its glow. More rides: orange, then yellow, then near white.
    (map.heat ? 'vec2 k = texture(heat, t, -.7).rg; float road = smoothstep(.02, .22, k.r); c = mix(c, c * .62, .8);' +
      'c = mix(c, vec3(1., .34, .08), min(k.g * .75, .6));' +
      'vec3 hot = mix(vec3(1., .40, .12), vec3(1., .78, .25), smoothstep(.3, .75, k.r)); hot = mix(hot, vec3(1., .97, .85), smoothstep(.75, 1., k.r));' +
      'c = mix(c, hot, road);' : '') +
    'color = vec4(c, 1.); }';

  var gl, prog, loc = {}, count = 0, ready = false, seen = false, dead = false, frame = 0;
  var width = 0, height = 0;
  var HOME = { yaw: -.18, pitch: .86, zoom: 1, x: 0, z: map.z || .1, rise: 1 };
  var cam = Object.assign({}, HOME);
  var tween = null;

  function fail() {
    dead = true; ready = false;
    cancelAnimationFrame(frame); frame = 0;
    box.classList.remove('is-live');
  }

  function shader(type, src) {
    var s = gl.createShader(type);
    gl.shaderSource(s, src); gl.compileShader(s);
    if (!gl.getShaderParameter(s, gl.COMPILE_STATUS)) throw new Error(gl.getShaderInfoLog(s));
    return s;
  }

  function setup(img, heat) {
    prog = gl.createProgram();
    gl.attachShader(prog, shader(gl.VERTEX_SHADER, VERT));
    gl.attachShader(prog, shader(gl.FRAGMENT_SHADER, FRAG));
    gl.linkProgram(prog);
    if (!gl.getProgramParameter(prog, gl.LINK_STATUS)) throw new Error(gl.getProgramInfoLog(prog));
    gl.useProgram(prog);
    ['vp', 'rise', 'grid', 'map', 'heat'].forEach(function (k) { loc[k] = gl.getUniformLocation(prog, k); });

    gl.bindTexture(gl.TEXTURE_2D, gl.createTexture());
    gl.pixelStorei(gl.UNPACK_COLORSPACE_CONVERSION_WEBGL, gl.NONE);
    gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA8, gl.RGBA, gl.UNSIGNED_BYTE, img);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.NEAREST);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.NEAREST);
    gl.uniform1i(loc.map, 0);
    if (heat) {
      gl.activeTexture(gl.TEXTURE1);
      gl.bindTexture(gl.TEXTURE_2D, gl.createTexture());
      gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA8, gl.RGBA, gl.UNSIGNED_BYTE, heat);
      gl.generateMipmap(gl.TEXTURE_2D);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR_MIPMAP_LINEAR);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
      gl.uniform1i(loc.heat, 1);
    }
    gl.uniform2i(loc.grid, img.naturalWidth, img.naturalHeight);

    // one extra ring of vertices around the grid drops down as the side walls
    var w = img.naturalWidth + 2, h = img.naturalHeight + 2, i = 0;
    var index = new Uint32Array((w - 1) * (h - 1) * 6);
    for (var y = 0; y < h - 1; y++) for (var x = 0; x < w - 1; x++) {
      var a = y * w + x;
      index[i++] = a; index[i++] = a + w; index[i++] = a + 1;
      index[i++] = a + 1; index[i++] = a + w; index[i++] = a + w + 1;
    }
    count = i;
    gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER, gl.createBuffer());
    gl.bufferData(gl.ELEMENT_ARRAY_BUFFER, index, gl.STATIC_DRAW);
    gl.enable(gl.DEPTH_TEST);
    gl.clearColor(0, 0, 0, 0);
  }

  // projection * view for a camera orbiting (cam.x, 0, cam.z)
  function matrix() {
    var f = 1 / Math.tan(.3), asp = width / height, near = .05, far = 20;
    var dist = Math.max((ASPECT / 2 + .182) * f / asp, (map.fit || .64) * f) * cam.zoom + .25;
    var cy = Math.cos(cam.yaw), sy = Math.sin(cam.yaw), cp = Math.cos(cam.pitch), sp = Math.sin(cam.pitch);
    var r = [cy, 0, -sy], u = [-sy * sp, cp, -cy * sp], b = [sy * cp, sp, cy * cp];
    var t = function (v) { return -(v[0] * cam.x + v[2] * cam.z); };
    var A = (far + near) / (near - far), B = 2 * far * near / (near - far), tz = t(b) - dist;
    var m = [], fx = f / asp;
    for (var i = 0; i < 3; i++) m.push(fx * r[i], f * u[i], A * b[i], -b[i]);
    m.push(fx * t(r), f * t(u), A * tz + B, -tz);
    return m;
  }

  function draw() {
    frame = 0;
    if (!ready || !width) return;
    if (tween) {
      var k = Math.min((performance.now() - tween.start) / tween.ms, 1), e = 1 - Math.pow(1 - k, 4);
      for (var key in tween.to) cam[key] = tween.from[key] + (tween.to[key] - tween.from[key]) * e;
      if (k === 1) tween = null; else ask();
    }
    var m = matrix();
    gl.viewport(0, 0, canvas.width, canvas.height);
    gl.clear(gl.COLOR_BUFFER_BIT | gl.DEPTH_BUFFER_BIT);
    gl.uniformMatrix4fv(loc.vp, false, m);
    gl.uniform1f(loc.rise, cam.rise);
    gl.drawElements(gl.TRIANGLES, count, gl.UNSIGNED_INT, 0);

    pins.forEach(function (p) {
      var q = function (y) {
        var w = m[3] * p.x + m[7] * y + m[11] * p.z + m[15];
        return [((m[0] * p.x + m[4] * y + m[8] * p.z + m[12]) / w * .5 + .5) * width,
          (.5 - (m[1] * p.x + m[5] * y + m[9] * p.z + m[13]) / w * .5) * height];
      };
      // stand on the foot: perspective leans true verticals near the edges
      var base = p.ground * cam.rise, foot = q(base), top = q(base + p.stem * Math.sqrt(cam.zoom));
      p.el.style.transform = 'translate(' + foot[0].toFixed(1) + 'px,' + top[1].toFixed(1) + 'px)';
      p.el.style.setProperty('--stem', Math.max(foot[1] - top[1], 0).toFixed(1) + 'px');
      // hang the label on its own side unless that would leave the stage
      var room = p.el.firstElementChild.offsetWidth, left = p.side === 'left';
      if (left && foot[0] < room) left = false;
      if (!left && foot[0] + room > width) left = true;
      p.el.classList.toggle('is-left', left);
      p.el.hidden = foot[0] < 0 || foot[0] > width || foot[1] < 0 || foot[1] > height;
    });
  }
  function ask() { if (!frame) frame = requestAnimationFrame(draw); }

  function go(to, ms) {
    if (reduce.matches) { tween = null; for (var k in to) cam[k] = to[k]; return ask(); }
    var from = {};
    for (var key in to) from[key] = cam[key];
    tween = { from: from, to: to, start: performance.now(), ms: ms };
    ask();
  }

  function size() {
    width = stage.clientWidth; height = stage.clientHeight;
    var dpr = Math.min(window.devicePixelRatio || 1, 2);
    canvas.width = Math.round(width * dpr); canvas.height = Math.round(height * dpr);
    // draw now: resizing a canvas clears it
    cancelAnimationFrame(frame); draw();
  }

  // The model rises out of a flat chart, once, the first time it is on screen.
  function enter() {
    if (!ready || !seen || cam.rise === 1) return;
    go({ rise: 1, pitch: .86, yaw: -.18 }, 1800);
  }

  function start() {
    gl = canvas.getContext('webgl2', { antialias: true, alpha: true });
    if (!gl) return fail();
    canvas.addEventListener('webglcontextlost', fail);
    var files = [map.terrain].concat(map.heat || []), left = files.length;
    var images = files.map(function (src) {
      var img = new Image();
      img.onerror = fail;
      img.onload = function () { if (!--left) loaded(); };
      img.src = src;
      return img;
    });
    function loaded() {
      if (dead) return;
      try { setup(images[0], images[1]); } catch (e) { return fail(); }
      if (!reduce.matches && !seen) { cam.rise = 0; cam.pitch = 1.35; cam.yaw = 0; }
      ready = true;
      box.classList.add('is-live');
      size();
      if (window.ResizeObserver) new ResizeObserver(size).observe(stage);
      else window.addEventListener('resize', size);
      enter();
    }
  }

  new IntersectionObserver(function (entries, io) {
    if (!entries[entries.length - 1].isIntersecting) return;
    io.disconnect(); start();
  }, { rootMargin: '700px 0px' }).observe(stage);
  new IntersectionObserver(function (entries, io) {
    if (!entries[entries.length - 1].isIntersecting) return;
    io.disconnect(); seen = true; enter();
  }, { threshold: .35 }).observe(stage);

  // ── controls ──
  function select(id) {
    buttons.forEach(function (b) { b.setAttribute('aria-pressed', String(b.getAttribute('data-spot') === id)); });
    pins.forEach(function (p) { p.el.classList.toggle('is-on', p.id === id); });
    var p = pins.filter(function (q) { return q.id === id; })[0];
    if (p) go({ x: Math.max(p.x, map.minX), z: p.z + .06, zoom: map.near || .3, pitch: .72, rise: 1 }, 1300);
    else go(HOME, 1300);
  }
  buttons.forEach(function (b) {
    b.addEventListener('click', function () { select(b.getAttribute('data-spot')); });
  });
  box.querySelector('[data-turn]').addEventListener('click', function () {
    go({ yaw: (tween && tween.to.yaw !== undefined ? tween.to.yaw : cam.yaw) + Math.PI / 4, pitch: .8, rise: 1 }, 900);
  });

  // Drag to turn. Vertical swipes on touch still scroll the page (touch-action).
  var last = null;
  canvas.addEventListener('pointerdown', function (e) {
    if (e.button) return;
    last = [e.clientX, e.clientY]; tween = null; cam.rise = 1;
    canvas.setPointerCapture(e.pointerId);
  });
  canvas.addEventListener('pointermove', function (e) {
    if (!last) return;
    cam.yaw -= (e.clientX - last[0]) * .006;
    if (e.pointerType !== 'touch') cam.pitch = Math.min(1.4, Math.max(.4, cam.pitch + (e.clientY - last[1]) * .005));
    last = [e.clientX, e.clientY]; ask();
  });
  ['pointerup', 'pointercancel', 'lostpointercapture'].forEach(function (t) {
    canvas.addEventListener(t, function () { last = null; });
  });
  });
})();
