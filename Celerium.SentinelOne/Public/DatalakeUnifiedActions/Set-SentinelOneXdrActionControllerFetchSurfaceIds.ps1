function Set-SentinelOneXdrActionControllerFetchSurfaceIds {
<#
    .SYNOPSIS
        Fetch surface ids in case of select all with filters

    .DESCRIPTION
        The Set-SentinelOneXdrActionControllerFetchSurfaceIds cmdlet invokes the POST method of the /web/api/v2.1/xdr/action-controller/fetch-surface-ids endpoint (Fetch surface ids in case of select all with filters)

        Fetch surface ids in case of select all with filters

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - actionPath (string) - Action path
        - id__in (object) - List of selected entity ids
        - id__nin (object) - List of entity ids to exclude from select_all
        - payload (any) - Payload

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneXdrActionControllerFetchSurfaceIds -WhatIf

        Shows the POST request to the /web/api/v2.1/xdr/action-controller/fetch-surface-ids endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/xdr/action-controller/fetch-surface-ids
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DatalakeUnifiedActions/Set-SentinelOneXdrActionControllerFetchSurfaceIds.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrActionControllerFetchSurfaceIds')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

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

        $ResourceUri = "/web/api/v2.1/xdr/action-controller/fetch-surface-ids"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}
