/// Percent-encodes non-ASCII characters (e.g. Arabic) in a URL so that CDN
/// paths containing them are accepted. [Uri.encodeFull] leaves valid ASCII URI
/// characters (scheme, host, slashes, query params) untouched, so it is safe
/// to call on any URL whether or not it is already encoded.
String encodeUrl(String url) => Uri.encodeFull(url);
