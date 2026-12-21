const http = require("http");
const lodash = require("lodash");

const server = http.createServer((request, response) => {
  response.writeHead(200, { "Content-Type": "text/plain" });
  response.end(lodash.upperFirst("secure ci/cd pipeline"));
});

const port = process.env.PORT || 3000;
server.listen(port);
