[Skip to content](#reach-skip-nav)

The Auth.js project is now part of [**Better Auth**](https://better-auth.com/blog/authjs-joins-better-auth).

[![Auth.js Logo](/img/etc/logo-sm.webp)Auth.js](/)

[Getting Started](/getting-started)[Guides](/guides/debugging)[API reference](/reference/overview)[Concepts](/concepts)[Security](/security)

AIAsk AI

[GitHub](https://github.com/nextauthjs/next-auth)

22.2k

[![Discord Logo](/img/providers/discord.svg)](https://discord.authjs.dev/?utm_source=docs "Join our Discord")

Light

* [Debugging](/guides/debugging)
* [Testing](/guides/testing)
* Pages

  + [Built-in pages](/guides/pages/built-in-pages)
  + [Custom Signin](/guides/pages/signin)
  + [Custom Signout](/guides/pages/signout)
  + [Custom Error](/guides/pages/error)
* [Environment Variables](/guides/environment-variables)
* [Extending the Session](/guides/extending-the-session)
* [Restricting users accessing to the app](/guides/restricting-user-access)
* [Role-Based Access Control](/guides/role-based-access-control)
* [Supporting Corporate Proxies](/guides/corporate-proxy)
* [Edge Compatibility](/guides/edge-compatibility)
* [Configuring GitHub for OAuth](/guides/configuring-github)
* [Configuring Resend for magic links](/guides/configuring-resend)
* [Configuring OAuth providers](/guides/configuring-oauth-providers)
* [Configuring Custom HTTP Email Provider](/guides/configuring-http-email)
* [Creating a Database Adapter](/guides/creating-a-database-adapter)
* [Creating a Framework Integration](/guides/creating-a-framework-integration)
* [Refresh Token Rotation](/guides/refresh-token-rotation)
* [Integrating Third Party Backends](/guides/integrating-third-party-backends)

On This Page

* [Logging](#logging)

[Question? Give us feedback →](https://github.com/nextauthjs/next-auth/issues/new?title=Feedback%20for%20%E2%80%9CDebugging%E2%80%9D&labels=feedback)[Edit this page on GitHub →](https://github.com/nextauthjs/next-auth/edit/main/docs/pages/guides/debugging.mdx)

GuidesDebugging

# Debugging

Debugging Auth.js starts with enabling the `debug` option in your main Auth.js configuration.

./auth.ts

```
import NextAuth from "next-auth"

export const { handlers, auth } = NextAuth({
  debug: true,
})
```

This will use the `console` methods to log out many details about the authentication process, including requests, responses, errors, and database requests and responses.

## Logging

You can customize the logging output by providing your own logger. This is useful if you want to send logs to a logging service, or if you want to customize the format of the logs.

./auth.ts

```
import log from "logging-service"
export const { handlers, auth } = NextAuth({
  logger: {
    error(code, ...message) {
      log.error(code, message)
    },
    warn(code, ...message) {
      log.warn(code, message)
    },
    debug(code, ...message) {
      log.debug(code, message)
    },
  },
})
```

⚠️

Enabling the `debug` option in production can lead to sensitive information
being saved in your logs. Make sure to sanitize any sensitive information.

When `logger` options are set, the `debug` option is ignored

[Testing](/guides/testing "Testing")

### About Auth.js

* [Introduction](/getting-started)
* [Security](/security)
* [Discord Community](https://discord.authjs.dev/?utm_source=docs "Join our Discord")

### Download

[GitHub](https://github.com/nextauthjs/next-auth)[NPM](https://www.npmjs.com/package/next-auth)

### Acknowledgements

[Contributors](/contributors)

Auth.js © Better Auth Inc. - 2026