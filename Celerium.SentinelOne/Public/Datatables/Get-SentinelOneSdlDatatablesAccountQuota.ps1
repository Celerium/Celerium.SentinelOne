function Get-SentinelOneSdlDatatablesAccountQuota {
<#
    .SYNOPSIS
        Get datatables account quota

    .DESCRIPTION
        The Get-SentinelOneSdlDatatablesAccountQuota cmdlet invokes the GET method of the /sdl/v2/api/datatables:account-quota endpoint (Get datatables account quota)

        Returns the account's datatable storage, count quota, and the maximum file upload size. Results reflects account-level limits rather than per-datatable visibility.

    .PARAMETER XRequestId
        Optional caller-supplied trace id. When present, it is used as the request's correlation id and is always included in the logged event attributes for this request.

    .PARAMETER S1Scope
        Optional scope override, of the form '<accountScopeId>:<siteScopeId>' or just '<accountScopeId>'. Determines whether the operation applies at global, account, or site scope.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSdlDatatablesAccountQuota

        Returns the result of the /sdl/v2/api/datatables:account-quota endpoint

    .NOTES
        Endpoint : GET /sdl/v2/api/datatables:account-quota
        Required permissions : Datatables.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Datatables/Get-SentinelOneSdlDatatablesAccountQuota.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SdlDatatablesAccountQuota')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$XRequestId,

        [Parameter(Mandatory = $false)]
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

        $ResourceUri = "/sdl/v2/api/datatables:account-quota"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'XRequestId', 'S1Scope'
        if ($PSBoundParameters.ContainsKey('XRequestId')) { $RequestHeaders['x-request-id'] = $XRequestId }
        if ($PSBoundParameters.ContainsKey('S1Scope')) { $RequestHeaders['S1-Scope'] = $S1Scope }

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
