(() => {
  const APP_DOMAINS = ["x.com", "twitter.com"];

  const inApp = (hostname) =>
    APP_DOMAINS.some((domain) => hostname === domain || hostname.endsWith("." + domain));

  const handleLink = (event) => {
    if (event.defaultPrevented) return;

    const target = event.target;
    if (!(target instanceof Element)) return;

    const anchor = target.closest("a[href]");
    if (!anchor) return;

    let url;
    try {
      url = new URL(anchor.href, location.href);
    } catch {
      return;
    }

    if (url.protocol !== "http:" && url.protocol !== "https:") return;
    if (inApp(url.hostname)) return;

    event.preventDefault();
    event.stopPropagation();

    chrome.runtime.sendMessage({ type: "open-in-default-browser", url: url.href });
  };

  window.addEventListener("click", handleLink, true);
  window.addEventListener("auxclick", handleLink, true);

  // X's status paths look like /<user>/status/<id>, optionally followed by
  // /photo/<n> or /video/<n>. A quoted post has its own frame (new layout) or
  // a role=link box without data-href (old layout); copy the outer post then.
  const STATUS = /^\/(\w{1,20})\/status\/(\d+)(?:\/(?:photo|video)\/\d+)?/;
  const QUOTE = '[data-slot="embedded-tweet-frame"], article div[role="link"]:not([data-href])';

  const parsePost = (path) => {
    const match = STATUS.exec(path || "");
    return match && { user: match[1], id: match[2] };
  };

  const postOf = (article) => {
    const wrapper = article?.closest("[data-href]");
    if (wrapper && !wrapper.closest(QUOTE)) {
      const post = parsePost(wrapper.getAttribute("data-href"));
      if (post) return post;
    }
    if (article) {
      const own = [...article.querySelectorAll('a[href*="/status/"]')].filter(
        (anchor) =>
          anchor.closest("article") === article &&
          !anchor.parentElement.closest(QUOTE)
      );
      const link = own.find((anchor) => anchor.querySelector("time")) || own[0];
      if (link) {
        const post = parsePost(new URL(link.href, location.href).pathname);
        if (post) return post;
      }
    }
    return parsePost(location.pathname);
  };

  const focusedPost = () => {
    const active = document.activeElement;
    if (
      active &&
      !active.isContentEditable &&
      !/^(input|textarea|select)$/i.test(active.tagName)
    ) {
      // Old layout focuses the article, new layout the [data-href] wrapper.
      const base = active.closest(QUOTE)?.parentElement || active;
      const article =
        base.querySelector(":scope > article") || base.closest("article");
      if (article) return postOf(article);
    }
    return null;
  };

  const postLink = () => {
    const post = focusedPost();
    if (post) return `https://x.com/${post.user}/status/${post.id}`;

    // A post page, photo viewer, or profile/timeline without a focused post:
    // copy the current page's canonical URL without query or hash.
    return location.href.split(/[?#]/)[0];
  };

  chrome.runtime.onMessage.addListener((message, sender, sendResponse) => {
    if (!message || message.type !== "copy-x-link") return;
    if (window.top !== window) return;
    sendResponse({ url: postLink() });
  });
})();
