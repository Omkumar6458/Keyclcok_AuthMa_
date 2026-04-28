(function () {
  'use strict';


  /* =====================================================================
     BIOMETRIC HEXAGON TRIPTYCH — SVG Builder
     ===================================================================== */

  const NS = 'http://www.w3.org/2000/svg';
  const GOLD = '#f5a623';
  const GOLD_DIM = 'rgba(245,166,35,0.3)';
  const HEX_STROKE = '#999999';
  const ICON_COLOR = '#999999';

  function el(tag, attrs, parent) {
    const e = document.createElementNS(NS, tag);
    for (const [k, v] of Object.entries(attrs)) e.setAttribute(k, v);
    if (parent) parent.appendChild(e);
    return e;
  }

  /* ---------------------------------------------------------------
     Flat hexagon (no 3D depth)
  --------------------------------------------------------------- */
  function hexPoints(cx, cy, r) {
    const pts = [];
    for (let i = 0; i < 6; i++) {
      const angle = (Math.PI / 180) * (60 * i - 90);
      pts.push({
        x: cx + r * Math.cos(angle),
        y: cy + r * Math.sin(angle)
      });
    }
    return pts;
  }

  function ptsToString(pts) {
    return pts.map(p => `${p.x.toFixed(2)},${p.y.toFixed(2)}`).join(' ');
  }

  /* Draw a flat hexagon with inner isometric lines (3D cube look) */
  function drawHexFlat(parentG, cx, cy, r) {
    const front = hexPoints(cx, cy, r);
    const g = el('g', {}, parentG);

    // Front hexagon face (outer border)
    el('polygon', {
      points: ptsToString(front),
      fill: 'rgba(240,240,240,0.02)',
      stroke: HEX_STROKE,
      'stroke-width': '2',
      'stroke-linejoin': 'round',
      class: 'hex-border'
    }, g);

    // Inner isometric lines: from vertices 2, 4, 6 (indices 1, 3, 5)
    const innerIndices = [1, 3, 5];
    innerIndices.forEach(idx => {
      const midX = (front[idx].x + cx) / 2;
      const midY = (front[idx].y + cy) / 2;
      el('line', {
        x1: front[idx].x.toFixed(2),
        y1: front[idx].y.toFixed(2),
        x2: midX.toFixed(2),
        y2: midY.toFixed(2),
        stroke: HEX_STROKE,
        'stroke-width': '1.2',
        'stroke-linecap': 'round',
        opacity: '0.45',
        class: 'hex-inner-line'
      }, g);
    });

    return { group: g, front, cx, cy, r };
  }

  /* ---------------------------------------------------------------
     INNER GLOW (breathing) for each hex
  --------------------------------------------------------------- */
  function buildBreathingGlow(parentG, front, cx, cy, r, color) {
    const clipId = 'clip-glow-' + Math.random().toString(36).slice(2);
    const defs = el('defs', {}, parentG);
    const clip = el('clipPath', { id: clipId }, defs);
    el('polygon', { points: ptsToString(front) }, clip);

    const gradId = 'grad-glow-' + Math.random().toString(36).slice(2);
    const grad = el('radialGradient', { id: gradId, cx: '50%', cy: '50%', r: '50%' }, defs);
    el('stop', { offset: '0%', 'stop-color': color, 'stop-opacity': '0.4' }, grad);
    el('stop', { offset: '100%', 'stop-color': color, 'stop-opacity': '0' }, grad);

    const rect = el('rect', {
      x: cx - r, y: cy - r, width: r * 2, height: r * 2,
      fill: `url(#${gradId})`,
      'clip-path': `url(#${clipId})`,
      opacity: '0.3'
    }, parentG);

    // Animate breathing
    el('animate', {
      attributeName: 'opacity',
      values: '0.3;0.8;0.3',
      dur: '3s',
      repeatCount: 'indefinite'
    }, rect);
  }

  /* ---------------------------------------------------------------
     FACE HEX: horizontal scan line sweeping up/down with cyan glow
  --------------------------------------------------------------- */
  function buildFaceScan(parentG, front, cx, cy, r) {
    const clipId = 'clip-fscan-' + Math.random().toString(36).slice(2);
    const defs = el('defs', {}, parentG);
    const clip = el('clipPath', { id: clipId }, defs);
    el('polygon', { points: ptsToString(front) }, clip);

    const g = el('g', { 'clip-path': `url(#${clipId})` }, parentG);

    const cos30 = Math.sqrt(3) / 2;
    function hexHalfWidth(dy) {
      const absY = Math.abs(dy);
      if (absY <= r * 0.5) return r * cos30;
      else if (absY <= r) return r * cos30 * (1 - (absY - r * 0.5) / (r * 0.5));
      return 0;
    }

    const steps = 40;
    const margin = 4;
    const topY = cy - r + margin;
    const botY = cy + r - margin;
    const range = botY - topY;

    const yVals = [], x1Vals = [], x2Vals = [];
    for (let i = 0; i <= steps; i++) {
      const t = i / steps;
      const y = topY + t * range;
      const dy = y - cy;
      const hw = hexHalfWidth(dy) * 0.85;
      yVals.push(y.toFixed(1));
      x1Vals.push((cx - Math.max(hw, 0)).toFixed(1));
      x2Vals.push((cx + Math.max(hw, 0)).toFixed(1));
    }

    const yFull = yVals.join(';') + ';' + [...yVals].reverse().join(';');
    const x1Full = x1Vals.join(';') + ';' + [...x1Vals].reverse().join(';');
    const x2Full = x2Vals.join(';') + ';' + [...x2Vals].reverse().join(';');
    const dur = '3.5s';

    // Face glow bar
    const glow = el('line', {
      x1: x1Vals[0], y1: yVals[0], x2: x2Vals[0], y2: yVals[0],
      stroke: '#4A90E2', 'stroke-width': '10', opacity: '0.15', 'stroke-linecap': 'round'
    }, g);
    ['y1','y2'].forEach(a => el('animate', { attributeName: a, values: yFull, dur, repeatCount: 'indefinite' }, glow));
    el('animate', { attributeName: 'x1', values: x1Full, dur, repeatCount: 'indefinite' }, glow);
    el('animate', { attributeName: 'x2', values: x2Full, dur, repeatCount: 'indefinite' }, glow);

    // Bright face scan line
    const line = el('line', {
      x1: x1Vals[0], y1: yVals[0], x2: x2Vals[0], y2: yVals[0],
      stroke: '#4A90E2', 'stroke-width': '2', opacity: '0.7', 'stroke-linecap': 'round'
    }, g);
    ['y1','y2'].forEach(a => el('animate', { attributeName: a, values: yFull, dur, repeatCount: 'indefinite' }, line));
    el('animate', { attributeName: 'x1', values: x1Full, dur, repeatCount: 'indefinite' }, line);
    el('animate', { attributeName: 'x2', values: x2Full, dur, repeatCount: 'indefinite' }, line);
  }

  /* ---------------------------------------------------------------
     FINGERPRINT HEX: concentric rings expanding from center
  --------------------------------------------------------------- */
  function buildFingerprintScan(parentG, front, cx, cy, r) {
    const clipId = 'clip-fpscan-' + Math.random().toString(36).slice(2);
    const defs = el('defs', {}, parentG);
    const clip = el('clipPath', { id: clipId }, defs);
    el('polygon', { points: ptsToString(front) }, clip);

    const g = el('g', { 'clip-path': `url(#${clipId})` }, parentG);
    const maxR = r * 0.85;

    for (let i = 0; i < 3; i++) {
      const ring = el('circle', {
        cx, cy, r: '0',
        fill: 'none', stroke: '#F5A623', 'stroke-width': '1.5', opacity: '0'
      }, g);
      const delay = i * 1.2;
      el('animate', { attributeName: 'r', values: `0;${maxR}`, dur: '3.6s', begin: `${delay}s`, repeatCount: 'indefinite' }, ring);
      el('animate', { attributeName: 'opacity', values: '0.6;0', dur: '3.6s', begin: `${delay}s`, repeatCount: 'indefinite' }, ring);
    }
  }

  /* ---------------------------------------------------------------
     IRIS HEX: professional dual-ring spinner with pulsing center
  --------------------------------------------------------------- */
  function buildIrisScan(parentG, front, cx, cy, r) {
    const clipId = 'clip-iscan-' + Math.random().toString(36).slice(2);
    const defs = el('defs', {}, parentG);
    const clip = el('clipPath', { id: clipId }, defs);
    el('polygon', { points: ptsToString(front) }, clip);

    const g = el('g', { 'clip-path': `url(#${clipId})` }, parentG);
    const color = '#9AA0A6';

    // Outer ring — clean arc spinner
    const outerR = r * 0.58;
    const outerCircumference = 2 * Math.PI * outerR;
    // Show ~30% of the ring as a visible arc
    const outerDash = outerCircumference * 0.3;
    const outerGap = outerCircumference - outerDash;

    const outerRing = el('circle', {
      cx, cy, r: outerR,
      fill: 'none', stroke: color, 'stroke-width': '2',
      'stroke-linecap': 'round',
      'stroke-dasharray': `${outerDash.toFixed(1)} ${outerGap.toFixed(1)}`,
      opacity: '0.6'
    }, g);
    el('animateTransform', {
      attributeName: 'transform', type: 'rotate',
      from: `0 ${cx} ${cy}`, to: `360 ${cx} ${cy}`,
      dur: '2.5s', repeatCount: 'indefinite'
    }, outerRing);

    // Inner ring — slightly smaller, thinner, faster
    const innerR = r * 0.4;
    const innerCircumference = 2 * Math.PI * innerR;
    // Show ~25% of the ring
    const innerDash = innerCircumference * 0.25;
    const innerGap = innerCircumference - innerDash;

    const innerRing = el('circle', {
      cx, cy, r: innerR,
      fill: 'none', stroke: color, 'stroke-width': '1.5',
      'stroke-linecap': 'round',
      'stroke-dasharray': `${innerDash.toFixed(1)} ${innerGap.toFixed(1)}`,
      opacity: '0.35'
    }, g);
    el('animateTransform', {
      attributeName: 'transform', type: 'rotate',
      from: `0 ${cx} ${cy}`, to: `360 ${cx} ${cy}`,
      dur: '1.8s', repeatCount: 'indefinite'
    }, innerRing);

    // Subtle static track ring (background guide)
    el('circle', {
      cx, cy, r: outerR,
      fill: 'none', stroke: color, 'stroke-width': '0.5', opacity: '0.1'
    }, g);
    el('circle', {
      cx, cy, r: innerR,
      fill: 'none', stroke: color, 'stroke-width': '0.5', opacity: '0.08'
    }, g);

    // Pulsing center dot
    const dot = el('circle', { cx, cy, r: '3', fill: color, opacity: '0.5' }, g);
    el('animate', { attributeName: 'r', values: '2.5;4;2.5', dur: '2s', repeatCount: 'indefinite' }, dot);
    el('animate', { attributeName: 'opacity', values: '0.3;0.7;0.3', dur: '2s', repeatCount: 'indefinite' }, dot);
  }

  /* ---------------------------------------------------------------
     ROTATING GOLDEN ORBIT RING around the logo cluster
  --------------------------------------------------------------- */
  function buildOrbitRing(svg) {
    const orbCx = 150, orbCy = 130, orbRx = 130, orbRy = 100;

    // Orbit ellipse
    const orbit = el('ellipse', {
      cx: orbCx, cy: orbCy, rx: orbRx, ry: orbRy,
      fill: 'none', stroke: '#FFB800', 'stroke-width': '0.8',
      opacity: '0.2',
      'stroke-dasharray': '6 8'
    }, svg);
    el('animateTransform', {
      attributeName: 'transform', type: 'rotate',
      from: `0 ${orbCx} ${orbCy}`, to: `360 ${orbCx} ${orbCy}`,
      dur: '12s', repeatCount: 'indefinite'
    }, orbit);

    // Orbiting dot
    const dotG = el('g', {}, svg);
    const dot = el('circle', { cx: orbCx + orbRx, cy: orbCy, r: '3', fill: '#FFB800', opacity: '0.7' }, dotG);
    // Glow behind dot
    el('circle', { cx: orbCx + orbRx, cy: orbCy, r: '6', fill: '#FFB800', opacity: '0.2' }, dotG);
    el('animateTransform', {
      attributeName: 'transform', type: 'rotate',
      from: `0 ${orbCx} ${orbCy}`, to: `360 ${orbCx} ${orbCy}`,
      dur: '8s', repeatCount: 'indefinite'
    }, dotG);
  }

  /* ---------------------------------------------------------------
     FACE ICON — uxwing face silhouette (free license, no attribution)
     Original viewBox 0 0 97.49 122.88
  --------------------------------------------------------------- */
  function buildFaceIcon(parentG, front, cx, cy) {
    const clipId = 'clip-face-' + Math.random().toString(36).slice(2);
    const defs = el('defs', {}, parentG);
    const clip = el('clipPath', { id: clipId }, defs);
    el('polygon', { points: ptsToString(front) }, clip);

    const g = el('g', { 'clip-path': `url(#${clipId})`, class: 'bio-icon' }, parentG);

    // Scale the 97.49×122.88 icon to fit inside the larger hex
    const iconH = 122.88;
    const iconW = 97.49;
    const targetH = 46;
    const S = targetH / iconH;          // ≈ 0.423
    const ox = cx - (iconW * S) / 2;    // center horizontally
    const oy = cy - (iconH * S) / 2;    // center vertically

    el('path', {
      d: 'M7.33,70.92c.89-2.48,2-3.81,3.38-4.37-.62-11.77,1.36-30.39-10.71-34C23.84,3.05,51.32-13,72,13.23c23.71,1.25,33.87,37.24,17.56,55a6.34,6.34,0,0,1,3.23.75,5.52,5.52,0,0,1,2.66,3.35,10.74,10.74,0,0,1-.2,6l-.07.23c-.3.88-.56,2-.83,3.16-1.09,4.73-2.29,9.94-7.69,9.65a6.11,6.11,0,0,1-.86-.09c-.2,9.81-5,14.32-11.28,20.21-.8.75-1.62,1.53-2.41,2.29-6.35,6.13-13.29,9.09-20.35,9.1s-14.37-3.07-21-9c-1-.9-1.69-1.49-2.35-2.06-6.15-5.29-11.29-9.72-12.27-20.5h-.54a7.39,7.39,0,0,1-3.62-.95C9.37,88.94,8,86.21,7.34,83.09a36.14,36.14,0,0,1-.16-11.61,2.56,2.56,0,0,1,.15-.56ZM68.77,35.29c-5.44,5.48-11.2,7.06-16.84,7.55-1.66.3-3.28.5-4.9.7-5.41.66-10.81,1.33-18,6.28a17.27,17.27,0,0,0-6.82,8.52A21.39,21.39,0,0,0,22,70a2.29,2.29,0,0,1-.05,1.46,2.37,2.37,0,0,1-3,1.41l-2.73-1c-2.24-.78-3.63-1-4.3.55A31.31,31.31,0,0,0,12,82.11c.41,1.91,1.11,3.5,2.26,4.15a2.7,2.7,0,0,0,1.34.34,6.49,6.49,0,0,0,1.94-.32,2.34,2.34,0,0,1,.7-.12,2.37,2.37,0,0,1,2.42,2.3c.26,10.71,5,14.8,10.79,19.78.89.77,1.8,1.55,2.41,2.09,5.8,5.17,11.91,7.83,17.9,7.83,5.82,0,11.64-2.54,17.07-7.78.88-.85,1.68-1.6,2.45-2.33,6.06-5.69,10.53-9.89,9.67-20.11a2.37,2.37,0,0,1,3.66-2.17,6,6,0,0,0,1.27.66,3.56,3.56,0,0,0,1,.23c1.44.07,2.18-3.11,2.84-6,.3-1.28.59-2.53,1-3.62a6.43,6.43,0,0,0,.24-3.34,1,1,0,0,0-.42-.59A2.22,2.22,0,0,0,89.27,73a8.35,8.35,0,0,0-4,1.78,2.34,2.34,0,0,1-1.83.44,2.37,2.37,0,0,1-1.93-2.73c2.23-13,1.21-21.47-1.56-27.25-2.43-5.06-6.3-8.13-10.5-10.42l-.67.51Zm-24.48,25c2.54.95,3.08,3.07,1.66,3.87-1.67.94-3.77-.46-5.4-1-4.25-1.35-9.3-1.51-13,.78a20.07,20.07,0,0,0-3,2.36,10.2,10.2,0,0,1,1.81-3.64c3.68-4.64,12.95-4.92,17.87-2.39ZM31.07,69.42a1,1,0,0,1-1.33-.75,1.24,1.24,0,0,1,.65-1.51,17.5,17.5,0,0,1,12.66,0,1.23,1.23,0,0,1,.68,1.49,1,1,0,0,1-1.3.77,20.75,20.75,0,0,0-2.09-.63,2.93,2.93,0,1,1-5.75.78,2.76,2.76,0,0,1,.22-1.12,15.18,15.18,0,0,0-3.74,1Zm27.17-9.11c-2.54.95-3.07,3.07-1.65,3.87,1.67.94,3.77-.46,5.39-1,4.25-1.35,9.29-1.51,13,.78a21.15,21.15,0,0,1,3,2.36,10.54,10.54,0,0,0-1.81-3.64c-3.69-4.64-13-4.92-17.88-2.39ZM63,68.53a3.05,3.05,0,0,0-.2,1,2.94,2.94,0,1,0,5.57-1.29,19.8,19.8,0,0,1,3.87.85,1,1,0,0,0,1.29-.82,1.23,1.23,0,0,0-.72-1.47,20.3,20.3,0,0,0-6.33-1,19.66,19.66,0,0,0-6.26,1,1.22,1.22,0,0,0-.71,1.47,1,1,0,0,0,1.29.81,20.6,20.6,0,0,1,2.2-.6ZM46.38,92.28a1.77,1.77,0,1,1,2.28-2.72,4.07,4.07,0,0,0,2.56,1.14,4.18,4.18,0,0,0,2.68-1.16,1.77,1.77,0,0,1,2.25,2.73,7.7,7.7,0,0,1-5,2,7.28,7.28,0,0,1-4.79-2Zm-5.31,11A1.86,1.86,0,1,1,42.81,100a18.18,18.18,0,0,0,8.51,2.32,17.09,17.09,0,0,0,8.37-2.3,1.87,1.87,0,0,1,1.81,3.27A20.45,20.45,0,0,1,51.34,106a22,22,0,0,1-10.27-2.75Z',
      fill: ICON_COLOR,
      stroke: 'none',
      transform: `translate(${ox},${oy}) scale(${S})`
    }, g);
  }

  /* ---------------------------------------------------------------
     FINGERPRINT ICON — clean concentric arcs
  --------------------------------------------------------------- */
  function buildFingerprintIcon(parentG, front, cx, cy) {
    const clipId = 'clip-fp-' + Math.random().toString(36).slice(2);
    const defs = el('defs', {}, parentG);
    const clip = el('clipPath', { id: clipId }, defs);
    el('polygon', { points: ptsToString(front) }, clip);

    const g = el('g', { 'clip-path': `url(#${clipId})`, class: 'bio-icon' }, parentG);

    // Material Design Icons fingerprint (Apache 2.0 license)
    // Original viewBox 0 0 24 24 — scale to fit inside the larger hex
    const S = 2.1;  // scale factor: 24*2.1 = ~50px
    const ox = cx - 12 * S;   // offset so center of 24×24 grid maps to (cx,cy)
    const oy = cy - 12 * S;
    el('path', {
      d: 'M17.81,4.47C17.73,4.47 17.65,4.45 17.58,4.41C15.66,3.42 14,3 12,3C10.03,3 8.15,3.47 6.44,4.41C6.2,4.54 5.9,4.45 5.76,4.21C5.63,3.97 5.72,3.66 5.96,3.53C7.82,2.5 9.86,2 12,2C14.14,2 16,2.47 18.04,3.5C18.29,3.65 18.38,3.95 18.25,4.19C18.16,4.37 18,4.47 17.81,4.47M3.5,9.72C3.4,9.72 3.3,9.69 3.21,9.63C3,9.47 2.93,9.16 3.09,8.93C4.08,7.53 5.34,6.43 6.84,5.66C10,4.04 14,4.03 17.15,5.65C18.65,6.42 19.91,7.5 20.9,8.9C21.06,9.12 21,9.44 20.78,9.6C20.55,9.76 20.24,9.71 20.08,9.5C19.18,8.22 18.04,7.23 16.69,6.54C13.82,5.07 10.15,5.07 7.29,6.55C5.93,7.25 4.79,8.25 3.89,9.5C3.81,9.65 3.66,9.72 3.5,9.72M9.75,21.79C9.62,21.79 9.5,21.74 9.4,21.64C8.53,20.77 8.06,20.21 7.39,19C6.7,17.77 6.34,16.27 6.34,14.66C6.34,11.69 8.88,9.27 12,9.27C15.12,9.27 17.66,11.69 17.66,14.66A0.5,0.5 0 0,1 17.16,15.16A0.5,0.5 0 0,1 16.66,14.66C16.66,12.24 14.57,10.27 12,10.27C9.43,10.27 7.34,12.24 7.34,14.66C7.34,16.1 7.66,17.43 8.27,18.5C8.91,19.66 9.35,20.15 10.12,20.93C10.31,21.13 10.31,21.44 10.12,21.64C10,21.74 9.88,21.79 9.75,21.79M16.92,19.94C15.73,19.94 14.68,19.64 13.82,19.05C12.33,18.04 11.44,16.4 11.44,14.66A0.5,0.5 0 0,1 11.94,14.16A0.5,0.5 0 0,1 12.44,14.66C12.44,16.07 13.16,17.4 14.38,18.22C15.09,18.7 15.92,18.93 16.92,18.93C17.16,18.93 17.56,18.9 17.96,18.83C18.23,18.78 18.5,18.96 18.54,19.24C18.59,19.5 18.41,19.77 18.13,19.82C17.56,19.93 17.06,19.94 16.92,19.94M14.91,22C14.87,22 14.82,22 14.78,22C13.19,21.54 12.15,20.95 11.06,19.88C9.66,18.5 8.89,16.64 8.89,14.66C8.89,13.04 10.27,11.72 11.97,11.72C13.67,11.72 15.05,13.04 15.05,14.66C15.05,15.73 16,16.6 17.13,16.6C18.28,16.6 19.21,15.73 19.21,14.66C19.21,10.89 15.96,7.83 11.96,7.83C9.12,7.83 6.5,9.41 5.35,11.86C4.96,12.67 4.76,13.62 4.76,14.66C4.76,15.44 4.83,16.67 5.43,18.27C5.53,18.53 5.4,18.82 5.14,18.91C4.88,19 4.59,18.87 4.5,18.62C4,17.31 3.77,16 3.77,14.66C3.77,13.46 4,12.37 4.45,11.42C5.78,8.63 8.73,6.82 11.96,6.82C16.5,6.82 20.21,10.33 20.21,14.65C20.21,16.27 18.83,17.59 17.13,17.59C15.43,17.59 14.05,16.27 14.05,14.65C14.05,13.58 13.12,12.71 11.97,12.71C10.82,12.71 9.89,13.58 9.89,14.65C9.89,16.36 10.55,17.96 11.76,19.16C12.71,20.1 13.62,20.62 15.03,21C15.3,21.08 15.45,21.36 15.38,21.62C15.33,21.85 15.12,22 14.91,22Z',
      fill: ICON_COLOR,
      stroke: 'none',
      transform: `translate(${ox},${oy}) scale(${S})`
    }, g);
  }

  /* ---------------------------------------------------------------
     EYE/IRIS ICON — eye shape with iris detail (matching reference)
  --------------------------------------------------------------- */
  function buildEyeIcon(parentG, front, cx, cy) {
    const clipId = 'clip-eye-' + Math.random().toString(36).slice(2);
    const defs = el('defs', {}, parentG);
    const clip = el('clipPath', { id: clipId }, defs);
    el('polygon', { points: ptsToString(front) }, clip);

    const g = el('g', { 'clip-path': `url(#${clipId})`, class: 'bio-icon' }, parentG);

    // Eye outline (almond shape) — scaled up for larger hex
    el('path', {
      d: `M${cx - 26},${cy} C${cx - 12},${cy - 17} ${cx + 12},${cy - 17} ${cx + 26},${cy} C${cx + 12},${cy + 17} ${cx - 12},${cy + 17} ${cx - 26},${cy} Z`,
      fill: 'none',
      stroke: ICON_COLOR,
      'stroke-width': '2.5',
      'stroke-linejoin': 'round'
    }, g);

    // Outer iris circle
    el('circle', {
      cx: cx, cy: cy, r: 13,
      fill: 'none', stroke: ICON_COLOR, 'stroke-width': '2.2'
    }, g);

    // Inner iris circle
    el('circle', {
      cx: cx, cy: cy, r: 8.5,
      fill: 'none', stroke: ICON_COLOR, 'stroke-width': '1.8'
    }, g);

    // Pupil (filled)
    el('circle', {
      cx: cx, cy: cy, r: 5,
      fill: ICON_COLOR
    }, g);

    // Pupil highlight
    el('circle', {
      cx: cx + 1.8, cy: cy - 1.8, r: 1.8,
      fill: '#ffffff', opacity: '0.7'
    }, g);

    // Iris detail lines (radial)
    for (let i = 0; i < 12; i++) {
      const angle = (Math.PI * 2 / 12) * i;
      const x1 = cx + 6 * Math.cos(angle);
      const y1 = cy + 6 * Math.sin(angle);
      const x2 = cx + 12 * Math.cos(angle);
      const y2 = cy + 12 * Math.sin(angle);
      el('line', {
        x1: x1, y1: y1, x2: x2, y2: y2,
        stroke: ICON_COLOR, 'stroke-width': '0.8', opacity: '0.5'
      }, g);
    }

    // Eyelid crease (top)
    el('path', {
      d: `M${cx - 24},${cy - 2} C${cx - 10},${cy - 22} ${cx + 10},${cy - 22} ${cx + 24},${cy - 2}`,
      fill: 'none', stroke: ICON_COLOR, 'stroke-width': '1.2', opacity: '0.4'
    }, g);
  }

  /* ---------------------------------------------------------------
     BUILD THE HEXAGON TRIPTYCH
  --------------------------------------------------------------- */
  function buildTriptych() {
    const container = document.getElementById('cubeTriptych');
    if (!container) return;

    const svg = el('svg', {
      width: '100%',
      height: '100%',
      viewBox: '0 0 300 265',
      xmlns: NS,
      overflow: 'visible'
    }, container);

    // Hex dimensions
    const R = 55;

    const hexes = [
      { cx: 150, cy: 72,  type: 'face',        label: 'Face recognition',  color: '#4A90E2' },
      { cx: 97, cy: 162, type: 'fingerprint',  label: 'Fingerprint scanner', color: '#F5A623' },
      { cx: 203, cy: 162, type: 'eye',          label: 'Iris scanner', color: '#9AA0A6' },
    ];

    const hexWraps = [];

    hexes.forEach((h, i) => {
      const wrapG = el('g', { class: 'hex-wrap', role: 'img', 'aria-label': h.label, 'data-type': h.type }, svg);

      // Draw flat hexagon
      const hex = drawHexFlat(wrapG, h.cx, h.cy, R);
      const front = hex.front;

      // Breathing inner glow
      buildBreathingGlow(wrapG, front, h.cx, h.cy, R, h.color);

      // Type-specific scanning animations
      if (h.type === 'face') buildFaceScan(wrapG, front, h.cx, h.cy, R);
      else if (h.type === 'fingerprint') buildFingerprintScan(wrapG, front, h.cx, h.cy, R);
      else if (h.type === 'eye') buildIrisScan(wrapG, front, h.cx, h.cy, R);

      // Draw the biometric icon
      if (h.type === 'face') buildFaceIcon(wrapG, front, h.cx, h.cy);
      else if (h.type === 'fingerprint') buildFingerprintIcon(wrapG, front, h.cx, h.cy);
      else if (h.type === 'eye') buildEyeIcon(wrapG, front, h.cx, h.cy);

      hexWraps.push(wrapG);
    });

    // Rotating golden orbit ring
    buildOrbitRing(svg);

    // Staggered bounce-in on page load
    hexWraps.forEach((wrap, i) => {
      setTimeout(() => {
        wrap.classList.add('bounce-in');
      }, 1200 + i * 200);
    });
  }

  // Build on load
  buildTriptych();

  // Rebuild on resize (debounced)
  let resizeTimer;
  window.addEventListener('resize', function () {
    clearTimeout(resizeTimer);
    resizeTimer = setTimeout(function () {
      const container = document.getElementById('cubeTriptych');
      if (container) container.innerHTML = '';
      buildTriptych();
    }, 250);
  });


  /* =====================================================================
     EXISTING LOGIN FORM LOGIC (unchanged)
     ===================================================================== */
  const form           = document.getElementById('loginForm');
  const usernameInput  = document.getElementById('username');
  const passwordInput  = document.getElementById('password');
  const usernameGroup  = document.getElementById('usernameGroup');
  const passwordGroup  = document.getElementById('passwordGroup');
  const toggleBtn      = document.getElementById('togglePassword');
  const eyeIcon        = document.getElementById('eyeIcon');
  const authBtn        = document.getElementById('authBtn');

  let passwordVisible = false;

  toggleBtn.addEventListener('click', function () {
    passwordVisible = !passwordVisible;
    passwordInput.type = passwordVisible ? 'text' : 'password';
    eyeIcon.innerHTML = passwordVisible
      ? `<path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94" stroke-linecap="round" stroke-linejoin="round"/>
         <path d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19" stroke-linecap="round" stroke-linejoin="round"/>
         <line x1="1" y1="1" x2="23" y2="23" stroke-linecap="round" stroke-linejoin="round"/>`
      : `<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" stroke-linecap="round" stroke-linejoin="round"/>
         <circle cx="12" cy="12" r="3" stroke-linecap="round" stroke-linejoin="round"/>`;
    passwordInput.focus();
  });

  usernameInput.addEventListener('input', function () { usernameGroup.classList.remove('error'); });
  passwordInput.addEventListener('input', function () { passwordGroup.classList.remove('error'); });

  const statusText = document.getElementById('statusText');
  const defaultStatusText = statusText ? (statusText.getAttribute('data-default') || statusText.textContent) : '';

  function setStatus(message, isError) {
    if (!statusText) return;
    statusText.textContent = message;
    statusText.classList.toggle('is-error', !!isError);
    statusText.style.opacity = '1';
    statusText.style.animation = 'none';
  }

  function resetStatus() {
    if (!statusText) return;
    statusText.textContent = defaultStatusText;
    statusText.classList.remove('is-error');
  }

  form.addEventListener('submit', function (e) {
    e.preventDefault();
    let valid = true;
    const user = usernameInput.value.trim();
    const pass = passwordInput.value.trim();

    if (!user) {
      usernameGroup.classList.add('error');
      document.getElementById('usernameError').textContent = 'Username is required';
      valid = false;
    } else if (user.length < 3) {
      usernameGroup.classList.add('error');
      document.getElementById('usernameError').textContent = 'Minimum 3 characters required';
      valid = false;
    }

    if (!pass) {
      passwordGroup.classList.add('error');
      document.getElementById('passwordError').textContent = 'Password is required';
      valid = false;
    } else if (pass.length < 4) {
      passwordGroup.classList.add('error');
      document.getElementById('passwordError').textContent = 'Minimum 4 characters required';
      valid = false;
    }

    if (!valid) return;

    authBtn.classList.remove('success', 'denied');
    authBtn.classList.add('loading');
    authBtn.disabled = true;
    resetStatus();

    const MIN_LOADING_MS = 900;
   // const formData = new FormData(form);
	
	const formData = new URLSearchParams({
	    username: usernameInput.value.trim(),
	    password: passwordInput.value
	});

    const fetchPromise = fetch(form.action, {
      method: 'POST',
      body: formData,
      credentials: 'same-origin',
      headers: {
        'X-Requested-With': 'XMLHttpRequest'
      }
    }).then(function (resp) {
      const ct = resp.headers.get('content-type') || '';
      if (ct.indexOf('application/json') !== -1) {
        return resp.json();
      }
      return { success: resp.ok, redirectUrl: resp.url };
    }).catch(function () {
      return { success: false, message: 'Network error. Please try again.' };
    });

    Promise.all([
      fetchPromise,
      new Promise(function (r) { setTimeout(r, MIN_LOADING_MS); })
    ]).then(function (results) {
      const data = results[0];
      authBtn.classList.remove('loading');

      if (data && data.success) {
        authBtn.classList.add('success');
        setTimeout(function () {
          window.location.href = data.redirectUrl || '/';
        }, 700);
      } else {
        authBtn.classList.add('denied');
        setStatus((data && data.message) || 'Invalid credentials. Access denied.', true);
        passwordInput.value = '';
        setTimeout(function () {
          authBtn.classList.remove('denied');
          authBtn.disabled = false;
          passwordInput.focus();
        }, 1400);
      }
    });
  });

  [usernameInput, passwordInput].forEach(function (input) {
    input.addEventListener('keydown', function (e) {
      if (e.key === 'Enter') { e.preventDefault(); form.dispatchEvent(new Event('submit')); }
    });
  });

})();


