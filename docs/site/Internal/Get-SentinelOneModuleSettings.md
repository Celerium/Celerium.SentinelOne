---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Internal/Get-SentinelOneModuleSettings.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneModuleSettings
---

# Get-SentinelOneModuleSettings

## SYNOPSIS

Gets the saved SentinelOne configuration settings

## SYNTAX

### Index (Default)

```
Get-SentinelOneModuleSettings [[-SentinelOneConfigPath] <string>]
 [[-SentinelOneConfigFile] <string>] [-OpenConfigFile] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ModuleSettings

## DESCRIPTION

The Get-SentinelOneModuleSettings cmdlet gets the saved SentinelOne configuration settings
from the local system

By default the configuration file is stored in the following location:
    $env:USERPROFILE\Celerium.SentinelOne

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneModuleSettings
```

Gets the contents of the configuration file that was created with the
Export-SentinelOneModuleSettings

The default location of the SentinelOne configuration file is:
    $env:USERPROFILE\Celerium.SentinelOne\config.psd1

### EXAMPLE 2

```powershell
Get-SentinelOneModuleSettings -SentinelOneConfigPath C:\Celerium.SentinelOne -SentinelOneConfigFile MyConfig.psd1 -OpenConfigFile
```

Opens the configuration file from the defined location in the default editor

The location of the SentinelOne configuration file in this example is:
    C:\Celerium.SentinelOne\MyConfig.psd1

## PARAMETERS

### -OpenConfigFile

Opens the SentinelOne configuration file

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

- [](https://celerium.github.io/Celerium.SentinelOne/site/Internal/Get-SentinelOneModuleSettings.html)
