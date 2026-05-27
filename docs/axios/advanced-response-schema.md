[Skip to content](#VPContent)

[![](/words.svg)![](/words-light.svg)](/)

Main Navigation [Guide](/pages/getting-started/first-steps)[API](/pages/advanced/api-reference)[Sponsors](/pages/misc/sponsors)v1.x

English

[中文](/zh/pages/advanced/response-schema)

[Español](/es/pages/advanced/response-schema)

[Français](/fr/pages/advanced/response-schema)

English

[中文](/zh/pages/advanced/response-schema)

[Español](/es/pages/advanced/response-schema)

[Français](/fr/pages/advanced/response-schema)

Appearance

Menu

Return to top

 Sidebar Navigation

## Getting Started

[First steps](/pages/getting-started/first-steps)

[Features](/pages/getting-started/features)

### Examples

[JavaScript](/pages/getting-started/examples/commonjs)

[TypeScript](/pages/getting-started/examples/typescript)

[Upgrade guide v0.x -> v1.x](/pages/getting-started/upgrade-guide)

## Advanced

[Public API](/pages/advanced/api-reference)

[Request method aliases](/pages/advanced/request-method-aliases)

[Creating an instance](/pages/advanced/create-an-instance)

[Request config](/pages/advanced/request-config)

[Adapters](/pages/advanced/adapters)

[Response schema](/pages/advanced/response-schema)

[Config defaults](/pages/advanced/config-defaults)

[Interceptors](/pages/advanced/interceptors)

[Error handling](/pages/advanced/error-handling)

[Cancellation](/pages/advanced/cancellation)

[Authentication](/pages/advanced/authentication)

[Retry & error recovery](/pages/advanced/retry)

[Testing](/pages/advanced/testing)

[x-www-form-urlencoded format](/pages/advanced/x-www-form-urlencoded-format)

[Multipart/form-data format](/pages/advanced/multipart-form-data-format)

[File posting](/pages/advanced/file-posting)

[HTML form processing 🔥](/pages/advanced/html-form-processing)

[Progress capturing 🔥](/pages/advanced/progress-capturing)

[Rate limiting 🔥](/pages/advanced/rate-limiting)

### Headers 🔥

[General usage](/pages/advanced/headers)

[Methods](/pages/advanced/header-methods)

[Fetch adapter 🔥](/pages/advanced/fetch-adapter)

[HTTP2 🔥](/pages/advanced/http2)

[Promises](/pages/advanced/promises)

[TypeScript](/pages/advanced/type-script)

## Miscellaneous

[SemVer](/pages/misc/semver)

[Security](/pages/misc/security)

On this page

# Response schema [​](#response-schema)

Every axios request resolves to a response object with the following shape. The schema is consistent across both browser and Node.js environments.

js

```
{
  // The response data provided by the server.
  // When using `transformResponse`, this will be the result of the last transform.
  data: {},

  // The HTTP status code from the server response (e.g. 200, 404, 500).
  status: 200,

  // The HTTP status message matching the status code (e.g. "OK", "Not Found").
  statusText: "OK",

  // The response headers sent by the server.
  // Header names are lower-cased. You can access them using bracket or dot notation.
  headers: {},

  // The axios config that was used for this request, including baseURL,
  // headers, timeout, params, and any other options you provided.
  config: {},

  // The underlying request object.
  // In Node.js: the last `http.ClientRequest` instance (after any redirects).
  // In the browser: the `XMLHttpRequest` instance.
  request: {},
}
```

## Accessing response fields [​](#accessing-response-fields)

In practice you will usually destructure just the parts you need:

js

```
const { data, status, headers } = await axios.get("/api/users/1");

console.log(status);          // 200
console.log(headers["content-type"]); // "application/json; charset=utf-8"
console.log(data);            // { id: 1, name: "Jay", email: "jay@example.com" }
```

## Checking the status code [​](#checking-the-status-code)

axios resolves the promise for any 2xx response and rejects for anything outside that range by default. You can customise this with the `validateStatus` config option:

js

```
const response = await axios.get("/api/resource", {
  validateStatus: (status) => status < 500, // resolve for anything below 500
});
```

## Accessing response headers [​](#accessing-response-headers)

All response header names are lower-cased, regardless of how the server sent them:

js

```
const response = await axios.get("/api/resource");

// These are equivalent
const contentType = response.headers["content-type"];
const contentType2 = response.headers.get("content-type");
```

Pager

[Previous pageAdapters](/pages/advanced/adapters)

[Next pageConfig defaults](/pages/advanced/config-defaults)

axios is provided under MIT license

Copyright © 2015-present axios collective