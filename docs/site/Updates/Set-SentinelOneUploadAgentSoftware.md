---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Updates
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Updates/Set-SentinelOneUploadAgentSoftware.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneUploadAgentSoftware
---

# Set-SentinelOneUploadAgentSoftware

## SYNOPSIS

Upload Agent Package

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneUploadAgentSoftware [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1UploadAgentSoftware

## DESCRIPTION

The Set-SentinelOneUploadAgentSoftware cmdlet invokes the POST method of the /web/api/v2.1/upload/agent/software endpoint (Upload Agent Package)

If you have an On-Prem Management or you are a participant in the Beta program, you can use this command to upload an Agent package to the Management.
Then you can deploy the Agent to update endpoints.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneUploadAgentSoftware -WhatIf
```

Shows the POST request to the /web/api/v2.1/upload/agent/software endpoint without sending it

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

Endpoint : POST /web/api/v2.1/upload/agent/software
The multipart/form-data body of this endpoint is not supported by this function
Required permissions : Packages.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Updates/Set-SentinelOneUploadAgentSoftware.html)
