function Set-SentinelOneFiltersDvById {
<#
    .SYNOPSIS
        [DEPRECATED] Update Deep Visibility Filter

    .DESCRIPTION
        The Set-SentinelOneFiltersDvById cmdlet invokes the PUT method of the /web/api/v2.1/filters/dv/{filter_id} endpoint ([DEPRECATED] Update Deep Visibility Filter)

        Change a saved Deep Visibility filter. To get the ID and fields to change, run Get Deep Visibility Filters.

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER FilterId
        Filter ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: filterFields, frequency, name, notifications, recipients
        - filter (object) - Filter
            Properties: accountIds, groupIds, scope_level, siteIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneFiltersDvById -FilterId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/filters/dv/{filter_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/filters/dv/{filter_id}
        Required permissions : Deep Visibility.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Filters/Set-SentinelOneFiltersDvById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1FiltersDvById')]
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

        $ResourceUri = "/web/api/v2.1/filters/dv/$([System.Uri]::EscapeDataString($FilterId))"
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
