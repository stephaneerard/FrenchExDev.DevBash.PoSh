function New-BashFile {
    [CmdletBinding()]
    param(
        [scriptblock] $Code,
        [string] $Binary = "/bin/bash",
        [string] $Parameters = "-eux",
        [string] $Extension = "sh",
        [switch] $NoShebang
    )
    @{
        extension = $Extension
        content   = New-Bash -Binary $Binary -Parameters $Parameters -Code $Code -NoShebang:$NoShebang
    }
}