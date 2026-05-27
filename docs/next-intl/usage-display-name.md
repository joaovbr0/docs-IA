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

* [Formatting display names](#formatting-display-names)

[Edit this page](https://github.com/amannn/next-intl/blob/main/docs/src/pages/docs/usage/display-name.mdx)

[Docs](/docs/getting-started "Docs")[Usage guide](/docs/usage "Usage guide")Display names

# Display names

When you need to display locale-aware names for regions, languages, currencies, or scripts, you can use the `displayName` function from the `useFormatter` hook.

The output adapts to the current locale automatically:

* “United States” in `en-US`
* “États-Unis” in `fr-FR`
* “Vereinigte Staaten” in `de-DE`

## Formatting display names

```
import {useFormatter} from 'next-intl';

function Component() {
  const format = useFormatter();

  // Renders "United States"
  format.displayName('US', {type: 'region'});

  // Renders "English"
  format.displayName('en', {type: 'language'});

  // Renders "US Dollar"
  format.displayName('USD', {type: 'currency'});

  // Renders "Latin"
  format.displayName('Latn', {type: 'script'});
}
```

See the MDN docs about [`DisplayNames`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Intl/DisplayNames) to learn more about the options you can pass to the `displayName` function.

Note that `type` is a required option. The accepted values depend on the runtime, but commonly supported types are: `region`, `language`, `currency`, and `script`.

If you have [global formats](/docs/usage/configuration#formats) configured, you can reference them by passing a name as the second argument:

```
// Use a global format
format.displayName('US', 'region');

// Optionally override some options
format.displayName('US', 'region', {style: 'narrow'});
```

💡

Display names can currently only be formatted via `useFormatter`. There is no
equivalent inline syntax for messages.

[Lists](/docs/usage/lists "Lists")[Request configuration](/docs/usage/configuration "Request configuration")

[Docs](/docs) · [Learn](https://learn.next-intl.dev) · [Examples](/examples) · [Blog](/blog) · v3v4

[X](https://x.com/jamannnnnn) · [Bluesky](https://bsky.app/profile/amann.work) · [GitHub](https://github.com/amannn/next-intl) · [Hosted onVercel](https://vercel.com?utm_source=next-intl&utm_campaign=oss)