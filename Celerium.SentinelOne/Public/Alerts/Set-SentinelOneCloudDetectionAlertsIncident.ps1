function Set-SentinelOneCloudDetectionAlertsIncident {
<#
    .SYNOPSIS
        Update Threat Incident

    .DESCRIPTION
        The Set-SentinelOneCloudDetectionAlertsIncident cmdlet invokes the POST method of the /web/api/v2.1/cloud-detection/alerts/incident endpoint (Update Threat Incident)

        Update the incident details of an alert.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: incidentStatus
        - filter (object) - Filter
            Properties: accountIds, analystVerdict, containerImageName__contains, containerLabels__contains, containerName__contains, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, groupIds, ids, incidentStatus, k8sCluster__contains, k8sControllerLabels__contains, k8sControllerName__contains, k8sNamespaceLabels__contains, k8sNamespaceName__contains, k8sNode__contains, k8sPodLabels__contains, k8sPod__contains, limit, machineType, origAgentName__contains, origAgentOsRevision__contains, origAgentUuid__contains, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneCloudDetectionAlertsIncident -WhatIf

        Shows the POST request to the /web/api/v2.1/cloud-detection/alerts/incident endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/cloud-detection/alerts/incident
        Required permissions : Custom Alerts.updateIncidentStatus

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Alerts/Set-SentinelOneCloudDetectionAlertsIncident.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1CloudDetectionAlertsIncident')]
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

        $ResourceUri = "/web/api/v2.1/cloud-detection/alerts/incident"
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
