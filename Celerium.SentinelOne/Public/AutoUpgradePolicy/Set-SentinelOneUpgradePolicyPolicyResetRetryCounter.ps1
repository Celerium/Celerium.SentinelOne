function Set-SentinelOneUpgradePolicyPolicyResetRetryCounter {
<#
    .SYNOPSIS
        Reset Policy Retry Counter

    .DESCRIPTION
        The Set-SentinelOneUpgradePolicyPolicyResetRetryCounter cmdlet invokes the PUT method of the /web/api/v2.1/upgrade-policy/policy/{policyid}/reset-retry-counter endpoint (Reset Policy Retry Counter)

        Reset the number of times an Agent upgrade will be retried if the original upgrade attempt fails.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Policyid
        Policy ID

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUpgradePolicyPolicyResetRetryCounter -Policyid '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/upgrade-policy/policy/{policyid}/reset-retry-counter endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/upgrade-policy/policy/{policyid}/reset-retry-counter
        Required permissions : Auto-Upgrade Policy.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicyPolicyResetRetryCounter.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UpgradePolicyPolicyResetRetryCounter')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidateNotNullOrEmpty()]
        [string]$Policyid,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/upgrade-policy/policy/$([System.Uri]::EscapeDataString($Policyid))/reset-retry-counter"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Policyid'

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}
