(function () {
  const MAP_WIDTH = 654;
  const MAP_HEIGHT = 1024;
  const MAP_ASPECT = MAP_WIDTH / MAP_HEIGHT;

  const viewportEl = document.getElementById("world-viewport");
  const scrollEl = document.getElementById("world-scroll");
  const canvas = document.getElementById("world-canvas");
  const linesLayer = document.getElementById("world-lines");
  const nodesLayer = document.getElementById("world-nodes");
  const titleEl = document.getElementById("world-title");
  const recallBtn = document.getElementById("world-recall");

  const nodeByMark = new Map();
  let revealToken = 0;
  let revealedEdgeKeys = new Set();

  function postToNative(action, payload) {
    const handler = window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.twilightWorld;
    if (!handler) {
      return;
    }
    handler.postMessage({ action, payload: payload || {} });
  }

  function delay(ms) {
    return new Promise((resolve) => {
      window.setTimeout(resolve, ms);
    });
  }

  function prefersReducedMotion() {
    return window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;
  }

  function viewportHeight() {
    const viewport = window.visualViewport;
    return viewport ? viewport.height : window.innerHeight;
  }

  function viewportWidth() {
    const viewport = window.visualViewport;
    return viewport ? viewport.width : window.innerWidth;
  }

  function syncLayout() {
    const height = viewportHeight();
    const screenWidth = viewportWidth();
    const mapWidth = Math.max(Math.ceil(height * MAP_ASPECT), screenWidth);

    document.documentElement.style.height = `${height}px`;
    document.body.style.height = `${height}px`;
    viewportEl.style.height = `${height}px`;
    canvas.style.height = `${height}px`;
    canvas.style.width = `${mapWidth}px`;
  }

  function scrollToMapX(normalizedX) {
    const canvasWidth = canvas.clientWidth;
    const screenWidth = scrollEl.clientWidth;
    if (canvasWidth <= screenWidth) {
      scrollEl.scrollLeft = 0;
      return;
    }
    const target = normalizedX * canvasWidth - screenWidth / 2;
    const maxScroll = canvasWidth - screenWidth;
    scrollEl.scrollLeft = Math.max(0, Math.min(maxScroll, target));
  }

  function syncLinesViewBox() {
    const width = canvas.clientWidth;
    const height = canvas.clientHeight;
    linesLayer.setAttribute("viewBox", `0 0 ${width} ${height}`);
  }

  function nodeCenter(mark) {
    const node = nodeByMark.get(mark);
    if (!node) {
      return null;
    }
    const anchor = node.querySelector(".world-node__avatar-wrap") || node;
    const anchorRect = anchor.getBoundingClientRect();
    const canvasRect = canvas.getBoundingClientRect();
    return {
      x: anchorRect.left + anchorRect.width / 2 - canvasRect.left,
      y: anchorRect.top + anchorRect.height / 2 - canvasRect.top
    };
  }

  function edgeKey(edge) {
    return `${edge.from}::${edge.to}::${edge.kind || "solid"}`;
  }

  function applyEdgeLineStyle(line, edge) {
    line.setAttribute("stroke", "#F6B8CC");
    line.setAttribute("stroke-width", edge.kind === "dashed" ? "1.5" : "2");
    line.setAttribute("stroke-linecap", "round");
    if (edge.kind === "dashed") {
      line.setAttribute("opacity", "0.85");
    }
  }

  function createSvgLine(from, to, edge, options) {
    const line = document.createElementNS("http://www.w3.org/2000/svg", "line");
    line.setAttribute("x1", String(from.x));
    line.setAttribute("y1", String(from.y));
    line.setAttribute("x2", String(to.x));
    line.setAttribute("y2", String(to.y));
    applyEdgeLineStyle(line, edge);
    line.dataset.from = edge.from;
    line.dataset.to = edge.to;
    if (options && options.dashedAfterDraw && edge.kind === "dashed") {
      line.dataset.dashed = "1";
    }
    return line;
  }

  function drawEdges(edges, animateNew) {
    syncLinesViewBox();
    const edgeList = edges || [];

    edgeList.forEach((edge) => {
      const key = edgeKey(edge);
      if (revealedEdgeKeys.has(key)) {
        return;
      }
      const from = nodeCenter(edge.from);
      const to = nodeCenter(edge.to);
      if (!from || !to) {
        return;
      }
      const line = createSvgLine(from, to, edge, { dashedAfterDraw: true });
      if (animateNew) {
        const length = Math.hypot(to.x - from.x, to.y - from.y);
        line.style.strokeDasharray = `${length}`;
        line.style.strokeDashoffset = `${length}`;
      } else if (edge.kind === "dashed") {
        line.setAttribute("stroke-dasharray", "6 6");
      }
      linesLayer.appendChild(line);
      revealedEdgeKeys.add(key);
    });
  }

  function animateEdge(edge) {
    return new Promise((resolve) => {
      const from = nodeCenter(edge.from);
      const to = nodeCenter(edge.to);
      if (!from || !to) {
        resolve();
        return;
      }
      const key = edgeKey(edge);
      if (revealedEdgeKeys.has(key)) {
        resolve();
        return;
      }

      syncLinesViewBox();
      const line = createSvgLine(from, to, edge, { dashedAfterDraw: true });
      const length = Math.hypot(to.x - from.x, to.y - from.y);
      line.style.strokeDasharray = `${length}`;
      line.style.strokeDashoffset = `${length}`;
      line.classList.add("world-edge-line--draw");
      linesLayer.appendChild(line);
      revealedEdgeKeys.add(key);

      const finish = () => {
        line.classList.remove("world-edge-line--draw");
        line.style.transition = "";
        if (edge.kind === "dashed") {
          line.setAttribute("stroke-dasharray", "6 6");
          line.style.strokeDasharray = "6 6";
          line.style.strokeDashoffset = "0";
        } else {
          line.style.strokeDasharray = "";
          line.style.strokeDashoffset = "";
        }
        resolve();
      };

      let settled = false;
      const done = () => {
        if (settled) {
          return;
        }
        settled = true;
        finish();
      };

      line.addEventListener("transitionend", done, { once: true });
      requestAnimationFrame(() => {
        line.style.strokeDashoffset = "0";
      });
      window.setTimeout(done, 1050);
    });
  }

  function redrawRevealedEdges(edges) {
    syncLinesViewBox();
    linesLayer.innerHTML = "";
    const keys = revealedEdgeKeys;
    revealedEdgeKeys = new Set();
    (edges || []).forEach((edge) => {
      const key = edgeKey(edge);
      if (!keys.has(key)) {
        return;
      }
      const from = nodeCenter(edge.from);
      const to = nodeCenter(edge.to);
      if (!from || !to) {
        return;
      }
      const line = createSvgLine(from, to, edge, { dashedAfterDraw: false });
      if (edge.kind === "dashed") {
        line.setAttribute("stroke-dasharray", "6 6");
      }
      linesLayer.appendChild(line);
      revealedEdgeKeys.add(key);
    });
  }

  function isViewerNode(node) {
    return node && (node.isViewer === true || node.isViewer === 1);
  }

  function createNode(node, options) {
    const opts = options || {};
    const shell = document.createElement("div");
    shell.className = "world-node";
    if (opts.preEnter) {
      shell.classList.add("world-node--pre-enter");
    }
    shell.style.left = `${node.mapX * 100}%`;
    shell.style.top = `${node.mapY * 100}%`;

    const wrap = document.createElement("div");
    wrap.className = node.isViewer ? "world-node__avatar-wrap world-node__avatar-wrap--viewer" : "world-node__avatar-wrap";

    const img = document.createElement("img");
    img.className = node.isViewer ? "world-node__avatar world-node__avatar--viewer" : "world-node__avatar world-node__avatar--ally";
    img.alt = "";
    if (node.portrait) {
      img.src = node.portrait;
    }

    const pill = document.createElement("div");
    pill.className = node.isViewer ? "world-node__pill world-node__pill--viewer" : "world-node__pill";
    pill.textContent = node.isViewer ? (node.viewerCaption || "あなた") : (node.label || node.parlorName || "");

    wrap.appendChild(img);
    shell.appendChild(wrap);
    shell.appendChild(pill);
    nodesLayer.appendChild(shell);
    nodeByMark.set(node.ledgerMark, shell);

    if (opts.animateIn) {
      requestAnimationFrame(() => {
        shell.classList.remove("world-node--pre-enter");
        shell.classList.add("world-node--enter");
      });
    }

    return shell;
  }

  function centerOnViewer(payload) {
    const nodes = payload && payload.nodes ? payload.nodes : [];
    const viewer = nodes.find((entry) => isViewerNode(entry));
    scrollToMapX(viewer && typeof viewer.mapX === "number" ? viewer.mapX : 0.5);
  }

  function buildRevealPlan(payload) {
    const nodes = payload.nodes || [];
    const edges = payload.edges || [];
    const viewer = nodes.find(isViewerNode);
    if (!viewer) {
      return [];
    }

    const nodesByMark = new Map(nodes.map((entry) => [entry.ledgerMark, entry]));
    const viewerMark = viewer.ledgerMark;
    const steps = [{ type: "viewer", node: viewer }];
    const plannedMarks = new Set([viewerMark]);

    const friendOrder = [];
    edges.forEach((edge) => {
      if (edge.from === viewerMark && edge.kind === "solid" && !friendOrder.includes(edge.to)) {
        friendOrder.push(edge.to);
      }
    });

    if (friendOrder.length === 0) {
      nodes.forEach((entry) => {
        if (!isViewerNode(entry) && (entry.relationTier === 1 || entry.relationTier == null)) {
          if (!friendOrder.includes(entry.ledgerMark)) {
            friendOrder.push(entry.ledgerMark);
          }
        }
      });
    }

    friendOrder.forEach((mark) => {
      const node = nodesByMark.get(mark);
      if (!node) {
        return;
      }
      const edge = edges.find((entry) => entry.from === viewerMark && entry.to === mark && entry.kind === "solid")
        || { from: viewerMark, to: mark, kind: "solid" };
      steps.push({ type: "friend", node, edge });
      plannedMarks.add(mark);
    });

    const fofCandidates = nodes
      .filter((entry) => !isViewerNode(entry) && entry.relationTier === 2)
      .sort((a, b) => a.ledgerMark.localeCompare(b.ledgerMark));

    fofCandidates.forEach((node) => {
      const edge = edges.find((entry) => entry.to === node.ledgerMark && entry.kind === "dashed" && plannedMarks.has(entry.from))
        || edges.find((entry) => entry.from === node.ledgerMark && entry.kind === "dashed" && plannedMarks.has(entry.to))
        || edges.find((entry) => (entry.to === node.ledgerMark || entry.from === node.ledgerMark) && entry.kind === "dashed");
      if (!edge) {
        return;
      }
      steps.push({ type: "fof", node, edge });
      plannedMarks.add(node.ledgerMark);
    });

    return steps;
  }

  function remainingEdges(payload, plannedEdgeKeys) {
    return (payload.edges || []).filter((edge) => !plannedEdgeKeys.has(edgeKey(edge)));
  }

  async function playRevealSequence(payload) {
    const token = ++revealToken;
    nodesLayer.innerHTML = "";
    linesLayer.innerHTML = "";
    nodeByMark.clear();
    revealedEdgeKeys = new Set();

    titleEl.textContent = payload.title || "あなたの世界";
    syncLayout();
    centerOnViewer(payload);
    syncLinesViewBox();

    const plan = buildRevealPlan(payload);
    const plannedEdgeKeys = new Set();

    for (const step of plan) {
      if (token !== revealToken) {
        return;
      }

      if (step.type === "viewer") {
        createNode(step.node, { preEnter: true, animateIn: true });
        await delay(780);
        continue;
      }

      createNode(step.node, { preEnter: true, animateIn: true });
      await delay(480);
      if (token !== revealToken) {
        return;
      }
      plannedEdgeKeys.add(edgeKey(step.edge));
      await animateEdge(step.edge);
      await delay(380);
    }

    if (token !== revealToken) {
      return;
    }

    const extra = remainingEdges(payload, plannedEdgeKeys).filter((edge) => {
      return nodeByMark.has(edge.from) && nodeByMark.has(edge.to);
    });

    for (const edge of extra) {
      if (token !== revealToken) {
        return;
      }
      await animateEdge(edge);
      await delay(220);
    }
  }

  function renderMapInstant(payload) {
    revealToken += 1;
    nodesLayer.innerHTML = "";
    linesLayer.innerHTML = "";
    nodeByMark.clear();
    revealedEdgeKeys = new Set();

    titleEl.textContent = payload.title || "あなたの世界";
    (payload.nodes || []).forEach((node) => {
      createNode(node, { animateIn: false });
    });
    requestAnimationFrame(() => {
      drawEdges(payload.edges || [], false);
      centerOnViewer(payload);
    });
  }

  function directFriendSlot(count, index, viewerMark, allyMark) {
    const cx = 0.5;
    const cy = 0.56;
    const radius = 0.19;
    if (count === 1) {
      return { mapX: cx - 0.16, mapY: cy + 0.04 };
    }
    if (count === 2) {
      return index === 0 ? { mapX: cx - 0.17, mapY: cy + 0.05 } : { mapX: cx + 0.17, mapY: cy + 0.05 };
    }
    if (count === 3) {
      const slots = [
        { mapX: cx - 0.24, mapY: cy + 0.1 },
        { mapX: cx + 0.17, mapY: cy + 0.07 },
        { mapX: cx - 0.05, mapY: cy - 0.13 }
      ];
      let slotIndex = index;
      if (viewerMark === "akari") {
        const akariSlots = { yui: 2, ren: 1, mizuki: 0 };
        if (akariSlots[allyMark] !== undefined) {
          slotIndex = akariSlots[allyMark];
        }
      }
      const slot = slots[slotIndex] || slots[index] || slots[0];
      if (viewerMark === "akari" && allyMark === "mizuki") {
        return { mapX: slot.mapX + 0.18, mapY: slot.mapY + 0.06 };
      }
      return slot;
    }
    const startAngle = Math.PI * 0.12;
    const endAngle = Math.PI * 0.88;
    const angle = startAngle + ((endAngle - startAngle) * index) / Math.max(count - 1, 1);
    return {
      mapX: cx + Math.cos(angle) * radius,
      mapY: cy + Math.sin(angle) * radius * 0.85
    };
  }

  function buildCircleLayoutPayload(viewerMark, allies, title, viewerPortrait) {
    const nodes = [
      {
        ledgerMark: viewerMark,
        mapX: 0.5,
        mapY: 0.56,
        isViewer: true,
        viewerCaption: "あなた",
        portrait: viewerPortrait || "",
        relationTier: 0
      }
    ];
    const edges = [];
    const filtered = [];
    for (let index = 0; index < allies.length; index += 1) {
      const ally = allies[index] || {};
      const mark = ally.ledgerMark || "";
      if (!mark || mark === viewerMark) {
        continue;
      }
      filtered.push(ally);
    }
    filtered.forEach((ally, index) => {
      const mark = ally.ledgerMark;
      const slot = directFriendSlot(filtered.length, index, viewerMark, mark);
      nodes.push({
        ledgerMark: mark,
        mapX: slot.mapX,
        mapY: slot.mapY,
        label: ally.label || ally.parlorName || "",
        portrait: ally.portrait || "",
        relationTier: 1
      });
      edges.push({ from: viewerMark, to: mark, kind: "solid" });
    });
    return {
      title: title || "あなたの世界",
      viewerMark,
      nodes,
      edges
    };
  }

  function applyViewerPortrait(payload) {
    const portrait = payload.viewerPortrait || "";
    if (!portrait || !Array.isArray(payload.nodes)) {
      return payload;
    }
    const nodes = payload.nodes.map((node) => {
      if (!node) {
        return node;
      }
      const isViewer = node.isViewer === true || node.isViewer === 1;
      if (isViewer && !node.portrait) {
        return { ...node, portrait };
      }
      return node;
    });
    return { ...payload, nodes };
  }

  function normalizePayload(payload) {
    if (!payload) {
      return null;
    }
    const viewerPortrait = payload.viewerPortrait || "";
    const nodes = payload.nodes;
    const allies = payload.allies;
    if (Array.isArray(nodes) && nodes.length > 0) {
      return applyViewerPortrait(payload);
    }
    if (Array.isArray(allies) && allies.length > 0 && payload.viewerMark) {
      return buildCircleLayoutPayload(payload.viewerMark, allies, payload.title, viewerPortrait);
    }
    if (payload.layoutMode === "circle" && payload.viewerMark) {
      return buildCircleLayoutPayload(payload.viewerMark, allies || [], payload.title, viewerPortrait);
    }
    return payload;
  }

  function renderMap(payload) {
    if (!payload) {
      return;
    }
    if (prefersReducedMotion()) {
      renderMapInstant(payload);
      return;
    }
    playRevealSequence(payload);
  }

  function relayout() {
    syncLayout();
    const payload = window.__twilightWorldPayload;
    const edges = window.__twilightWorldEdges || [];
    requestAnimationFrame(() => {
      redrawRevealedEdges(edges);
      if (payload) {
        centerOnViewer(payload);
      }
    });
  }

  window.twilightWorld = {
    bootstrap: function (payload) {
      const normalized = normalizePayload(payload);
      if (!normalized) {
        return;
      }
      window.__twilightWorldPayload = normalized;
      window.__twilightWorldEdges = normalized.edges || [];
      syncLayout();
      renderMap(normalized);
    },
    relayout
  };

  recallBtn.addEventListener("click", function () {
    postToNative("close");
  });

  window.addEventListener("resize", relayout);
  if (window.visualViewport) {
    window.visualViewport.addEventListener("resize", relayout);
  }
  function notifyFirstPaint() {
    const finish = function () {
      window.requestAnimationFrame(function () {
        window.requestAnimationFrame(function () {
          postToNative("painted");
        });
      });
    };
    const map = document.getElementById("world-map");
    const declared = map ? window.getComputedStyle(map).backgroundImage : "";
    const match = declared && declared.match(/url\((['"]?)(.*?)\1\)/);
    if (!match || !match[2] || match[2] === "none") {
      finish();
      return;
    }
    const probe = new Image();
    probe.onload = finish;
    probe.onerror = finish;
    probe.src = match[2];
  }

  try {
    syncLayout();
    postToNative("ready");
    notifyFirstPaint();
  } catch (error) {
    postToNative("error", { message: String(error) });
  }
})();
