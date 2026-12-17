---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ThreatIntelligence
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Set-SentinelOneThreatIntelligenceIocsStix.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneThreatIntelligenceIocsStix
---

# Set-SentinelOneThreatIntelligenceIocsStix

## SYNOPSIS

Create IOCs from STIX bundle

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneThreatIntelligenceIocsStix [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1ThreatIntelligenceIocsStix

## DESCRIPTION

The Set-SentinelOneThreatIntelligenceIocsStix cmdlet invokes the POST method of the /web/api/v2.1/threat-intelligence/iocs/stix endpoint (Create IOCs from STIX bundle)

Add IOCs to the Threat Intelligence database from a STIX 2.1 bundle.
The API will transform STIX indicators into Threat Intelligence IOCs.
Must be a valid STIX 2.1 bundle containing indicator objects
Each indicator object should have a valid STIX pattern for one of these types:
-File hashes: [file:hashes.MD5 = ...], [file:hashes.SHA-1 = ...], [file:hashes.SHA-256 = ...]
-IP addresses: [ipv4-addr:value = ...]
-Domains: [domain-name:value = ...]
-URLs: [url:value = ...]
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
The API will also process these optional STIX relationships if present:
-Threat Actors (names and types)
-Malware names
-Campaign names
-Intrusion Sets
Other stix objects, or indicators with unsupported stix pattern, will be ignored.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneThreatIntelligenceIocsStix -WhatIf
```

Shows the POST request to the /web/api/v2.1/threat-intelligence/iocs/stix endpoint without sending it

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
- bundle (object) - Bundle
    Properties: objects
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

Endpoint : POST /web/api/v2.1/threat-intelligence/iocs/stix
Required permissions : Threat Intelligence.manage


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Set-SentinelOneThreatIntelligenceIocsStix.html)
