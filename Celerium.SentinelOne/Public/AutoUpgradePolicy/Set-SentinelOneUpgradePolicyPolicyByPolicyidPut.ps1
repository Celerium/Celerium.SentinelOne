function Set-SentinelOneUpgradePolicyPolicyByPolicyidPut {
<#
    .SYNOPSIS
        Update Policy

    .DESCRIPTION
        The Set-SentinelOneUpgradePolicyPolicyByPolicyidPut cmdlet invokes the PUT method of the /web/api/v2.1/upgrade-policy/policy/{policyid} endpoint (Update Policy)

        Update existing policy

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Policyid
        Policy id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - allEndpoints (boolean) - Affected endpoints. 'true' if the policy is applied to all endpoints. If 'false', tags must be provided.
        - description (string) - Policy description
        - isActive (boolean) - 'true' if policy is active, 'false' if policy is disabled
        - isScheduled (boolean) - In case of maintenance window selected, scheduling an upgrade for maintenance window
        - maxRetries (integer) - Maximum number of upgrade retries for an endpoint in case of retriable failure. If provided, it should be a positive integer. Defaults to 5.
        - name (string) - Policy name. This name will be used for creating tasks. Should be unique.
        - osType (string) - OS type, one of 'linux', 'macos' or 'windows'
        - package (object)
            Properties: build, fileId, major, minor
        - scopeId (string) - Scope ID
        - scopeLevel (string) - Scope level, one of 'account', 'group', 'site' or 'tenant'
        - tags (array) - Tags for policy application. If provided, AllEndpoints should be false.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUpgradePolicyPolicyByPolicyidPut -Policyid '1234567890' -Data @{ data = @{} } -WhatIf

        Shows the PUT request to the /web/api/v2.1/upgrade-policy/policy/{policyid} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/upgrade-policy/policy/{policyid}
        Required permissions : Auto-Upgrade Policy.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicyPolicyByPolicyidPut.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UpgradePolicyPolicyByPolicyidPut')]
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
