---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ThreatIntelligence
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Remove-SentinelOneThreatIntelligenceIocs.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneThreatIntelligenceIocs
---

# Remove-SentinelOneThreatIntelligenceIocs

## SYNOPSIS

Delete IOCs

## SYNTAX

### __AllParameterSets

```
Remove-SentinelOneThreatIntelligenceIocs [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1ThreatIntelligenceIocs

## DESCRIPTION

The Remove-SentinelOneThreatIntelligenceIocs cmdlet invokes the DELETE method of the /web/api/v2.1/threat-intelligence/iocs endpoint (Delete IOCs)

Delete an IoC from the Threat Intelligence database that matches a filter using the accountID and one other field.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneThreatIntelligenceIocs -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/threat-intelligence/iocs endpoint without sending it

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
- filter (object) - Filter
    Properties: accountIds, batchId, campaignNames__in, category__in, creationTime__gt, creationTime__gte, creationTime__lt, creationTime__lte, creator__contains, description__contains, externalId, labels__in, malwareNames__in, name__contains, severity, siteIds, source, tenant, threatActorTypes__in, threatActors__in, type, updatedAt__gt, updatedAt__gte, updatedAt__lt, updatedAt__lte, ...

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

Endpoint : DELETE /web/api/v2.1/threat-intelligence/iocs
Required permissions : Threat Intelligence.manage


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Remove-SentinelOneThreatIntelligenceIocs.html)
