function Remove-SentinelOneUsersById {
<#
    .SYNOPSIS
        Delete User

    .DESCRIPTION
        The Remove-SentinelOneUsersById cmdlet invokes the DELETE method of the /web/api/v2.1/users/{user_id} endpoint (Delete User)

        Delete a user by ID.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER UserId
        User ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneUsersById -UserId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/users/{user_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/users/{user_id}
        Required permissions : Users.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Remove-SentinelOneUsersById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1UsersById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'user_id')]
        [ValidateNotNullOrEmpty()]
        [string]$UserId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/users/$([System.Uri]::EscapeDataString($UserId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'UserId'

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
