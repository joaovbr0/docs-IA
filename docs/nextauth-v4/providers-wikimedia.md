Skip to main content

🎉 NextAuth.js is now part of [Better Auth](https://better-auth.com)!

[![NextAuth Logo](/img/logo/logo-xs.png)![NextAuth Logo](/img/logo/logo-xs.png)

**NextAuth.js**](/)[Documentation](/getting-started/introduction)[Tutorials](/tutorials)[FAQ](/faq)[Security](/security)

[v4](/getting-started/introduction)

* [v4](/providers/wikimedia)
* [v3](/v3/getting-started/introduction)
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
* Wikimedia
Version: v4

On this page

# Wikimedia

## Documentation[​](#documentation "Direct link to heading")

[https://www.mediawiki.org/wiki/Extension:OAuth](https://www.mediawiki.org/wiki/Extension%3AOAuth)

This provider also supports all Wikimedia projects:

* Wikipedia
* Wikidata
* Wikibooks
* Wiktionary
* etc..

Please be aware that Wikimedia accounts do not have to have an associated email address. So you may want to add check if the user has an email address before allowing them to login.

## Configuration[​](#configuration "Direct link to heading")

1. Go to and accept the Consumer Registration doc: [https://meta.wikimedia.org/wiki/Special:OAuthConsumerRegistration](https://meta.wikimedia.org/wiki/Special%3AOAuthConsumerRegistration)
2. Request a new OAuth 2.0 consumer to get the `clientId` and `clientSecret`: [https://meta.wikimedia.org/wiki/Special:OAuthConsumerRegistration/propose/oauth2](https://meta.wikimedia.org/wiki/Special%3AOAuthConsumerRegistration/propose/oauth2)
   2a. Add the following redirect URL into the console `http://<your-next-app-url>/api/auth/callback/wikimedia`
   2b. Do not check the box next to `This consumer is only for [your username]`
   2c. Unless you explicitly need a larger scope, feel free to select the radio button labelled `User identity verification only - no ability to read pages or act on the users behalf.`

After registration, you can initally test your application only with your own Wikimedia account. You may have to wait several days for the application to be approved for it to be used by everyone.

## Options[​](#options "Direct link to heading")

The **Wikimedia Provider** comes with a set of default options:

* [Wikimedia Provider options](https://github.com/nextauthjs/next-auth/blob/v4/packages/next-auth/src/providers/wikimedia.ts)

You can override any of the options to suit your own use case.

## Example[​](#example "Direct link to heading")

```
import WikimediaProvider from "next-auth/providers/wikimedia";
...
providers: [
  WikimediaProvider({
    clientId: process.env.WIKIMEDIA_CLIENT_ID,
    clientSecret: process.env.WIKIMEDIA_CLIENT_SECRET
  })
]
...
```

[Edit this page](https://github.com/nextauthjs/next-auth/edit/v4/docs/docs/providers/wikimedia.md)

Last updated on **Sep 27, 2025** by **Bereket Engida**

[Previous

VK](/providers/vk)[Next

WordPress.com](/providers/wordpress)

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