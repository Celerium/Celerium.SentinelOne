function Set-SentinelOneSettingsActiveDirectoryScopeMapping {
<#
    .SYNOPSIS
        Set AD FQDNs

    .DESCRIPTION
        The Set-SentinelOneSettingsActiveDirectoryScopeMapping cmdlet invokes the PUT method of the /web/api/v2.1/settings/active-directory/scope-mapping endpoint (Set AD FQDNs)

        Update the Active Directory FQDNs of a Site or Account.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: admin, viewer
        - filter (object) - Filter
            Properties: accountIds, siteIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSettingsActiveDirectoryScopeMapping -WhatIf

        Shows the PUT request to the /web/api/v2.1/settings/active-directory/scope-mapping endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/settings/active-directory/scope-mapping
        Required permissions : Integrations.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Set-SentinelOneSettingsActiveDirectoryScopeMapping.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SettingsActiveDirectoryScopeMapping')]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/settings/active-directory/scope-mapping"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}
