function Set-SentinelOneRangerCredGroupsDetailsById {
<#
    .SYNOPSIS
        Update Cred Group Details

    .DESCRIPTION
        The Set-SentinelOneRangerCredGroupsDetailsById cmdlet invokes the PUT method of the /web/api/v2.1/ranger/cred-groups/details/{detail_id} endpoint (Update Cred Group Details)

        Update cred group values.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER DetailId
        Cred group detail ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: credType, encryptedCred, encryptedKey, title

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRangerCredGroupsDetailsById -DetailId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/ranger/cred-groups/details/{detail_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/ranger/cred-groups/details/{detail_id}
        Required permissions : Ranger.manageCredentials

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Set-SentinelOneRangerCredGroupsDetailsById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RangerCredGroupsDetailsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'detail_id')]
        [ValidateNotNullOrEmpty()]
        [string]$DetailId,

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

        $ResourceUri = "/web/api/v2.1/ranger/cred-groups/details/$([System.Uri]::EscapeDataString($DetailId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'DetailId', 'Data'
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
