function Set-SentinelOneUpgradePolicySetInheriting {
<#
    .SYNOPSIS
        Set Scope Inheriting

    .DESCRIPTION
        The Set-SentinelOneUpgradePolicySetInheriting cmdlet invokes the PUT method of the /web/api/v2.1/upgrade-policy/set-inheriting endpoint (Set Scope Inheriting)

        Set Scope Inheriting

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - isInheriting (boolean) - True if policies are inherited from the higher scopes, false otherwise.
        - scopeId (string) - Scope ID
        - scopeLevel (string) - Scope level, one of 'account', 'group', 'site' or 'tenant'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUpgradePolicySetInheriting -Data @{ data = @{} } -WhatIf

        Shows the PUT request to the /web/api/v2.1/upgrade-policy/set-inheriting endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/upgrade-policy/set-inheriting
        Required permissions : Auto-Upgrade Policy.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicySetInheriting.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UpgradePolicySetInheriting')]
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

        $ResourceUri = "/web/api/v2.1/upgrade-policy/set-inheriting"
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
