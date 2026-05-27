[Skip to content](#VPContent)

[![](/words.svg)![](/words-light.svg)](/)

Main Navigation [Guide](/pages/getting-started/first-steps)[API](/pages/advanced/api-reference)[Sponsors](/pages/misc/sponsors)v1.x

English

[中文](/zh/pages/advanced/html-form-processing)

[Español](/es/pages/advanced/html-form-processing)

[Français](/fr/pages/advanced/html-form-processing)

English

[中文](/zh/pages/advanced/html-form-processing)

[Español](/es/pages/advanced/html-form-processing)

[Français](/fr/pages/advanced/html-form-processing)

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

# HTML form posting (browser) New [​](#html-form-posting-browser)

You can also post a form directly from a HTML form element. This is useful when you have a form in your page and you want to submit it without any JavaScript code.

js

```
await axios.postForm('https://httpbin.org/post', document.querySelector('#htmlForm'));
```

`FormData` and `HTMLForm` objects can also be posted as `JSON` by explicitly setting the `Content-Type` header to `application/json`:

js

```
await axios.post('https://httpbin.org/post', document.querySelector('#htmlForm'), {
  headers: {
    'Content-Type': 'application/json',
  },
});
```

An example of a form that is valid and can be submitted by the above code is:

html

```
<form id="htmlForm">
  <input type="text" name="foo" value="1" />
  <input type="text" name="deep.prop" value="2" />
  <input type="text" name="deep prop spaced" value="3" />
  <input type="text" name="baz" value="4" />
  <input type="text" name="baz" value="5" />

  <select name="user.age">
    <option value="value1">Value 1</option>
    <option value="value2" selected>Value 2</option>
    <option value="value3">Value 3</option>
  </select>

  <input type="submit" value="Save" />
</form>
```

The above form will be submitted as:

json

```
{
  "foo": "1",
  "deep": {
    "prop": {
      "spaced": "3"
    }
  },
  "baz": ["4", "5"],
  "user": {
    "age": "value2"
  }
}
```

Path collisions overwrite earlier values

Field names are parsed into property paths by splitting on `.`, brackets, or whitespace. Two inputs whose paths overlap will collide: in the example above, `deep.prop` parses to `["deep", "prop"]` and `deep prop spaced` parses to `["deep", "prop", "spaced"]`, so the deeper assignment replaces `deep.prop = "2"` with the nested object `{ spaced: "3" }`. Pick non-overlapping field names if you need both values.

WARNING

Sending Blobs/Files as JSON (base64) is not currently supported.

Pager

[Previous pageFile posting](/pages/advanced/file-posting)

[Next pageProgress capturing 🔥](/pages/advanced/progress-capturing)

axios is provided under MIT license

Copyright © 2015-present axios collective