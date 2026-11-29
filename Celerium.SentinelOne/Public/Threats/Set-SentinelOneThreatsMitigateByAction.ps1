function Set-SentinelOneThreatsMitigateByAction {
<#
    .SYNOPSIS
        Mitigate Threats

    .DESCRIPTION
        The Set-SentinelOneThreatsMitigateByAction cmdlet invokes the POST method of the /web/api/v2.1/threats/mitigate/{action} endpoint (Mitigate Threats)

        Apply a mitigation action to a group of threats that match the filter. Valid values for mitigation: "kill", "quarantine", "remediate", "rollback-remediation", "un-quarantine","network-quarantine".
        Your user role must have permissions to mitigate threats - Admin, IR Team, SOC. Only threats which you have permission to mitigate are countedas "affected" in response field.
        Rollback is applied only on Windows. Remediate is applied only on macOS and Windows.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Action
        Mitigation action. Example: "kill".

        Allowed values:
        'kill', 'remediate', 'rollback-remediation', 'quarantine', 'un-quarantine', 'remove_macros', 'restore_macros'

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
        - filter (object) - Use any of the filtering options to control the list of affected threats. You can use any combination of filters to narrow down the list (For example "apply ...
            Properties: accountIds, agentIds, agentIsActive, agentMachineTypes, agentMachineTypesNin, agentTagsData, agentVersions, agentVersionsNin, analystVerdicts, analystVerdictsNin, awsRole__contains, awsSecurityGroups__contains, awsSubnetIds__contains, azureResourceGroup__contains, classificationSources, classificationSourcesNin, classifications, classificationsNin, cloudAccount__contains, cloudImage__contains, cloudInstanceId__contains, cloudInstanceSize__contains, cloudLocation__contains, cloudNetwork__contains, cloudProvider, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneThreatsMitigateByAction -Action 'kill' -WhatIf

        Shows the POST request to the /web/api/v2.1/threats/mitigate/{action} endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/threats/mitigate/{action}
        Required permissions : N/A
        Optional permissions : Threats.kill, Threats.quarantine, Threats.unquarantine, Threats.remediate, Threats.rollback, Threats.removeMacro, Threats.restoreMacro

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Threats/Set-SentinelOneThreatsMitigateByAction.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ThreatsMitigateByAction')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('kill', 'remediate', 'rollback-remediation', 'quarantine', 'un-quarantine', 'remove_macros', 'restore_macros')]
        [string]$Action,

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

        $ResourceUri = "/web/api/v2.1/threats/mitigate/$([System.Uri]::EscapeDataString($Action))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Action', 'Data'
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
