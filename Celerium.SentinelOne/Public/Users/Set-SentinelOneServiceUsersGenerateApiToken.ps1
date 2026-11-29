function Set-SentinelOneServiceUsersGenerateApiToken {
<#
    .SYNOPSIS
        Generate API Token for Service User

    .DESCRIPTION
        The Set-SentinelOneServiceUsersGenerateApiToken cmdlet invokes the POST method of the /web/api/v2.1/service-users/{service_user_id}/generate-api-token endpoint (Generate API Token for Service User)

        Generate a new API token for a service user and revoke the existing API token.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ServiceUserId
        Service User ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: expirationDate

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneServiceUsersGenerateApiToken -ServiceUserId '1234567890' -WhatIf

        Shows the POST request to the /web/api/v2.1/service-users/{service_user_id}/generate-api-token endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/service-users/{service_user_id}/generate-api-token
        Required permissions : Service Users.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneServiceUsersGenerateApiToken.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ServiceUsersGenerateApiToken')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'service_user_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ServiceUserId,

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

        $ResourceUri = "/web/api/v2.1/service-users/$([System.Uri]::EscapeDataString($ServiceUserId))/generate-api-token"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ServiceUserId', 'Data'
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
