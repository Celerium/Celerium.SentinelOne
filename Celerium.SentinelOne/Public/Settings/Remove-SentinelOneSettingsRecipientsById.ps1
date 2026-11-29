function Remove-SentinelOneSettingsRecipientsById {
<#
    .SYNOPSIS
        Delete Notification Recipient

    .DESCRIPTION
        The Remove-SentinelOneSettingsRecipientsById cmdlet invokes the DELETE method of the /web/api/v2.1/settings/recipients/{recipient_id} endpoint (Delete Notification Recipient)

        Delete a notification recipient by ID. To get the IDs of recipients, run "recipients" (see Get Notification Recipients).

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER RecipientId
        Recipient ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneSettingsRecipientsById -RecipientId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/settings/recipients/{recipient_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/settings/recipients/{recipient_id}
        Required permissions : Notifications.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Remove-SentinelOneSettingsRecipientsById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1SettingsRecipientsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'recipient_id')]
        [ValidateNotNullOrEmpty()]
        [string]$RecipientId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/settings/recipients/$([System.Uri]::EscapeDataString($RecipientId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'RecipientId'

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
