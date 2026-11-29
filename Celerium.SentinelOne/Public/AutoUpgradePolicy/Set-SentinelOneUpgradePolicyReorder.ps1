function Set-SentinelOneUpgradePolicyReorder {
<#
    .SYNOPSIS
        Reorder Policies

    .DESCRIPTION
        The Set-SentinelOneUpgradePolicyReorder cmdlet invokes the PUT method of the /web/api/v2.1/upgrade-policy/reorder endpoint (Reorder Policies)

        Reorder policies

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - policies (array) - List of policy IDs and their new order. Example: {"id":"2ad5fdd3-7f9d-4969-9d52-3560fcb482fb","order":0},{"id":"b448ed4e-545f-442d-ad20-624876e85e84","order"...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUpgradePolicyReorder -Data @{ data = @{} } -WhatIf

        Shows the PUT request to the /web/api/v2.1/upgrade-policy/reorder endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/upgrade-policy/reorder
        Required permissions : Auto-Upgrade Policy.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicyReorder.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UpgradePolicyReorder')]
    param (
        [Parameter(Mandatory = $true)]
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

        $ResourceUri = "/web/api/v2.1/upgrade-policy/reorder"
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
