---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: MobileIntegration
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant
---

# Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant

## SYNOPSIS

Provision - Check if tenant can be provisioned

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant [[-Tenant] <bool>]
 [[-GroupIds] <string[]>] [[-AccountIds] <string[]>] [[-SiteIds] <string[]>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1MobileIntegrationProvisioningCanProvisionTenant

## DESCRIPTION

The Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant cmdlet invokes the GET method of the /web/api/v2.1/mobile-integration/provisioning/can-provision-tenant endpoint (Provision - Check if tenant can be provisioned)

Checks if tenant can be provisioned by scope

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant
```

Returns the result of the /web/api/v2.1/mobile-integration/provisioning/can-provision-tenant endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/mobile-integration/provisioning/can-provision-tenant endpoint limited to the defined AccountIds scope

## PARAMETERS

### -AccountIds

List of Account IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GroupIds

List of Group IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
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

### -SiteIds

List of Site IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Tenant

Indicates a tenant scope request

```yaml
Type: System.Boolean
DefaultValue: False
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/mobile-integration/provisioning/can-provision-tenant
Required permissions : Mobile Integrations.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant.html)
