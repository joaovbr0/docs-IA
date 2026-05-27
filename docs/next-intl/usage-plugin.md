[Skip to content](#reach-skip-nav)

[Docs](/docs/getting-started)[LearnNew!](https://learn.next-intl.dev)[Examples](/examples)[Blog](/blog)

Search[GitHubGitHub](https://github.com/amannn/next-intl)

Search

* [Getting started](/docs/getting-started)

  + [App Router](/docs/getting-started/app-router)
  + [Pages Router](/docs/getting-started/pages-router)
* [Usage guide](/docs/usage)

  + [Translations](/docs/usage/translations)
  + [Numbers](/docs/usage/numbers)
  + [Dates and times](/docs/usage/dates-times)
  + [Lists](/docs/usage/lists)
  + [Display names](/docs/usage/display-name)
  + [Request configuration](/docs/usage/configuration)
  + [useExtracted](/docs/usage/extraction)
  + [Next.js plugin](/docs/usage/plugin)
* [Routing](/docs/routing)

  + [Setup](/docs/routing/setup)
  + [Configuration](/docs/routing/configuration)
  + [Proxy / middleware](/docs/routing/middleware)
  + [Navigation](/docs/routing/navigation)
* [Environments](/docs/environments)

  + [Server & Client Components](/docs/environments/server-client-components)
  + [Server Actions, Metadata & Route Handlers](/docs/environments/actions-metadata-route-handlers)
  + [Error files (e.g. not-found)](/docs/environments/error-files)
  + [Testing](/docs/environments/testing)
  + [Core library](/docs/environments/core-library)
  + [Runtime requirements](/docs/environments/runtime-requirements)
* [Workflows & integrations](/docs/workflows)

  + [TypeScript augmentation](/docs/workflows/typescript)
  + [Localization management with Crowdin](/docs/workflows/localization-management)
  + [VSCode integration](/docs/workflows/vscode-integration)
  + [Storybook](/docs/workflows/storybook)
  + [Validating messages](/docs/workflows/messages)
* [Design principles](/docs/design-principles)

[Presented by

Crowdin logo](https://crowdin.com/?utm_source=next-intl.dev&utm_medium=referral&utm_campaign=next-intl.dev&utm_term=next-intl.dev)

Light

On This Page

* [`requestConfig`](#request-config)
* [`experimental`](#experimental)
* [`createMessagesDeclaration`](#create-messages-declaration)
* [`srcPath`](#src-path)
* [`extract`](#extract)
* [`extract.path`](#extract-path)
* [`messages`](#messages)
* [`messages.path`](#messages-path)
* [`messages.locales`](#messages-locales)
* [`messages.sourceLocale`](#messages-source-locale)
* [`messages.format`](#messages-format)
* [JSON format](#formats-json)
* [PO format](#formats-po)
* [Custom format](#formats-custom)
* [`messages.precompile`](#messages-precompile)

[Edit this page](https://github.com/amannn/next-intl/blob/main/docs/src/pages/docs/usage/plugin.mdx)

[Docs](/docs/getting-started "Docs")[Usage guide](/docs/usage "Usage guide")Next.js plugin

# Next.js plugin (`createNextIntlPlugin`)

When setting up `next-intl` for the [App Router](/docs/getting-started/app-router), you’ll add `next-intl/plugin` to your Next.js config.

At the minimum, it will look like this:

next.config.ts

```
import {NextConfig} from 'next';
import createNextIntlPlugin from 'next-intl/plugin';

const nextConfig: NextConfig = {};

const withNextIntl = createNextIntlPlugin();
export default withNextIntl(nextConfig);
```

For customization, you can provide options to the plugin.

## `requestConfig`

By default, `next-intl` will look for a file called [`i18n/request.ts`](/docs/usage/configuration#server-client-components) which returns request-specific configuration. This file is searched for both in the `src` folder as well as in the project root with the extensions `.ts`, `.tsx`, `.js` and `.jsx`.

If you prefer to move this file somewhere else, you can provide a path to the plugin:

next.config.ts

```
const withNextIntl = createNextIntlPlugin(
  // Specify a custom path here
  './somewhere/else/request.ts'
);
```

Or if you’re combining this with other options, you can use the `requestConfig` option:

next.config.ts

```
const withNextIntl = createNextIntlPlugin({
  requestConfig: './somewhere/else/request.ts'
});
```

## `experimental`

For early adopters, the Next.js plugin provides various experimental options that let you try out new features before they’re released as stable.

### `createMessagesDeclaration`

To enable [type-safe message arguments](/docs/workflows/typescript#messages-arguments), you can point the `createMessagesDeclaration` option to a sample messages file in order to create a strict declaration file for it.

next.config.ts

```
const withNextIntl = createNextIntlPlugin({
  experimental: {
    // Provide the path to the messages that you're using in `AppConfig`
    createMessagesDeclaration: './messages/en.json'
  }
  // ...
});
```

See [TypeScript augmentation](/docs/workflows/typescript) to learn more about this.

**Note:** This is not necessary when using [`useExtracted`](/docs/usage/extraction).

### `srcPath`

Relative path(s) to your app source code that uses `next-intl`

```
// Using a `src` folder
srcPath: './src',
```

```
// Not using a `src` folder
srcPath: './',
```

```
// Monorepo with multiple packages
srcPath: ['./src', '../ui'],
```

```
// External dependency on a package
srcPath: ['./src', './node_modules/@acme/components'],
```

This is required when [`extract`](#extract) is enabled.

### `extract`

This enables the usage of [`useExtracted`](/docs/usage/extraction) to automatically extract messages from source files.

```
const withNextIntl = createNextIntlPlugin({
  experimental: {
    extract: true
    // ...
  }
});
```

**Note:** The `extract` option should be used together with [`messages`](#messages) and [`srcPath`](#src-path).

#### `extract.path`

Defines the directory where extracted messages should be written to (defaults to [`messages.path`](#messages-path)):

```
extract: {
  path: './messages'
},
```

It’s only required to configure this property when [`messages.path`](#messages-path) is an array.

See also: [Monorepos and external packages](/docs/usage/extraction#monorepos-external-packages).

### `messages`

This defines where messages for locales are stored and how they’re loaded.

```
const withNextIntl = createNextIntlPlugin({
  experimental: {
    messages: {
      path: './messages',
      format: 'json',

      // Optional
      precompile: true
    }
  }
});
```

Configuring `experimental.messages` sets up a Turbo- or Webpack loader that allows messages to be imported as plain JavaScript objects (see [`messages.format`](#messages-format)).

#### `messages.path`

Relative path to the directory containing messages:

```
// Load and transform messages from here
path: './messages',
```

If you’re loading messages from external packages, you can include multiple paths:

```
// Multiple directories with messages
path: ['./messages', '../packages/ui/messages'],
```

See also: [Monorepos and external packages](/docs/usage/extraction#monorepos-external-packages)

#### `messages.locales`

Defines which locales you translate between in your [`messages.path`](#messages-path).

When using [`useExtracted`](/docs/usage/extraction), this defines which messages are kept in sync when changes to your [`messages.sourceLocale`](#messages-source-locale) are detected (e.g. `en.json`, `de.json`, …).

You can either automatically detect all locales within `path`:

```
// Detect available locales in `path`
locales: 'infer',
```

… specify them explicitly (e.g. to use a subset):

```
// Extract to these locales
locales: ['en', 'de', 'fr'],
```

… or pass an empty array to not extract any messages:

```
// Don't extract any messages
locales: [],
```

In the latter case, you can run extraction manually via [`unstable_extractMessages`](/docs/usage/extraction#manual).

#### `messages.sourceLocale`

Your primary locale, which might be used to define messages in source code when using [`useExtracted`](/docs/usage/extraction).

```
// Source messages will be extracted here
sourceLocale: 'en',
```

#### `messages.format`

Defines how your catalogs are stored (e.g. `'json'`, `'po'`, or a custom format).

##### JSON format

When using this option, your messages might look like this:

```
{
  "greeting": "Hello"
}
```

… or in case of [`useExtracted`](/docs/usage/extraction), with an auto-generated key:

```
{
  "NhX4DJ": "Hello"
}
```

For local editing of JSON messages, you can use e.g. a [VSCode integration](/docs/workflows/vscode-integration) like i18n Ally.

Note that JSON files can only hold pairs of keys and values. To provide more context about a message like file references and descriptions, you can use [PO files](#formats-po) or create a [custom format](#formats-custom) to store additional metadata.

##### PO format

When using this option, your messages will look like this:

```
#. Advance to the next slide
#: src/components/Carousel.tsx
msgid "carousel.next"
msgstr "Right"
```

… or in case of [`useExtracted`](/docs/usage/extraction), with an auto-generated key:

```
#. Advance to the next slide
#: src/components/Carousel.tsx
msgid "5VpL9Z"
msgstr "Right"
```

Besides the message key and the label itself, this format also supports optional descriptions and file references for modules that consume this message.

For local editing of .po files, you can use e.g. a tool like [Poedit](https://poedit.net/).

**Note:** The default PO format emits path-only references (no line numbers) to avoid noisy diffs. If you’d like to store line numbers as well, you can create a [custom format](#formats-custom) that emits this format.

##### Custom format

To configure a custom format, you need to specify a codec along with an extension.

The codec can be created via `defineCodec` from `next-intl/extractor`:

./CustomCodec.ts

```
import {defineCodec} from 'next-intl/extractor';

export default defineCodec(() => ({
  decode(content, context) {
    // ...
  },

  encode(messages, context) {
    // ...
  },

  toJSONString(content, context) {
    // ...
  }
}));
```

Then, reference it in your configuration along with an `extension`:

next.config.ts

```
const withNextIntl = createNextIntlPlugin({
  experimental: {
    messages: {
      format: {
        codec: './CustomCodec.ts',
        extension: '.json'
      }
      // ...
    }
  }
});
```

See also the built-in [`codecs`](https://github.com/amannn/next-intl/tree/main/packages/next-intl/src/extractor/format/codecs) for inspiration, as well as the supplied types and JSDoc reference.

💡

Node.js supports native TypeScript execution like it’s needed for the example above, starting with v22.18. If you’re on an older version, you should define your codec as a JavaScript file.

#### `messages.precompile`

As a performance optimization, you can achieve smaller bundles and faster message formatting at runtime by precompiling messages ahead of time during the build:

```
const withNextIntl = createNextIntlPlugin({
  experimental: {
    messages: {
      path: './messages',
      format: 'json',
      precompile: true
    }
    // ...
  }
});
```

Based on the provided options, message will now be precompiled when imported into your app:

```
// ✅ Will be pre-processed by a Turbo- or Webpack loader
const messages = (await import(`../../messages/en.json`)).default;
```

See also: [Ahead-of-time compilation with `next-intl`](/blog/precompilation)

**Note:** `t.raw` is not supported with precompiled messages (see [tradeoffs](https://github.com/amannn/next-intl/blob/main/rfcs/002-icu-message-precompilation.md#tradeoffs))

How can I manually precompile messages?

For cases where you don’t `import` messages into your app (e.g. when fetching them at runtime), you can manually precompile them using `icu-minify/compile`:

i18n/request.ts

```
import compile from 'icu-minify/compile';
import {getRequestConfig} from 'next-intl/server';

type Messages = Record<string, unknown>;

function compileMessages(messages: Messages): Messages {
  return Object.fromEntries(
    Object.entries(messages).map(([key, value]) => {
      if (value && typeof value === 'object') {
        return [key, compileMessages(value as Messages)];
      }

      if (typeof value === 'string') {
        return [key, compile(value)];
      }

      throw new Error(`Unexpected message: ${typeof value}`);
    })
  );
}

export default getRequestConfig(async () => {
  const response = await fetch('https://cdn.example.com/messages/en.json');
  const messages = (await response.json()) as Messages;
  const compiled = compileMessages(messages);

  return {
    messages: compiled
    // ...
  };
});
```

If you do this, be sure to use the same version of `icu-minify` as the one that your `next-intl` version depends on to ensure compatibility.

[useExtracted](/docs/usage/extraction "useExtracted")[Routing](/docs/routing "Routing")

[Docs](/docs) · [Learn](https://learn.next-intl.dev) · [Examples](/examples) · [Blog](/blog) · v3v4

[X](https://x.com/jamannnnnn) · [Bluesky](https://bsky.app/profile/amann.work) · [GitHub](https://github.com/amannn/next-intl) · [Hosted onVercel](https://vercel.com?utm_source=next-intl&utm_campaign=oss)