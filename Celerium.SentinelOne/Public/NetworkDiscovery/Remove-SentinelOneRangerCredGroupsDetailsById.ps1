function Remove-SentinelOneRangerCredGroupsDetailsById {
<#
    .SYNOPSIS
        Delete Cred Group Detail

    .DESCRIPTION
        The Remove-SentinelOneRangerCredGroupsDetailsById cmdlet invokes the DELETE method of the /web/api/v2.1/ranger/cred-groups/details/{detail_id} endpoint (Delete Cred Group Detail)

        Delete cred group detail value.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER DetailId
        Cred group detail ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneRangerCredGroupsDetailsById -DetailId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/ranger/cred-groups/details/{detail_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/ranger/cred-groups/details/{detail_id}
        Required permissions : Ranger.manageCredentials

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Remove-SentinelOneRangerCredGroupsDetailsById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1RangerCredGroupsDetailsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'detail_id')]
        [ValidateNotNullOrEmpty()]
        [string]$DetailId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/ranger/cred-groups/details/$([System.Uri]::EscapeDataString($DetailId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'DetailId'

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}
