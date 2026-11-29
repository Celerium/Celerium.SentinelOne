function Set-SentinelOneUpgradePolicyPolicy {
<#
    .SYNOPSIS
        Create Policy

    .DESCRIPTION
        The Set-SentinelOneUpgradePolicyPolicy cmdlet invokes the POST method of the /web/api/v2.1/upgrade-policy/policy endpoint (Create Policy)

        Add policy

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - activatedAt (string)
        - allEndpoints (boolean)
        - createdAt (string)
        - description (string)
        - id (string)
        - isActive (boolean)
        - isScheduled (boolean)
        - maxRetries (integer)
        - name (string)
        - osType (string)
        - package (object)
            Properties: build, fileId, major, minor
        - priority (integer)
        - scopeId (string)
        - scopeLevel (string)
        - tags (array)
        - updatedAt (string)

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUpgradePolicyPolicy -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/upgrade-policy/policy endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/upgrade-policy/policy
        Required permissions : Auto-Upgrade Policy.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicyPolicy.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UpgradePolicyPolicy')]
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

        $ResourceUri = "/web/api/v2.1/upgrade-policy/policy"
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
