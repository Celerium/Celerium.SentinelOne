---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: MobileIntegration
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Remove-SentinelOneMobileIntegrationProvisioningPartnerKeyById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneMobileIntegrationProvisioningPartnerKeyById
---

# Remove-SentinelOneMobileIntegrationProvisioningPartnerKeyById

## SYNOPSIS

Deletes MSSP partner key by client ID

## SYNTAX

### __AllParameterSets

```
Remove-SentinelOneMobileIntegrationProvisioningPartnerKeyById [-ClientId] <string> [-Data <Object>]
 [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1MobileIntegrationProvisioningPartnerKeyById

## DESCRIPTION

The Remove-SentinelOneMobileIntegrationProvisioningPartnerKeyById cmdlet invokes the DELETE method of the /web/api/v2.1/mobile-integration/provisioning/partner-key/{client_id} endpoint (Deletes MSSP partner key by client ID)

Provision - Delete MSSP partner key

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneMobileIntegrationProvisioningPartnerKeyById -ClientId '1234567890' -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/mobile-integration/provisioning/partner-key/{client_id} endpoint without sending it

## PARAMETERS

### -ClientId

Client id

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- client_id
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
- filter (object) - Filter
    Properties: accountIds, groupIds, siteIds, tenant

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

Endpoint : DELETE /web/api/v2.1/mobile-integration/provisioning/partner-key/{client_id}
Required permissions : Mobile Integrations.manage

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Remove-SentinelOneMobileIntegrationProvisioningPartnerKeyById.html)
