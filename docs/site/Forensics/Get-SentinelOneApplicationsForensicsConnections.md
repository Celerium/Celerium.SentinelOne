---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Forensics
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Forensics/Get-SentinelOneApplicationsForensicsConnections.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneApplicationsForensicsConnections
---

# Get-SentinelOneApplicationsForensicsConnections

## SYNOPSIS

Application Connections

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneApplicationsForensicsConnections [-ApplicationId] <string> [-SiteIds <string[]>]
 [-AccountIds <string[]>] [-GroupIds <string[]>] [-CountryCode <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ApplicationsForensicsConnections

## DESCRIPTION

The Get-SentinelOneApplicationsForensicsConnections cmdlet invokes the GET method of the /web/api/v2.1/applications/{application_id}/forensics/connections endpoint (Application Connections)

[DEPRECATED] Returns an empty array

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneApplicationsForensicsConnections -ApplicationId '1234567890'
```

Returns the result of the /web/api/v2.1/applications/{application_id}/forensics/connections endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneApplicationsForensicsConnections -ApplicationId '1234567890' -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/applications/{application_id}/forensics/connections endpoint limited to the defined SiteIds scope

## PARAMETERS

### -AccountIds

List of Account IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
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

### -ApplicationId

Application ID.
Example: "56ee72a79c7e5c62dd36e6b1".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- application_id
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

### -CountryCode

Country code

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- country_code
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

### -GroupIds

List of Group IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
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

### -SiteIds

List of Site IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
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

Endpoint : GET /web/api/v2.1/applications/{application_id}/forensics/connections
Required permissions : Threats.view, Applications Page.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Forensics/Get-SentinelOneApplicationsForensicsConnections.html)
