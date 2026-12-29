// Sends www.meritometrics.com to the bare domain, keeping the path and the query.
export async function onRequest({ request, next }) {
  const url = new URL(request.url);
  if (url.hostname === "www.meritometrics.com") {
    url.hostname = "meritometrics.com";
    return Response.redirect(url.toString(), 301);
  }
  return next();
}
