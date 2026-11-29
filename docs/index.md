---
Module Name: Celerium.SentinelOne
online version: https://github.com/Celerium/Celerium.SentinelOne
title: Home
has_children: true
layout: default
nav_order: 1
---

<h1 align="center">
  <br>
  <a href="https://SentinelOne.com"><img src="https://raw.githubusercontent.com/Celerium/Celerium.SentinelOne/refs/heads/main/.github/images/PoSHGallery_Celerium.SentinelOne.png" alt="Celerium.SentinelOne" width="200"></a>
  <br>
  Celerium.SentinelOne
  <br>
</h1>

[![CI][CI-shield]][CI-url]
[![GitHub_Pages][GitHub_Pages-shield]][GitHub_Pages-url]

[![PoshGallery_Version][PoshGallery_Version-shield]][PoshGallery_Version-url]
[![PoshGallery_Platforms][PoshGallery_Platforms-shield]][PoshGallery_Platforms-url]
[![PoshGallery_Downloads][PoshGallery_Downloads-shield]][PoshGallery_Downloads-url]
[![codeSize][codeSize-shield]][codeSize-url]

[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]

[![GitHub_License][GitHub_License-shield]][GitHub_License-url]

<a name="readme-top"></a>

<!-- PROJECT LOGO -->
<br />
<div align="center">
  <a href="https://SentinelOne.com">
    <img src="https://raw.githubusercontent.com/Celerium/Celerium.SentinelOne/refs/heads/main/.github/images/PoSHGitHub_Celerium.SentinelOne.png" alt="Logo">
  </a>

  <p align="center">
    <a href="https://www.powershellgallery.com/packages/Celerium.SentinelOne" target="_blank">PowerShell Gallery</a>
    ·
    <a href="https://github.com/Celerium/Celerium.SentinelOne/issues/new/choose" target="_blank">Report Bug</a>
    ·
    <a href="https://github.com/Celerium/Celerium.SentinelOne/issues/new/choose" target="_blank">Request Feature</a>
  </p>
</div>

---

## Buy me a coffee

Whether you use this project, have learned something from it, or just like it, please consider supporting it by buying me a coffee, so I can dedicate more time on open-source projects like this :)

<a href="https://www.buymeacoffee.com/Celerium" target="_blank"><img src="https://www.buymeacoffee.com/assets/img/guidelines/download-assets-sm-2.svg" alt="Buy Me A Coffee" style="width:150px;height:50px;"></a>

## Thanks

