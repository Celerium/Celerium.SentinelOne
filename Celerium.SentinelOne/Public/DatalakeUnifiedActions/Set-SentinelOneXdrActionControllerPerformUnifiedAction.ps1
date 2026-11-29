function Set-SentinelOneXdrActionControllerPerformUnifiedAction {
<#
    .SYNOPSIS
        Perform an Action on selected assets/entities

    .DESCRIPTION
        The Set-SentinelOneXdrActionControllerPerformUnifiedAction cmdlet invokes the POST method of the /web/api/v2.1/xdr/action-controller/perform-unified-action endpoint (Perform an Action on selected assets/entities)

        Perform an Action on selected assets/entities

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
        Set-SentinelOneXdrActionControllerPerformUnifiedAction -WhatIf

        Shows the POST request to the /web/api/v2.1/xdr/action-controller/perform-unified-action endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/xdr/action-controller/perform-unified-action
        Required permissions : XDR Inventory.create, XDR Inventory.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DatalakeUnifiedActions/Set-SentinelOneXdrActionControllerPerformUnifiedAction.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrActionControllerPerformUnifiedAction')]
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

        $ResourceUri = "/web/api/v2.1/xdr/action-controller/perform-unified-action"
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
