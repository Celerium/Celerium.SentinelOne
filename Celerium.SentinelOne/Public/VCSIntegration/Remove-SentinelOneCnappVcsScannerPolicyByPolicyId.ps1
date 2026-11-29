function Remove-SentinelOneCnappVcsScannerPolicyByPolicyId {
<#
    .SYNOPSIS
        Delete a VCS and CICD scanner policy

    .DESCRIPTION
        The Remove-SentinelOneCnappVcsScannerPolicyByPolicyId cmdlet invokes the DELETE method of the /web/api/v2.1/cnapp/vcs/scanner-policy/{policyId} endpoint (Delete a VCS and CICD scanner policy)

        This endpoint deletes a scanner policy.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER PolicyId
        Defines the policyId value

    .PARAMETER ScopeType
        Defines the scopeType value

    .PARAMETER ScopeIds
        Defines the scopeIds value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneCnappVcsScannerPolicyByPolicyId -PolicyId '1234567890' -ScopeType 'Example' -ScopeIds '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/cnapp/vcs/scanner-policy/{policyId} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/cnapp/vcs/scanner-policy/{policyId}
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Remove-SentinelOneCnappVcsScannerPolicyByPolicyId.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1CnappVcsScannerPolicyByPolicyId')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidateNotNullOrEmpty()]
        [string]$PolicyId,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeType,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/cnapp/vcs/scanner-policy/$([System.Uri]::EscapeDataString($PolicyId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'PolicyId'

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}
