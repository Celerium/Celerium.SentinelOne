---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: LogCollection
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Set-SentinelOneLogCollectionRules.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneLogCollectionRules
---

# Set-SentinelOneLogCollectionRules

## SYNOPSIS

Create a log collection rule

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneLogCollectionRules [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1LogCollectionRules

## DESCRIPTION

The Set-SentinelOneLogCollectionRules cmdlet invokes the POST method of the /web/api/v2.1/log-collection/rules endpoint (Create a log collection rule)

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneLogCollectionRules -WhatIf
```

Shows the POST request to the /web/api/v2.1/log-collection/rules endpoint without sending it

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

Endpoint : POST /web/api/v2.1/log-collection/rules
Required permissions : Log Collection Rules.create


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Set-SentinelOneLogCollectionRules.html)
