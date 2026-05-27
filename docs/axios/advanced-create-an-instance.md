[Skip to content](#VPContent)

[![](/words.svg)![](/words-light.svg)](/)

Main Navigation [Guide](/pages/getting-started/first-steps)[API](/pages/advanced/api-reference)[Sponsors](/pages/misc/sponsors)v1.x

English

[中文](/zh/pages/advanced/create-an-instance)

[Español](/es/pages/advanced/create-an-instance)

[Français](/fr/pages/advanced/create-an-instance)

English

[中文](/zh/pages/advanced/create-an-instance)

[Español](/es/pages/advanced/create-an-instance)

[Français](/fr/pages/advanced/create-an-instance)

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

# Creating an instance [​](#creating-an-instance)

`axios.create()` lets you create a pre-configured axios instance. The instance shares the same request and response API as the default `axios` object, but uses the config you provide as its baseline for every request. This is the recommended way to use axios in any application larger than a single file.

ts

```
import axios from "axios";

const instance = axios.create({
  baseURL: "https://api.example.com",
  timeout: 5000,
  headers: { "X-Custom-Header": "foobar" },
});
```

The `create` method accepts the full [Request Config](/pages/advanced/request-config) object. You can then use the instance just like the default axios object:

js

```
const response = await instance.get("/users/1");
```

## Why use an instance? [​](#why-use-an-instance)

### Per-service base URL [​](#per-service-base-url)

In most apps you talk to more than one API. Creating a separate instance per service avoids repeating the base URL on every call:

js

```
const githubApi = axios.create({ baseURL: "https://api.github.com" });
const internalApi = axios.create({ baseURL: "https://api.internal.example.com" });

const { data: repos } = await githubApi.get("/users/axios/repos");
const { data: users } = await internalApi.get("/users");
```

### Shared authentication headers [​](#shared-authentication-headers)

Attach an auth token to every request from one instance without touching others:

js

```
const authApi = axios.create({
  baseURL: "https://api.example.com",
  headers: {
    Authorization: `Bearer ${getToken()}`,
  },
});
```

### Per-service timeouts and retries [​](#per-service-timeouts-and-retries)

Different services have different reliability characteristics. Set a tight timeout for real-time services and a relaxed one for batch jobs:

js

```
const realtimeApi = axios.create({ baseURL: "https://realtime.example.com", timeout: 2000 });
const batchApi    = axios.create({ baseURL: "https://batch.example.com",    timeout: 60000 });
```

### Isolated interceptors [​](#isolated-interceptors)

Interceptors added to an instance only apply to that instance, keeping your concerns separate:

js

```
const loggingApi = axios.create({ baseURL: "https://api.example.com" });

loggingApi.interceptors.request.use((config) => {
  console.log(`→ ${config.method?.toUpperCase()} ${config.url}`);
  return config;
});
```

## Overriding defaults per request [​](#overriding-defaults-per-request)

Config passed at request time always overrides the instance defaults:

js

```
const api = axios.create({ timeout: 5000 });

// This specific request uses a 30-second timeout instead
await api.get("/slow-endpoint", { timeout: 30000 });
```

TIP

Instance defaults can also be changed after creation by writing to `instance.defaults`:

js

```
instance.defaults.headers.common["Authorization"] = `Bearer ${newToken}`;
```

Pager

[Previous pageRequest method aliases](/pages/advanced/request-method-aliases)

[Next pageRequest config](/pages/advanced/request-config)

axios is provided under MIT license

Copyright © 2015-present axios collective