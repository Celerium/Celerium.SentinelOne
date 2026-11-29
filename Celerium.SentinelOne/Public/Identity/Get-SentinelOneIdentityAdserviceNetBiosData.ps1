function Get-SentinelOneIdentityAdserviceNetBiosData {
<#
    .SYNOPSIS
        Fetch NetBIOS data

    .DESCRIPTION
        The Get-SentinelOneIdentityAdserviceNetBiosData cmdlet invokes the GET method of the /web/api/v2.1/identity/adservice/api/netBios-data endpoint (Fetch NetBIOS data)

        Fetch NetBIOS data for specified AD IDs

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

    .PARAMETER AccountIds
        List of account IDs separated by comma

    .PARAMETER SiteIds
        List of site IDs separated by comma

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneIdentityAdserviceNetBiosData -Data @{ data = @{} }

        Returns the result of the /web/api/v2.1/identity/adservice/api/netBios-data endpoint

    .EXAMPLE
        Get-SentinelOneIdentityAdserviceNetBiosData -Data @{ data = @{} } -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/identity/adservice/api/netBios-data endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/identity/adservice/api/netBios-data
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityAdserviceNetBiosData.html
#>

    [CmdletBinding()]
    [Alias('Get-S1IdentityAdserviceNetBiosData')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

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

        $ResourceUri = "/web/api/v2.1/identity/adservice/api/netBios-data"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}
