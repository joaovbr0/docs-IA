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

* [i18n Ally](#i18n-ally)
* [Loccy](#loccy)
* [Sherlock](#sherlock)

[Edit this page](https://github.com/amannn/next-intl/blob/main/docs/src/pages/docs/workflows/vscode-integration.mdx)

[Docs](/docs/getting-started "Docs")[Workflows & integrations](/docs/workflows "Workflows & integrations")VSCode integration

# VSCode integration

Prefer to watch a video?

[Editor tools](https://learn.next-intl.dev/chapters/03-translations/05-tooling)

To improve the workflow for managing messages right from your code editor, you can use an extension for VSCode that includes support for `next-intl`.

[](/i18n-ally-demo.mp4)

These extensions are known to support `next-intl`:

1. [i18n Ally](#i18n-ally)
2. [Loccy](#loccy)
3. [Sherlock](#sherlock)

## i18n Ally

**Highlights:**

* Message extraction
* Inline annotations
* Inline message editing
* Machine translations

**Setup:**

1. Install [i18n Ally](https://marketplace.visualstudio.com/items?itemName=lokalise.i18n-ally)
2. Configure the extension in your project via [workspace settings](https://code.visualstudio.com/docs/getstarted/settings#_workspace-settings)

.vscode/settings.json

```
"i18n-ally.localesPaths": ["./path/to/your/messages"], // E.g. "./messages"
"i18n-ally.keystyle": "nested"
```

Learn more in the [i18n Ally docs](https://github.com/lokalise/i18n-ally/wiki).

## Loccy

**Highlights:**

* Message extraction
* Inline annotations
* Inline message editing
* AI-enhanced features for message creation, machine translations and more (paid)

**Setup:**

1. Install [Loccy](https://loccy.dev) and it will auto-detect your i18n setup
2. For advanced configuration, run `Loccy: Create Config File` from the command palette

Learn more on the [Loccy website](https://loccy.dev).

## Sherlock

**Highlights:**

* Message extraction
* Inline annotations
* Inline message editing

**Setup:**

1. Install the [Sherlock VS Code extension](https://marketplace.visualstudio.com/items?itemName=inlang.vs-code-extension)
2. Configure the extension in your project via `project.inlang/settings.json`:

project.inlang/settings.json

```
{
  "$schema": "https://inlang.com/schema/project-settings",
  "sourceLanguageTag": "en",
  "languageTags": ["en", "de"],
  "modules": [
    "https://cdn.jsdelivr.net/npm/@inlang/plugin-next-intl@latest/dist/index.js"
  ],
  "plugin.inlang.nextIntl": {
    "pathPattern": "./messages/{languageTag}.json"
  }
}
```

Learn more in the [inlang docs](https://inlang.com/m/193hsyds/plugin-inlang-nextIntl).

[Localization management with Crowdin](/docs/workflows/localization-management "Localization management with Crowdin")[Storybook](/docs/workflows/storybook "Storybook")

[Docs](/docs) · [Learn](https://learn.next-intl.dev) · [Examples](/examples) · [Blog](/blog) · v3v4

[X](https://x.com/jamannnnnn) · [Bluesky](https://bsky.app/profile/amann.work) · [GitHub](https://github.com/amannn/next-intl) · [Hosted onVercel](https://vercel.com?utm_source=next-intl&utm_campaign=oss)