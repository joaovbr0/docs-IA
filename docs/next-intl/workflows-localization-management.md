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

* [Collaborate with translators](#collaborate-with-translators)
* [Decouple localization from development](#decouple-localization-from-development)
* [Example workflow with the GitHub integration](#example-workflow-with-the-github-integration)

[Edit this page](https://github.com/amannn/next-intl/blob/main/docs/src/pages/docs/workflows/localization-management.mdx)

[Docs](/docs/getting-started "Docs")[Workflows & integrations](/docs/workflows "Workflows & integrations")Localization management with Crowdin

# Localization management with Crowdin

Prefer to use a fully AI-driven workflow?

[AI translations with Crowdin](https://learn.next-intl.dev/chapters/10-continuous-localization/01-local-workflow)

Once you’ve set up your app with `next-intl`, you’ll have multiple translation bundles that contain your messages (e.g. `en.json`). To streamline the workflow of managing these and to allow other team members to contribute translations, it’s a good idea to use a localization management platform.

While `next-intl` works with all localization management platforms that support translating JSON files, `next-intl` recommends [Crowdin](https://crowdin.com) for managing your translations.

## Collaborate with translators

The Crowdin Editor provides an easy-to-use environment for translating messages. Apart from guiding translators through your messages, the workflow is improved with advanced features like machine translation suggestions, glossaries and contextual screenshots.

[![Crowdin Editor](/_next/image?url=%2Fcrowdin-editor-schematic.png&w=1920&q=75)](https://crowdin.com/page/freelance-translators)

The Crowdin Editor enables translators to work with JSON files from
`next-intl` (illustration).

## Decouple localization from development

As a developer-focused localization service, Crowdin helps you to decouple the localization process from development and integrates with your existing workflows.

**Integration options:**

1. Command-line integration with the [Crowdin CLI](https://developer.crowdin.com/cli-tool/)
2. Git integration e.g. via the [GitHub app](https://support.crowdin.com/github-integration/)
3. Automatic workflows triggered from [webhooks](https://developer.crowdin.com/api/v2/#tag/Webhooks)
4. Over-the-air delivery via the [JS SDK](https://developer.crowdin.com/sdk-ota-web/)
5. Manual up- and download of messages

[![Crowdin workflow](/_next/image?url=%2Fcrowdin-workflow.png&w=1920&q=75)](https://crowdin.com/teams/engineering)

The [Crowdin GitHub integration](https://support.crowdin.com/github-integration/) automatically creates pull requests when translations are updated.

## Example workflow with the GitHub integration

For this example, we’re going to use an example that is publicly available on GitHub: [Street Photography Viewer](https://github.com/amannn/street-photography-viewer). It’s a Next.js app that displays street photography pictures from Unsplash and uses `next-intl` for all internationalization needs.

Once you have a GitHub repository with your app, you can follow these steps:

1. Install [the GitHub app from the Crowdin store](https://store.crowdin.com/github)
2. Follow [the setup guide for the GitHub integration](https://support.crowdin.com/github-integration/)

After this procedure, Crowdin will commit a configuration file to your repository based on your settings.

crowdin.yml

```
files:
  - source: /messages/en.json
    translation: /messages/%locale%.json
```

This file provides the local translations in your repository to Crowdin.

![Crowdin repository mapping](/_next/image?url=%2Fcrowdin-repo-mapping.png&w=1920&q=75)

With the configuration file in place, Crowdin knows about the translation
files in your repository.

Now, as soon as a translation gets updated in Crowdin, the next sync will create a pull request in your repository with the updates.

![Crowdin repository sync](/_next/image?url=%2Fcrowdin-repo-sync.png&w=1920&q=75)

Automatic translation sync from Crowdin ([example pull
request](https://github.com/amannn/street-photography-viewer/pull/3))

→ Head over to [Crowdin](https://support.crowdin.com/introduction/) to learn more.

[TypeScript augmentation](/docs/workflows/typescript "TypeScript augmentation")[VSCode integration](/docs/workflows/vscode-integration "VSCode integration")

[Docs](/docs) · [Learn](https://learn.next-intl.dev) · [Examples](/examples) · [Blog](/blog) · v3v4

[X](https://x.com/jamannnnnn) · [Bluesky](https://bsky.app/profile/amann.work) · [GitHub](https://github.com/amannn/next-intl) · [Hosted onVercel](https://vercel.com?utm_source=next-intl&utm_campaign=oss)