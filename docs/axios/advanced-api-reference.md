[Skip to content](#VPContent)

[![](/words.svg)![](/words-light.svg)](/)

Main Navigation [Guide](/pages/getting-started/first-steps)[API](/pages/advanced/api-reference)[Sponsors](/pages/misc/sponsors)v1.x

English

[中文](/zh/pages/advanced/api-reference)

[Español](/es/pages/advanced/api-reference)

[Français](/fr/pages/advanced/api-reference)

English

[中文](/zh/pages/advanced/api-reference)

[Español](/es/pages/advanced/api-reference)

[Français](/fr/pages/advanced/api-reference)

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

# API reference [​](#api-reference)

Below is a list of all the available functions and classes in the axios package. These functions may be used and imported in your project. All of these functions and classes are protected by our renewed promise to follow semantic versioning. This means that you can rely on these functions and classes to remain stable and unchanged in future releases unless a major version change is made.

## Instance [​](#instance)

The `axios` instance is the main object that you will use to make HTTP requests. It is a factory function that creates a new instance of the `Axios` class. The `axios` instance has a number of methods that you can use to make HTTP requests. These methods are documented in the [Request aliases section](/pages/advanced/request-method-aliases) of the documentation.

## Classes [​](#classes)

### `Axios` [​](#axios)

The `Axios` class is the main class that you will use to make HTTP requests. It is a factory function that creates a new instance of the `Axios` class. The `Axios` class has a number of methods that you can use to make HTTP requests. These methods are documented in the [Request aliases section](/pages/advanced/request-method-aliases) of the documentation.

#### `constructor` [​](#constructor)

Creates a new instance of the `Axios` class. The constructor takes an optional configuration object as an argument.

ts

```
constructor(instanceConfig?: AxiosRequestConfig);
```

#### `request` [​](#request)

Handles request invocation and response resolution. This is the main method that you will use to make HTTP requests. It takes a configuration object as an argument and returns a promise that resolves to the response object.

ts

```
request(configOrUrl: string | AxiosRequestConfig<D>, config: AxiosRequestConfig<D>): Promise<AxiosResponse<T>>;
```

### `CancelToken` Deprecated in favour of AbortController [​](#canceltoken)

The `CancelToken` class was based on the `tc39/proposal-cancelable-promises` proposal. It was used to create a token that could be used to cancel an HTTP request. The `CancelToken` class is now deprecated in favour of the `AbortController` API.

As of version 0.22.0, the `CancelToken` class is deprecated and will be removed in a future release. It is recommended that you use the `AbortController` API instead.

The class is exported mainly for backwards compatibility and will be removed in a future release. We also strongly discourage its use in new projects, we therefore are not documenting the API as use is discouraged.

## Functions [​](#functions)

### `AxiosError` [​](#axioserror)

The `AxiosError` class is an error class that is thrown when an HTTP request fails. It extends the `Error` class and adds additional properties to the error object.

#### `constructor` [​](#constructor-1)

Creates a new instance of the `AxiosError` class. The constructor takes an optional message, code, config, request, and response as arguments.

ts

```
constructor(message?: string, code?: string, config?: InternalAxiosRequestConfig<D>, request?: any, response?: AxiosResponse<T, D>);
```

#### `properties` [​](#properties)

The `AxiosError` class provides the following properties:

ts

```
// Config instance.
config?: InternalAxiosRequestConfig<D>;

// Error code.
code?: string;

// Request instance.
request?: any;

// Response instance.
response?: AxiosResponse<T, D>;

// Boolean indicating if the error is an `AxiosError`.
isAxiosError: boolean;

// Error status code.
status?: number;

// Helper method to convert the error to a JSON object.
toJSON: () => object;

// Error cause.
cause?: Error;
```

### `AxiosHeaders` [​](#axiosheaders)

The `AxiosHeaders` class is a utility class that is used to manage HTTP headers. It provides methods for manipulating headers, such as adding, removing, and getting headers.

Only the main methods are documented here. For a full list of methods, please refer to the type declaration file.

#### `constructor` [​](#constructor-2)

Creates a new instance of the `AxiosHeaders` class. The constructor takes an optional headers object as an argument.

ts

```
constructor(headers?: RawAxiosHeaders | AxiosHeaders | string);
```

#### `set` [​](#set)

Adds a header to the headers object.

ts

```
set(headerName?: string, value?: AxiosHeaderValue, rewrite?: boolean | AxiosHeaderMatcher): AxiosHeaders;
set(headers?: RawAxiosHeaders | AxiosHeaders | string, rewrite?: boolean): AxiosHeaders;
```

#### `get` [​](#get)

Gets a header from the headers object.

ts

```
get(headerName: string, parser: RegExp): RegExpExecArray | null;
get(headerName: string, matcher?: true | AxiosHeaderParser): AxiosHeaderValue;
```

#### `has` [​](#has)

Checks if a header exists in the headers object.

ts

```
has(header: string, matcher?: AxiosHeaderMatcher): boolean;
```

#### `delete` [​](#delete)

Removes a header from the headers object.

ts

```
delete(header: string | string[], matcher?: AxiosHeaderMatcher): boolean;
```

#### `clear` [​](#clear)

Removes all headers from the headers object.

ts

```
clear(matcher?: AxiosHeaderMatcher): boolean;
```

#### `normalize` [​](#normalize)

Normalizes the headers object.

ts

```
normalize(format: boolean): AxiosHeaders;
```

#### `concat` [​](#concat)

Concatenates headers objects.

ts

```
concat(...targets: Array<AxiosHeaders | RawAxiosHeaders | string | undefined | null>): AxiosHeaders;
```

#### `toJSON` [​](#tojson)

Converts the headers object to a JSON object.

ts

```
toJSON(asStrings?: boolean): RawAxiosHeaders;
```

### `CanceledError` Extended AxiosError [​](#cancelederror)

The `CanceledError` class is an error class that is thrown when an HTTP request is canceled. It extends the `AxiosError` class.

### `Cancel` Alias for CanceledError [​](#cancel)

The `Cancel` class is an alias for the `CanceledError` class. It is exported for backwards compatibility and will be removed in a future release.

### `isCancel` [​](#iscancel)

A function that checks if an error is a `CanceledError`. Useful for distinguishing intentional cancellations from unexpected errors.

ts

```
isCancel(value: any): boolean;
```

js

```
import axios from "axios";

const controller = new AbortController();

axios.get("/api/data", { signal: controller.signal }).catch((error) => {
  if (axios.isCancel(error)) {
    console.log("Request was cancelled:", error.message);
  } else {
    console.error("Unexpected error:", error);
  }
});

controller.abort("User navigated away");
```

### `isAxiosError` [​](#isaxioserror)

A function that checks if an error is an `AxiosError`. Use this in `catch` blocks to safely access axios-specific error properties like `error.response` and `error.config`.

ts

```
isAxiosError(value: any): value is AxiosError;
```

js

```
import axios from "axios";

try {
  await axios.get("/api/resource");
} catch (error) {
  if (axios.isAxiosError(error)) {
    // error.response, error.config, error.code are all available
    console.error("HTTP error", error.response?.status, error.message);
  } else {
    // A non-axios error (e.g. a programming mistake)
    throw error;
  }
}
```

### `all` Deprecated in favour of Promise.all [​](#all)

The `all` function is a utility function that takes an array of promises and returns a single promise that resolves when all of the promises in the array have resolved. The `all` function is now deprecated in favour of the `Promise.all` method. It is recommended that you use the `Promise.all` method instead.

As of version 0.22.0, the `all` function is deprecated and will be removed in a future release. It is recommended that you use the `Promise.all` method instead.

### `spread` [​](#spread)

The `spread` function is a utility function that can be used to spread an array of arguments into a function call. This is useful when you have an array of arguments that you want to pass to a function that takes multiple arguments.

ts

```
spread<T, R>(callback: (...args: T[]) => R): (array: T[]) => R;
```

### `toFormData` [​](#toformdata)

Converts a plain JavaScript object (or a nested one) to a `FormData` instance. Useful when you want to programmatically build multipart form data from an object.

ts

```
toFormData(sourceObj: object, formData?: FormData, options?: FormSerializerOptions): FormData;
```

js

```
import { toFormData } from "axios";

const data = { name: "Jay", avatar: fileBlob };
const form = toFormData(data);
// form is now a FormData instance ready to post
await axios.post("/api/users", form);
```

### `formToJSON` [​](#formtojson)

Converts a `FormData` instance back to a plain JavaScript object. Useful for reading form data in a structured format.

ts

```
formToJSON(form: FormData): object;
```

js

```
import { formToJSON } from "axios";

const form = new FormData();
form.append("name", "Jay");
form.append("role", "admin");

const obj = formToJSON(form);
console.log(obj); // { name: "Jay", role: "admin" }
```

### `getAdapter` [​](#getadapter)

Resolves and returns an adapter function by name or by passing an array of candidate names. axios uses this internally to select the best available adapter for the current environment.

ts

```
getAdapter(adapters: string | string[]): AxiosAdapter;
```

js

```
import { getAdapter } from "axios";

// Get the fetch adapter explicitly
const fetchAdapter = getAdapter("fetch");

// Get the best available adapter from a priority list
const adapter = getAdapter(["fetch", "xhr", "http"]);
```

### `mergeConfig` [​](#mergeconfig)

Merges two axios config objects together, applying the same deep-merge strategy that axios uses internally when combining defaults with per-request options. Later values take precedence.

ts

```
mergeConfig<T>(config1: AxiosRequestConfig<T>, config2: AxiosRequestConfig<T>): AxiosRequestConfig<T>;
```

js

```
import { mergeConfig } from "axios";

const base = { baseURL: "https://api.example.com", timeout: 5000 };
const override = { timeout: 10000, headers: { "X-Custom": "value" } };

const merged = mergeConfig(base, override);
// { baseURL: "https://api.example.com", timeout: 10000, headers: { "X-Custom": "value" } }
```

## Constants [​](#constants)

### `HttpStatusCode` [​](#httpstatuscode)

An object that contains a list of HTTP status codes as named constants. Use this to write readable conditionals instead of bare numbers.

js

```
import axios, { HttpStatusCode } from "axios";

try {
  const response = await axios.get("/api/resource");
} catch (error) {
  if (axios.isAxiosError(error)) {
    if (error.response?.status === HttpStatusCode.NotFound) {
      console.error("Resource not found");
    } else if (error.response?.status === HttpStatusCode.Unauthorized) {
      console.error("Authentication required");
    }
  }
}
```

## Miscellaneous [​](#miscellaneous)

### `VERSION` [​](#version)

The current version of the `axios` package. This is a string that represents the version number of the package. It is updated with each release of the package.

Pager

[Previous pageUpgrade guide v0.x -> v1.x](/pages/getting-started/upgrade-guide)

[Next pageRequest method aliases](/pages/advanced/request-method-aliases)

axios is provided under MIT license

Copyright © 2015-present axios collective