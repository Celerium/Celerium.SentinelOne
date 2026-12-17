---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Threats
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Threats/Set-SentinelOneThreatsMitigateByAction.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneThreatsMitigateByAction
---

# Set-SentinelOneThreatsMitigateByAction

## SYNOPSIS

Mitigate Threats

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneThreatsMitigateByAction [-Action] <string> [-Data <Object>] [-Raw] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1ThreatsMitigateByAction

## DESCRIPTION

The Set-SentinelOneThreatsMitigateByAction cmdlet invokes the POST method of the /web/api/v2.1/threats/mitigate/{action} endpoint (Mitigate Threats)

Apply a mitigation action to a group of threats that match the filter.
Valid values for mitigation: "kill", "quarantine", "remediate", "rollback-remediation", "un-quarantine","network-quarantine".
Your user role must have permissions to mitigate threats - Admin, IR Team, SOC.
Only threats which you have permission to mitigate are countedas "affected" in response field.
Rollback is applied only on Windows.
Remediate is applied only on macOS and Windows.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneThreatsMitigateByAction -Action 'kill' -WhatIf
```

Shows the POST request to the /web/api/v2.1/threats/mitigate/{action} endpoint without sending it

## PARAMETERS

### -Action

Mitigation action.
Example: "kill".

Allowed values:
'kill', 'remediate', 'rollback-remediation', 'quarantine', 'un-quarantine', 'remove_macros', 'restore_macros'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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
- filter (object) - Use any of the filtering options to control the list of affected threats.
You can use any combination of filters to narrow down the list (For example "apply ...
    Properties: accountIds, agentIds, agentIsActive, agentMachineTypes, agentMachineTypesNin, agentTagsData, agentVersions, agentVersionsNin, analystVerdicts, analystVerdictsNin, awsRole__contains, awsSecurityGroups__contains, awsSubnetIds__contains, azureResourceGroup__contains, classificationSources, classificationSourcesNin, classifications, classificationsNin, cloudAccount__contains, cloudImage__contains, cloudInstanceId__contains, cloudInstanceSize__contains, cloudLocation__contains, cloudNetwork__contains, cloudProvider, ...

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

Endpoint : POST /web/api/v2.1/threats/mitigate/{action}
Required permissions : N/A
Optional permissions : Threats.kill, Threats.quarantine, Threats.unquarantine, Threats.remediate, Threats.rollback, Threats.removeMacro, Threats.restoreMacro


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Threats/Set-SentinelOneThreatsMitigateByAction.html)
