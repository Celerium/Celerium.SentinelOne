function Set-SentinelOneUpgradePolicyPolicyByPolicyidPost {
<#
    .SYNOPSIS
        Policy Action

    .DESCRIPTION
        The Set-SentinelOneUpgradePolicyPolicyByPolicyidPost cmdlet invokes the POST method of the /web/api/v2.1/upgrade-policy/policy/{policyid} endpoint (Policy Action)

        Perform action on a certain policy

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Policyid
        Policy id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - action (string) - Policy action, one of 'delete', 'activate' or 'deactivate'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUpgradePolicyPolicyByPolicyidPost -Policyid '1234567890' -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/upgrade-policy/policy/{policyid} endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/upgrade-policy/policy/{policyid}
        Required permissions : Auto-Upgrade Policy.policyAction

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicyPolicyByPolicyidPost.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UpgradePolicyPolicyByPolicyidPost')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidateNotNullOrEmpty()]
        [string]$Policyid,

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

        $ResourceUri = "/web/api/v2.1/upgrade-policy/policy/$([System.Uri]::EscapeDataString($Policyid))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Policyid', 'Data'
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
