function Remove-SentinelOneRangerCredGroupsById {
<#
    .SYNOPSIS
        Delete Cred Group

    .DESCRIPTION
        The Remove-SentinelOneRangerCredGroupsById cmdlet invokes the DELETE method of the /web/api/v2.1/ranger/cred-groups/{cred_group_id} endpoint (Delete Cred Group)

        Delete cred group value.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER CredGroupId
        Cred group ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneRangerCredGroupsById -CredGroupId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/ranger/cred-groups/{cred_group_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/ranger/cred-groups/{cred_group_id}
        Required permissions : Ranger.manageCredentials

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Remove-SentinelOneRangerCredGroupsById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1RangerCredGroupsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'cred_group_id')]
        [ValidateNotNullOrEmpty()]
        [string]$CredGroupId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/ranger/cred-groups/$([System.Uri]::EscapeDataString($CredGroupId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'CredGroupId'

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
