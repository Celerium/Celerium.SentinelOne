function Set-SentinelOneConfigOverrideById {
<#
    .SYNOPSIS
        Update Config Override

    .DESCRIPTION
        The Set-SentinelOneConfigOverrideById cmdlet invokes the PUT method of the /web/api/v2.1/config-override/{override_id} endpoint (Update Config Override)

        Use this command to change the value of one configuration value. To get the required ID, run "config-override".

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER OverrideId
        Config override object ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: account, agentVersion, config, description, group, name, osType, scope, site, versionOption
        - filter (object) - Filter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneConfigOverrideById -OverrideId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/config-override/{override_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/config-override/{override_id}
        Required permissions : Policy Override.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ConfigOverrides/Set-SentinelOneConfigOverrideById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ConfigOverrideById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'override_id')]
        [ValidateNotNullOrEmpty()]
        [string]$OverrideId,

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

        $ResourceUri = "/web/api/v2.1/config-override/$([System.Uri]::EscapeDataString($OverrideId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'OverrideId', 'Data'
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
