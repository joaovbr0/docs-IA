Skip to main content

🎉 NextAuth.js is now part of [Better Auth](https://better-auth.com)!

[![NextAuth Logo](/img/logo/logo-xs.png)![NextAuth Logo](/img/logo/logo-xs.png)

**NextAuth.js**](/)[Documentation](/getting-started/introduction)[Tutorials](/tutorials)[FAQ](/faq)[Security](/security)

[v4](/getting-started/introduction)

* [v4](/providers/osso)
* [v3](/v3/providers/osso)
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

  + [42 School](/providers/42-school)
  + [Apple](/providers/apple)
  + [Atlassian](/providers/atlassian)
  + [Auth0](/providers/auth0)
  + [Authentik](/providers/authentik)
  + [Azure Active Directory B2C](/providers/azure-ad-b2c)
  + [Azure Active Directory](/providers/azure-ad)
  + [Battle.net](/providers/battle.net)
  + [Box](/providers/box)
  + [BoxyHQ SAML](/providers/boxyhq-saml)
  + [Bungie](/providers/bungie)
  + [Amazon Cognito](/providers/cognito)
  + [Coinbase](/providers/coinbase)
  + [Credentials](/providers/credentials)
  + [Discord](/providers/discord)
  + [Dropbox](/providers/dropbox)
  + [DuendeIdentityServer6](/providers/duende-identityserver6)
  + [Email](/providers/email)
  + [EVE Online](/providers/eveonline)
  + [Facebook](/providers/facebook)
  + [FACEIT](/providers/faceit)
  + [Foursquare](/providers/foursquare)
  + [Freshbooks](/providers/freshbooks)
  + [FusionAuth](/providers/fusionauth)
  + [GitHub](/providers/github)
  + [GitLab](/providers/gitlab)
  + [Google](/providers/google)
  + [HubSpot](/providers/hubspot)
  + [IdentityServer4](/providers/identity-server4)
  + [Overview](/providers/)
  + [Instagram](/providers/instagram)
  + [Kakao](/providers/kakao)
  + [Keycloak](/providers/keycloak)
  + [LINE](/providers/line)
  + [LinkedIn](/providers/linkedin)
  + [Mailchimp](/providers/mailchimp)
  + [Mail.ru](/providers/mailru)
  + [Medium](/providers/medium)
  + [Naver](/providers/naver)
  + [Netlify](/providers/netlify)
  + [Okta](/providers/okta)
  + [OneLogin](/providers/onelogin)
  + [Osso](/providers/osso)
  + [osu!](/providers/osu)
  + [Patreon](/providers/patreon)
  + [Pinterest](/providers/pinterest)
  + [Pipedrive](/providers/pipedrive)
  + [Reddit](/providers/reddit)
  + [Salesforce](/providers/salesforce)
  + [Slack](/providers/slack)
  + [Spotify](/providers/spotify)
  + [Strava](/providers/strava)
  + [Todoist](/providers/todoist)
  + [Trakt](/providers/trakt)
  + [Twitch](/providers/twitch)
  + [Twitter](/providers/twitter)
  + [United Effects](/providers/united-effects)
  + [VK](/providers/vk)
  + [Wikimedia](/providers/wikimedia)
  + [WordPress.com](/providers/wordpress)
  + [WorkOS](/providers/workos)
  + [Yandex](/providers/yandex)
  + [Zitadel](/providers/zitadel)
  + [Zoho](/providers/zoho)
  + [Zoom](/providers/zoom)
* [Adapters](/adapters)
* [Warnings](/warnings)
* [Errors](/errors)
* [Deployment](/deployment)
* [Guides](/guides/)

* [Providers](/providers/)
* Osso
Version: v4

On this page

# Osso

## Documentation[​](#documentation "Direct link to heading")

Osso is an open source service that handles SAML authentication against Identity Providers, normalizes profiles, and makes those profiles available to you in an OAuth 2.0 code grant flow.

If you don't yet have an Osso instance, you can use [Osso's Demo App](https://demo.ossoapp.com) for your testing purposes. For documentation on deploying an Osso instance, see <https://ossoapp.com/docs/deploy/overview/>

## Configuration[​](#configuration "Direct link to heading")

You can configure your OAuth Clients on your Osso Admin UI, i.e. <https://demo.ossoapp.com/admin/config> - you'll need to get a Client ID and Secret and allow-list your redirect URIs.

[SAML SSO differs a bit from OAuth](https://ossoapp.com/blog/saml-vs-oauth) - for every tenant who wants to sign in to your application using SAML, you and your customer need to perform a multi-step configuration in Osso's Admin UI and the admin dashboard of the tenant's Identity Provider. Osso provides documentation for providers like Okta and OneLogin, cloud-based IDPs who also offer a developer account that's useful for testing. Osso also provides a [Mock IDP](https://idp.ossoapp.com) that you can use for testing without needing to sign up for an Identity Provider service.

See Osso's complete configuration and testing documentation at <https://ossoapp.com/docs/configure/overview>

## Options[​](#options "Direct link to heading")

The **Osso Provider** comes with a set of default options:

* [Osso Provider options](https://github.com/nextauthjs/next-auth/blob/v4/packages/next-auth/src/providers/osso.js)

You can override any of the options to suit your own use case.

## Example[​](#example "Direct link to heading")

A full example application is available at <https://github.com/enterprise-oss/osso-next-auth-example> and <https://nextjs-demo.ossoapp.com>

```
import OssoProvider from "next-auth/providers/osso";
...
providers: [
  OssoProvider({
    clientId: process.env.OSSO_CLIENT_ID,
    clientSecret: process.env.OSSO_CLIENT_SECRET,
    issuer: process.env.OSSO_ISSUER
  })
}
...
```

note

`issuer` should be the fully qualified domain – e.g. `demo.ossoapp.com`

[Edit this page](https://github.com/nextauthjs/next-auth/edit/v4/docs/docs/providers/osso.md)

Last updated on **Sep 27, 2025** by **Bereket Engida**

[Previous

OneLogin](/providers/onelogin)[Next

osu!](/providers/osu)

* [Documentation](#documentation)
* [Configuration](#configuration)
* [Options](#options)
* [Example](#example)

About NextAuth.js

* [Introduction](/getting-started/introduction)

Download

* [GitHub](https://github.com/nextauthjs/next-auth)
* [NPM](https://www.npmjs.com/package/next-auth)

Acknowledgements

* [Contributors](/contributors)
* [Images by unDraw](https://undraw.co/)

NextAuth.js © Better Auth Inc. 2026