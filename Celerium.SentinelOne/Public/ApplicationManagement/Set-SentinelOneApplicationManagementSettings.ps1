function Set-SentinelOneApplicationManagementSettings {
<#
    .SYNOPSIS
        Update Application Management Settings

    .DESCRIPTION
        The Set-SentinelOneApplicationManagementSettings cmdlet invokes the POST method of the /web/api/v2.1/application-management/settings endpoint (Update Application Management Settings)

        Update Application Management Settings

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: extensiveLinuxScanEnabled, extensiveScanEnabled, isDefaultPolicy, scanSchedule, vulnerabilitiesScanEnabled
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneApplicationManagementSettings -WhatIf

        Shows the POST request to the /web/api/v2.1/application-management/settings endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/application-management/settings
        Required permissions : N/A
        Optional permissions : Applications Page.scanVulnerabilities, Applications Page.changeVulnerabilitiesScanPolicy

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Set-SentinelOneApplicationManagementSettings.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ApplicationManagementSettings')]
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

        $ResourceUri = "/web/api/v2.1/application-management/settings"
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
