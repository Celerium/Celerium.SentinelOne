---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: LogCollection
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Set-SentinelOneLogCollectionRulesById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneLogCollectionRulesById
---

# Set-SentinelOneLogCollectionRulesById

## SYNOPSIS

Update a log collection rule

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneLogCollectionRulesById [-RuleId] <string> [-Data <Object>] [-Raw] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1LogCollectionRulesById

## DESCRIPTION

The Set-SentinelOneLogCollectionRulesById cmdlet invokes the PUT method of the /web/api/v2.1/log-collection/rules/{rule_id} endpoint (Update a log collection rule)

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneLogCollectionRulesById -RuleId '1234567890' -WhatIf
```

Shows the PUT request to the /web/api/v2.1/log-collection/rules/{rule_id} endpoint without sending it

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
- agentType (string) - Agent type
- description (string) - Description
- k8sParams (object) - K8s params
    Properties: collectionTags, excludedTags, logPrefix, parser
- linuxParams (object) - Linux params
    Properties: collectionPath, excludedLogs, logPrefix, parser
- macosParams (object) - Macos params
    Properties: collectionPath, collectionType, configurationType, debugLogs, excludedLogs, infoLogs, logPrefix, parser
- name (string) - Name
- scopeId (integer) - Scope id
- scopeLevel (string) - Scope level
- windowsParams (object) - Windows params
    Properties: allEvents, collectXml, collectionPathOrChannel, collectionType, eventIds, excludedLogs, levelsAndProviders, logPrefix, parser, rawXml

```yaml
Type: System.Object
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

### -RuleId

Rule id

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- rule_id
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : PUT /web/api/v2.1/log-collection/rules/{rule_id}
Required permissions : Log Collection Rules.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Set-SentinelOneLogCollectionRulesById.html)
