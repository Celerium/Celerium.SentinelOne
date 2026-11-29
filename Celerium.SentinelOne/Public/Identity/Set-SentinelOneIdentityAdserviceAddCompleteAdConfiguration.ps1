function Set-SentinelOneIdentityAdserviceAddCompleteAdConfiguration {
<#
    .SYNOPSIS
        Add complete AD configuration

    .DESCRIPTION
        The Set-SentinelOneIdentityAdserviceAddCompleteAdConfiguration cmdlet invokes the POST method of the /web/api/v2.1/identity/adservice/api/addCompleteAdConfiguration endpoint (Add complete AD configuration)

        Add a new AD configuration together with its refresh schedule configuration

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Enter exactly one scope based on the user's scope level: use accountIds for account-scoped users, siteIds for site-scoped users, or groupIds for group-scoped...
            Properties: accountIds, groupIds, siteIds
        - input (object)
            Properties: adConfigurationInput, adRefreshScheduleConfigurationInput

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneIdentityAdserviceAddCompleteAdConfiguration -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/identity/adservice/api/addCompleteAdConfiguration endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/identity/adservice/api/addCompleteAdConfiguration
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Set-SentinelOneIdentityAdserviceAddCompleteAdConfiguration.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1IdentityAdserviceAddCompleteAdConfiguration')]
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

        $ResourceUri = "/web/api/v2.1/identity/adservice/api/addCompleteAdConfiguration"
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
