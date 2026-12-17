---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DetectionRules
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneDetectionLibraryPlatformRulesEnable.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneDetectionLibraryPlatformRulesEnable
---

# Set-SentinelOneDetectionLibraryPlatformRulesEnable

## SYNOPSIS

Enable a Managed Detection Rule

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneDetectionLibraryPlatformRulesEnable [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1DetectionLibraryPlatformRulesEnable

## DESCRIPTION

The Set-SentinelOneDetectionLibraryPlatformRulesEnable cmdlet invokes the PUT method of the /web/api/v2.1/detection-library/platform-rules/enable endpoint (Enable a Managed Detection Rule)

Enable a Managed Detection Rule creates a new rule and activates it.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneDetectionLibraryPlatformRulesEnable -WhatIf
```

Shows the PUT request to the /web/api/v2.1/detection-library/platform-rules/enable endpoint without sending it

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
- activeResponse (boolean) - The active response status for the rule.
- attackSurfaces (array) - To filter by attack surfaces associated with the rule.
- categories (array) - Categories
- description__contains (string) - To filter by a substring of the rule description
- excludeIds (array) - List of entity ids to exclude from select_all
- exclusionIds (array) - Detection Exclusions to attach to the targeted platform rules, which must all already be enabled at this scope.
Omitted: attachments unchanged.
Empty list: d...
- hideQuery (string) - To filter by hideQuery of the rule params.
- labels (array) - To filter by labels.
- mdrCoverage (array) - To filter by MDR coverage labels associated with the rule.
- mitreTactics (array) - To filter by sources associated with the rule.
- name__contains (string) - To filter by a substring of the rule name
- networkQuarantine (boolean) - True if the network quarantine is on.
- platformRuleIds (array) - platform rule ids
- query (array) - Free-text filter by All fields(name, description, query content).
You can enter multiple values, separated by commas.
- ruleNameSubstring (string) - To filter by a substring of the rule name
- s1ql__contains (string) - To filter by a substring of the query content
- scopeId (string) - The Account, Site, or Group ID, depending on the scope.
Null if the scope is Global.
- scopeLevel (string) - To filter by scope, enter one or more scopes, separated by commas.
- severities (array) - Severities
- sources (array) - To filter by sources associated with the rule.
- statusReasons (array) - To filter by the rule status reason (matches rules whose status reason is any of the given values).
- statuses (array) - Statuses
- tags (array) - To filter by tags associated with the rule.
- treatAsThreat (string) - Defines the Treat as a threat auto response.
Undefined, Suspicious, or Malicious.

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

Endpoint : PUT /web/api/v2.1/detection-library/platform-rules/enable
Required permissions : Custom Rules.manage
Optional permissions : Threats.markSuspicious, Threats.markThreat, Endpoints.disconnectFromNetwork


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneDetectionLibraryPlatformRulesEnable.html)
