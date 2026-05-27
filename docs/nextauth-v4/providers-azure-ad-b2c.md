Skip to main content

🎉 NextAuth.js is now part of [Better Auth](https://better-auth.com)!

[![NextAuth Logo](/img/logo/logo-xs.png)![NextAuth Logo](/img/logo/logo-xs.png)

**NextAuth.js**](/)[Documentation](/getting-started/introduction)[Tutorials](/tutorials)[FAQ](/faq)[Security](/security)

[v4](/getting-started/introduction)

* [v4](/providers/azure-ad-b2c)
* [v3](/v3/providers/azure-ad-b2c)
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
* Azure Active Directory B2C
Version: v4

On this page

# Azure Active Directory B2C

note

Azure AD B2C returns the following fields on `Account`:

* `refresh_token_expires_in` (number)
* `not_before` (number)
* `id_token_expires_in` (number)
* `profile_info` (string).

See their [docs](https://docs.microsoft.com/en-us/azure/active-directory-b2c/access-tokens). Remember to add these fields to your database schema, in case if you are using an [Adapter](https://next-auth.js.org/adapters).

## Documentation[​](#documentation "Direct link to heading")

<https://docs.microsoft.com/azure/active-directory/develop/v2-oauth2-auth-code-flow>

## Configuration[​](#configuration "Direct link to heading")

<https://docs.microsoft.com/azure/active-directory-b2c/tutorial-create-tenant>

## Options[​](#options "Direct link to heading")

The **Azure Active Directory Provider** comes with a set of default options:

* [Azure Active Directory Provider options](https://github.com/nextauthjs/next-auth/blob/v4/packages/next-auth/src/providers/azure-ad-b2c.ts)

You can override any of the options to suit your own use case.

## Configuration (Basic)[​](#configuration-basic "Direct link to heading")

Basic configuration sets up Azure AD B2C to return an ID Token. This should be done as a prerequisite prior to running through the Advanced configuration.

Step 1: Azure AD B2C Tenant
<https://docs.microsoft.com/en-us/azure/active-directory-b2c/tutorial-create-tenant>

Step 2: App Registration
<https://docs.microsoft.com/en-us/azure/active-directory-b2c/tutorial-register-applications>

Step 3: User Flow
<https://docs.microsoft.com/en-us/azure/active-directory-b2c/tutorial-create-user-flows>

Note: For the step "User attributes and token claims" you might minimally:

* Collect attribute:
  + Email Address
  + Display Name
  + Given Name
  + Surname
* Return claim:
  + Email Addresses
  + Display Name
  + Given Name
  + Surname
  + Identity Provider
  + Identity Provider Access Token
  + User's Object ID

## Example[​](#example "Direct link to heading")

In `.env.local` create the following entries:

```
AZURE_AD_B2C_TENANT_NAME=<copy the B2C tenant name here from Step 1>
AZURE_AD_B2C_CLIENT_ID=<copy Application (client) ID here from Step 2>
AZURE_AD_B2C_CLIENT_SECRET=<copy generated secret value here from Step 2>
AZURE_AD_B2C_PRIMARY_USER_FLOW=<copy the name of the signin user flow you created from Step 3>
```

In `pages/api/auth/[...nextauth].js` find or add the AZURE\_AD\_B2C entries:

```
import AzureADB2CProvider from "next-auth/providers/azure-ad-b2c";
...
providers: [
  AzureADB2CProvider({
    tenantId: process.env.AZURE_AD_B2C_TENANT_NAME,
    clientId: process.env.AZURE_AD_B2C_CLIENT_ID,
    clientSecret: process.env.AZURE_AD_B2C_CLIENT_SECRET,
    primaryUserFlow: process.env.AZURE_AD_B2C_PRIMARY_USER_FLOW,
    authorization: { params: { scope: "offline_access openid" } },
  }),
]
...
```

## Configuration (Advanced)[​](#configuration-advanced "Direct link to heading")

Advanced configuration sets up Azure AD B2C to return an Authorization Token. This builds on the steps completed in the Basic configuration above.

Step 4: Add a Web API application
<https://docs.microsoft.com/en-us/azure/active-directory-b2c/tutorial-single-page-app-webapi?tabs=app-reg-ga>

Note: this is a second app registration (similar to Step 2) but with different setup and configuration.

## Example[​](#example-1 "Direct link to heading")

Nothing in `.env.local` needs to change here. The only update is in `pages/api/auth/[...nextauth].js` where you will need to add the additional scopes that were created in Step 4 above:

```
import AzureADB2CProvider from "next-auth/providers/azure-ad-b2c";
...
providers: [
  AzureADB2CProvider({
    tenantId: process.env.AZURE_AD_B2C_TENANT_NAME,
    clientId: process.env.AZURE_AD_B2C_CLIENT_ID,
    clientSecret: process.env.AZURE_AD_B2C_CLIENT_SECRET,
    primaryUserFlow: process.env.AZURE_AD_B2C_PRIMARY_USER_FLOW,
    authorization: { params: { scope: `https://${process.env.AZURE_AD_B2C_TENANT_NAME}.onmicrosoft.com/api/demo.read https://${process.env.AZURE_AD_B2C_TENANT_NAME}.onmicrosoft.com/api/demo.write offline_access openid` } },
  }),
]
...
```

[Edit this page](https://github.com/nextauthjs/next-auth/edit/v4/docs/docs/providers/azure-ad-b2c.md)

Last updated on **Sep 27, 2025** by **Bereket Engida**

[Previous

Authentik](/providers/authentik)[Next

Azure Active Directory](/providers/azure-ad)

* [Documentation](#documentation)
* [Configuration](#configuration)
* [Options](#options)
* [Configuration (Basic)](#configuration-basic)
* [Example](#example)
* [Configuration (Advanced)](#configuration-advanced)
* [Example](#example-1)

About NextAuth.js

* [Introduction](/getting-started/introduction)

Download

* [GitHub](https://github.com/nextauthjs/next-auth)
* [NPM](https://www.npmjs.com/package/next-auth)

Acknowledgements

* [Contributors](/contributors)
* [Images by unDraw](https://undraw.co/)

NextAuth.js © Better Auth Inc. 2026