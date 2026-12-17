---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Identity
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityIdentityPolicyServicePolicy.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneIdentityIdentityPolicyServicePolicy
---

# Get-SentinelOneIdentityIdentityPolicyServicePolicy

## SYNOPSIS

Get Policy List

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneIdentityIdentityPolicyServicePolicy [-Limit] <long> [[-AccountIds] <string>]
 [[-SiteIds] <string>] [[-GroupIds] <string>] [[-Cursor] <string>] [[-SortBy] <string>]
 [[-SortOrder] <string>] [[-Query] <string>] [[-Status] <string>] [[-ApplyOnWindowsServer] <string>]
 [[-Scope] <string[]>] [[-PolicyType] <string>] [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1IdentityIdentityPolicyServicePolicy

## DESCRIPTION

The Get-SentinelOneIdentityIdentityPolicyServicePolicy cmdlet invokes the GET method of the /web/api/v2.1/identity/identity-policy-service/api/getPolicy endpoint (Get Policy List)

Fetches paginated policy list for a given scope and descendant scopes.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneIdentityIdentityPolicyServicePolicy -Limit 10
```

Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/getPolicy endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneIdentityIdentityPolicyServicePolicy -Limit 10 -AccountIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/getPolicy endpoint limited to the defined AccountIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneIdentityIdentityPolicyServicePolicy -Limit 10 -AllResults
```

Returns every item from the /web/api/v2.1/identity/identity-policy-service/api/getPolicy endpoint by following the pagination cursor

## PARAMETERS

### -AccountIds

Account-level scope.
Provide exactly one of: accountIds, siteIds, or groupIds.

```yaml
Type: System.String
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

### -AllResults

Returns all items from the endpoint by following the pagination cursor

When using this parameter there is no need to use the cursor parameter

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

### -ApplyOnWindowsServer

Filter by Windows server deployment.

Allowed values:
'YES', 'NO'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- apply_on_windows_server
ParameterSets:
- Name: (All)
  Position: 9
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Cursor

Pagination cursor from previous response.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GroupIds

Group-level scope.
Provide exactly one of: accountIds, siteIds, or groupIds.

```yaml
Type: System.String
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

### -Limit

Number of items per page.
Must be 1 or greater.

Default value: 10

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PolicyType

Filter by policy type.

Allowed values:
'CAPOLICY', 'DC', 'CLIENTPOLICY'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 11
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Query

Free-text search query.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 7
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

### -Scope

Filter by scope type(s).

Allowed values:
'ACCOUNT', 'SITE', 'GROUP'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 10
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SiteIds

Site-level scope.
Provide exactly one of: accountIds, siteIds, or groupIds.

```yaml
Type: System.String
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

### -SortBy

Field to sort by.

Allowed values:
'NAME', 'POLICY_STATUS', 'APPLY_ON_CURRENT_SCOPE', 'SCOPE_LEVEL', 'SERVER_DEPLOYMENT_TYPE', 'CREATE_TIMESTAMP', 'CREATED_BY', 'LAST_MODIFIED_BY', 'LAST_TIMESTAMP', 'POLICY_TYPE', 'DOMAIN', 'MFA_CONNECTOR_TYPE'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SortOrder

Sort direction.

Allowed values:
'ASC', 'DESC'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 6
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Status

Filter by policy status.

Allowed values:
'ACTIVE', 'INACTIVE'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 8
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

Endpoint : GET /web/api/v2.1/identity/identity-policy-service/api/getPolicy
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityIdentityPolicyServicePolicy.html)
