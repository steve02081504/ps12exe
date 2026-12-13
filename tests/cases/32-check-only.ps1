Add-Test @{
	Name  = 'ps12exe.check-only'
	Group = 'ps12exe'
	Deps  = $script:CoreCompileDeps + @('src/CheckScript.ps1', 'src/SyntaxErrorDataBuilder.ps1')
	Run   = {
		param($ctx)
		Import-Module (Join-Path $ctx.RepoRoot 'ps12exe.psm1') -Force
		$source = Join-Path $ctx.WorkDir 'check.ps1'
		$output = Join-Path $ctx.WorkDir 'check.exe'
		$marker = Join-Path $ctx.WorkDir 'executed'
		$scriptText = "#_pragma CheckOnly 0" + [char]10 + "Set-Content '$marker' 'executed'"
		[IO.File]::WriteAllText($source, $scriptText, [Text.UTF8Encoding]::new($true))
		$params = @{ CheckOnly = $true; Locale = 'en-US'; Quiet = $true }
		$stdout = ps12exe @params -inputFile $source -outputFile $output -PreprocessOnly -Build @{ Minify = { Set-Content $marker 'minified' } }
		Assert-Equal 0 $LASTEXITCODE 'Valid input rejected'
		Assert-True ($null -eq $stdout) 'CheckOnly returned code or a path'
		Assert-False (Test-Path $marker) 'Script or minifier executed'
		Assert-False (Test-Path $output) 'CheckOnly wrote an executable'
		$warnings = ps12exe @params -Content 'function LocalCommand {}; LocalCommand; MissingPs12exeCommand' 3>&1
		Assert-Equal 0 $LASTEXITCODE 'Missing commands should only warn'
		Assert-Match "$warnings" 'MissingPs12exeCommand' 'Expected command warning'
		Assert-NotMatch "$warnings" 'LocalCommand' 'Local function flagged'
		foreach ($invalid in '#_if PSEXE', '#_if BadCondition', '#_!! if (') {
			ps12exe @params -Content $invalid
			Assert-Equal 1 $LASTEXITCODE "Accepted $invalid"
		}
		ps12exe @params -Content '1' -Build @{ SyntaxVersion = '2.1' }
		Assert-Equal 2 $LASTEXITCODE 'Version mismatch silently accepted'
		$modern = '$value = $inputValue ?? "中文"'
		ps12exe @params -Content $modern -Build @{ SyntaxVersion = '7' }
		Assert-Equal 0 $LASTEXITCODE 'PowerShell 7 syntax rejected'
		if (Get-Command powershell.exe -CommandType Application -ErrorAction Ignore) {
			$diagnostics = ps12exe @params -Content $modern -Build @{ SyntaxVersion = '5.1' } 6>&1
			Assert-Equal 1 $LASTEXITCODE 'Windows PowerShell accepted ??'
			Assert-Match "$diagnostics" '中文' 'Diagnostic lost source text'
			Assert-Match "$diagnostics" 'Col 22' 'Wrong diagnostic column'
		}
		$null = & pwsh -NoProfile -File (Join-Path $ctx.RepoRoot 'ps12exe.ps1') -CheckOnly -Locale en-US -Content 'if (' 2>&1
		Assert-Equal 1 $LASTEXITCODE 'CLI did not propagate parser failure'
	}
}
