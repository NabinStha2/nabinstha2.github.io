import 'dart:js_interop';

@JS('document.baseURI')
external JSString get _documentBaseUri;

/// Resolves assets against the deployed base, even on a nested project route.
Uri get deploymentBaseUri => Uri.parse(_documentBaseUri.toDart);
