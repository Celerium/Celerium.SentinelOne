function Remove-SentinelOneRemoteScripts {
<#
    .SYNOPSIS
        Delete Scripts

    .DESCRIPTION
        The Remove-SentinelOneRemoteScripts cmdlet invokes the DELETE method of the /web/api/v2.1/remote-scripts endpoint (Delete Scripts)

        Deletes scripts that match a filter.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - consoleData (string) - Console data
        - filter (object) - Filter
            Properties: accountIds, groupIds, ids, osTypes, query, scriptType, siteIds
        - sendActivity (boolean) - Send activity

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneRemoteScripts -WhatIf

        Shows the DELETE request to the /web/api/v2.1/remote-scripts endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/remote-scripts
        Required permissions : Remote Script Orchestration.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Remove-SentinelOneRemoteScripts.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1RemoteScripts')]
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

        $ResourceUri = "/web/api/v2.1/remote-scripts"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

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
