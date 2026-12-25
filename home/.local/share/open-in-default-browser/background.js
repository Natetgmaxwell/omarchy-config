const HOST = "omarchy.open_in_default_browser";

function sendToHost(message) {
  try {
    const port = chrome.runtime.connectNative(HOST);
    port.onMessage.addListener(() => port.disconnect());
    port.onDisconnect.addListener(() => void chrome.runtime.lastError);
    port.postMessage(message);
  } catch (error) {
    console.error("open-in-default-browser:", error);
  }
}

chrome.commands.onCommand.addListener((command) => {
  if (command !== "copy-x-link") return;

  chrome.tabs.query({ active: true, currentWindow: true }, (tabs) => {
    const tab = tabs[0];
    if (!tab || tab.id === undefined) return;

    chrome.tabs.sendMessage(tab.id, { type: "copy-x-link" }, (response) => {
      void chrome.runtime.lastError;
      const url = response && response.url;
      if (typeof url !== "string" || !/^https?:\/\//i.test(url)) return;
      sendToHost({ type: "copy-url", url });
    });
  });
});

chrome.runtime.onMessage.addListener((message) => {
  if (!message) return;

  if (message.type === "open-in-default-browser") {
    if (typeof message.url !== "string") return;
    if (!/^https?:\/\//i.test(message.url)) return;
    sendToHost({ url: message.url });
    return;
  }

  if (message.type === "copy-url") {
    if (typeof message.url !== "string") return;
    if (!/^https?:\/\//i.test(message.url)) return;
    sendToHost({ type: "copy-url", url: message.url });
  }
});
