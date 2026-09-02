// Open external links in a new tab; keep internal newsletter navigation in-place.
document.addEventListener("DOMContentLoaded", function () {
  document.querySelectorAll("a[href]").forEach(function (link) {
    try {
      var url = new URL(link.href, window.location.href);
      if (
        url.origin !== window.location.origin &&
        url.protocol !== "mailto:" &&
        url.protocol !== "tel:"
      ) {
        link.setAttribute("target", "_blank");
        link.setAttribute("rel", "noopener noreferrer");
      }
    } catch (e) {
      /* ignore invalid URLs */
    }
  });
});
