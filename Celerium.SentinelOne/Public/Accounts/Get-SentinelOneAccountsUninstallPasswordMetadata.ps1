function Get-SentinelOneAccountsUninstallPasswordMetadata {
<#
    .SYNOPSIS
        Get Uninstall Password Metadata

    .DESCRIPTION
        The Get-SentinelOneAccountsUninstallPasswordMetadata cmdlet invokes the GET method of the /web/api/v2.1/accounts/{account_id}/uninstall-password/metadata endpoint (Get Uninstall Password Metadata)

        Get the uninstall password metadata, such as which user created and revoked it and when.

    .PARAMETER AccountId
        Account ID. You can get the ID from the Get accounts command. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneAccountsUninstallPasswordMetadata -AccountId '1234567890'

        Returns the result of the /web/api/v2.1/accounts/{account_id}/uninstall-password/metadata endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/accounts/{account_id}/uninstall-password/metadata
        Required permissions : Accounts.view

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Accounts/Get-SentinelOneAccountsUninstallPasswordMetadata.html
#>

    [CmdletBinding()]
    [Alias('Get-S1AccountsUninstallPasswordMetadata')]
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

        $ResourceUri = "/web/api/v2.1/accounts/$([System.Uri]::EscapeDataString($AccountId))/uninstall-password/metadata"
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
