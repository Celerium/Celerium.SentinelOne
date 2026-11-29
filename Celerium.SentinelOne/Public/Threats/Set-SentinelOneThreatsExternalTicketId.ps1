function Set-SentinelOneThreatsExternalTicketId {
<#
    .SYNOPSIS
        Update Threat External Ticket ID

    .DESCRIPTION
        The Set-SentinelOneThreatsExternalTicketId cmdlet invokes the POST method of the /web/api/v2.1/threats/external-ticket-id endpoint (Update Threat External Ticket ID)

        Change the external ticket ID of a threat.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: externalTicketId
        - filter (object) - Filter
            Properties: accountIds, agentIds, agentIsActive, agentMachineTypes, agentMachineTypesNin, agentTagsData, agentVersions, agentVersionsNin, analystVerdicts, analystVerdictsNin, awsRole__contains, awsSecurityGroups__contains, awsSubnetIds__contains, azureResourceGroup__contains, classificationSources, classificationSourcesNin, classifications, classificationsNin, cloudAccount__contains, cloudImage__contains, cloudInstanceId__contains, cloudInstanceSize__contains, cloudLocation__contains, cloudNetwork__contains, cloudProvider, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneThreatsExternalTicketId -WhatIf

        Shows the POST request to the /web/api/v2.1/threats/external-ticket-id endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/threats/external-ticket-id
        Required permissions : Threats.updateExternalTicketId

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Threats/Set-SentinelOneThreatsExternalTicketId.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ThreatsExternalTicketId')]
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

        $ResourceUri = "/web/api/v2.1/threats/external-ticket-id"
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
