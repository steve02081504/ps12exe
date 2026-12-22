# 子宿主交接入口：从 Clixml 反序列化结构化参数并以 splatting 调用 ps12exe.ps1，
# 避免把用户参数拼成 PowerShell 命令字符串（规避引号解析差异与命令注入）。
param(
	[Parameter(Mandatory)]
	[string]$ScriptPath,
	[Parameter(Mandatory)]
	[string]$ParamsFile
)

function ConvertFrom-DeserializedParam([object]$Value) {
	if ($null -eq $Value) { return $null }
	if ($Value -is [System.Collections.IDictionary]) {
		$ht = @{}
		foreach ($k in $Value.Keys) {
			$ht[$k] = ConvertFrom-DeserializedParam $Value[$k]
		}
		return $ht
	}
	if ($Value -is [System.Collections.ArrayList]) {
		return ,@($Value | ForEach-Object { ConvertFrom-DeserializedParam $_ })
	}
	return $Value
}

try {
	$raw = Import-Clixml -LiteralPath $ParamsFile -ErrorAction Stop
	if (-not (Test-Path -LiteralPath $ScriptPath -PathType Leaf)) {
		throw "Script not found: $ScriptPath"
	}
	$params = ConvertFrom-DeserializedParam $raw
	$global:LASTEXITCODE = 0
	& $ScriptPath @params
	exit $LASTEXITCODE
}
catch {
	Write-Error $_
	exit 1
}
