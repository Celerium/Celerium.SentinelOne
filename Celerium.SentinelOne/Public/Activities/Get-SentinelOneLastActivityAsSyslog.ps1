function Get-SentinelOneLastActivityAsSyslog {
<#
    .SYNOPSIS
        Last activity as Syslog message

    .DESCRIPTION
        The Get-SentinelOneLastActivityAsSyslog cmdlet invokes the GET method of the /web/api/v2.1/last-activity-as-syslog endpoint (Last activity as Syslog message)

        To see examples of Syslog messages, you can get the Syslog message that corresponds to the last activity that matches the filter. This is not intended for production purposes.
        If Syslog messages that you expected to see are not in the response, make sure you selected "Syslog" for the activity type in Console > Settings > Notifications.
        To see your Syslog settings, run: "settings/notifications".
        To changethe settings, run: "settings/notifications" with the changes in the body of the request.

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'activityType', 'createdAt'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER CreatedAtLt
        Get activities created before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Get activities created after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Get activities created before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Get activities created after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtBetween
        Get activities created in this range (inclusive) of a start timestamp and an end timestamp. Example: "1514978764288-1514978999999".

    .PARAMETER ActivityTypes
        Return only these activity codes (comma-separated list).
        Select a code from the drop-down, or see the id field from the Get activity types command. . Example: "52,53,71,72".

        Allowed values: 810 values are accepted, use tab completion to view them

    .PARAMETER IncludeHidden
        Include internal activities hidden from display. Example: "False".

        Default value: False

    .PARAMETER ThreatIds
        Return activities related to specified threats. Example: "225494730938493804,225494730938493915".

    .PARAMETER AgentIds
        Return activities related to specified agents. Example: "225494730938493804,225494730938493915".

    .PARAMETER Ids
        Filter activities by specific activity IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER ActivityUuids
        Return activities by specific activity UUIDs. Example: "a2c8037c-e6df-436d-b92b-bc09a418717e,f15b308b-fab9-4c0b-b6f5-17d236a7bf55".

    .PARAMETER UserIds
        The user who invoked the activity (If applicable). Example: "225494730938493804,225494730938493915".

    .PARAMETER UserEmails
        Email of the user who invoked the activity (If applicable)

    .PARAMETER RuleIds
        Return activities related to specified rules. Example: "225494730938493804,225494730938493915".

    .PARAMETER AlertIds
        Return activities related to specified alerts. Example: "225494730938493804,225494730938493915".

    .PARAMETER RelatedIds
        Return activities related to specified entities. Example: "56ee72a79c7e5c62dd36e6b1".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneLastActivityAsSyslog

        Returns the result of the /web/api/v2.1/last-activity-as-syslog endpoint

    .EXAMPLE
        Get-SentinelOneLastActivityAsSyslog -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/last-activity-as-syslog endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneLastActivityAsSyslog -AllResults

        Returns every item from the /web/api/v2.1/last-activity-as-syslog endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/last-activity-as-syslog
        Required permissions : Activity Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Activities/Get-SentinelOneLastActivityAsSyslog.html
#>

    [CmdletBinding()]
    [Alias('Get-S1LastActivityAsSyslog')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'activityType', 'createdAt')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__between')]
        [string]$CreatedAtBetween,

        [Parameter(Mandatory = $false)]
        [ValidateSet('6', '7', '8', '17', '43', '160', '161', '162', '163', '47', '48', '49', '51', '66', '119', '120', '126', '127', '128', '123', '124', '135', '136', '137', '125', '149', '206', '207', '52', '53', '54', '55', '61', '62', '63', '64', '65', '152', '74', '93', '94', '95', '96', '97', '98', '99', '10000', '106', '89', '15', '117', '118', '121', '122', '203', '204', '145', '146', '147', '148', '159', '205', '164', '165', '71', '72', '2', '3001', '3002', '3003', '3004', '3020', '3021', '3005', '3006', '3007', '3008', '3009', '3010', '3011', '3012', '3013', '3014', '3015', '3016', '3017', '3018', '3019', '3022', '3023', '3031', '3032', '3033', '3034', '3050', '3051', '3052', '3053', '16', '50', '5', '1001', '1002', '2010', '2005', '18', '19', '4003', '20', '21', '34', '22', '28', '29', '30', '31', '32', '221', '2036', '2037', '1100', '1101', '1102', '1103', '1104', '1105', '4001', '4002', '4011', '4007', '4008', '4009', '4010', '4020', '4021', '4022', '4100', '4101', '4102', '4103', '4104', '4105', '4106', '4107', '4108', '4109', '4110', '4111', '4112', '4113', '4114', '2001', '2002', '2003', '2004', '2026', '2038', '2040', '2006', '2007', '2008', '2009', '2027', '2039', '2041', '2031', '2032', '2033', '2034', '2035', '2042', '2043', '2011', '2012', '2013', '2014', '2015', '2016', '2017', '2018', '2021', '2022', '2023', '2024', '2025', '2028', '2029', '2030', '23', '24', '25', '27', '33', '133', '134', '144', '35', '36', '37', '26', '102', '103', '1023', '1024', '1025', '4006', '4012', '4013', '38', '39', '40', '41', '42', '44', '45', '46', '56', '57', '58', '59', '60', '4004', '4005', '67', '68', '69', '70', '73', '75', '76', '77', '78', '79', '80', '81', '82', '83', '84', '85', '86', '87', '88', '101', '105', '115', '116', '129', '110', '111', '112', '113', '114', '138', '139', '143', '104', '701', '702', '703', '300', '301', '302', '303', '304', '154', '155', '305', '306', '307', '308', '309', '10100', '10101', '10102', '10103', '10104', '140', '141', '142', '153', '130', '131', '132', '107', '108', '109', '200', '201', '90', '91', '92', '3614', '3615', '3617', '5000', '5001', '5002', '5003', '5004', '5005', '5006', '5007', '5008', '5009', '5010', '5011', '5012', '5013', '5020', '5021', '5022', '5023', '5024', '5025', '5026', '5027', '5028', '5029', '5030', '5040', '5041', '5042', '5043', '5044', '5045', '5046', '5120', '5121', '5122', '5123', '5124', '5125', '5126', '5127', '5128', '5129', '5220', '5221', '5222', '5225', '5226', '5227', '5228', '5229', '5230', '5231', '5232', '5233', '5234', '5235', '5236', '5237', '5238', '5239', '5240', '5241', '5242', '5243', '5244', '5250', '5251', '5252', '5253', '5254', '5255', '5256', '5257', '5258', '5259', '1501', '1502', '1503', '1504', '3100', '3101', '3102', '3103', '3200', '3201', '3202', '3203', '3204', '3400', '3500', '3501', '3502', '3503', '3505', '3506', '3507', '3520', '3521', '3522', '3523', '3524', '3525', '3526', '3527', '3530', '3531', '3532', '3533', '3534', '2100', '2101', '2110', '2111', '3600', '3601', '3602', '3603', '3604', '3605', '3606', '3607', '3608', '3757', '3784', '3785', '3776', '3777', '3778', '3791', '3779', '3780', '3781', '3782', '3783', '3786', '3787', '3788', '3789', '3790', '3792', '3793', '3807', '3808', '3809', '3810', '3811', '3801', '3802', '3803', '3804', '3805', '3806', '3610', '3611', '3612', '3613', '3616', '3618', '3622', '3623', '3620', '3621', '3720', '3721', '3624', '3625', '3626', '3627', '3628', '3629', '3630', '3631', '3632', '150', '151', '156', '157', '158', '3633', '3634', '3635', '3636', '3637', '3638', '3639', '3640', '3641', '3642', '3650', '3651', '3652', '3653', '3654', '3655', '3656', '3660', '3661', '3662', '3663', '3664', '3665', '3666', '3667', '3668', '3669', '3670', '3701', '3702', '3710', '3715', '3712', '3711', '3714', '3730', '3750', '3751', '3752', '3753', '3754', '3755', '3756', '3758', '3759', '3760', '3761', '3762', '3763', '3764', '3767', '3768', '3769', '3770', '3771', '3772', '3773', '3774', '3775', '6000', '6001', '6002', '6010', '6011', '6012', '6013', '6030', '6031', '6032', '6050', '6051', '6052', '6053', '6054', '6055', '6999', '7100', '7101', '7200', '7201', '7202', '7203', '7204', '7205', '7206', '7207', '7208', '7209', '7213', '7214', '7215', '7256', '7210', '7211', '7212', '7300', '7301', '7302', '7500', '7501', '7502', '7503', '7504', '7505', '7506', '7507', '7600', '7601', '7602', '7603', '7604', '7700', '7701', '7702', '7800', '7801', '7802', '7803', '7830', '7831', '7832', '7833', '7834', '7835', '7836', '7837', '7838', '7839', '7840', '7841', '7853', '7854', '7855', '7856', '7857', '7858', '7859', '7860', '7861', '7862', '7863', '7870', '7871', '7872', '7880', '7881', '7882', '7900', '7901', '7902', '7903', '8001', '8002', '9001', '9002', '9100', '9101', '9102', '9113', '9103', '9104', '9106', '9107', '9108', '9109', '9110', '9111', '9112', '11001', '11002', '11003', '12001', '12002', '12003', '12004', '12005', '12006', '12007', '12008', '12009', '12010', '9200', '9201', '9202', '9203', '9204', '9205', '9206', '9207', '9208', '9209', '9210', '9211', '9212', '9213', '9214', '9215', '9216', '9217', '9218', '9219', '9220', '9221', '9222', '9223', '13000', '13010', '13011', '13020', '13021', '13022', '13023', '13024', '13025', '13026', '13027', '13028', '13029', '13030', '13031', '13032', '13041', '13042', '13043', '13044', '13045', '13046', '13047', '14000', '14001', '14002', '15000', '15001', '15002', '15003', '15004', '16000', '16001', '16002', '16003', '16004', '16005', '16006', '16007', '16008', '17000', '17001', '18000', '18001', '18002', '18003', '18004', '19000', '19001', '19002', '19003', '19004', '19005', '19006', '19007', '19008', '19009', '20000', '20001', '20002', '20003', '20004', '20005', '20006', '20007', '20008', '20009', '21000', '21001', '21002', '21004', '21005', '22000', '22001', '22002', '22003', '22004', '22005', '22006', '22007', '22051', '22052', '22053', '22054', '22055', '22056', '22057', '22058', '22059', '22060', '22071', '22072', '22073', '22074', '22075', '22076', '22081', '22082', '22083', '22091', '22092', '22101', '22102', '22111', '22112', '23000', '23001', '23002', '24000', '24001', '24002', '25000', '26000', '26001', '26002', '26003', '26004', '26005', '26006', '26007', '26008', '26009', '26010', '27000', '27001', '27002', '27003', '27004', '27005', '28000', '29000', '29001', '29002')]
        [string[]]$ActivityTypes,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeHidden,

        [Parameter(Mandatory = $false)]
        [string[]]$ThreatIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentIds,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$ActivityUuids,

        [Parameter(Mandatory = $false)]
        [string[]]$UserIds,

        [Parameter(Mandatory = $false)]
        [string[]]$UserEmails,

        [Parameter(Mandatory = $false)]
        [string[]]$RuleIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AlertIds,

        [Parameter(Mandatory = $false)]
        [string[]]$RelatedIds,

        [Parameter(Mandatory = $false)]
        [switch]$AllResults,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/last-activity-as-syslog"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between' }
        if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}
