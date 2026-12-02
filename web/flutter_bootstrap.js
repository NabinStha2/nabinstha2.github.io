{{flutter_js}}
{{flutter_build_config}}

// Keep failures recoverable through the lightweight profile in index.html.
(() => {
  // Flutter bundles CanvasKit with the web build. Use that copy even when
  // the CLI defaults to the CDN, which the page's script policy blocks.
  const config = {
    canvasKitBaseUrl: new URL('canvaskit/', document.baseURI).href,
  };
  const failed = (error) => {
    console.error('Portfolio startup failed:', error);
    window.dispatchEvent(new Event('portfolio-load-error'));
  };
  try {
    _flutter.loader.load({
      config,
      onEntrypointLoaded: async (engineInitializer) => {
        try {
          const appRunner = await engineInitializer.initializeEngine(config);
          await appRunner.runApp();
        } catch (error) {
          failed(error);
        }
      },
    }).catch(failed);
  } catch (error) {
    failed(error);
  }
})();
