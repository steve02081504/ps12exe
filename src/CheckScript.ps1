# 子进程只从标准输入读取数据，不把待检查的代码拼入命令行。
function Invoke-SyntaxCheck {
	$checker = {
		param($source, $requested, $language)
		$ErrorActionPreference = 'Stop'
		if (!$PSBoundParameters.Count) {
			$requested = [Console]::ReadLine()
			$language = [Console]::ReadLine()
			$source = [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String([Console]::ReadLine()))
		}
		$version = $PSVersionTable.PSVersion
		if ($requested -and $requested -ne "$($version.Major)" -and $requested -ne "$($version.Major).$($version.Minor)") { return }
		[Threading.Thread]::CurrentThread.CurrentUICulture = [cultureinfo]$language
		$parseErrors = $null
		$result = @{ Version = "$($version.Major).$($version.Minor)"; Errors = @(); Missing = @() }
		if ($version.Major -eq 2) {
			$null = [System.Management.Automation.PSParser]::Tokenize($source, [ref]$parseErrors)
			foreach ($issue in $parseErrors) {
				$result.Errors += @{ Message = $issue.Message; Extent = $issue.Token; ErrorId = 'ParserError' }
			}
		}
		else {
			$tree = [System.Management.Automation.Language.Parser]::ParseInput($source, [ref]$null, [ref]$parseErrors)
			if ($parseErrors) { $result.Errors = $parseErrors }
			else {
				$defined = @{}
				$names = @{}
				foreach ($node in $tree.FindAll({ $true }, $true)) {
					if ($node -is [System.Management.Automation.Language.FunctionDefinitionAst]) { $defined[$node.Name] = $true }
					if ($node -is [System.Management.Automation.Language.CommandAst]) {
						$name = $node.GetCommandName()
						if ($name -match '^[\w-]+$') { $names[$name] = $true }
					}
				}
				foreach ($name in $names.Keys) {
					if (!$defined[$name] -and !(Get-Command -Name $name -ErrorAction Ignore)) { $result.Missing += $name }
				}
			}
		}
		$result
	}

	$requested = "$syntaxVersion".Trim()
	$current = $PSVersionTable.PSVersion
	$result = $null
	if (!$requested -or $requested -eq "$($current.Major)" -or $requested -eq "$($current.Major).$($current.Minor)") {
		try { $result = & $checker $Content $requested $LocalizeData.LangID }
		finally { [cultureinfo]::CurrentUICulture = $UICultureBackup }
	}
	elseif ($requested -match '^([2-9]|[1-9][0-9]?)(\.[0-9]+)?$') {
		$major = [int]$Matches[1]
		$executable = if ($major -lt 6) { 'powershell.exe' } else { 'pwsh' }
		$hostArgs = @('-NoProfile', '-NonInteractive', '-OutputFormat', 'XML', '-EncodedCommand', [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($checker.ToString())))
		if ($major -eq 2) { $hostArgs = @('-Version', '2.0') + $hostArgs }
		$OutputEncoding = [Text.Encoding]::ASCII
		$payload = @($requested, $LocalizeData.LangID, [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes([string]$Content)))
		foreach ($candidate in Get-Command $executable -CommandType Application -All -ErrorAction Ignore) {
			$response = $payload | & $candidate.Source @hostArgs 2>$null
			if ($LASTEXITCODE -eq 0 -and $response.Version) {
				$result = $response
				break
			}
		}
	}
	if (!$result) {
		Write-I18n Error SyntaxVersionUnavailable $requested -Category ResourceUnavailable
		$global:LastExitCode = 2
		return
	}
	if ($result.Errors) {
		$errorData = & $PSScriptRoot/SyntaxErrorDataBuilder.ps1 -SyntaxErrors $result.Errors -CodeContent $Content
		Write-SyntaxDiagnostics $result.Errors $errorData
		$global:LastExitCode = 1
		return
	}
	if ($result.Missing) { Write-I18n Warning SomeNotFoundCmdlets ($result.Missing -join ', ') }
	Write-I18n Host SyntaxCheckPassed $result.Version -ForegroundColor Green
	$global:LastExitCode = 0
}
Invoke-SyntaxCheck
