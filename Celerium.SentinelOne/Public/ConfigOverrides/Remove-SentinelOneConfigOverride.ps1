function Remove-SentinelOneConfigOverride {
<#
    .SYNOPSIS
        Delete Config Overrides / Delete Config Override

    .DESCRIPTION
        Parameter set [ List ] - The Remove-SentinelOneConfigOverride cmdlet invokes the DELETE method of the /web/api/v2.1/config-override endpoint (Delete Config Overrides)

        Delete overrides value. To get the required IDs, run "config-override".

        Parameter set [ ById ] - The Remove-SentinelOneConfigOverride cmdlet invokes the DELETE method of the /web/api/v2.1/config-override/{override_id} endpoint (Delete Config Override)

        Delete an override value. To get the required ID, run "config-override".

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Filter
            Properties: accountIds, agentIds, agentVersions, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, description__like, groupIds, ids, name__like, osTypes, query, siteIds, tenant, versionOption

    .PARAMETER OverrideId
        Config override object ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneConfigOverride -WhatIf

        Shows the DELETE request to the /web/api/v2.1/config-override endpoint without sending it

    .EXAMPLE
        Remove-SentinelOneConfigOverride -OverrideId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/config-override/{override_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/config-override
        Endpoint : DELETE /web/api/v2.1/config-override/{override_id}
        Required permissions : Policy Override.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ConfigOverrides/Remove-SentinelOneConfigOverride.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1ConfigOverride', 'Remove-SentinelOneConfigOverrideById', 'Remove-S1ConfigOverrideById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('id', 'override_id')]
        [ValidateNotNullOrEmpty()]
        [string]$OverrideId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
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

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/web/api/v2.1/config-override/$([System.Uri]::EscapeDataString($OverrideId))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'OverrideId'
            }
            default {
                $ResourceUri = "/web/api/v2.1/config-override"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
        }

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}
