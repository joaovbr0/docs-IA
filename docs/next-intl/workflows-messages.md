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

[Edit this page](https://github.com/amannn/next-intl/blob/main/docs/src/pages/docs/workflows/messages.mdx)

[Docs](/docs/getting-started "Docs")[Workflows & integrations](/docs/workflows "Workflows & integrations")Validating messages

# Validating messages

To ensure quality and completeness of your messages, you can use [i18n-check](https://github.com/lingualdev/i18n-check).

This CLI helps you validate against issues like:

1. Missing translations in target locales
2. Inconsistent usage of ICU arguments across translations

**Usage:**

```
npx @lingual/i18n-check@latest --source en --locales messages
```

**Output:**

```
Found missing keys!
┌────────────────────┬───────────────────────────────┐
│ file               │ key                           │
├────────────────────┼───────────────────────────────┤
│  messages/de.json  │  NewsArticle.title            │
└────────────────────┴───────────────────────────────┘
```

💡

You can also use the [`--unused`](https://github.com/lingualdev/i18n-check#--unused--u) flag to detect keys that are defined in your messages, but are not referenced anywhere in your codebase (currently experimental).

[Storybook](/docs/workflows/storybook "Storybook")[Design principles](/docs/design-principles "Design principles")

[Docs](/docs) · [Learn](https://learn.next-intl.dev) · [Examples](/examples) · [Blog](/blog) · v3v4

[X](https://x.com/jamannnnnn) · [Bluesky](https://bsky.app/profile/amann.work) · [GitHub](https://github.com/amannn/next-intl) · [Hosted onVercel](https://vercel.com?utm_source=next-intl&utm_campaign=oss)