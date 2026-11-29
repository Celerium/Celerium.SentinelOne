function Get-SentinelOneGroupsToken {
<#
    .SYNOPSIS
        Get Site registration token by ID

    .DESCRIPTION
        The Get-SentinelOneGroupsToken cmdlet invokes the GET method of the /web/api/v2.1/groups/{group_id}/token endpoint (Get Site registration token by ID)

        Get the registration token of the Group of the ID.

    .PARAMETER GroupId
        Group ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneGroupsToken -GroupId '1234567890'

        Returns the result of the /web/api/v2.1/groups/{group_id}/token endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/groups/{group_id}/token
        Required permissions : Groups.view

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Groups/Get-SentinelOneGroupsToken.html
#>

    [CmdletBinding()]
    [Alias('Get-S1GroupsToken')]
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

        $ResourceUri = "/web/api/v2.1/groups/$([System.Uri]::EscapeDataString($GroupId))/token"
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
