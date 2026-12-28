// Runs on CloudFront for each request, before the cache and S3.
// Maps a page address to the file that holds it:
//   /about/      -> /about/index.html
//   /about       -> /about/index.html
//   /favicon.svg -> unchanged
function handler(event) {
  var request = event.request;
  var lastSegment = request.uri.split('/').pop();

  if (lastSegment === '') {
    request.uri += 'index.html';
  } else if (!lastSegment.includes('.')) {
    request.uri += '/index.html';
  }

  return request;
}
