function Get-SentinelOneSdlDatatables {
<#
    .SYNOPSIS
        List datatables / Get datatable

    .DESCRIPTION
        Parameter set [ List ] - The Get-SentinelOneSdlDatatables cmdlet invokes the GET method of the /sdl/v2/api/datatables endpoint (List datatables)

        Lists metadata for all datatables visible to the current user and given scope.

        Parameter set [ ById ] - The Get-SentinelOneSdlDatatables cmdlet invokes the GET method of the /sdl/v2/api/datatables/{id} endpoint (Get datatable)

        Returns the metadata of a lookup table.

    .PARAMETER XRequestId
        Optional caller-supplied trace id. When present, it is used as the request's correlation id and is always included in the logged event attributes for this request.

    .PARAMETER S1Scope
        Optional scope override, of the form '<accountScopeId>:<siteScopeId>' or just '<accountScopeId>'. Determines whether the operation applies at global, account, or site scope.

    .PARAMETER Id
        Unique identifier of the datatable.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSdlDatatables

        Returns the result of the /sdl/v2/api/datatables endpoint

    .EXAMPLE
        Get-SentinelOneSdlDatatables -Id '1234567890'

        Returns the result of the /sdl/v2/api/datatables/{id} endpoint

    .NOTES
        Endpoint : GET /sdl/v2/api/datatables
        Endpoint : GET /sdl/v2/api/datatables/{id}
        Required permissions : Datatables.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Datatables/Get-SentinelOneSdlDatatables.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-S1SdlDatatables', 'Get-SentinelOneSdlDatatablesById', 'Get-S1SdlDatatablesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [string]$XRequestId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [string]$S1Scope,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $RequestHeaders = @{}

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/sdl/v2/api/datatables/$([System.Uri]::EscapeDataString($Id))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'XRequestId', 'S1Scope'
                if ($PSBoundParameters.ContainsKey('XRequestId')) { $RequestHeaders['x-request-id'] = $XRequestId }
                if ($PSBoundParameters.ContainsKey('S1Scope')) { $RequestHeaders['S1-Scope'] = $S1Scope }
            }
            default {
                $ResourceUri = "/sdl/v2/api/datatables"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'XRequestId', 'S1Scope'
                if ($PSBoundParameters.ContainsKey('XRequestId')) { $RequestHeaders['x-request-id'] = $XRequestId }
                if ($PSBoundParameters.ContainsKey('S1Scope')) { $RequestHeaders['S1-Scope'] = $S1Scope }
            }
        }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}
