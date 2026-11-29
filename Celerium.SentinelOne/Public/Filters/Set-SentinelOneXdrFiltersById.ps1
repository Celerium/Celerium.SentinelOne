function Set-SentinelOneXdrFiltersById {
<#
    .SYNOPSIS
        Update Filter

    .DESCRIPTION
        The Set-SentinelOneXdrFiltersById cmdlet invokes the PUT method of the /web/api/v2.1/xdr/filters/{filter_id} endpoint (Update Filter)

        Update an existing filter

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER FilterId
        Filter ID

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object)
            Properties: filterFields, name
        - filter (object) - Filter scope

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneXdrFiltersById -FilterId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/xdr/filters/{filter_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/xdr/filters/{filter_id}
        Required permissions : XDR Inventory.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Filters/Set-SentinelOneXdrFiltersById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrFiltersById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'filter_id')]
        [ValidateNotNullOrEmpty()]
        [string]$FilterId,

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

        $ResourceUri = "/web/api/v2.1/xdr/filters/$([System.Uri]::EscapeDataString($FilterId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'FilterId', 'Data'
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
