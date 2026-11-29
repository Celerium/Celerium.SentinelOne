function Set-SentinelOneRangerAdSetAckStatus {
<#
    .SYNOPSIS
        Set Acknowledged Status

    .DESCRIPTION
        The Set-SentinelOneRangerAdSetAckStatus cmdlet invokes the POST method of the /web/api/v2.1/ranger-ad/set-ack-status endpoint (Set Acknowledged Status)

        Use the below Cloud API to set acknowledgement status

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER SiteIds
        List of site IDs separated by comma

    .PARAMETER AccountIds
        List of account IDs separated by comma

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Filtering criteria for exposures to acknowledge
            Properties: detectionName, domainName, forestName

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRangerAdSetAckStatus -WhatIf

        Shows the POST request to the /web/api/v2.1/ranger-ad/set-ack-status endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/ranger-ad/set-ack-status
        Required permissions : AD Exposures.Ack or Unack AD Assessment

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ISPM/Set-SentinelOneRangerAdSetAckStatus.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RangerAdSetAckStatus')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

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

        $ResourceUri = "/web/api/v2.1/ranger-ad/set-ack-status"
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
