function Remove-SentinelOneServiceUsersById {
<#
    .SYNOPSIS
        Delete Service User

    .DESCRIPTION
        The Remove-SentinelOneServiceUsersById cmdlet invokes the DELETE method of the /web/api/v2.1/service-users/{service_user_id} endpoint (Delete Service User)

        Delete a service user by ID.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ServiceUserId
        Service User ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneServiceUsersById -ServiceUserId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/service-users/{service_user_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/service-users/{service_user_id}
        Required permissions : Service Users.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Remove-SentinelOneServiceUsersById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1ServiceUsersById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'service_user_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ServiceUserId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/service-users/$([System.Uri]::EscapeDataString($ServiceUserId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ServiceUserId'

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
