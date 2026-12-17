---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Alerts
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Alerts/Set-SentinelOneCloudDetectionAlertsAnalystVerdict.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneCloudDetectionAlertsAnalystVerdict
---

# Set-SentinelOneCloudDetectionAlertsAnalystVerdict

## SYNOPSIS

Update Alert Analyst Verdict

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneCloudDetectionAlertsAnalystVerdict [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1CloudDetectionAlertsAnalystVerdict

## DESCRIPTION

The Set-SentinelOneCloudDetectionAlertsAnalystVerdict cmdlet invokes the POST method of the /web/api/v2.1/cloud-detection/alerts/analyst-verdict endpoint (Update Alert Analyst Verdict)

Change the verdict of an alert

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneCloudDetectionAlertsAnalystVerdict -WhatIf
```

Shows the POST request to the /web/api/v2.1/cloud-detection/alerts/analyst-verdict endpoint without sending it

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
    Properties: analystVerdict
- filter (object) - Filter
    Properties: accountIds, analystVerdict, containerImageName__contains, containerLabels__contains, containerName__contains, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, groupIds, ids, incidentStatus, k8sCluster__contains, k8sControllerLabels__contains, k8sControllerName__contains, k8sNamespaceLabels__contains, k8sNamespaceName__contains, k8sNode__contains, k8sPodLabels__contains, k8sPod__contains, limit, machineType, origAgentName__contains, origAgentOsRevision__contains, origAgentUuid__contains, ...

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

Endpoint : POST /web/api/v2.1/cloud-detection/alerts/analyst-verdict
Required permissions : Custom Alerts.updateAnalystVerdict


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Alerts/Set-SentinelOneCloudDetectionAlertsAnalystVerdict.html)
