    (() => {
      const loading = document.getElementById('portfolio-loading');
      const message = document.getElementById('portfolio-loading-message');
      const retry = document.getElementById('portfolio-retry');
      let ready = false;
      function showFallback(failed) {
        if (ready) return;
        loading.dataset.delayed = 'true';
        loading.removeAttribute('aria-label');
        message.textContent = failed
          ? 'The interactive portfolio could not load. You can still read my profile below.'
          : 'Loading is taking longer than expected. You can read my lightweight profile while it finishes.';
        retry.hidden = false;
      }
      const timeout = window.setTimeout(() => showFallback(false), 20000);
      const failed = () => showFallback(true);
      const scriptFailed = (event) => {
        if (event.target?.id === 'portfolio-bootstrap') failed();
      };
      retry.addEventListener('click', () => window.location.reload());
      window.addEventListener('portfolio-load-error', failed);
      window.addEventListener('error', scriptFailed, true);
      window.addEventListener('flutter-first-frame', () => {
        ready = true;
        window.clearTimeout(timeout);
        window.removeEventListener('portfolio-load-error', failed);
        window.removeEventListener('error', scriptFailed, true);
        loading.remove();
      }, { once: true });
    })();
