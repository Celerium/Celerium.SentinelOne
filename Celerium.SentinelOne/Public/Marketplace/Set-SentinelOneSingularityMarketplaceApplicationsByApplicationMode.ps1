function Set-SentinelOneSingularityMarketplaceApplicationsByApplicationMode {
<#
    .SYNOPSIS
        Enable Or Disable Application

    .DESCRIPTION
        The Set-SentinelOneSingularityMarketplaceApplicationsByApplicationMode cmdlet invokes the POST method of the /web/api/v2.1/singularity-marketplace/applications/{applicationMode} endpoint (Enable Or Disable Application)

        Use this command to enable or disable application integrations that match the filter.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ApplicationMode
        Defines the applicationMode value

        Allowed values:
        'enable', 'disable'

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object)
            Properties: accountIds, applicationId, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSingularityMarketplaceApplicationsByApplicationMode -ApplicationMode 'enable' -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/singularity-marketplace/applications/{applicationMode} endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/singularity-marketplace/applications/{applicationMode}
        Required permissions : Singularity Marketplace.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Set-SentinelOneSingularityMarketplaceApplicationsByApplicationMode.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SingularityMarketplaceApplicationsByApplicationMode')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('enable', 'disable')]
        [string]$ApplicationMode,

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

        $ResourceUri = "/web/api/v2.1/singularity-marketplace/applications/$([System.Uri]::EscapeDataString($ApplicationMode))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ApplicationMode', 'Data'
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
