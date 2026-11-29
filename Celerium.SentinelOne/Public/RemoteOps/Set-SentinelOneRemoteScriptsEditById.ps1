function Set-SentinelOneRemoteScriptsEditById {
<#
    .SYNOPSIS
        Update a Script

    .DESCRIPTION
        The Set-SentinelOneRemoteScriptsEditById cmdlet invokes the PUT method of the /web/api/v2.1/remote-scripts/edit/{script_id} endpoint (Update a Script)

        Change the properties of a given script: runtime timeout, name, and whether input is required (if true, input example and instructions are required), or script content itself.
        This command requires the script ID, which you can get from the Get Scripts API.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ScriptId
        Script ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRemoteScriptsEditById -ScriptId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/remote-scripts/edit/{script_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/remote-scripts/edit/{script_id}
        The multipart/form-data body of this endpoint is not supported by this function
        Required permissions : Remote Script Orchestration.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Set-SentinelOneRemoteScriptsEditById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RemoteScriptsEditById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'script_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ScriptId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/remote-scripts/edit/$([System.Uri]::EscapeDataString($ScriptId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ScriptId'

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}
