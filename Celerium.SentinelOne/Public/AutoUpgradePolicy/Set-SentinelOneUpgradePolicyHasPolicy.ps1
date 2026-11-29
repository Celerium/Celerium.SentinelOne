function Set-SentinelOneUpgradePolicyHasPolicy {
<#
    .SYNOPSIS
        Has Policy

    .DESCRIPTION
        The Set-SentinelOneUpgradePolicyHasPolicy cmdlet invokes the POST method of the /web/api/v2.1/upgrade-policy/has-policy endpoint (Has Policy)

        Has policy

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - groups (array) - List of Group IDs to filter by. Example: '225494730938493804,225494730938493915'.
        - osType (string) - OS type, one of 'linux', 'macos' or 'windows'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUpgradePolicyHasPolicy -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/upgrade-policy/has-policy endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/upgrade-policy/has-policy
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicyHasPolicy.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UpgradePolicyHasPolicy')]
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

        $ResourceUri = "/web/api/v2.1/upgrade-policy/has-policy"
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
