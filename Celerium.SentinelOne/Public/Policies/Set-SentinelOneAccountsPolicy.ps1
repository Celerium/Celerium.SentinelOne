function Set-SentinelOneAccountsPolicy {
<#
    .SYNOPSIS
        Update Account Policy

    .DESCRIPTION
        The Set-SentinelOneAccountsPolicy cmdlet invokes the PUT method of the /web/api/v2.1/accounts/{account_id}/policy endpoint (Update Account Policy)

        Change the policy for the Account given by ID. Best practice: Get the policy of the Account before you attempt to change it. See also: Get Policy.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER AccountId
        Account ID. You can get the ID from the Get accounts command. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: agentLoggingOn, agentNotification, agentUi, agentUiOn, allowRemoteShell, allowUnprotectByApprovedProcess, antiTamperingOn, autoDecommissionDays, autoDecommissionOn, autoFileUpload, autoImmuneOn, autoMitigationAction, cloudValidationOn, createdAt, driftDetectionDelayTime, driverBlocking, dvAttributesPerEventType, engines, forensicsAutoTriggering, identityConfigurationSettings, identityEndpointReporting, identityOn, identityReportInterval, identityThrottlingInterval, identityUpdateInterval, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneAccountsPolicy -AccountId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/accounts/{account_id}/policy endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/accounts/{account_id}/policy
        Required permissions : Policy.edit
        Optional permissions : Remote Ops Forensics.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Policies/Set-SentinelOneAccountsPolicy.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1AccountsPolicy')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'account_id')]
        [ValidateNotNullOrEmpty()]
        [string]$AccountId,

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

        $ResourceUri = "/web/api/v2.1/accounts/$([System.Uri]::EscapeDataString($AccountId))/policy"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'AccountId', 'Data'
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
