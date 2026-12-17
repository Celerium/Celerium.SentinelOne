---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: AgentActions
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/AgentActions/Set-SentinelOneAgentsActionsMarkUpToDate.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneAgentsActionsMarkUpToDate
---

# Set-SentinelOneAgentsActionsMarkUpToDate

## SYNOPSIS

Mark as up-to-date

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneAgentsActionsMarkUpToDate [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1AgentsActionsMarkUpToDate

## DESCRIPTION

The Set-SentinelOneAgentsActionsMarkUpToDate cmdlet invokes the POST method of the /web/api/v2.1/agents/actions/mark-up-to-date endpoint (Mark as up-to-date)

The value of the Agent version as "up-to-date" is a useful filter for many actions.
There are scenarios where the Management does not recognize a version as latest.
For example, if Agents that were sent a new version with the update-software command did not yet report to their Management.
You can manually mark these Agents as up-to-date.
This command is not available to users with the SOC role.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneAgentsActionsMarkUpToDate -WhatIf
```

Shows the POST request to the /web/api/v2.1/agents/actions/mark-up-to-date endpoint without sending it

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
- data (object) - Data
- filter (object) - Applied filter - only matched Agents will be affected by the requested action.
Leave empty to apply the action on all applicable Agents.
    Properties: accountIds, activeProtection, activeThreats, activeThreats__gt, adComputerMember__contains, adComputerName__contains, adComputerQuery__contains, adQuery, adQuery__contains, adUserMember__contains, adUserName__contains, adUserQuery__contains, agentNamespace__contains, agentOperatingMode__contains, agentOperatingModes, agentOperatingModesNin, agentPodName__contains, agentVersion__between, agentVersion__gt, agentVersion__gte, agentVersion__lt, agentVersion__lte, agentVersions, agentVersionsNin, appsVulnerabilityStatuses, ...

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

Endpoint : POST /web/api/v2.1/agents/actions/mark-up-to-date
Required permissions : Endpoints.markAsUpToDate


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/AgentActions/Set-SentinelOneAgentsActionsMarkUpToDate.html)
