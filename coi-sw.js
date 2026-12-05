// Petit service worker pour petit-llm.html.
// Il ajoute à la page les en-têtes COOP / COEP (« isolation cross-origin »), que GitHub Pages,
// OVH ou « python -m http.server » ne permettent pas de régler. Sans eux, le navigateur refuse
// SharedArrayBuffer et le modèle ne tourne que sur UN seul cœur du processeur (mode WASM).
// Il ne touche qu'à la page elle-même (requêtes de navigation), pas aux fichiers du modèle.
self.addEventListener("install", () => self.skipWaiting());
self.addEventListener("activate", (e) => e.waitUntil(self.clients.claim()));
self.addEventListener("fetch", (e) => {
  const r = e.request;
  if (r.mode !== "navigate") return;
  e.respondWith(
    fetch(r).then((res) => {
      if (!res || res.status === 0 || res.type === "opaqueredirect") return res;
      const h = new Headers(res.headers);
      h.set("Cross-Origin-Opener-Policy", "same-origin");
      h.set("Cross-Origin-Embedder-Policy", "credentialless");
      return new Response(res.body, { status: res.status, statusText: res.statusText, headers: h });
    })
  );
});
