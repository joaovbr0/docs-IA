Skip to main content

🎉 NextAuth.js is now part of [Better Auth](https://better-auth.com)!

[![NextAuth Logo](/img/logo/logo-xs.png)![NextAuth Logo](/img/logo/logo-xs.png)

**NextAuth.js**](/)[Documentation](/getting-started/introduction)[Tutorials](/tutorials)[FAQ](/faq)[Security](/security)

[v4](/getting-started/introduction)

* [v4](/getting-started/rest-api)
* [v3](/v3/getting-started/rest-api)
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
* REST API
Version: v4

On this page

# REST API

NextAuth.js exposes a REST API that is used by the NextAuth.js client.

#### `GET` /api/auth/signin[​](#get-apiauthsignin "Direct link to heading")

Displays the built-in/unbranded sign-in page.

#### `POST` /api/auth/signin/:provider[​](#post-apiauthsigninprovider "Direct link to heading")

Starts a provider-specific sign-in flow.

The POST submission requires CSRF token from `/api/auth/csrf`.

In case of an OAuth provider, calling this endpoint will initiate the Authorization Request to your Identity Provider.
Learn more about this in the [OAuth specification](https://datatracker.ietf.org/doc/html/rfc6749#section-4.1.1).

In case of using the Email provider, calling this endpoint will send a sign-in URL to the user's e-mail address.

This endpoint is also used by the [`signIn`](/getting-started/client#signin) method internally.

#### `GET`/`POST` /api/auth/callback/:provider[​](#getpost-apiauthcallbackprovider "Direct link to heading")

Handles returning requests from OAuth services during sign-in.

For OAuth 2.0 providers that support the `checks: ["state"]` option, the state parameter is checked against the one that was generated when the sign in flow was started - this uses a hash of the CSRF token which MUST match for both the `POST` and `GET` calls during sign-in.

Learn more about this in the [OAuth specification](https://datatracker.ietf.org/doc/html/rfc6749#section-4.1.2).

#### `GET` /api/auth/signout[​](#get-apiauthsignout "Direct link to heading")

Displays the built-in/unbranded sign out page.

#### `POST` /api/auth/signout[​](#post-apiauthsignout "Direct link to heading")

Handles signing the user out - this is a `POST` submission to prevent malicious links from triggering signing a user out without their consent. The user session will be invalidated/removed from the cookie/database, depending on the flow you chose to [store sessions](/configuration/options#session).

The `POST` submission requires CSRF token from `/api/auth/csrf`.

This endpoint is also used by the [`signOut`](/getting-started/client#signout) method internally.

#### `GET` /api/auth/session[​](#get-apiauthsession "Direct link to heading")

Returns client-safe session object - or an empty object if there is no session.

The contents of the session object that is returned are configurable with the [`session` callback](/configuration/callbacks#session-callback).

#### `GET` /api/auth/csrf[​](#get-apiauthcsrf "Direct link to heading")

Returns object containing CSRF token. In NextAuth.js, CSRF protection is present on all authentication routes. It uses the "double submit cookie method", which uses a signed HttpOnly, host-only cookie.

The CSRF token returned by this endpoint must be passed as form variable named `csrfToken` in all `POST` submissions to any API endpoint.

#### `GET` /api/auth/providers[​](#get-apiauthproviders "Direct link to heading")

Returns a list of configured OAuth services and details (e.g. sign in and callback URLs) for each service.

It is useful to dynamically generate custom sign up pages and to check what callback URLs are configured for each OAuth provider that is configured.

---

note

The default base path is `/api/auth` but it is configurable by specifying a custom path in `NEXTAUTH_URL`

e.g.

`NEXTAUTH_URL=https://example.com/myapp/api/authentication`

`/api/auth/signin` -> `/myapp/api/authentication/signin`

[Edit this page](https://github.com/nextauthjs/next-auth/edit/v4/docs/docs/getting-started/rest-api.md)

Last updated on **Sep 27, 2025** by **Bereket Engida**

[Previous

Client API](/getting-started/client)[Next

TypeScript](/getting-started/typescript)

About NextAuth.js

* [Introduction](/getting-started/introduction)

Download

* [GitHub](https://github.com/nextauthjs/next-auth)
* [NPM](https://www.npmjs.com/package/next-auth)

Acknowledgements

* [Contributors](/contributors)
* [Images by unDraw](https://undraw.co/)

NextAuth.js © Better Auth Inc. 2026