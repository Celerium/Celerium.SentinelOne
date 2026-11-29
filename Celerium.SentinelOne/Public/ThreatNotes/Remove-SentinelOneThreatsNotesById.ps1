function Remove-SentinelOneThreatsNotesById {
<#
    .SYNOPSIS
        Delete Threat Note

    .DESCRIPTION
        The Remove-SentinelOneThreatsNotesById cmdlet invokes the DELETE method of the /web/api/v2.1/threats/{threat_id}/notes/{note_id} endpoint (Delete Threat Note)

        Delete a threat note.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ThreatId
        Threat ID. Example: "225494730938493804".

    .PARAMETER NoteId
        Threat Note ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneThreatsNotesById -ThreatId '1234567890' -NoteId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/threats/{threat_id}/notes/{note_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/threats/{threat_id}/notes/{note_id}
        Required permissions : Threats.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ThreatNotes/Remove-SentinelOneThreatsNotesById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1ThreatsNotesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('threat_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ThreatId,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [Alias('note_id')]
        [ValidateNotNullOrEmpty()]
        [string]$NoteId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/threats/$([System.Uri]::EscapeDataString($ThreatId))/notes/$([System.Uri]::EscapeDataString($NoteId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ThreatId', 'NoteId'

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
