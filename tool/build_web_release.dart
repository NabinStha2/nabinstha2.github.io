import 'dart:convert';
import 'dart:io';

import 'package:my_portfolio/app/configs/portfolio_data.dart';

import 'generate_web_metadata.dart' as metadata;

/// Builds a deployable artifact. It does not publish, run tests or alter DNS.
Future<void> main(List<String> arguments) async {
  if (arguments.contains('--help')) {
    stdout.writeln(
      'Run from the repository root: dart run tool/build_web_release.dart\n'
      'Optional: --base-href=/subdirectory/\n'
      'The configured live URL determines the default base path; otherwise /.',
    );
    return;
  }
  try {
    if (!File('pubspec.yaml').existsSync() ||
        !File('tool/site.json').existsSync()) {
      throw const FormatException('Run this command from the repository root.');
    }
    if (arguments.length > 1 ||
        arguments.any((argument) => !argument.startsWith('--base-href='))) {
      throw const FormatException('Use --help for supported arguments.');
    }
    final config = jsonDecode(
      File('tool/site.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final site = metadata.liveSiteUrl(config);
    final baseHref = arguments.isEmpty
        ? site?.path ?? '/'
        : arguments.single.substring('--base-href='.length);
    // Restrict deployment paths to unambiguous URL-safe segments.
    if (!RegExp(r'^/(?:[A-Za-z0-9_-]+/)*$').hasMatch(baseHref)) {
      throw const FormatException(
        'Base href must be / or a path such as /portfolio/.',
      );
    }
    if (site != null && baseHref != site.path) {
      throw const FormatException(
        'Base href must match the path of the live URL in tool/site.json.',
      );
    }
    // Only write generated files after all deployment arguments are valid.
    // plannedUrl is editorial and never activates canonical metadata.
    metadata.main();
    if (site == null) {
      stdout.writeln(
        'No live domain configured: building without canonical URLs/sitemap.\n'
        'Planned domain (not activated): ${config['plannedUrl'] ?? 'not set'}',
      );
    }
    for (final args in [
      ['pub', 'get', '--enforce-lockfile'],
      ['analyze', '--no-pub'],
      [
        'build',
        'web',
        '--release',
        '--no-pub',
        '--no-web-resources-cdn',
        '--base-href=$baseHref',
      ],
    ]) {
      stdout.writeln('\nRunning flutter ${args.join(' ')}');
      final process = await Process.start(
        'flutter',
        args,
        mode: ProcessStartMode.inheritStdio,
        runInShell: Platform.isWindows,
      );
      final result = await process.exitCode;
      if (result != 0) {
        exitCode = result;
        stderr.writeln('Release stopped. Resolve the failure above and retry.');
        return;
      }
    }
    // Browser source maps are useful locally but unnecessary in public releases.
    for (final file in Directory(
      'build/web',
    ).listSync(recursive: true, followLinks: false)) {
      if (file is File && file.path.endsWith('.map')) file.deleteSync();
    }
    // Sanity-check required release outputs, not application behaviour.
    final requiredFiles = [
      'index.html',
      'main.dart.js',
      'flutter_bootstrap.js',
      'profile.html',
      'profile.css',
      'portfolio-metadata.js',
      'seo.js',
      'loading.js',
      '_headers',
      'robots.txt',
      '404.html',
      'manifest.json',
      'favicon.svg',
      'icons/ns-180.png',
      'icons/ns-192.png',
      'icons/ns-512.png',
      PortfolioData.resumeAssetPath,
      'canvaskit/canvaskit.wasm',
      if (site != null) 'sitemap.xml',
      for (final project in PortfolioData.projects)
        for (final screenshot in project.screenshots) 'assets/$screenshot',
    ];
    for (final path in requiredFiles) {
      final file = File('build/web/$path');
      if (!file.existsSync() || file.lengthSync() == 0) {
        throw FileSystemException('Missing or empty release file', file.path);
      }
    }
    final index = File('build/web/index.html').readAsStringSync();
    if (!index.contains('<base href="$baseHref">')) {
      throw const FormatException('Built base href does not match deployment.');
    }
    // A host serves 404.html at the missing URL, so its home link must be
    // rooted at the deployment base, not resolved against that missing path.
    final notFoundFile = File('build/web/404.html');
    final notFound = notFoundFile.readAsStringSync();
    const homeLink = 'id="portfolio-home" href="/"';
    if (!notFound.contains(homeLink)) {
      throw const FormatException('Missing home-link marker in 404.html.');
    }
    notFoundFile.writeAsStringSync(
      notFound.replaceFirst(homeLink, 'id="portfolio-home" href="$baseHref"'),
    );
    stdout.writeln(
      '\nRelease ready in build/web (base path: $baseHref).\n'
      'Configure your host using docs/deployment.md. Nothing was published.',
    );
  } on ProcessException catch (error) {
    stderr.writeln('Release command failed: $error');
    exitCode = 1;
  } on FileSystemException catch (error) {
    stderr.writeln(error);
    exitCode = 1;
  } on FormatException catch (error) {
    stderr.writeln(error.message);
    exitCode = 1;
  } on StateError catch (error) {
    stderr.writeln(error.message);
    exitCode = 1;
  }
}
