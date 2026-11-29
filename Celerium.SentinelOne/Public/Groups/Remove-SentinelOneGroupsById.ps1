function Remove-SentinelOneGroupsById {
<#
    .SYNOPSIS
        Delete Group

    .DESCRIPTION
        The Remove-SentinelOneGroupsById cmdlet invokes the DELETE method of the /web/api/v2.1/groups/{group_id} endpoint (Delete Group)

        Delete a Group given by the required Group ID (run "groups"). If there are Agents in the Group, and the Group is dynamic, the next dynamic Groups will collect matching Agents, and unmatched Agents will go to the Default Group. If this is a static Group with Agents, all the Agents will go to the Default Group. (Agents always go to matching dynamic Groups. If a static Group holds Agents, there are no matching dynamic Groups.)

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER GroupId
        Group ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneGroupsById -GroupId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/groups/{group_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/groups/{group_id}
        Required permissions : Groups.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Groups/Remove-SentinelOneGroupsById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1GroupsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'group_id')]
        [ValidateNotNullOrEmpty()]
        [string]$GroupId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/groups/$([System.Uri]::EscapeDataString($GroupId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'GroupId'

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
