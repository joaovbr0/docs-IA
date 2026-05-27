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

[Edit this page](https://github.com/amannn/next-intl/blob/main/docs/src/pages/docs/getting-started/pages-router.mdx)

Docs[Getting started](/docs/getting-started "Getting started")Pages Router

# Next.js Pages Router internationalization (i18n)

While it’s recommended to [use `next-intl` with the App Router](/docs/getting-started/app-router), the Pages Router is still fully supported.

Multiple languagesSingle language

1. `npm install next-intl`
2. Set up [internationalized routing](https://nextjs.org/docs/advanced-features/i18n-routing)
3. Add the provider in `_app.tsx`

\_app.tsx

```
import {NextIntlClientProvider} from 'next-intl';
import {useRouter} from 'next/router';

export default function App({Component, pageProps}) {
  const router = useRouter();

  return (
    <NextIntlClientProvider
      locale={router.locale}
      timeZone="Europe/Vienna"
      messages={pageProps.messages}
    >
      <Component {...pageProps} />
    </NextIntlClientProvider>
  );
}
```

4. Provide messages on a page-level

pages/index.tsx

```
export async function getStaticProps(context) {
  return {
    props: {
      // You can get the messages from anywhere you like. The recommended
      // pattern is to put them in JSON files separated by locale and read
      // the desired one based on the `locale` received from Next.js.
      messages: (await import(`../../messages/${context.locale}.json`)).default
    }
  };
}
```

5. Use translations in your components!

Even if you only support a single language, `next-intl` can still be helpful to separate your labels and formatting concerns from your application logic.

1. `npm install next-intl`
2. Add the provider in `_app.tsx`

\_app.tsx

```
import {NextIntlClientProvider} from 'next-intl';

export default function App({Component, pageProps}) {
  return (
    <NextIntlClientProvider
      locale="en"
      timeZone="Europe/Vienna"
      messages={pageProps.messages}
    >
      <Component {...pageProps} />
    </NextIntlClientProvider>
  );
}
```

3. Provide messages on a page-level

pages/index.tsx

```
export async function getStaticProps() {
  const locale = 'en';

  return {
    props: {
      // You can get the messages from anywhere you like. The recommended pattern
      // is to put them in JSON files separated by locale (e.g. `en.json`).
      messages: (await import(`../../messages/${locale}.json`)).default
    }
  };
}
```

4. Use translations in your components!

💡

**Next steps:**

* Exploring `next-intl`? Check out the [usage guide](/docs/usage).
* Ran into an issue? Have a look at the [Pages Router
  example](/examples#pages-router) to explore a working app.
* Are you transitioning from the Pages to the App Router? Check out [the
  migration example](/examples#app-router-migration).

[App Router](/docs/getting-started/app-router "App Router")[Usage guide](/docs/usage "Usage guide")

[Docs](/docs) · [Learn](https://learn.next-intl.dev) · [Examples](/examples) · [Blog](/blog) · v3v4

[X](https://x.com/jamannnnnn) · [Bluesky](https://bsky.app/profile/amann.work) · [GitHub](https://github.com/amannn/next-intl) · [Hosted onVercel](https://vercel.com?utm_source=next-intl&utm_campaign=oss)