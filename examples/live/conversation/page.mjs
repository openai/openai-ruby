import {createConversation} from "./conversation.mjs";

const start = document.querySelector("#start");
const stop = document.querySelector("#stop");
const status = (message) => { document.querySelector("#status").textContent = message; };
let conversation;
let running = false;

function consumeLink() {
  const token = location.hash.slice(1);
  history.replaceState(null, "", "/");
  // Clear even an unexpected fragment without replacing a live controller.
  if (running) return;
  if (!/^[0-9a-f]{64}$/.test(token)) {
    if (!conversation) {
      start.disabled = true;
      status("Open the private link from the Ruby server.");
    }
    return;
  }

  conversation = createConversation({
    token, status,
    audio: document.querySelector("audio"),
    playbackHint: (message) => { document.querySelector("#playback-hint").textContent = message; },
    controls: (active, canStop) => { running = active; start.disabled = active; stop.disabled = !canStop; }
  });
  start.disabled = false;
  stop.disabled = true;
  status("Ready when you are.");
}

consumeLink();
window.addEventListener("hashchange", consumeLink);
start.addEventListener("click", () => conversation?.start());
stop.addEventListener("click", () => conversation?.stop());
window.addEventListener("pagehide", () => conversation?.dispose());
