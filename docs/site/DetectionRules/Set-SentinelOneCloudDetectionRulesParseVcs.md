---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DetectionRules
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneCloudDetectionRulesParseVcs.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneCloudDetectionRulesParseVcs
---

# Set-SentinelOneCloudDetectionRulesParseVcs

## SYNOPSIS

Parse VCS Rules and Calculate Diff

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneCloudDetectionRulesParseVcs [[-Mode] <string>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1CloudDetectionRulesParseVcs

## DESCRIPTION

The Set-SentinelOneCloudDetectionRulesParseVcs cmdlet invokes the POST method of the /web/api/v2.1/cloud-detection/rules/parse-vcs endpoint (Parse VCS Rules and Calculate Diff)

Parse a ZIP file from your repository and compare it with the current Detection-as-Code (DAC) rules in the database.
Send a multipart/form-data request with a file field that contains the ZIP file, and the vcsRepoId, vcsRepoName, and vcsCommitId fields.
Set mode query parameter for the required operation.
In the diff mode (default), the API returns the sync plan that shows the rules to create, update, delete, retain, and import.
In the apply mode, the API writes the changes to the database.
If a rule has deletePolicy: Retain, and the rule is deleted from the repository, DAC stops managing the rule but doesn't delete it in the database.
A rule with importCustomRuleId fails to import with HTTP 400 if the rule's YAML file doesn't match the existing rule.
This prevents unintended changes to a DAC rule.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneCloudDetectionRulesParseVcs -WhatIf
```

Shows the POST request to the /web/api/v2.1/cloud-detection/rules/parse-vcs endpoint without sending it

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

### -Mode

Mode of operation: diff (default) compares with current state, apply persists the changes

Default value: diff

Allowed values:
'diff', 'apply'

```yaml
Type: System.String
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

Endpoint : POST /web/api/v2.1/cloud-detection/rules/parse-vcs
The multipart/form-data body of this endpoint is not supported by this function
Required permissions : Custom Rules.manage


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneCloudDetectionRulesParseVcs.html)
