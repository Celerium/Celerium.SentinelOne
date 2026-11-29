function Get-SentinelOneUriParameter {
<#
    .SYNOPSIS
        Gets the query string parameters from a public function

    .DESCRIPTION
        The Get-SentinelOneUriParameter cmdlet filters the bound parameters of a public
        function down to only the ones that are sent as query string parameters

        PowerShell common parameters, module parameters (AllResults, Raw, & OutFile), and any
        parameter used elsewhere in the request (path & header parameters) are removed

        This is an internal helper function that is used by all public functions

    .PARAMETER BoundParameter
        The $PSBoundParameters hashtable of the calling function

    .PARAMETER Exclude
        Names of parameters that are not query string parameters

    .PARAMETER NameMap
        Hashtable that maps a PowerShell parameter name to the API parameter name

        Parameters that are not in the NameMap are sent to the API with the first letter in lower case
        Example: The AccountIds parameter is sent as accountIds

    .EXAMPLE
        Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'AccountId'

        Returns a hashtable of all bound parameters except common parameters & AccountId

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Get-SentinelOneUriParameter.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UriParameter')]
    [OutputType([hashtable])]
    param (
        [Parameter(Mandatory = $true)]
        [hashtable]$BoundParameter,

        [Parameter(Mandatory = $false)]
        [string[]]$Exclude = @(),

        [Parameter(Mandatory = $false)]
        [hashtable]$NameMap = @{}
    )

    begin {

        $ExcludedParameters = @(
            'Debug', 'ErrorAction', 'ErrorVariable', 'InformationAction', 'InformationVariable', 'OutBuffer', 'OutVariable',
            'PipelineVariable', 'ProgressAction', 'Verbose', 'WarningAction', 'WarningVariable', 'WhatIf', 'Confirm',
            'AllResults', 'Raw', 'OutFile'
        ) + $Exclude

    }

    process {

        $UriFilter = @{}

        foreach ($Key in $BoundParameter.Keys) {

            if ($ExcludedParameters -contains $Key) { continue }

            $ApiName = if ($NameMap.ContainsKey($Key)) { $NameMap[$Key] } else { $Key.Substring(0,1).ToLowerInvariant() + $Key.Substring(1) }
            $UriFilter[$ApiName] = $BoundParameter[$Key]

        }

        return $UriFilter

    }

    end {}

}
