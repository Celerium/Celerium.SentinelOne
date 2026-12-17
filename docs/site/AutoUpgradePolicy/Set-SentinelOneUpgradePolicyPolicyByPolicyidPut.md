---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: AutoUpgradePolicy
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicyPolicyByPolicyidPut.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneUpgradePolicyPolicyByPolicyidPut
---

# Set-SentinelOneUpgradePolicyPolicyByPolicyidPut

## SYNOPSIS

Update Policy

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneUpgradePolicyPolicyByPolicyidPut [-Policyid] <string> -Data <Object> [-Raw] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1UpgradePolicyPolicyByPolicyidPut

## DESCRIPTION

The Set-SentinelOneUpgradePolicyPolicyByPolicyidPut cmdlet invokes the PUT method of the /web/api/v2.1/upgrade-policy/policy/{policyid} endpoint (Update Policy)

Update existing policy

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneUpgradePolicyPolicyByPolicyidPut -Policyid '1234567890' -Data @{ data = @{} } -WhatIf
```

Shows the PUT request to the /web/api/v2.1/upgrade-policy/policy/{policyid} endpoint without sending it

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
- allEndpoints (boolean) - Affected endpoints.
'true' if the policy is applied to all endpoints.
If 'false', tags must be provided.
- description (string) - Policy description
- isActive (boolean) - 'true' if policy is active, 'false' if policy is disabled
- isScheduled (boolean) - In case of maintenance window selected, scheduling an upgrade for maintenance window
- maxRetries (integer) - Maximum number of upgrade retries for an endpoint in case of retriable failure.
If provided, it should be a positive integer.
Defaults to 5.
- name (string) - Policy name.
This name will be used for creating tasks.
Should be unique.
- osType (string) - OS type, one of 'linux', 'macos' or 'windows'
- package (object)
    Properties: build, fileId, major, minor
- scopeId (string) - Scope ID
- scopeLevel (string) - Scope level, one of 'account', 'group', 'site' or 'tenant'
- tags (array) - Tags for policy application.
If provided, AllEndpoints should be false.

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Policyid

Policy id

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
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

Endpoint : PUT /web/api/v2.1/upgrade-policy/policy/{policyid}
Required permissions : Auto-Upgrade Policy.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicyPolicyByPolicyidPut.html)
