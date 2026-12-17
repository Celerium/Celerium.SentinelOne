---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Updates
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Updates/Get-SentinelOneUpdateAgentDownloadBySiteIdById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneUpdateAgentDownloadBySiteIdById
---

# Get-SentinelOneUpdateAgentDownloadBySiteIdById

## SYNOPSIS

Download Package

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneUpdateAgentDownloadBySiteIdById [-PackageId] <string> [-SiteId] <string>
 [-OutFile <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1UpdateAgentDownloadBySiteIdById

## DESCRIPTION

The Get-SentinelOneUpdateAgentDownloadBySiteIdById cmdlet invokes the GET method of the /web/api/v2.1/update/agent/download/{site_id}/{package_id} endpoint (Download Package)

Download a package by site_id ("sites") and filename.
Rate limit: 2 call per minute for each user token.
Use this command to manually deploy Agent updates that cannot be deployed with the update-software command (see Agent Actions > Update Software) or through the Console.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneUpdateAgentDownloadBySiteIdById -PackageId '1234567890' -SiteId '1234567890'
```

Returns the result of the /web/api/v2.1/update/agent/download/{site_id}/{package_id} endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneUpdateAgentDownloadBySiteIdById -PackageId '1234567890' -SiteId '1234567890' -OutFile '.\download.zip'
```

Saves the file of the /web/api/v2.1/update/agent/download/{site_id}/{package_id} endpoint to the defined path

## PARAMETERS

### -OutFile

Saves the downloaded file to the defined path & returns the file object

When not defined the file is returned as a byte array (or as text for a text file)

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PackageId

Package ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- package_id
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Raw

Returns the full API response (data, pagination, & errors) instead of only the data

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SiteId

Site ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- site_id
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/update/agent/download/{site_id}/{package_id}
Required permissions : Packages.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Updates/Get-SentinelOneUpdateAgentDownloadBySiteIdById.html)
