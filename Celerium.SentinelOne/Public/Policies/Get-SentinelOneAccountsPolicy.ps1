function Get-SentinelOneAccountsPolicy {
<#
    .SYNOPSIS
        Account Policy

    .DESCRIPTION
        The Get-SentinelOneAccountsPolicy cmdlet invokes the GET method of the /web/api/v2.1/accounts/{account_id}/policy endpoint (Account Policy)

        Get the policy for the Account given by ID. To get the ID of an Account, run "accounts". See also: Get Policy.

    .PARAMETER AccountId
        Account ID. You can get the ID from the Get accounts command. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneAccountsPolicy -AccountId '1234567890'

        Returns the result of the /web/api/v2.1/accounts/{account_id}/policy endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/accounts/{account_id}/policy
        Required permissions : Policy.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Policies/Get-SentinelOneAccountsPolicy.html
#>

    [CmdletBinding()]
    [Alias('Get-S1AccountsPolicy')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'account_id')]
        [ValidateNotNullOrEmpty()]
        [string]$AccountId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/accounts/$([System.Uri]::EscapeDataString($AccountId))/policy"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'AccountId'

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