Big thanks to Kevin Tegelaar [SentinelOneAPI](https://github.com/KelvinTegelaar/SentinelOneAPI) for being the basis of what I used to create this module. I have learned a lot from his work and it has been a great help in understanding how to interact with SentinelOne and API's overall.

## About The Project

The [Celerium.SentinelOne](https://www.powershellgallery.com/packages/Celerium.SentinelOne) PowerShell wrapper offers a way to read & (with strict safeguards) change data in the SentinelOne Management Console REST API (v2.1). This module serves to abstract away the details of interacting with SentinelOne's API endpoints in such a way that is consistent with PowerShell nomenclature. This gives system administrators and PowerShell developers a convenient and familiar way of using SentinelOne's API to create documentation scripts, automation, and integrations.

- :book: **Celerium.SentinelOne** project documentation can be found on [Github Pages](https://celerium.github.io/Celerium.SentinelOne/)
- :book: SentinelOne's REST API documentation is hosted on your own management console at `https://<your-console>.sentinelone.net/api-doc/overview`

A function is generated for every endpoint in the SentinelOne swagger spec ([SentinelOne-v2.1.json](https://github.com/Celerium/Celerium.SentinelOne/blob/main/docs/SentinelOne-v2.1.json), also included in the built module) and every endpoint is tracked in the [endpoints.csv](https://github.com/Celerium/Celerium.SentinelOne/blob/main/docs/endpoints.csv) file.

:warning: **Any function that is not a read-only `Get-` function can change data.** See [Write functions](#write-functions).

In order to maintain PowerShell best practices, only approved verbs are used and PowerShell's `verb-noun` nomenclature is respected. Each noun is prefixed with `SentinelOne` in an attempt to prevent naming problems.

- GET -> `Get-`
- POST -> `Set-`
- PUT\PATCH -> `Set-`
- DELETE -> `Remove-`

When a POST and a PUT (or PATCH) of the same path would get the same name, the method is added to the end of the name, such as `Set-SentinelOneExclusionsPost` & `Set-SentinelOneExclusionsPut`.

For example, one might access the `/web/api/v2.1/agents/count` endpoint by running the following PowerShell command with the appropriate parameters:

```posh
Get-SentinelOneAgentsCount -SiteIds 1234567890
```

- Function names are built from the endpoint path, such as `/accounts` is `Get-SentinelOneAccounts`
- An endpoint & its single item endpoint (`/accounts` & `/accounts/{account_id}`) with the same method are **one function** that uses the parameter sets `List` & `ById`. `Get-SentinelOneAccounts` lists accounts & `Get-SentinelOneAccounts -AccountId 123` gets one account. The old names such as `Get-SentinelOneAccountsById` still work as aliases
- Every function (public & private) also has a short alias that replaces `SentinelOne` with `S1`, such as `Get-S1Accounts`, `Get-S1AccountsById`, & `Add-S1APIKey`
- Parameter names match the names used by the API, such as `siteIds`, `limit`, & `sortBy`
- Parameters that accept more than one value use arrays, `-SiteIds 123,456`
- Endpoints that support the `cursor` parameter also have an `-AllResults` switch that follows the pagination cursor for you
- By default only the `data` of a response is returned, use `-Raw` to also get the `pagination` & `errors`
- Endpoints that download a file (agent packages & fetched files) have an `-OutFile` parameter, without it the file is returned as a byte array

### Write functions

The `Set-` & `Remove-` functions change data in SentinelOne. They do not have any extra protection built into the module, so use them with care on a production console:

- Every write function supports `-WhatIf`, which shows what would be sent without sending anything
- Every write function has a `ConfirmImpact` of `High`, so PowerShell asks for confirmation before the request is sent unless `-Confirm:$false` is used
- A write request is never retried automatically
- The unit tests, the live tests, & the examples never send a write request

```posh
# Shows the request that would be sent, nothing is sent
Set-SentinelOneAgentsActionsDisconnect -Data @{ filter = @{ siteIds = '1234567890' } } -WhatIf
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Install

This module can be installed directly from the [PowerShell Gallery](https://www.powershellgallery.com/packages/Celerium.SentinelOne) with the following command:

```posh
Install-Module -Name Celerium.SentinelOne
```

- :information_source: This module supports Windows PowerShell 5.1 and PowerShell 7+ on Windows, Linux, & macOS. Every change is tested on all of them by the [CI workflow](https://github.com/Celerium/Celerium.SentinelOne/blob/main/.github/workflows/ci.yml).
- :information_source: If you are running an older version of PowerShell, or if PowerShellGet is unavailable, you can manually download the *main* branch and place the latest version of *Celerium.SentinelOne* from the build folder into the *(default)* `C:\Program Files\WindowsPowerShell\Modules` folder.

**Celerium.SentinelOne** project documentation can be found on [Github Pages](https://celerium.github.io/Celerium.SentinelOne/)

- A full list of functions can be retrieved by running `Get-Command -Module Celerium.SentinelOne`.
- Help info and a list of parameters can be found by running `Get-Help <command name>`, such as:

```posh
Get-Help Get-SentinelOneAgents
Get-Help Get-SentinelOneAgents -Full
```

- Use wildcards to find the function for an endpoint:

```posh
Get-Command -Module Celerium.SentinelOne -Name Get-SentinelOne*Threat*
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Initial Setup

After installing this module, you will need to configure your *API data* that is used to talk with the SentinelOne API.

1. Run `Add-SentinelOneBaseURI -BaseURI https://your-console.sentinelone.net`
   - Use the url of your SentinelOne management console, only `https` is supported
   <br>

2. Run `Add-SentinelOneAPIKey`
   - It will prompt you to enter your API token as a secure string, or use `Add-SentinelOneAPIKey -ApiKey 'token'`
   - Create a service user that only has the **read-only** permissions & scope (account, site, or group) that you need and generate its API token via *Settings > Users > Service Users*
   <br>

3. [**optional**] Run `Test-SentinelOneAPIKey`
   - Makes a single GET request to the `/user` endpoint to validate the base uri & API token
   <br>

4. [**optional**] Run `Export-SentinelOneModuleSettings`
   - This will create a config file at `%UserProfile%\Celerium.SentinelOne` that holds the *base uri* & *API token* information.
   - Next time you run `Import-Module -Name Celerium.SentinelOne`, this configuration file will automatically be loaded.
   - :warning: Exporting module settings encrypts your API access token in a format that can **only be unencrypted by the user principal** that encrypted the secret. It makes use of .NET DPAPI, which for Windows uses reversible encrypted tied to your user principal. This means that you **cannot copy** your configuration file to another computer or user account and expect it to work.
   - :warning: However in Linux\Unix operating systems the secret keys are more obfuscated than encrypted so it is recommend to use environment variables or a more secure & cross-platform storage method.

**Environment variables** (recommended for CI\CD, Linux, & macOS) are loaded when the module is imported and take precedence over the configuration file:

```posh
$env:SENTINELONE_BASE_URI = 'https://your-console.sentinelone.net'
$env:SENTINELONE_API_KEY  = 'your-api-token'
Import-Module -Name Celerium.SentinelOne
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Usage

Calling an API endpoint is as simple as running its `Get-SentinelOne*` function. Limit what you retrieve by using the `siteIds`, `accountIds`, or `groupIds` parameters whenever an endpoint supports them.

```posh
# Find a site by its exact name
$Site = (Get-SentinelOneSites -Name 'Contoso - HQ').sites

# Count the agents in the site
(Get-SentinelOneAgentsCount -SiteIds $Site.id).total

# Get every agent in the site, 1000 at a time
Get-SentinelOneAgents -SiteIds $Site.id -Limit 1000 -AllResults

# Get a single item by id & get the full response including pagination
Get-SentinelOneSites -SiteId $Site.id -Raw
```

- The full list of endpoints & their functions is tracked in the [endpoints.csv](https://github.com/Celerium/Celerium.SentinelOne/blob/main/docs/endpoints.csv) file and on [Github Pages](https://celerium.github.io/Celerium.SentinelOne/).
- Example scripts can be found in the [examples](https://github.com/Celerium/Celerium.SentinelOne/tree/main/examples) folder of this repository. They only use read-only requests.

### Supported functions

The module has **824** public functions in **56** categories that cover all **835** endpoints in the spec ([SentinelOne-v2.1.json](https://github.com/Celerium/Celerium.SentinelOne/blob/main/docs/SentinelOne-v2.1.json)). **381** are read-only `Get-` functions & **443** are write functions covering **446** write endpoints (including one `GET` endpoint that deletes data). 11 endpoints that upload a `multipart/form-data` body are not supported by their functions & are marked as such in `endpoints.csv`. The following table shows a few of them:

|Category|EndpointUri                         |Method|Function                          |Example                       |
|--------|------------------------------------|------|----------------------------------|------------------------------|
|Accounts|/web/api/v2.1/accounts              |GET   |Get-SentinelOneAccounts           |Invoke-SiteOverviewExample    |
|Accounts|/web/api/v2.1/accounts/{account_id} |GET   |Get-SentinelOneAccounts (ById)    |                              |
|Sites   |/web/api/v2.1/sites                 |GET   |Get-SentinelOneSites              |Invoke-SiteOverviewExample    |
|Agents  |/web/api/v2.1/agents                |GET   |Get-SentinelOneAgents             |Invoke-AgentInventoryExample  |
|Agents  |/web/api/v2.1/agents/count          |GET   |Get-SentinelOneAgentsCount        |Invoke-SiteOverviewExample    |
|Threats |/web/api/v2.1/threats               |GET   |Get-SentinelOneThreats            |Invoke-SiteOverviewExample    |
|Agents  |/web/api/v2.1/agents/actions/disconnect|POST|Set-SentinelOneAgentsActionsDisconnect|                              |
|...     |...                                 |...   |...                               |                              |

### What's new in 1.1.0

Version 1.1.0 does not remove or rename anything, scripts written for 1.0.0 keep working.

- The swagger spec moved from the module folder to `docs/SentinelOne-v2.1.json` & is included in the built module
- New `build/Get-SentinelOneSpec.ps1` & `build/Compare-SentinelOneSpec.ps1` scripts download & compare the spec of your console
- The documentation is built with `Microsoft.PowerShell.PlatyPS` (replaces the legacy `platyPS` module)
- The file download functions (`Get-SentinelOneAgentsUploadsById`, `Get-SentinelOneUpdateAgentDownloadById`, & `Get-SentinelOneUpdateAgentDownloadBySiteIdById`) have an `-OutFile` parameter & binary responses are returned as a byte array instead of a damaged string
- JSON array responses with zero or one item are returned correctly
- `Add-SentinelOneBaseURI` uses the `-BaseURI` parameter name (PowerShell parameter names are not case sensitive, `-BaseUri` still works)

### Development

The module is built from the files in this repository with the scripts in the [build](https://github.com/Celerium/Celerium.SentinelOne/tree/main/build) folder. The same steps are run by the GitHub Actions workflows in [.github/workflows](https://github.com/Celerium/Celerium.SentinelOne/tree/main/.github/workflows).

|Script                      |Description                                                                                                  |
|----------------------------|-------------------------------------------------------------------------------------------------------------|
|Install-Prerequisites.ps1   |Installs the latest ModuleBuilder, Pester, Microsoft.PowerShell.PlatyPS, & PSScriptAnalyzer                  |
|New-PublicFunctions.ps1     |(PowerShell 7+) Regenerates every public function, the manifest entries, & `docs/endpoints.csv` from the spec|
|Get-SentinelOneSpec.ps1     |Downloads the spec of your console & saves it as `docs/SentinelOne-v<version>.json`                          |
|Compare-SentinelOneSpec.ps1 |Compares the newest local spec in `docs` with the spec of your console & optionally updates it                |
|Invoke-ModuleBuild.ps1      |Builds the module & the spec into `build/Celerium.SentinelOne/<version>`                                     |
|Invoke-PesterTests.ps1      |Runs the Pester tests against the source or built module                                                     |
|Invoke-HelpContent.ps1      |Regenerates the GitHub pages documentation in `docs` with Microsoft.PowerShell.PlatyPS                       |
|Publish-CeleriumModule.ps1  |Publishes the built module to the PowerShell Gallery                                                         |

The scripts never delete files. Public functions that are no longer generated are moved to `build/Archive/<date>`.

```posh
./build/Install-Prerequisites.ps1
./build/Invoke-ModuleBuild.ps1 -Version 1.1.0
./build/Invoke-PesterTests.ps1 -Version 1.1.0 -BuildTarget built
```

SentinelOne hosts the spec on every management console (`https://<your-console>.sentinelone.net/apidoc/swagger_2_1.json`) & an API token is needed to download it. To support a newer version of the API, set the `SENTINELONE_BASE_URI` & `SENTINELONE_API_KEY` environment variables and run `./build/Compare-SentinelOneSpec.ps1` to see what changed compared with the newest spec in `docs`. Run `./build/Get-SentinelOneSpec.ps1` to download the spec as `docs/SentinelOne-v<version>.json` (a different file with the same name is first copied to `build/Archive`), then run `./build/New-PublicFunctions.ps1`. A spec that removes endpoints removes functions, which needs a new major version.

**Live tests** make real, read-only GET requests that are scoped to one site. They are excluded unless the following environment variables are set and the `Live` tag is included:

```posh
$env:SENTINELONE_BASE_URI  = 'https://your-console.sentinelone.net'
$env:SENTINELONE_API_KEY   = 'your-api-token'
$env:SENTINELONE_SITE_NAME = 'Exact site name'
./build/Invoke-PesterTests.ps1 -Version 1.1.0 -IncludeTag Live -ExcludeTag Online
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

---

## Contributing

Contributions are what makes the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

If you have a suggestion that would make this better, please fork the repo and create a pull request. You can also simply open an issue with the tag "enhancement".
Don't forget to give the project a star! Thanks again!

See the [CONTRIBUTING](https://github.com/Celerium/Celerium.SentinelOne/blob/main/.github/CONTRIBUTING.md) guide for more information about contributing.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## License

Distributed under the MIT license. See [LICENSE](https://github.com/Celerium/Celerium.SentinelOne/blob/main/LICENSE) for more information.

[![GitHub_License][GitHub_License-shield]][GitHub_License-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
<!-- https://www.markdownguide.org/basic-syntax/#reference-style-links -->

[CI-shield]:                        https://img.shields.io/github/actions/workflow/status/Celerium/Celerium.SentinelOne/ci.yml?style=for-the-badge&label=CI
[CI-url]:                           https://github.com/Celerium/Celerium.SentinelOne/actions/workflows/ci.yml

[GitHub_Pages-shield]:              https://img.shields.io/github/actions/workflow/status/celerium/Celerium.SentinelOne/pages%2Fpages-build-deployment?style=for-the-badge&label=GitHub%20Pages
[GitHub_Pages-url]:                 https://github.com/Celerium/Celerium.SentinelOne/actions/workflows/pages/pages-build-deployment

[GitHub_License-shield]:            https://img.shields.io/github/license/celerium/Celerium.SentinelOne?style=for-the-badge
[GitHub_License-url]:               https://github.com/Celerium/Celerium.SentinelOne/blob/main/LICENSE

[PoshGallery_Version-shield]:       https://img.shields.io/powershellgallery/v/Celerium.SentinelOne?include_prereleases&style=for-the-badge
[PoshGallery_Version-url]:          https://www.powershellgallery.com/packages/Celerium.SentinelOne

[PoshGallery_Platforms-shield]:     https://img.shields.io/powershellgallery/p/Celerium.SentinelOne?style=for-the-badge
[PoshGallery_Platforms-url]:        https://www.powershellgallery.com/packages/Celerium.SentinelOne

[PoshGallery_Downloads-shield]:     https://img.shields.io/powershellgallery/dt/Celerium.SentinelOne?style=for-the-badge
[PoshGallery_Downloads-url]:        https://www.powershellgallery.com/packages/Celerium.SentinelOne

[codeSize-shield]:                  https://img.shields.io/github/repo-size/celerium/Celerium.SentinelOne?style=for-the-badge
[codeSize-url]:                     https://github.com/Celerium/Celerium.SentinelOne

[contributors-shield]:              https://img.shields.io/github/contributors/celerium/Celerium.SentinelOne?style=for-the-badge
[contributors-url]:                 https://github.com/Celerium/Celerium.SentinelOne/graphs/contributors

[forks-shield]:                     https://img.shields.io/github/forks/celerium/Celerium.SentinelOne?style=for-the-badge
[forks-url]:                        https://github.com/Celerium/Celerium.SentinelOne/network/members

[stars-shield]:                     https://img.shields.io/github/stars/celerium/Celerium.SentinelOne?style=for-the-badge
[stars-url]:                        https://github.com/Celerium/Celerium.SentinelOne/stargazers

[issues-shield]:                    https://img.shields.io/github/issues/Celerium/Celerium.SentinelOne?style=for-the-badge
[issues-url]:                       https://github.com/Celerium/Celerium.SentinelOne/issues
