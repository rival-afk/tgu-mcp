# irm https://raw.githubusercontent.com/rival-afk/tgu-mcp/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'
$repo = 'git+https://github.com/rival-afk/tgu-mcp.git'

if (Get-Command pipx -ErrorAction SilentlyContinue) {
    Write-Host '-> pipx install --force tgu-mcp'
    pipx install --force $repo
} else {
    if (Get-Command py -ErrorAction SilentlyContinue) {
        $py = 'py'
        $pyArgs = @('-3', '-m', 'pip', 'install', '--upgrade', '--no-cache-dir', $repo)
    } elseif (Get-Command python -ErrorAction SilentlyContinue) {
        $py = 'python'
        $pyArgs = @('-m', 'pip', 'install', '--upgrade', '--no-cache-dir', $repo)
    } else {
        throw 'Python не найден. Установи Python 3.11+ с https://www.python.org/downloads/'
    }
    Write-Host "-> $py -m pip install --upgrade tgu-mcp"
    & $py @pyArgs
}

Write-Host 'OK: tgu-mcp установлен'
if (Get-Command opencode -ErrorAction SilentlyContinue) {
    Write-Host '-> подключаю к OpenCode (глобально)'
    opencode mcp add tgu --global -- tgu-mcp
    Write-Host '   перезапусти OpenCode, чтобы подключить MCP'
} else {
    Write-Host '-> подключи tgu-mcp (stdio) в своём MCP-клиенте'
}
