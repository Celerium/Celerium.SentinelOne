function Set-SentinelOneAccountsUninstallPasswordGenerate {
<#
    .SYNOPSIS
        Generate/Regenerate Uninstall Password

    .DESCRIPTION
        The Set-SentinelOneAccountsUninstallPasswordGenerate cmdlet invokes the POST method of the /web/api/v2.1/accounts/{account_id}/uninstall-password/generate endpoint (Generate/Regenerate Uninstall Password)

        You can uninstall all Agents of one Account with one command that requires a password. This command sets a new account-level uninstall password.
        To enable this feature, submit a ticket with Support.
        Best Practice: After you uninstall the Agents and install again, revoke the passphrase.
        Applicable on Windows (versions 4.4+) and Linux (versions 21.7+) Agents.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER AccountId
        Account ID. You can get the ID from the Get accounts command. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: expiration

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneAccountsUninstallPasswordGenerate -AccountId '1234567890' -WhatIf

        Shows the POST request to the /web/api/v2.1/accounts/{account_id}/uninstall-password/generate endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/accounts/{account_id}/uninstall-password/generate
        Required permissions : Endpoints.modifyUninstallPassword

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Accounts/Set-SentinelOneAccountsUninstallPasswordGenerate.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1AccountsUninstallPasswordGenerate')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'account_id')]
        [ValidateNotNullOrEmpty()]
        [string]$AccountId,

        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/accounts/$([System.Uri]::EscapeDataString($AccountId))/uninstall-password/generate"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'AccountId', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}
