Skip to main content

🎉 NextAuth.js is now part of [Better Auth](https://better-auth.com)!

[![NextAuth Logo](/img/logo/logo-xs.png)![NextAuth Logo](/img/logo/logo-xs.png)

**NextAuth.js**](/)[Documentation](/getting-started/introduction)[Tutorials](/tutorials)[FAQ](/faq)[Security](/security)

[v4](/getting-started/introduction)

* [v4](/configuration/events)
* [v3](/v3/configuration/events)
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

  + [Initialization](/configuration/initialization)
  + [Options](/configuration/options)
  + [Providers](/configuration/providers/oauth)
  + [Databases](/configuration/databases)
  + [Pages](/configuration/pages)
  + [Callbacks](/configuration/callbacks)
  + [Events](/configuration/events)
  + [Next.js](/configuration/nextjs)
* [Providers](/providers/)
* [Adapters](/adapters)
* [Warnings](/warnings)
* [Errors](/errors)
* [Deployment](/deployment)
* [Guides](/guides/)

* Configuration
* Events
Version: v4

On this page

# Events

Events are asynchronous functions that do not return a response, they are useful for audit logs / reporting or handling any other side-effects.

You can specify a handler for any of these events below, for debugging or for an audit log.

note

The execution of your authentication API will be blocked by an `await` on your event handler. If your event handler starts any burdensome work it should not block its own promise on that work.

## Events[​](#events "Direct link to heading")

### signIn[​](#signin "Direct link to heading")

Sent on a successful sign in.

The message will be an object and contain:

* `user` (from your adapter or from the provider if a `credentials` type provider)
* `account` (from your adapter or the provider)
* `profile` (from the provider, is `undefined` on `credentials` provider, use `user` instead)
* `isNewUser` (whether your adapter had a user for this account already)

### signOut[​](#signout "Direct link to heading")

Sent when the user signs out.

The message object will contain one of these depending on if you use JWT or database persisted sessions:

* `token`: The JWT token for this session.
* `session`: The session object from your adapter that is being ended

### createUser[​](#createuser "Direct link to heading")

Sent when the adapter is told to create a new user.

The message object will contain the user.

### updateUser[​](#updateuser "Direct link to heading")

Sent when the adapter is told to update an existing user. Currently, this is only sent when the user verifies their email address.

The message object will contain the user.

### linkAccount[​](#linkaccount "Direct link to heading")

Sent when an account in a given provider is linked to a user in our user database. For example, when a user signs up with Twitter or when an existing user links their Google account.

The message object will contain:

* `user`: The user object from your adapter.
* `account`: The object returned from the provider.
* `profile`: The object returned from the `profile` callback of the OAuth provider.

### session[​](#session "Direct link to heading")

Sent at the end of a request for the current session.

The message object will contain one of these depending on if you use JWT or database persisted sessions:

* `token`: The JWT token for this session.
* `session`: The session object from your adapter.

[Edit this page](https://github.com/nextauthjs/next-auth/edit/v4/docs/docs/configuration/events.md)

Last updated on **Sep 27, 2025** by **Bereket Engida**

[Previous

Callbacks](/configuration/callbacks)[Next

Next.js](/configuration/nextjs)

* [Events](#events)
  + [signIn](#signin)
  + [signOut](#signout)
  + [createUser](#createuser)
  + [updateUser](#updateuser)
  + [linkAccount](#linkaccount)
  + [session](#session)

About NextAuth.js

* [Introduction](/getting-started/introduction)

Download

* [GitHub](https://github.com/nextauthjs/next-auth)
* [NPM](https://www.npmjs.com/package/next-auth)

Acknowledgements

* [Contributors](/contributors)
* [Images by unDraw](https://undraw.co/)

NextAuth.js © Better Auth Inc. 2026