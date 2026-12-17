---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: MobileIntegration
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Set-SentinelOneMobileIntegrationMsspProvisioningPartner.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneMobileIntegrationMsspProvisioningPartner
---

# Set-SentinelOneMobileIntegrationMsspProvisioningPartner

## SYNOPSIS

Provision - Provision MSSP partner with admin user

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneMobileIntegrationMsspProvisioningPartner [[-Data] <Object>] [-Raw] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1MobileIntegrationMsspProvisioningPartner

## DESCRIPTION

The Set-SentinelOneMobileIntegrationMsspProvisioningPartner cmdlet invokes the POST method of the /web/api/v2.1/mobile-integration/mssp-provisioning/partner endpoint (Provision - Provision MSSP partner with admin user)

Provision a new MSSP partner and create an admin user for the partner account

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneMobileIntegrationMsspProvisioningPartner -WhatIf
```

Shows the POST request to the /web/api/v2.1/mobile-integration/mssp-provisioning/partner endpoint without sending it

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
    Properties: adminEmail, adminFirstName, adminLastName, adminNotificationEmail
- filter (object) - Filter
    Properties: accountIds, groupIds, siteIds, tenant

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

Endpoint : POST /web/api/v2.1/mobile-integration/mssp-provisioning/partner
Required permissions : Mobile Integrations.manage


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Set-SentinelOneMobileIntegrationMsspProvisioningPartner.html)
