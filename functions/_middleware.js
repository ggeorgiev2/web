// Sends www.meritometrics.com to the bare domain, keeping the path and the query.
// Hosts ending in .pages.dev get X-Robots-Tag: noindex so they are not indexed as duplicates.
export async function onRequest({ request, next }) {
  const url = new URL(request.url);
  if (url.hostname === "www.meritometrics.com") {
    url.hostname = "meritometrics.com";
    return Response.redirect(url.toString(), 301);
  }
  const response = await next();
  if (url.hostname.endsWith(".pages.dev")) {
    const headers = new Headers(response.headers);
    headers.set("X-Robots-Tag", "noindex");
    return new Response(response.body, {
      status: response.status,
      statusText: response.statusText,
      headers,
    });
  }
  return response;
}
