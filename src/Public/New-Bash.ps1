function New-Bash {
    [CmdletBinding()]
    param(
        [scriptblock] $Code,
        [string] $Binary = "/bin/bash",
        [string] $Parameters = "-eux"
    )
    @"
#!${Binary} ${Parameters}
$($(Invoke-Command $Code) -join [System.Environment]::NewLine)
"@
}