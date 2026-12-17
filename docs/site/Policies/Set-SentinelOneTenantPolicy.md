---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Policies
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Policies/Set-SentinelOneTenantPolicy.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneTenantPolicy
---

# Set-SentinelOneTenantPolicy

## SYNOPSIS

Update Global Policy

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneTenantPolicy [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1TenantPolicy

## DESCRIPTION

The Set-SentinelOneTenantPolicy cmdlet invokes the PUT method of the /web/api/v2.1/tenant/policy endpoint (Update Global Policy)

Change the policy of your deployment.
Best practice: Get the Global policy before you attempt to change it.
See also: Get Policy.
You must be a Global Admin user to change the Global Policy.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneTenantPolicy -WhatIf
```

Shows the PUT request to the /web/api/v2.1/tenant/policy endpoint without sending it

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
    Properties: agentLoggingOn, agentNotification, agentUi, agentUiOn, allowRemoteShell, allowUnprotectByApprovedProcess, antiTamperingOn, autoDecommissionDays, autoDecommissionOn, autoFileUpload, autoImmuneOn, autoMitigationAction, cloudValidationOn, createdAt, driftDetectionDelayTime, driverBlocking, dvAttributesPerEventType, engines, forensicsAutoTriggering, identityConfigurationSettings, identityEndpointReporting, identityOn, identityReportInterval, identityThrottlingInterval, identityUpdateInterval, ...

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

Endpoint : PUT /web/api/v2.1/tenant/policy
Required permissions : Policy.edit
Optional permissions : Remote Ops Forensics.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Policies/Set-SentinelOneTenantPolicy.html)
