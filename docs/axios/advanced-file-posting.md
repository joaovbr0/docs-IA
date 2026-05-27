[Skip to content](#VPContent)

[![](/words.svg)![](/words-light.svg)](/)

Main Navigation [Guide](/pages/getting-started/first-steps)[API](/pages/advanced/api-reference)[Sponsors](/pages/misc/sponsors)v1.x

English

[中文](/zh/pages/advanced/file-posting)

[Español](/es/pages/advanced/file-posting)

[Français](/fr/pages/advanced/file-posting)

English

[中文](/zh/pages/advanced/file-posting)

[Español](/es/pages/advanced/file-posting)

[Français](/fr/pages/advanced/file-posting)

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

# File posting [​](#file-posting)

axios makes file uploads straightforward. Use `postForm` or `FormData` when you need `multipart/form-data` uploads.

## Single file (browser) [​](#single-file-browser)

Pass a `File` object directly as a field value — axios will detect it and use the correct content type automatically:

js

```
await axios.postForm("https://httpbin.org/post", {
  description: "My profile photo",
  file: document.querySelector("#fileInput").files[0],
});
```

## Multiple files (browser) [​](#multiple-files-browser)

Pass a `FileList` to upload all selected files at once. They will all be sent under the same field name (`files[]`):

js

```
await axios.postForm(
  "https://httpbin.org/post",
  document.querySelector("#fileInput").files
);
```

You can also pass the `FileList` (or array of `File` objects) explicitly under a custom field name by appending `[]` to the key:

js

```
await axios.postForm("https://httpbin.org/post", {
  "files[]": document.querySelector("#fileInput").files,
});
```

To use distinct field names for each file, build a `FormData` object manually:

js

```
const formData = new FormData();
formData.append("avatar", avatarFile);
formData.append("cover", coverFile);

await axios.post("https://httpbin.org/post", formData);
```

## Tracking upload progress (browser) [​](#tracking-upload-progress-browser)

Use the `onUploadProgress` callback to show a progress bar or percentage to your users:

js

```
await axios.postForm("https://httpbin.org/post", {
  file: document.querySelector("#fileInput").files[0],
}, {
  onUploadProgress: (progressEvent) => {
    const percent = Math.round(
      (progressEvent.loaded * 100) / progressEvent.total
    );
    console.log(`Upload progress: ${percent}%`);
  },
});
```

See [Progress capturing](/pages/advanced/progress-capturing) for the full list of fields available on the progress event.

## Files in Node.js [​](#files-in-node-js)

In Node.js, use `fs.createReadStream` to upload a file from the filesystem without loading it entirely into memory:

js

```
import fs from "fs";
import FormData from "form-data";
import axios from "axios";

const form = new FormData();
form.append("file", fs.createReadStream("/path/to/file.jpg"));
form.append("description", "My uploaded file");

await axios.post("https://httpbin.org/post", form);
```

TIP

The `form-data` npm package is required in Node.js environments to create `FormData` objects. In modern Node.js (v18+), the global `FormData` is available natively.

## Uploading a Buffer (Node.js) [​](#uploading-a-buffer-node-js)

You can also upload an in-memory `Buffer` directly:

js

```
const buffer = Buffer.from("Hello, world!");

const form = new FormData();
form.append("file", buffer, {
  filename: "hello.txt",
  contentType: "text/plain",
  knownLength: buffer.length,
});

await axios.post("https://httpbin.org/post", form);
```

WARNING

Capturing `FormData` upload progress is not currently supported in Node.js environments.

DANGER

When uploading a readable stream in Node.js, set `maxRedirects: 0` to prevent the `follow-redirects` package from buffering the entire stream in RAM.

Pager

[Previous pageMultipart/form-data format](/pages/advanced/multipart-form-data-format)

[Next pageHTML form processing 🔥](/pages/advanced/html-form-processing)

axios is provided under MIT license

Copyright © 2015-present axios collective