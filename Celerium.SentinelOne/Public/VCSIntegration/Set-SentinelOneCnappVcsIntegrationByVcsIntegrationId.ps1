function Set-SentinelOneCnappVcsIntegrationByVcsIntegrationId {
<#
    .SYNOPSIS
        Update a VCS integration

    .DESCRIPTION
        The Set-SentinelOneCnappVcsIntegrationByVcsIntegrationId cmdlet invokes the PUT method of the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId} endpoint (Update a VCS integration)

        This endpoint allows users to update configuration details for a VCS integration.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER VcsIntegrationId
        Defines the vcsIntegrationId value

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object)
            Properties: description, settings, tags, title

    .PARAMETER ScopeType
        Defines the scopeType value

    .PARAMETER ScopeIds
        Defines the scopeIds value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneCnappVcsIntegrationByVcsIntegrationId -VcsIntegrationId '1234567890' -Data @{ data = @{} } -ScopeType 'Example' -ScopeIds '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Set-SentinelOneCnappVcsIntegrationByVcsIntegrationId.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1CnappVcsIntegrationByVcsIntegrationId')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidateNotNullOrEmpty()]
        [string]$VcsIntegrationId,

        [Parameter(Mandatory = $true)]
        [object]$Data,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeType,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeIds,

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

        $ResourceUri = "/web/api/v2.1/cnapp/vcs/integration/$([System.Uri]::EscapeDataString($VcsIntegrationId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'VcsIntegrationId', 'Data'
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
