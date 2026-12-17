---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Internal/Invoke-SentinelOneRequest.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Invoke-SentinelOneRequest
---

# Invoke-SentinelOneRequest

## SYNOPSIS

Makes an API request to SentinelOne

## SYNTAX

### __AllParameterSets

```
Invoke-SentinelOneRequest [[-Method] <string>] [-ResourceURI] <string> [[-UriFilter] <hashtable>]
 [[-MultiValueParameter] <string[]>] [[-Headers] <hashtable>] [[-Data] <Object>]
 [[-OutFile] <string>] [-AllResults] [-Raw] [-Destructive] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Invoke-S1Request

## DESCRIPTION

The Invoke-SentinelOneRequest cmdlet invokes an API request to the SentinelOne API

This is an internal function that is used by all public functions

GET requests are read-only.
Any request that is not a GET request (or a GET request that
is marked as -Destructive) is a write request.
Write requests are never retried

By default only the data of a response is returned.
Use -Raw to return the full response
(data, pagination, & errors).
Binary responses (such as a downloaded file) are returned as a
byte array or saved to a file with -OutFile

## EXAMPLES

### EXAMPLE 1

```powershell
Invoke-SentinelOneRequest -Method GET -ResourceURI '/web/api/v2.1/accounts' -UriFilter @{ limit = 10 }
```

Invoke a rest method against the defined resource using the provided query parameters

### EXAMPLE 2

```powershell
Invoke-SentinelOneRequest -ResourceURI '/web/api/v2.1/sites' -UriFilter @{ accountIds = '1234567890' } -AllResults
```

Returns every site under the account by following the pagination cursor

### EXAMPLE 3

```powershell
Invoke-SentinelOneRequest -Method POST -ResourceURI '/web/api/v2.1/example' -Data @{ data = @{} }
```

Sends a write request with a JSON body

### EXAMPLE 4

```powershell
Invoke-SentinelOneRequest -ResourceURI '/web/api/v2.1/update/agent/download/1234567890' -OutFile '.\agent.msi'
```

Saves the downloaded file & returns the file object

## PARAMETERS

### -AllResults

Returns all items from an endpoint by following the pagination cursor

Ignored for write requests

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

### -Data

Optional object to send as the JSON request body

A string is sent as is and must already be JSON, any other object is converted to JSON

```yaml
Type: System.Object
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

### -Destructive

Marks a GET request as a write request, used by the few GET endpoints that change data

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

### -Headers

Hashtable of additional request headers

The Authorization header cannot be overwritten

```yaml
Type: System.Collections.Hashtable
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

### -Method

Defines the type of API method to use

Allowed values:
'GET', 'POST', 'PUT', 'PATCH', 'DELETE'

```yaml
Type: System.String
DefaultValue: GET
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

### -MultiValueParameter

Defines the names of the UriFilter keys that must be sent as repeated
key\value pairs instead of a comma separated list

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

### -OutFile

Saves the response to the defined file instead of returning it, used by endpoints that
download a file

The file object is returned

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

### -Raw

Returns the full API response object (data, pagination, & errors)
instead of only the data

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

### -ResourceURI

Defines the resource uri (url) path to use when creating the API call

The path is appended to the base URI defined by Add-SentinelOneBaseURI

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -UriFilter

Hashtable of query string parameters to append to the resource uri

Arrays are sent as comma separated lists, dates are converted to UTC,
and booleans are sent as lowercase true\false values

```yaml
Type: System.Collections.Hashtable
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Internal/Invoke-SentinelOneRequest.html)
