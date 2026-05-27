Skip to main content

🎉 NextAuth.js is now part of [Better Auth](https://better-auth.com)!

[![NextAuth Logo](/img/logo/logo-xs.png)![NextAuth Logo](/img/logo/logo-xs.png)

**NextAuth.js**](/)[Documentation](/getting-started/introduction)[Tutorials](/tutorials)[FAQ](/faq)[Security](/security)

[v4](/getting-started/introduction)

* [v4](/getting-started/example)
* [v3](/v3/getting-started/example)
* [All Releases](https://github.com/nextauthjs/next-auth/releases)

[npm](https://www.npmjs.com/package/next-auth)[GitHub](https://github.com/nextauthjs/next-auth)

Search

* [Getting Started](/getting-started/introduction)

  + [Introduction](/getting-started/introduction)
  + [Getting Started](/getting-started/example)
  + [Client API](/getting-started/client)
  + [REST API](/getting-started/rest-api)
  + [TypeScript](/getting-started/typescript)
  + [Upgrade Guide (v4)](/getting-started/upgrade-v4)
* [Configuration](/configuration/initialization)
* [Providers](/providers/)
* [Adapters](/adapters)
* [Warnings](/warnings)
* [Errors](/errors)
* [Deployment](/deployment)
* [Guides](/guides/)

* Getting Started
* Getting Started
Version: v4

On this page

# Getting Started

The example code below describes how to add authentication to a Next.js app.

## New Project[​](#new-project "Direct link to heading")

The easiest way to get started is to clone the [example app](https://github.com/nextauthjs/next-auth-example) and follow the instructions in README.md. You can try out a live demo at <https://next-auth-example.vercel.app/>

## Existing Project[​](#existing-project "Direct link to heading")

### Install NextAuth[​](#install-nextauth "Direct link to heading")

* npm
* yarn
* pnpm

```
npm install next-auth
```

```
yarn add next-auth
```

```
pnpm add next-auth
```

info

If you are using TypeScript, NextAuth.js comes with its types definitions within the package. To learn more about TypeScript for `next-auth`, check out the [TypeScript documentation](/getting-started/typescript)

### Add API route[​](#add-api-route "Direct link to heading")

To add NextAuth.js to a project create a file called `[...nextauth].js` in `pages/api/auth`. This contains the dynamic route handler for NextAuth.js which will also contain all of your global NextAuth.js configurations.

If you're using [Next.js 13.2](https://nextjs.org/blog/next-13-2#custom-route-handlers) or above with the new App Router (`app/`), you can initialize the configuration using the new [Route Handlers](https://nextjs.org/docs/app/building-your-application/routing/router-handlers) by following our [guide](https://next-auth.js.org/configuration/initialization#route-handlers-app).

pages/api/auth/[...nextauth].js

```
import NextAuth from "next-auth"import GithubProvider from "next-auth/providers/github"export const authOptions = {  // Configure one or more authentication providers  providers: [    GithubProvider({      clientId: process.env.GITHUB_ID,      clientSecret: process.env.GITHUB_SECRET,    }),    // ...add more providers here  ],}export default NextAuth(authOptions)
```

All requests to `/api/auth/*` (`signIn`, `callback`, `signOut`, etc.) will automatically be handled by NextAuth.js.

**Further Reading**:

* See the [options documentation](/configuration/options) for more details on how to configure providers, databases and other options.
* Read more about how to add authentication providers [here](/providers).

#### Configure Shared session state[​](#configure-shared-session-state "Direct link to heading")

To be able to use `useSession` first you'll need to expose the session context, [`<SessionProvider />`](/getting-started/client#sessionprovider), at the top level of your application:

pages/\_app.jsx

```
import { SessionProvider } from "next-auth/react"export default function App({  Component,  pageProps: { session, ...pageProps },}) {  return (    <SessionProvider session={session}>      <Component {...pageProps} />    </SessionProvider>  )}
```

Instances of `useSession` will then have access to the session data and status. The `<SessionProvider />` also takes care of keeping the session updated and synced between browser tabs and windows.

tip

Check out the [client documentation](/getting-started/client) to see how you can improve the user experience and page performance by using the NextAuth.js client.
If you are using the Next.js App Router, please note that `<SessionProvider />` requires a client component and therefore cannot be put inside the root layout. For more details, check out the [Next.js documentation](https://nextjs.org/docs/app/getting-started/layouts-and-pages).

### Frontend - Add React Hook[​](#frontend---add-react-hook "Direct link to heading")

The [`useSession()`](/getting-started/client#usesession) React Hook in the NextAuth.js client is the easiest way to check if someone is signed in.

components/login-btn.jsx

```
import { useSession, signIn, signOut } from "next-auth/react"export default function Component() {  const { data: session } = useSession()  if (session) {    return (      <>        Signed in as {session.user.email} <br />        <button onClick={() => signOut()}>Sign out</button>      </>    )  }  return (    <>      Not signed in <br />      <button onClick={() => signIn()}>Sign in</button>    </>  )}
```

You can use the `useSession` hook from anywhere in your application (e.g. in a header component).

### Backend - API Route[​](#backend---api-route "Direct link to heading")

To protect an API Route, you can use the [`getServerSession()`](/configuration/nextjs#unstable_getserversession) method.

pages/api/restricted.js

```
import { getServerSession } from "next-auth/next"import { authOptions } from "./auth/[...nextauth]"export default async (req, res) => {  const session = await getServerSession(req, res, authOptions)  if (session) {    res.send({      content:        "This is protected content. You can access this content because you are signed in.",    })  } else {    res.send({      error: "You must be signed in to view the protected content on this page.",    })  }}
```

### Extensibility[​](#extensibility "Direct link to heading")

#### Using NextAuth.js Callbacks[​](#using-nextauthjs-callbacks "Direct link to heading")

NextAuth.js allows you to hook into various parts of the authentication flow via our [built-in callbacks](/configuration/callbacks).

For example, to pass a value from the sign-in to the frontend, client-side, you can use a combination of the [`session`](/configuration/callbacks#session-callback) and [`jwt`](/configuration/callbacks#jwt-callback) callback like so:

pages/api/auth/[...nextauth].js

```
...
callbacks: {
  async jwt({ token, account }) {
    // Persist the OAuth access_token to the token right after signin
    if (account) {
      token.accessToken = account.access_token
    }
    return token
  },
  async session({ session, token, user }) {
    // Send properties to the client, like an access_token from a provider.
    session.accessToken = token.accessToken
    return session
  }
}
...
```

Now whenever you call [`getSession`](/getting-started/client#getsession) or [`useSession`](/getting-started/client#usesession), the data object which is returned will include the `accessToken` value.

components/accessToken.jsx

```
import { useSession, signIn, signOut } from "next-auth/react"export default function Component() {  const { data } = useSession()  const { accessToken } = data  return <div>Access Token: {accessToken}</div>}
```

## Configuring callback URL (OAuth only)[​](#configuring-callback-url-oauth-only "Direct link to heading")

If you are using an OAuth provider either through one of our [built-in providers](/configuration/providers/oauth)
or through a [custom provider](/configuration/providers/oauth#using-a-custom-provider), you'll need to configure
a callback URL in your provider's settings. Each provider has a "Configuration" section that should give you pointers on how to do that.

Follow [these steps](/configuration/providers/oauth#how-to) to learn how to integrate with an OAuth provider.

## Deploying to production[​](#deploying-to-production "Direct link to heading")

When deploying your site set the `NEXTAUTH_URL` environment variable to the canonical URL of the website.

```
NEXTAUTH_URL=https://example.com
```

tip

In production, this needs to be set as an environment variable on the service you use to deploy your app.

To set environment variables on Vercel, you can use the [dashboard](https://vercel.com/dashboard) or the `vercel env pull` [command](https://vercel.com/docs/build-step#development-environment-variables).

For more information please check out our [deployment page](/deployment).

[Edit this page](https://github.com/nextauthjs/next-auth/edit/v4/docs/docs/getting-started/example.md)

Last updated on **Sep 27, 2025** by **Bereket Engida**

[Previous

Introduction](/getting-started/introduction)[Next

Client API](/getting-started/client)

* [New Project](#new-project)
* [Existing Project](#existing-project)
  + [Install NextAuth](#install-nextauth)
  + [Add API route](#add-api-route)
  + [Frontend - Add React Hook](#frontend---add-react-hook)
  + [Backend - API Route](#backend---api-route)
  + [Extensibility](#extensibility)
* [Configuring callback URL (OAuth only)](#configuring-callback-url-oauth-only)
* [Deploying to production](#deploying-to-production)

About NextAuth.js

* [Introduction](/getting-started/introduction)

Download

* [GitHub](https://github.com/nextauthjs/next-auth)
* [NPM](https://www.npmjs.com/package/next-auth)

Acknowledgements

* [Contributors](/contributors)
* [Images by unDraw](https://undraw.co/)

NextAuth.js © Better Auth Inc. 2026