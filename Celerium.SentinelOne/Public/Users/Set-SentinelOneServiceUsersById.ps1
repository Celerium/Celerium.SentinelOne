function Set-SentinelOneServiceUsersById {
<#
    .SYNOPSIS
        Update Service User

    .DESCRIPTION
        The Set-SentinelOneServiceUsersById cmdlet invokes the PUT method of the /web/api/v2.1/service-users/{service_user_id} endpoint (Update Service User)

        Change properties of the service user with the given ID.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ServiceUserId
        Service User ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: description, scope, scopeRoles

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneServiceUsersById -ServiceUserId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/service-users/{service_user_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/service-users/{service_user_id}
        Required permissions : Service Users.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneServiceUsersById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ServiceUsersById')]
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

        $ResourceUri = "/web/api/v2.1/service-users/$([System.Uri]::EscapeDataString($ServiceUserId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ServiceUserId', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}
