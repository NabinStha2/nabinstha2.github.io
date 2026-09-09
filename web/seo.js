/* Metadata is generated from PortfolioData. No analytics or external requests. */
(() => {
  const config = window.portfolioMetadata;
  if (!config) return;

  function meta(attribute, name, content) {
    let element = document.head.querySelector(`meta[${attribute}="${name}"]`);
    if (!element) {
      element = document.createElement('meta');
      element.setAttribute(attribute, name);
      document.head.append(element);
    }
    element.content = content;
  }

  window.portfolioSetPage = (route) => {
    let path;
    try {
      path = new URL(route, document.baseURI).pathname
        .split('/').map(decodeURIComponent).join('/');
    } catch (_) { path = ''; }
    const page = Object.hasOwn(config.pages, path) ? config.pages[path] : null;
    const title = page?.title ?? 'Page not found — Nabin Shrestha';
    const description = page?.description ?? 'This portfolio page could not be found.';
    document.title = title;
    meta('name', 'description', description);
    meta('name', 'robots', page ? 'index, follow' : 'noindex, follow');
    meta('property', 'og:title', title);
    meta('property', 'og:description', description);
    meta('name', 'twitter:title', title);
    meta('name', 'twitter:description', description);

    document.querySelector('link[rel="canonical"]')?.remove();
    document.querySelector('meta[property="og:url"]')?.remove();
    if (config.siteUrl && page) {
      const url = new URL(path.slice(1), config.siteUrl).href;
      const canonical = document.createElement('link');
      canonical.rel = 'canonical';
      canonical.href = url;
      document.head.append(canonical);
      meta('property', 'og:url', url);
    }
    // ProfilePage describes the home/profile, not every project or error page.
    document.getElementById('portfolio-structured-data')?.remove();
    if (path === '/') {
      const schema = document.createElement('script');
      schema.id = 'portfolio-structured-data';
      schema.type = 'application/ld+json';
      schema.textContent = JSON.stringify(config.structuredData);
      document.head.append(schema);
    }
  };

  const basePath = new URL(document.baseURI).pathname;
  const relativePath = location.pathname.startsWith(basePath)
    ? location.pathname.slice(basePath.length) : location.pathname.slice(1);
  window.portfolioSetPage(`/${relativePath}`);
})();
