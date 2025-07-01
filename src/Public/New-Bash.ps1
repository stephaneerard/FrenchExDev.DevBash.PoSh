function New-Bash {
    [CmdletBinding()]
    param(
        [scriptblock] $Code,
        [string] $Binary = "/bin/bash",
        [string] $Parameters = "-eux",
        [switch] $NoShebang
    )
    $InternalHeader = if (!$NoShebang) { "#!${Binary} ${Parameters}" } else { "" }
    @"
$InternalHeader
$($(Invoke-Command $Code) -join [System.Environment]::NewLine)
"@
}