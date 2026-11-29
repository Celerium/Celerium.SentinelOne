function Get-SentinelOneDetectionLibraryPlatformRulesSettings {
<#
    .SYNOPSIS
        Get settings for Managed Detection Rules

    .DESCRIPTION
        The Get-SentinelOneDetectionLibraryPlatformRulesSettings cmdlet invokes the GET method of the /web/api/v2.1/detection-library/platform-rules/settings endpoint (Get settings for Managed Detection Rules)

        Get settings for Managed Detection Rules for the given scope

    .PARAMETER ScopeLevel
        Scope level. Example: "group".

        Allowed values:
        'group', 'global', 'site', 'account'

    .PARAMETER ScopeId
        The Account or Site ID, depending on the scope. Null if the scope is Global. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDetectionLibraryPlatformRulesSettings -ScopeLevel 'group'

        Returns the result of the /web/api/v2.1/detection-library/platform-rules/settings endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/detection-library/platform-rules/settings
        Required permissions : Custom Rules.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneDetectionLibraryPlatformRulesSettings.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DetectionLibraryPlatformRulesSettings')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('group', 'global', 'site', 'account')]
        [string]$ScopeLevel,

        [Parameter(Mandatory = $false)]
        [string]$ScopeId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/detection-library/platform-rules/settings"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}
