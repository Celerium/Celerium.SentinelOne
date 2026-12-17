---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ThreatIntelligence
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Set-SentinelOneThreatIntelligenceIocs.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneThreatIntelligenceIocs
---

# Set-SentinelOneThreatIntelligenceIocs

## SYNOPSIS

Create IOCs

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneThreatIntelligenceIocs [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1ThreatIntelligenceIocs

## DESCRIPTION

The Set-SentinelOneThreatIntelligenceIocs cmdlet invokes the POST method of the /web/api/v2.1/threat-intelligence/iocs endpoint (Create IOCs)

Add an IoC to the Threat Intelligence database.
These values under data are required fields: "source", "type", "value", and "method".
"Type" and "method" must be in upper case.
The "validUntil" field is mandatory, and must contain a date, for example, 2021-03-20 09:14:47.779000.
"validUntil" determines when the IOC expires.
If the expiration date ("validUntil") is left blank, by default it will be the upload date plus a default offset value:
- 14 days for IPs
- 90 days for URLs and domains
- 180 days for file hashes (SHA1, SHA256, and MD5)
The maximum offset values allowed are:
- 30 days for IPs
- 180 days for URLs and Domains
- 180 days for hashes (SHA1, SHA256, and MD5)
The upload date is when the API gets a request to create an IOC.
If the expiration date is later than the upload date plus the the maximum offset value allowed, it will be adjusted to the upload date plus the maximum offset value allowed.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneThreatIntelligenceIocs -WhatIf
```

Shows the POST request to the /web/api/v2.1/threat-intelligence/iocs endpoint without sending it

## PARAMETERS

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -Data

Defines the request body.
Accepts a hashtable, an object, or a JSON string

Body properties:
- data (array) - Data
- filter (object) - Filter
    Properties: accountIds, groupIds, siteIds, tenant

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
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

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

## OUTPUTS

## NOTES

Endpoint : POST /web/api/v2.1/threat-intelligence/iocs
Required permissions : Threat Intelligence.manage


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Set-SentinelOneThreatIntelligenceIocs.html)
