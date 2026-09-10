{{flutter_js}}
{{flutter_build_config}}

// Keep failures recoverable through the lightweight profile in index.html.
(() => {
  const failed = () => window.dispatchEvent(new Event('portfolio-load-error'));
  try {
    _flutter.loader.load({
      onEntrypointLoaded: async (engineInitializer) => {
        try {
          const appRunner = await engineInitializer.initializeEngine();
          await appRunner.runApp();
        } catch (_) {
          failed();
        }
      },
    }).catch(failed);
  } catch (_) {
    failed();
  }
})();
