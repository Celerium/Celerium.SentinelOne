---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Internal/Import-SentinelOneModuleSettings.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Import-SentinelOneModuleSettings
---

# Import-SentinelOneModuleSettings

## SYNOPSIS

Imports the SentinelOne BaseURI, API, & JSON configuration information to the current session

## SYNTAX

### Set (Default)

```
Import-SentinelOneModuleSettings [[-SentinelOneConfigPath] <string>]
 [[-SentinelOneConfigFile] <string>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Import-S1ModuleSettings

## DESCRIPTION

The Import-SentinelOneModuleSettings cmdlet imports the SentinelOne BaseURI, API, & JSON configuration
information stored in the SentinelOne configuration file to the users current session

By default the configuration file is stored in the following location:
    $env:USERPROFILE\Celerium.SentinelOne

The SENTINELONE_BASE_URI & SENTINELONE_API_KEY environment variables are also supported and
take precedence over the values stored in the configuration file

## EXAMPLES

### EXAMPLE 1

```powershell
Import-SentinelOneModuleSettings
```

Validates that the configuration file created with the Export-SentinelOneModuleSettings cmdlet exists
then imports the stored data into the current users session

The default location of the SentinelOne configuration file is:
    $env:USERPROFILE\Celerium.SentinelOne\config.psd1

### EXAMPLE 2

```powershell
Import-SentinelOneModuleSettings -SentinelOneConfigPath C:\Celerium.SentinelOne -SentinelOneConfigFile MyConfig.psd1
```

Validates that the configuration file created with the Export-SentinelOneModuleSettings cmdlet exists
then imports the stored data into the current users session

The location of the SentinelOne configuration file in this example is:
    C:\Celerium.SentinelOne\MyConfig.psd1

## PARAMETERS

### -SentinelOneConfigFile

Define the name of the SentinelOne configuration file

By default the configuration file is named:
    config.psd1

```yaml
Type: System.String
DefaultValue: config.psd1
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

### -SentinelOneConfigPath

Define the location to store the SentinelOne configuration file

By default the configuration file is stored in the following location:
    $env:USERPROFILE\Celerium.SentinelOne

```yaml
Type: System.String
DefaultValue: $(Join-Path -Path $Home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.SentinelOne"}else{".Celerium.SentinelOne"}) )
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

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Internal/Import-SentinelOneModuleSettings.html)
