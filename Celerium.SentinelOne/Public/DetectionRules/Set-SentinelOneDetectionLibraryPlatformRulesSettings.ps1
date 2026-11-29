function Set-SentinelOneDetectionLibraryPlatformRulesSettings {
<#
    .SYNOPSIS
        Update settings for Managed Detection Rules

    .DESCRIPTION
        The Set-SentinelOneDetectionLibraryPlatformRulesSettings cmdlet invokes the PUT method of the /web/api/v2.1/detection-library/platform-rules/settings endpoint (Update settings for Managed Detection Rules)

        Update settings for Managed Detection Rules

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - autoDefault (string) - Set to On to enable all auto default Platform Detection Rules. Set to Off to stop auto enabling all future Auto Default Platform Detection Rules.
        - core (string) - Set to On to enable all Core Platform Detection Rules. Set to Off to stop auto enabling all future Core Platform Detection Rules.
        - disableInheritance (boolean) - Set to true to disable Platform Detection settings inheritance from the parent scope.
        - emergingThreat (string) - Set to On to auto enable all future Emerging Threat Platform Detection Rules. Set to Off to stop auto enabling all future Emerging Threat Platform Detection ...
        - scopeId (string) - The Account or Site ID, depending on the scope. Null if the scope is Global.
        - scopeLevel (string) - Scope level.
        - smartDefault (string) - Set to On to enable all smart default Platform Detection Rules. Set to Off to stop auto enabling all future Smart Default Platform Detection Rules.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneDetectionLibraryPlatformRulesSettings -WhatIf

        Shows the PUT request to the /web/api/v2.1/detection-library/platform-rules/settings endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/detection-library/platform-rules/settings
        Required permissions : Custom Rules.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneDetectionLibraryPlatformRulesSettings.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1DetectionLibraryPlatformRulesSettings')]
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

        $ResourceUri = "/web/api/v2.1/detection-library/platform-rules/settings"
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