/* ===== SPLASH INTRO ANIMATION (v2 — full triptych) ===== */
(function () {
  'use strict';

  var pc = document.getElementById('page-content');
  var ct = document.getElementById('cubeTriptych');

  /* --- Skip if already played this session --- */
  if (sessionStorage.getItem('abis_intro_v2')) {
    pc.style.opacity = '1';
    ct.style.visibility = 'visible';
    return;
  }

  pc.style.transform = 'translateY(10px)';

  var NS = 'http://www.w3.org/2000/svg';
  var flyDiv;

  /* --- Icon SVG paths (same as existing buildXxxIcon functions) --- */
  var FACE_D = 'M7.33,70.92c.89-2.48,2-3.81,3.38-4.37-.62-11.77,1.36-30.39-10.71-34C23.84,3.05,51.32-13,72,13.23c23.71,1.25,33.87,37.24,17.56,55a6.34,6.34,0,0,1,3.23.75,5.52,5.52,0,0,1,2.66,3.35,10.74,10.74,0,0,1-.2,6l-.07.23c-.3.88-.56,2-.83,3.16-1.09,4.73-2.29,9.94-7.69,9.65a6.11,6.11,0,0,1-.86-.09c-.2,9.81-5,14.32-11.28,20.21-.8.75-1.62,1.53-2.41,2.29-6.35,6.13-13.29,9.09-20.35,9.1s-14.37-3.07-21-9c-1-.9-1.69-1.49-2.35-2.06-6.15-5.29-11.29-9.72-12.27-20.5h-.54a7.39,7.39,0,0,1-3.62-.95C9.37,88.94,8,86.21,7.34,83.09a36.14,36.14,0,0,1-.16-11.61,2.56,2.56,0,0,1,.15-.56ZM68.77,35.29c-5.44,5.48-11.2,7.06-16.84,7.55-1.66.3-3.28.5-4.9.7-5.41.66-10.81,1.33-18,6.28a17.27,17.27,0,0,0-6.82,8.52A21.39,21.39,0,0,0,22,70a2.29,2.29,0,0,1-.05,1.46,2.37,2.37,0,0,1-3,1.41l-2.73-1c-2.24-.78-3.63-1-4.3.55A31.31,31.31,0,0,0,12,82.11c.41,1.91,1.11,3.5,2.26,4.15a2.7,2.7,0,0,0,1.34.34,6.49,6.49,0,0,0,1.94-.32,2.34,2.34,0,0,1,.7-.12,2.37,2.37,0,0,1,2.42,2.3c.26,10.71,5,14.8,10.79,19.78.89.77,1.8,1.55,2.41,2.09,5.8,5.17,11.91,7.83,17.9,7.83,5.82,0,11.64-2.54,17.07-7.78.88-.85,1.68-1.6,2.45-2.33,6.06-5.69,10.53-9.89,9.67-20.11a2.37,2.37,0,0,1,3.66-2.17,6,6,0,0,0,1.27.66,3.56,3.56,0,0,0,1,.23c1.44.07,2.18-3.11,2.84-6,.3-1.28.59-2.53,1-3.62a6.43,6.43,0,0,0,.24-3.34,1,1,0,0,0-.42-.59A2.22,2.22,0,0,0,89.27,73a8.35,8.35,0,0,0-4,1.78,2.34,2.34,0,0,1-1.83.44,2.37,2.37,0,0,1-1.93-2.73c2.23-13,1.21-21.47-1.56-27.25-2.43-5.06-6.3-8.13-10.5-10.42l-.67.51Zm-24.48,25c2.54.95,3.08,3.07,1.66,3.87-1.67.94-3.77-.46-5.4-1-4.25-1.35-9.3-1.51-13,.78a20.07,20.07,0,0,0-3,2.36,10.2,10.2,0,0,1,1.81-3.64c3.68-4.64,12.95-4.92,17.87-2.39ZM31.07,69.42a1,1,0,0,1-1.33-.75,1.24,1.24,0,0,1,.65-1.51,17.5,17.5,0,0,1,12.66,0,1.23,1.23,0,0,1,.68,1.49,1,1,0,0,1-1.3.77,20.75,20.75,0,0,0-2.09-.63,2.93,2.93,0,1,1-5.75.78,2.76,2.76,0,0,1,.22-1.12,15.18,15.18,0,0,0-3.74,1Zm27.17-9.11c-2.54.95-3.07,3.07-1.65,3.87,1.67.94,3.77-.46,5.39-1,4.25-1.35,9.29-1.51,13,.78a21.15,21.15,0,0,1,3,2.36,10.54,10.54,0,0,0-1.81-3.64c-3.69-4.64-13-4.92-17.88-2.39ZM63,68.53a3.05,3.05,0,0,0-.2,1,2.94,2.94,0,1,0,5.57-1.29,19.8,19.8,0,0,1,3.87.85,1,1,0,0,0,1.29-.82,1.23,1.23,0,0,0-.72-1.47,20.3,20.3,0,0,0-6.33-1,19.66,19.66,0,0,0-6.26,1,1.22,1.22,0,0,0-.71,1.47,1,1,0,0,0,1.29.81,20.6,20.6,0,0,1,2.2-.6ZM46.38,92.28a1.77,1.77,0,1,1,2.28-2.72,4.07,4.07,0,0,0,2.56,1.14,4.18,4.18,0,0,0,2.68-1.16,1.77,1.77,0,0,1,2.25,2.73,7.7,7.7,0,0,1-5,2,7.28,7.28,0,0,1-4.79-2Zm-5.31,11A1.86,1.86,0,1,1,42.81,100a18.18,18.18,0,0,0,8.51,2.32,17.09,17.09,0,0,0,8.37-2.3,1.87,1.87,0,0,1,1.81,3.27A20.45,20.45,0,0,1,51.34,106a22,22,0,0,1-10.27-2.75Z';

  var FP_D = 'M17.81,4.47C17.73,4.47 17.65,4.45 17.58,4.41C15.66,3.42 14,3 12,3C10.03,3 8.15,3.47 6.44,4.41C6.2,4.54 5.9,4.45 5.76,4.21C5.63,3.97 5.72,3.66 5.96,3.53C7.82,2.5 9.86,2 12,2C14.14,2 16,2.47 18.04,3.5C18.29,3.65 18.38,3.95 18.25,4.19C18.16,4.37 18,4.47 17.81,4.47M3.5,9.72C3.4,9.72 3.3,9.69 3.21,9.63C3,9.47 2.93,9.16 3.09,8.93C4.08,7.53 5.34,6.43 6.84,5.66C10,4.04 14,4.03 17.15,5.65C18.65,6.42 19.91,7.5 20.9,8.9C21.06,9.12 21,9.44 20.78,9.6C20.55,9.76 20.24,9.71 20.08,9.5C19.18,8.22 18.04,7.23 16.69,6.54C13.82,5.07 10.15,5.07 7.29,6.55C5.93,7.25 4.79,8.25 3.89,9.5C3.81,9.65 3.66,9.72 3.5,9.72M9.75,21.79C9.62,21.79 9.5,21.74 9.4,21.64C8.53,20.77 8.06,20.21 7.39,19C6.7,17.77 6.34,16.27 6.34,14.66C6.34,11.69 8.88,9.27 12,9.27C15.12,9.27 17.66,11.69 17.66,14.66A0.5,0.5 0 0,1 17.16,15.16A0.5,0.5 0 0,1 16.66,14.66C16.66,12.24 14.57,10.27 12,10.27C9.43,10.27 7.34,12.24 7.34,14.66C7.34,16.1 7.66,17.43 8.27,18.5C8.91,19.66 9.35,20.15 10.12,20.93C10.31,21.13 10.31,21.44 10.12,21.64C10,21.74 9.88,21.79 9.75,21.79M16.92,19.94C15.73,19.94 14.68,19.64 13.82,19.05C12.33,18.04 11.44,16.4 11.44,14.66A0.5,0.5 0 0,1 11.94,14.16A0.5,0.5 0 0,1 12.44,14.66C12.44,16.07 13.16,17.4 14.38,18.22C15.09,18.7 15.92,18.93 16.92,18.93C17.16,18.93 17.56,18.9 17.96,18.83C18.23,18.78 18.5,18.96 18.54,19.24C18.59,19.5 18.41,19.77 18.13,19.82C17.56,19.93 17.06,19.94 16.92,19.94M14.91,22C14.87,22 14.82,22 14.78,22C13.19,21.54 12.15,20.95 11.06,19.88C9.66,18.5 8.89,16.64 8.89,14.66C8.89,13.04 10.27,11.72 11.97,11.72C13.67,11.72 15.05,13.04 15.05,14.66C15.05,15.73 16,16.6 17.13,16.6C18.28,16.6 19.21,15.73 19.21,14.66C19.21,10.89 15.96,7.83 11.96,7.83C9.12,7.83 6.5,9.41 5.35,11.86C4.96,12.67 4.76,13.62 4.76,14.66C4.76,15.44 4.83,16.67 5.43,18.27C5.53,18.53 5.4,18.82 5.14,18.91C4.88,19 4.59,18.87 4.5,18.62C4,17.31 3.77,16 3.77,14.66C3.77,13.46 4,12.37 4.45,11.42C5.78,8.63 8.73,6.82 11.96,6.82C16.5,6.82 20.21,10.33 20.21,14.65C20.21,16.27 18.83,17.59 17.13,17.59C15.43,17.59 14.05,16.27 14.05,14.65C14.05,13.58 13.12,12.71 11.97,12.71C10.82,12.71 9.89,13.58 9.89,14.65C9.89,16.36 10.55,17.96 11.76,19.16C12.71,20.1 13.62,20.62 15.03,21C15.3,21.08 15.45,21.36 15.38,21.62C15.33,21.85 15.12,22 14.91,22Z';

  /* ============================================================
     BUILD SPLASH OVERLAY
     ============================================================ */
  var ov = document.createElement('div');
  ov.id = 'splash-overlay';
  document.body.appendChild(ov);

  var ctr = document.createElement('div');
  ctr.id = 'splash-center';
  ov.appendChild(ctr);

  /* --- 3-hex triptych SVG matching #cubeTriptych viewBox proportions --- */
  /* Real triptych: viewBox 0 0 300 265, R=55, face@(150,72), fp@(97,162), iris@(203,162) */
  /* Splash uses ~0.73x scale for ~220px tall display */
  var R  = 40;   /* hex radius in splash (55 * 0.73) */
  var VW = 220, VH = 194; /* 300*0.73, 265*0.73 */
  /* Hex centers scaled proportionally */
  var hexData = [
    { cx: 110, cy: 53,  type: 'face' },       /* 150*0.73, 72*0.73 */
    { cx: 71,  cy: 119, type: 'fingerprint' }, /* 97*0.73,  162*0.73 */
    { cx: 149, cy: 119, type: 'eye' }          /* 203*0.73, 162*0.73 */
  ];

  var svg = document.createElementNS(NS, 'svg');
  svg.setAttribute('width', String(VW));
  svg.setAttribute('height', String(VH));
  svg.setAttribute('viewBox', '0 0 ' + VW + ' ' + VH);
  svg.style.overflow = 'visible';
  svg.style.flexShrink = '0';
  ctr.appendChild(svg);

  function makeHexPoints(cx, cy, r) {
    var s = '';
    for (var i = 0; i < 6; i++) {
      var a = (Math.PI / 180) * (60 * i - 90);
      s += (i ? ' ' : '') + (cx + r * Math.cos(a)).toFixed(2) + ',' + (cy + r * Math.sin(a)).toFixed(2);
    }
    return s;
  }

  function getHexVerts(cx, cy, r) {
    var v = [];
    for (var i = 0; i < 6; i++) {
      var a = (Math.PI / 180) * (60 * i - 90);
      v.push({ x: cx + r * Math.cos(a), y: cy + r * Math.sin(a) });
    }
    return v;
  }

  var perimeter = 6 * R; /* ~240 */
  var hexPolys = [];
  var hexGroups = [];
  var innerLineGroups = [];

  /* Draw 3 hex borders (all start hidden via stroke-dashoffset) */
  hexData.forEach(function (h) {
    var g = document.createElementNS(NS, 'g');
    g.setAttribute('data-type', h.type);
    svg.appendChild(g);
    hexGroups.push(g);

    var pts = makeHexPoints(h.cx, h.cy, R);
    var poly = document.createElementNS(NS, 'polygon');
    poly.setAttribute('points', pts);
    poly.setAttribute('fill', 'rgba(240,240,240,0.02)');
    poly.setAttribute('stroke', '#f0a500');
    poly.setAttribute('stroke-width', '2');
    poly.setAttribute('stroke-linejoin', 'round');
    poly.setAttribute('stroke-dasharray', String(perimeter));
    poly.setAttribute('stroke-dashoffset', String(perimeter));
    g.appendChild(poly);
    hexPolys.push(poly);

    /* Inner isometric half-lines (indices 1,3,5 toward center) */
    var verts = getHexVerts(h.cx, h.cy, R);
    var lg = document.createElementNS(NS, 'g');
    lg.style.opacity = '0';
    g.appendChild(lg);
    innerLineGroups.push(lg);
    [1, 3, 5].forEach(function (idx) {
      var mx = (verts[idx].x + h.cx) / 2;
      var my = (verts[idx].y + h.cy) / 2;
      var ln = document.createElementNS(NS, 'line');
      ln.setAttribute('x1', verts[idx].x.toFixed(2));
      ln.setAttribute('y1', verts[idx].y.toFixed(2));
      ln.setAttribute('x2', mx.toFixed(2));
      ln.setAttribute('y2', my.toFixed(2));
      ln.setAttribute('stroke', '#999999');
      ln.setAttribute('stroke-width', '1.2');
      ln.setAttribute('stroke-linecap', 'round');
      ln.setAttribute('opacity', '0.45');
      lg.appendChild(ln);
    });
  });

  /* --- FACE ICON (top hex) --- */
  var fIH = 122.88, fIW = 97.49, fTH = 34;
  var fSc = fTH / fIH;
  var fOx = hexData[0].cx - (fIW * fSc) / 2;
  var fOy = hexData[0].cy - (fIH * fSc) / 2;

  var faceG = document.createElementNS(NS, 'g');
  faceG.classList.add('splash-bio-icon');
  faceG.style.transformOrigin = hexData[0].cx + 'px ' + hexData[0].cy + 'px';
  svg.appendChild(faceG);
  var facePath = document.createElementNS(NS, 'path');
  facePath.setAttribute('d', FACE_D);
  facePath.setAttribute('fill', '#999999');
  facePath.setAttribute('transform', 'translate(' + fOx.toFixed(2) + ',' + fOy.toFixed(2) + ') scale(' + fSc.toFixed(4) + ')');
  faceG.appendChild(facePath);

  /* --- FINGERPRINT ICON (bottom-left hex) --- */
  var fpSc = 1.55; /* 24*1.55 ~= 37px */
  var fpOx = hexData[1].cx - 12 * fpSc;
  var fpOy = hexData[1].cy - 12 * fpSc;

  var fpG = document.createElementNS(NS, 'g');
  fpG.classList.add('splash-bio-icon');
  fpG.style.transformOrigin = hexData[1].cx + 'px ' + hexData[1].cy + 'px';
  svg.appendChild(fpG);
  var fpPath = document.createElementNS(NS, 'path');
  fpPath.setAttribute('d', FP_D);
  fpPath.setAttribute('fill', '#999999');
  fpPath.setAttribute('transform', 'translate(' + fpOx.toFixed(2) + ',' + fpOy.toFixed(2) + ') scale(' + fpSc.toFixed(4) + ')');
  fpG.appendChild(fpPath);

  /* --- EYE/IRIS ICON (bottom-right hex) — built from primitives like buildEyeIcon --- */
  var eCx = hexData[2].cx, eCy = hexData[2].cy;
  var eyeG = document.createElementNS(NS, 'g');
  eyeG.classList.add('splash-bio-icon');
  eyeG.style.transformOrigin = eCx + 'px ' + eCy + 'px';
  svg.appendChild(eyeG);

  /* Eye outline (almond) */
  var ePath = document.createElementNS(NS, 'path');
  ePath.setAttribute('d', 'M' + (eCx - 19) + ',' + eCy +
    ' C' + (eCx - 9) + ',' + (eCy - 12) + ' ' + (eCx + 9) + ',' + (eCy - 12) + ' ' + (eCx + 19) + ',' + eCy +
    ' C' + (eCx + 9) + ',' + (eCy + 12) + ' ' + (eCx - 9) + ',' + (eCy + 12) + ' ' + (eCx - 19) + ',' + eCy + ' Z');
  ePath.setAttribute('fill', 'none');
  ePath.setAttribute('stroke', '#999999');
  ePath.setAttribute('stroke-width', '1.8');
  ePath.setAttribute('stroke-linejoin', 'round');
  eyeG.appendChild(ePath);

  /* Outer iris */
  var eOuter = document.createElementNS(NS, 'circle');
  eOuter.setAttribute('cx', String(eCx)); eOuter.setAttribute('cy', String(eCy)); eOuter.setAttribute('r', '9.5');
  eOuter.setAttribute('fill', 'none'); eOuter.setAttribute('stroke', '#999999'); eOuter.setAttribute('stroke-width', '1.6');
  eyeG.appendChild(eOuter);

  /* Inner iris */
  var eInner = document.createElementNS(NS, 'circle');
  eInner.setAttribute('cx', String(eCx)); eInner.setAttribute('cy', String(eCy)); eInner.setAttribute('r', '6');
  eInner.setAttribute('fill', 'none'); eInner.setAttribute('stroke', '#999999'); eInner.setAttribute('stroke-width', '1.3');
  eyeG.appendChild(eInner);

  /* Pupil */
  var ePupil = document.createElementNS(NS, 'circle');
  ePupil.setAttribute('cx', String(eCx)); ePupil.setAttribute('cy', String(eCy)); ePupil.setAttribute('r', '3.5');
  ePupil.setAttribute('fill', '#999999');
  eyeG.appendChild(ePupil);

  /* Pupil highlight */
  var eHL = document.createElementNS(NS, 'circle');
  eHL.setAttribute('cx', String(eCx + 1.3)); eHL.setAttribute('cy', String(eCy - 1.3)); eHL.setAttribute('r', '1.3');
  eHL.setAttribute('fill', '#ffffff'); eHL.setAttribute('opacity', '0.7');
  eyeG.appendChild(eHL);

  /* Iris radial lines */
  for (var ri = 0; ri < 12; ri++) {
    var ra = (Math.PI * 2 / 12) * ri;
    var rl = document.createElementNS(NS, 'line');
    rl.setAttribute('x1', (eCx + 4.2 * Math.cos(ra)).toFixed(2));
    rl.setAttribute('y1', (eCy + 4.2 * Math.sin(ra)).toFixed(2));
    rl.setAttribute('x2', (eCx + 8.5 * Math.cos(ra)).toFixed(2));
    rl.setAttribute('y2', (eCy + 8.5 * Math.sin(ra)).toFixed(2));
    rl.setAttribute('stroke', '#999999'); rl.setAttribute('stroke-width', '0.6'); rl.setAttribute('opacity', '0.5');
    eyeG.appendChild(rl);
  }

  var bioIcons = [faceG, fpG, eyeG];

  /* --- Title clip wrapper --- */
  var tc = document.createElement('div');
  tc.classList.add('splash-title-clip');
  ctr.appendChild(tc);

  var ti = document.createElement('div');
  ti.classList.add('splash-title-inner');
  ti.innerHTML = '<span class="splash-magical">MagicalID</span><span class="splash-abis">-ABIS</span>';
  tc.appendChild(ti);

  /* ============================================================
     ANIMATION STAGES
     ============================================================ */

  /* Stage 1 (0–1300ms): Draw 3 hexagons sequentially */
  /* Top hex: 0–500ms */
  hexPolys[0].style.animation = 'splashHexDraw 500ms ease forwards';
  setTimeout(function () {
    innerLineGroups[0].style.transition = 'opacity 200ms ease';
    innerLineGroups[0].style.opacity = '1';
  }, 400);

  /* Bottom-left hex: 500–900ms */
  setTimeout(function () {
    hexPolys[1].style.animation = 'splashHexDraw 400ms ease forwards';
    setTimeout(function () {
      innerLineGroups[1].style.transition = 'opacity 200ms ease';
      innerLineGroups[1].style.opacity = '1';
    }, 300);
  }, 500);

  /* Bottom-right hex: 900–1300ms */
  setTimeout(function () {
    hexPolys[2].style.animation = 'splashHexDraw 400ms ease forwards';
    setTimeout(function () {
      innerLineGroups[2].style.transition = 'opacity 200ms ease';
      innerLineGroups[2].style.opacity = '1';
    }, 300);
  }, 900);

  /* Stage 2 (1300–1900ms): All 3 icons fade in + scale up simultaneously */
  setTimeout(function () {
    bioIcons.forEach(function (icon) {
      icon.classList.add('reveal');
    });
  }, 1300);

  /* Stage 3 (1900–2600ms): Pulse glow on all 3 hexes using existing page keyframes */
  setTimeout(function () {
    hexGroups.forEach(function (g) {
      var t = g.getAttribute('data-type');
      if (t === 'face')        g.style.animation = 'pulseGlowFace 0.7s ease-in-out 0s 2';
      if (t === 'fingerprint') g.style.animation = 'pulseGlowFingerprint 0.7s ease-in-out 0s 2';
      if (t === 'eye')         g.style.animation = 'pulseGlowIris 0.7s ease-in-out 0s 2';
    });
  }, 1900);

  /* Stage 4 (2600ms): Title slides in from right */
  setTimeout(function () {
    tc.classList.add('reveal');
    ti.classList.add('reveal');
  }, 2600);

  /* Stage 5 (3600ms): Fly logo to final #cubeTriptych position */
  setTimeout(function () {
    var svgRect = svg.getBoundingClientRect();
    var tgtRect = ct.getBoundingClientRect();
    var scale   = tgtRect.width / svgRect.width;

    flyDiv = document.createElement('div');
    flyDiv.style.cssText =
      'position:fixed;z-index:10000;pointer-events:none;transform-origin:0 0;' +
      'top:' + svgRect.top + 'px;left:' + svgRect.left + 'px;' +
      'width:' + svgRect.width + 'px;height:' + svgRect.height + 'px;' +
      'will-change:transform,top,left;';

    var cloneSvg = svg.cloneNode(true);
    /* Freeze clone: remove animations, set final state */
    cloneSvg.querySelectorAll('polygon').forEach(function (p) {
      p.style.strokeDashoffset = '0';
      p.style.animation = 'none';
    });
    cloneSvg.querySelectorAll('.splash-bio-icon').forEach(function (ic) {
      ic.style.opacity = '1';
      ic.style.transform = 'scale(1)';
      ic.style.transition = 'none';
    });
    cloneSvg.querySelectorAll('g[data-type]').forEach(function (g) {
      g.style.animation = 'none';
      g.style.filter = 'none';
    });

    flyDiv.appendChild(cloneSvg);
    document.body.appendChild(flyDiv);

    ctr.style.visibility = 'hidden';
    ov.style.transition = 'opacity 800ms ease';
    ov.style.opacity = '0';

    requestAnimationFrame(function () {
      requestAnimationFrame(function () {
        flyDiv.style.transition =
          'top 800ms cubic-bezier(0.65,0,0.35,1),' +
          'left 800ms cubic-bezier(0.65,0,0.35,1),' +
          'transform 800ms cubic-bezier(0.65,0,0.35,1)';
        flyDiv.style.top  = tgtRect.top + 'px';
        flyDiv.style.left = tgtRect.left + 'px';
        flyDiv.style.transform = 'scale(' + scale.toFixed(4) + ')';
      });
    });
  }, 3600);

  /* Stage 6 (4300ms): Reveal login page content */
  setTimeout(function () {
    ct.style.visibility = 'visible';

    pc.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
    pc.style.opacity = '1';
    pc.style.transform = 'translateY(0)';

    var rp = document.querySelector('.right-panel');
    if (rp) {
      rp.style.transition = 'none';
      rp.style.opacity = '0';
      rp.style.transform = 'translateY(10px)';
      rp.offsetHeight;
      rp.style.transition = 'opacity 0.5s ease 150ms, transform 0.5s ease 150ms';
      rp.style.opacity = '1';
      rp.style.transform = 'translateY(0)';
    }

    setTimeout(function () {
      ov.remove();
      if (flyDiv) flyDiv.remove();
      pc.removeAttribute('style');
      ct.style.visibility = '';
      if (rp) { rp.style.opacity = ''; rp.style.transform = ''; rp.style.transition = ''; }
      sessionStorage.setItem('abis_intro_v2', 'true');
    }, 800);
  }, 4300);
})();