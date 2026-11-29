function Get-SentinelOneGroupsPolicy {
<#
    .SYNOPSIS
        Group Policy

    .DESCRIPTION
        The Get-SentinelOneGroupsPolicy cmdlet invokes the GET method of the /web/api/v2.1/groups/{group_id}/policy endpoint (Group Policy)

        Get the policy of the Group given by ID. To get the ID of a Group, run "groups". See also: Get Policy.

    .PARAMETER GroupId
        Group ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneGroupsPolicy -GroupId '1234567890'

        Returns the result of the /web/api/v2.1/groups/{group_id}/policy endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/groups/{group_id}/policy
        Required permissions : Policy.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Policies/Get-SentinelOneGroupsPolicy.html
#>

    [CmdletBinding()]
    [Alias('Get-S1GroupsPolicy')]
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

        $ResourceUri = "/web/api/v2.1/groups/$([System.Uri]::EscapeDataString($GroupId))/policy"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'GroupId'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}
