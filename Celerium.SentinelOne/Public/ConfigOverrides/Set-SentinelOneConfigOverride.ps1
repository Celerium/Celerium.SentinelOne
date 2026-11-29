function Set-SentinelOneConfigOverride {
<#
    .SYNOPSIS
        Create Config Override

    .DESCRIPTION
        The Set-SentinelOneConfigOverride cmdlet invokes the POST method of the /web/api/v2.1/config-override endpoint (Create Config Override)

        Override the configuration of Agents that match the filter. Best practice: Run "support-actions/config" to get the complete syntax. This command requires a Global user or Support.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: account, agentVersion, config, description, group, name, osType, scope, site, versionOption
        - filter (object) - Filter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneConfigOverride -WhatIf

        Shows the POST request to the /web/api/v2.1/config-override endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/config-override
        Required permissions : Policy Override.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ConfigOverrides/Set-SentinelOneConfigOverride.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ConfigOverride')]
    param (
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

        $ResourceUri = "/web/api/v2.1/config-override"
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
