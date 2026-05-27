[Skip to content](#VPContent)

[![](/words.svg)![](/words-light.svg)](/)

Main Navigation [Guide](/pages/getting-started/first-steps)[API](/pages/advanced/api-reference)[Sponsors](/pages/misc/sponsors)v1.x

English

[中文](/zh/pages/getting-started/first-steps)

[Español](/es/pages/getting-started/first-steps)

[Français](/fr/pages/getting-started/first-steps)

English

[中文](/zh/pages/getting-started/first-steps)

[Español](/es/pages/getting-started/first-steps)

[Français](/fr/pages/getting-started/first-steps)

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

# First steps [​](#first-steps)

Welcome to the axios documentation! This guide will help you get started with axios and make your first API request. If you're new to axios, we recommend starting here.

## Installing [​](#installing)

You can use axios in your project in a few different ways. The most common way is to install it from npm and include it in your project. But we also support jsDelivr, unpkg, and more.

#### Using npm [​](#using-npm)

bash

```
npm install axios
```

#### Using pnpm [​](#using-pnpm)

bash

```
pnpm install axios
```

#### Using yarn [​](#using-yarn)

bash

```
yarn add axios
```

#### Using bun [​](#using-bun)

bash

```
bun add axios
```

#### Using deno [​](#using-deno)

bash

```
deno install npm:axios
```

#### Using jsDelivr [​](#using-jsdelivr)

When using jsDelivr we recommend using the minified version as well as pinning the version number to avoid unexpected changes. If you would like to use the latest version you can do so by dropping the version number. This is strongly discouraged for production use as it can lead to unexpected changes in your application.

html

```
<script src="https://cdn.jsdelivr.net/npm/axios@<x.x.x>/dist/axios.min.js"></script>
```

#### Using unpkg [​](#using-unpkg)

When using unpkg we recommend using the minified version as well as pinning the version number to avoid unexpected changes. If you would like to use the latest version you can do so by dropping the version number. This is strongly discouraged for production use as it can lead to unexpected changes in your application.

html

```
<script src="https://unpkg.com/axios@<x.x.x>/dist/axios.min.js"></script>
```

## Importing axios [​](#importing-axios)

Once installed, you can import the library using either `import` or `require`:

js

```
import axios, { isCancel, AxiosError } from "axios";
```

You can also use the default export, since the named export is just a re-export from the axios factory:

js

```
import axios from "axios";

console.log(axios.isCancel("something"));
```

If you use `require` for importing, **only the default export is available**:

js

```
const axios = require("axios");

console.log(axios.isCancel("something"));
```

For some bundlers and ES6 linters you may need:

js

```
import { default as axios } from "axios";
```

For custom or legacy environments where module resolution misbehaves, you can import the prebuilt bundle directly:

js

```
const axios = require("axios/dist/browser/axios.cjs"); // browser CommonJS bundle (ES2017)
// const axios = require("axios/dist/node/axios.cjs"); // node CommonJS bundle (ES2017)
```

## Making your first request [​](#making-your-first-request)

An axios request can be made in as few as two lines of code. Making your first request with axios is very simple. You can make a request to any API by providing the URL and method. For example, to make a GET request to the JSONPlaceholder API, you can use the following code:

js

```
import axios from "axios";

const response = await axios.get(
  "https://jsonplaceholder.typicode.com/posts/1"
);

console.log(response.data);
```

axios provides a simple API for making requests. You can use the `axios.get` method to make a GET request, the `axios.post` method to make a POST request, and so on. You can also use the `axios.request` method to make a request with any method.

Set a timeout in production

Without a `timeout`, a stalled request can hang indefinitely. Pass one via the request config:

js

```
const response = await axios.get("https://example.com/data", {
  timeout: 5000, // 5 seconds
});
```

See [`timeout` in the request config](/pages/advanced/request-config#timeout) and [Error handling](/pages/advanced/error-handling) for the matching `ECONNABORTED` / `ETIMEDOUT` codes.

## Next steps [​](#next-steps)

Now that you've made your first request with axios, you're ready to start exploring the rest of the axios documentation. You can learn more about making requests, handling responses, and using axios in your projects. Check out the rest of the documentation to learn more.

Pager

[Next pageFeatures](/pages/getting-started/features)

axios is provided under MIT license

Copyright © 2015-present axios collective