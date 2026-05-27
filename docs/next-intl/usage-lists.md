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

* [Formatting of React elements](#react-elements)

[Edit this page](https://github.com/amannn/next-intl/blob/main/docs/src/pages/docs/usage/lists.mdx)

[Docs](/docs/getting-started "Docs")[Usage guide](/docs/usage "Usage guide")Lists

# List formatting

When working with lists of items, you can format them as conjunctions or disjunctions.

Formatting aspects, like the used separators, differ per locale:

* “HTML, CSS, and JavaScript” in `en-US`
* “HTML, CSS und JavaScript” in `de-DE`

List formatting can be applied with the `useFormatter` hook:

```
import {useFormatter} from 'next-intl';

function Component() {
  const format = useFormatter();
  const items = ['HTML', 'CSS', 'JavaScript'];

  // Renders "HTML, CSS, and JavaScript"
  format.list(items, {type: 'conjunction'});

  // Renders "HTML, CSS, or JavaScript"
  format.list(items, {type: 'disjunction'});
}
```

See the MDN docs about [`ListFormat`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Intl/ListFormat) to learn more about the options that you can provide to the `list` function or try the [interactive explorer](https://www.intl-explorer.com/ListFormat) for `Intl.ListFormat`.

Note that lists can currently only be formatted via `useFormatter`, there’s no equivalent inline syntax for messages at this point.

To reuse list formats for multiple components, you can configure [global formats](/docs/usage/configuration#formats).

How can I render an array of messages?

See the [arrays of messages guide](/docs/usage/translations#arrays-of-messages).

## Formatting of React elements

Apart from string values, you can also pass arrays of React elements to the formatting function:

```
import {useFormatter} from 'next-intl';

function Component() {
  const format = useFormatter();

  const users = [
    {id: 1, name: 'Alice'},
    {id: 2, name: 'Bob'},
    {id: 3, name: 'Charlie'}
  ];

  const items = users.map((user) => (
    <a key={user.id} href={`/user/${user.id}`}>
      {user.name}
    </a>
  ));

  return <p>{format.list(items)}</p>;
}
```

**Result:**

```
<p>
  <a href="/user/1">Alice</a>, <a href="/user/2">Bob</a>, and
  <a href="/user/3">Charlie</a>
</p>
```

Note that `format.list` will return an `Iterable<ReactElement>` in this case.

[Dates and times](/docs/usage/dates-times "Dates and times")[Display names](/docs/usage/display-name "Display names")

[Docs](/docs) · [Learn](https://learn.next-intl.dev) · [Examples](/examples) · [Blog](/blog) · v3v4

[X](https://x.com/jamannnnnn) · [Bluesky](https://bsky.app/profile/amann.work) · [GitHub](https://github.com/amannn/next-intl) · [Hosted onVercel](https://vercel.com?utm_source=next-intl&utm_campaign=oss)