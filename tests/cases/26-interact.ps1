# 交互模式与代码签名回归测试：
# - Enter-ps12exeInteract 通过结构化参数 splatting 传递选项，保留 SecureString 且不回显明文密码或命令串；
# - 覆盖已导入模块路径与本地脚本直跑路径，以及 Windows PowerShell 5.1 / PowerShell 7 兼容性；
# - 覆盖 I18n 状态在正常编译与异常后恢复、Signing 失败退出码、非法签名状态格式化、
#   以及 UsingHost 的结构化交接（含弯引号标题与待签名时禁用产物缓存）。

Add-Test @{
	Name  = 'interact.splatting-and-secret-safety'
	Group = 'interact'
	Deps  = @('src/Interact/main.ps1', 'src/WriteI18n.ps1', 'src/InvokeNested.ps1', 'ps12exe.ps1', 'ps12exe.psm1', 'src/locale/', 'src/LocaleLoader.ps1')
	Run   = {
		param($ctx)
		$shells = @((Get-Command pwsh -ErrorAction Stop).Source)
		$winPs = Get-Command powershell.exe -CommandType Application -ErrorAction SilentlyContinue
		if ($winPs) { $shells += $winPs.Source }

		$inputPs1 = Join-Path $ctx.WorkDir "hello 'world' `$(Write-Error injected).ps1"
		$iconFile = Join-Path $ctx.WorkDir 'app.ico'
		$pfxFile = Join-Path $ctx.WorkDir 'cert.pfx'
		[System.IO.File]::WriteAllText($inputPs1, "'interact-ok'", [System.Text.UTF8Encoding]::new($true))
		[System.IO.File]::WriteAllBytes($iconFile, [byte[]]@(0, 0, 1, 0))
		[System.IO.File]::WriteAllBytes($pfxFile, [byte[]]@(0x30, 0x82, 0x01, 0x00))

		$moduleHarness = Join-Path $ctx.WorkDir 'harness-module.ps1'
		$moduleHarnessCode = @'
param(
	[string]$RepoRoot,
	[string]$InputFile,
	[string]$OutputFile,
	[string]$IconFile,
	[string]$PfxFile,
	[string]$ResultFile
)
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $RepoRoot 'ps12exe.psm1') -Force

# 在子进程内部生成测试口令，避免经由进程命令行传递敏感测试数据
$secret = "P@ss'w0rd`$Secret!" + [guid]::NewGuid().ToString('N').Substring(0, 8)

$script:queue = [System.Collections.Generic.Queue[string]]::new()
foreach ($item in @(
	# 第 1 轮：完整参数 + 带密码 PFX（同时验证 mock 覆写 I18nData 后仍能正常恢复文案）
	$InputFile,
	$OutputFile,
	'y',            # AddAdditionalInfo
	$IconFile,      # Icon
	"O$([char]0x2019)Brien Title", # Title（含弯引号）
	'MyDesc',       # Description
	'MyCompany',    # Company
	'MyProduct',    # Product
	'MyCopy',       # Copyright
	'MyTrade',      # Trademark
	'1.2.3.4',      # Version
	'y',            # CompileAsGui
	'y',            # RequireAdmin
	'y',            # EnableCodeSigning
	$PfxFile,       # Certificate
	$secret,        # Password (SecureString)
	'DEADBEEF',     # Thumbprint
	'http://ts.example.invalid', # Timestamp
	'y',            # CompileAnother
	# 第 2 轮：留空密码 + 模拟编译器抛出异常，验证不写 Password 键且异常后仍恢复 I18nData
	$InputFile,
	'',             # OutputFile (default)
	'n',            # AddAdditionalInfo
	'n',            # CompileAsGui
	'n',            # RequireAdmin
	'y',            # EnableCodeSigning
	$PfxFile,       # Certificate
	'',             # Empty password
	'',             # Thumbprint
	'',             # Default timestamp
	'n'             # CompileAnother -> exit
)) {
	$script:queue.Enqueue($item)
}

function global:Read-Host {
	param(
		[Parameter(Position = 0)]
		[object]$Prompt,
		[switch]$AsSecureString,
		[switch]$MaskInput
	)
	if ($script:queue.Count -eq 0) {
		throw 'Read-Host queue exhausted unexpectedly'
	}
	$val = $script:queue.Dequeue()
	if ($AsSecureString) {
		if ([string]::IsNullOrEmpty($val)) {
			return [System.Security.SecureString]::new()
		}
		return (ConvertTo-SecureString $val -AsPlainText -Force)
	}
	return $val
}

$script:captured = [System.Collections.ArrayList]::new()
$mod = Get-Module ps12exe
& $mod {
	param($Sink, $ExpectedSecret)
	$script:__TestCaptureSink = $Sink
	$script:__TestExpectedSecret = $ExpectedSecret
	$script:__TestCallCount = 0
	function script:ps12exe {
		param(
			$inputFile,
			$outputFile,
			[hashtable]$App,
			[hashtable]$Os,
			[hashtable]$Resources,
			[hashtable]$Signing
		)
		$script:__TestCallCount++
		# 模拟真实 ps12exe 覆写同模块内的 WriteI18n 表
		Set-I18nData -I18nData @{ Dummy = 'overwritten' }

		$pwdType = $null
		$pwdPlain = $null
		$hasPwd = $false
		if ($Signing -and $Signing.ContainsKey('Password')) {
			$hasPwd = $true
			$pwdObj = $Signing.Password
			if ($null -ne $pwdObj) { $pwdType = $pwdObj.GetType().FullName }
			if ($pwdObj -is [System.Security.SecureString]) {
				$bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($pwdObj)
				try { $pwdPlain = [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr) }
				finally { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr) }
			}
		}
		[void]$script:__TestCaptureSink.Add(@{
			inputFile        = $inputFile
			outputFile       = $outputFile
			Windowed         = if ($App) { $App.Windowed } else { $null }
			Admin            = if ($Os) { $Os.Admin } else { $null }
			Resources        = $Resources
			HasSigning       = ($null -ne $Signing)
			Certificate      = if ($Signing) { $Signing.Certificate } else { $null }
			Thumbprint       = if ($Signing) { $Signing.Thumbprint } else { $null }
			Timestamp        = if ($Signing) { $Signing.Timestamp } else { $null }
			HasPasswordKey   = $hasPwd
			PasswordType     = $pwdType
			PasswordMatches  = ($pwdPlain -ceq $script:__TestExpectedSecret)
		})
		if ($script:__TestCallCount -eq 2) {
			throw 'Simulated compiler exception'
		}
		$global:LASTEXITCODE = 0
	}
} $script:captured $secret

$merged = (Enter-ps12exeInteract -Locale en-US *>&1 | Out-String)
@{
	SecretLeaked = $merged.Contains($secret)
	Output       = $merged
	Calls        = @($script:captured)
} | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $ResultFile -Encoding UTF8
'@
		[System.IO.File]::WriteAllText($moduleHarness, $moduleHarnessCode, [System.Text.UTF8Encoding]::new($true))

		$idx = 0
		foreach ($shell in $shells) {
			$idx++
			$resultFile = Join-Path $ctx.WorkDir "module-result-$idx.json"
			$outExe = Join-Path $ctx.WorkDir "out-$idx.exe"
			$procOut = (& $shell -NoProfile -NonInteractive -ExecutionPolicy Bypass -File $moduleHarness `
				-RepoRoot $ctx.RepoRoot -InputFile $inputPs1 -OutputFile $outExe `
				-IconFile $iconFile -PfxFile $pfxFile -ResultFile $resultFile *>&1 | Out-String)
			Assert-Equal 0 $LASTEXITCODE "[$shell] 模块路径交互运行失败：`n$procOut"
			Assert-FileExists $resultFile "[$shell] 未生成捕获结果文件"
			$res = Get-Content -LiteralPath $resultFile -Raw | ConvertFrom-Json
			Assert-False ([bool]$res.SecretLeaked) "[$shell] 终端输出泄露了明文密码！"
			Assert-NotMatch $res.Output '-Signing\s+@\{' "[$shell] 终端不应回显拼接的 -Signing 命令串"
			Assert-NotMatch $res.Output '-inputFile\s+"' "[$shell] 终端不应回显拼接的 -inputFile 命令串"
			Assert-NotMatch $res.Output '\[\+\]\s+\?' "[$shell] 编译后 I18nData 未恢复，输出了 ?"
			Assert-NotMatch $res.Output '\[/\]\s+\?' "[$shell] 异常后 I18nData 未恢复，退出文案输出了 ?"
			Assert-Match $res.Output 'Simulated compiler exception' "[$shell] 未展示编译器异常信息"

			$calls = @($res.Calls)
			Assert-Equal 2 $calls.Count "[$shell] 预期捕获 2 次编译调用"

			$c1 = $calls[0]
			Assert-Equal $inputPs1 $c1.inputFile "[$shell] inputFile 失真"
			Assert-Equal $outExe $c1.outputFile "[$shell] outputFile 失真"
			Assert-True ([bool]$c1.Windowed) "[$shell] App.Windowed 应为 true"
			Assert-True ([bool]$c1.Admin) "[$shell] Os.Admin 应为 true"
			Assert-Equal $iconFile $c1.Resources.Icon "[$shell] Resources.Icon 失真"
			Assert-Equal ("O$([char]0x2019)Brien Title") $c1.Resources.Title "[$shell] Resources.Title 失真"
			Assert-Equal '1.2.3.4' $c1.Resources.Version "[$shell] Resources.Version 失真"
			Assert-Equal $pfxFile $c1.Certificate "[$shell] Signing.Certificate 失真"
			Assert-Equal 'DEADBEEF' $c1.Thumbprint "[$shell] Signing.Thumbprint 失真"
			Assert-Equal 'http://ts.example.invalid' $c1.Timestamp "[$shell] Signing.Timestamp 失真"
			Assert-True ([bool]$c1.HasPasswordKey) "[$shell] Signing.Password 缺失"
			Assert-Equal 'System.Security.SecureString' $c1.PasswordType "[$shell] Signing.Password 必须保持 SecureString"
			Assert-True ([bool]$c1.PasswordMatches) "[$shell] Signing.Password 内容不匹配"

			$c2 = $calls[1]
			Assert-False ([bool]$c2.HasPasswordKey) "[$shell] 空密码不应写入 Signing.Password"
			Assert-Equal 'http://timestamp.digicert.com' $c2.Timestamp "[$shell] 默认时间戳服务器缺失"
		}

		# 本地脚本直跑路径（不导入模块，且过滤掉含 ps12exe 的 PSModulePath 条目）
		# 同时填入含弯引号的 Resources.Title，验证跨宿主 UsingHost Clixml 交接不出现语法错误
		$localInput = Join-Path $ctx.WorkDir 'local-hello.ps1'
		[System.IO.File]::WriteAllText($localInput, "'local-interact-ok'", [System.Text.UTF8Encoding]::new($true))
		$localHarness = Join-Path $ctx.WorkDir 'harness-local.ps1'
		$localHarnessCode = @'
param(
	[string]$RepoRoot,
	[string]$InputFile,
	[string]$OutputFile
)
$ErrorActionPreference = 'Stop'
$filteredModulePaths = @(($env:PSModulePath -split ';') | Where-Object {
	$_ -and -not (Test-Path -LiteralPath (Join-Path $_ 'ps12exe'))
})
$env:PSModulePath = $filteredModulePaths -join ';'
if (Get-Module ps12exe) { Remove-Module ps12exe -Force }
if (Get-Command ps12exe -ErrorAction SilentlyContinue) {
	throw 'ps12exe command should not be available in local-script path test'
}

$global:__TestReadHostQueue = [System.Collections.Generic.Queue[string]]::new()
foreach ($item in @(
	$InputFile,
	$OutputFile,
	'y',            # AddAdditionalInfo
	'',             # Icon (skip)
	"O$([char]0x2019)Brien Tool", # Title (typographic quote)
	'', '', '', '', '', # Description..Trademark
	'',             # Version
	'n',            # CompileAsGui
	'n',            # RequireAdmin
	'n',            # EnableCodeSigning
	'n'             # CompileAnother -> exit
)) {
	$global:__TestReadHostQueue.Enqueue($item)
}
function global:Read-Host {
	param([Parameter(Position = 0)][object]$Prompt, [switch]$AsSecureString, [switch]$MaskInput)
	if ($global:__TestReadHostQueue.Count -eq 0) { throw 'Read-Host queue exhausted unexpectedly' }
	$val = $global:__TestReadHostQueue.Dequeue()
	if ($AsSecureString) {
		if ([string]::IsNullOrEmpty($val)) { return [System.Security.SecureString]::new() }
		return (ConvertTo-SecureString $val -AsPlainText -Force)
	}
	return $val
}

& (Join-Path $RepoRoot 'src\Interact\main.ps1') -Locale en-US
'@
		[System.IO.File]::WriteAllText($localHarness, $localHarnessCode, [System.Text.UTF8Encoding]::new($true))

		$idx = 0
		foreach ($shell in $shells) {
			$idx++
			$localOut = Join-Path $ctx.WorkDir "local-out-$idx.exe"
			$output = (& $shell -NoProfile -NonInteractive -ExecutionPolicy Bypass -File $localHarness `
				-RepoRoot $ctx.RepoRoot -InputFile $localInput -OutputFile $localOut *>&1 | Out-String)
			Assert-Equal 0 $LASTEXITCODE "[$shell] 本地脚本路径交互编译失败：`n$output"
			Assert-NotMatch $output '-inputFile\s+"' "[$shell] 本地脚本路径不应回显拼接的命令串"
			Assert-FileExists $localOut "[$shell] 本地脚本路径未产出 exe"
			$run = Invoke-ExeCaptureMergedOutput -ExePath $localOut
			Assert-Equal 0 $run.ExitCode "[$shell] 产出的 exe 运行失败"
			Assert-Match $run.Output 'local-interact-ok' "[$shell] 产出的 exe 输出不符"
		}
	}
}

Add-Test @{
	Name   = 'interact.pfx-securestring-signing'
	Group  = 'interact'
	Serial = $true
	Deps   = @('ps12exe.ps1', 'ps12exe.psm1', 'src/InvokeNested.ps1', 'src/OutputCache.ps1')
	Run    = {
		param($ctx)
		if (-not (Get-Command New-SelfSignedCertificate -ErrorAction SilentlyContinue) -or
			-not (Get-Command Export-PfxCertificate -ErrorAction SilentlyContinue)) {
			Write-Host 'SKIP: PKI cmdlets unavailable on this host'
			return
		}

		$shells = @((Get-Command pwsh -ErrorAction Stop).Source)
		$winPs = Get-Command powershell.exe -CommandType Application -ErrorAction SilentlyContinue
		if ($winPs) { $shells += $winPs.Source }

		$srcPs1 = Join-Path $ctx.WorkDir 'sign-src.ps1'
		# 非常量脚本以走正常 CodeDom 编译路径（含 UsingHost 跨宿主交接）
		[System.IO.File]::WriteAllText($srcPs1, 'Write-Output "signed-ok-$($PID)"', [System.Text.UTF8Encoding]::new($true))

		$signHarness = Join-Path $ctx.WorkDir 'harness-sign.ps1'
		$signHarnessCode = @'
param(
	[string]$RepoRoot,
	[string]$InputFile,
	[string]$OutputFile,
	[string]$WorkDir
)
$ErrorActionPreference = 'Stop'

# 在子进程内部生成临时自签名证书与随机口令，避免命令行暴露口令，并在 finally 彻底清理私钥与 PFX
$cert = New-SelfSignedCertificate -Type CodeSigningCert -Subject 'CN=ps12exe-interact-test' -CertStoreLocation Cert:\CurrentUser\My
$pfxPath = Join-Path $WorkDir ("signing-test-$PID.pfx")
$pwdText = 'Ps12exe#' + [guid]::NewGuid().ToString('N')
$pwdSecure = ConvertTo-SecureString $pwdText -AsPlainText -Force
$wrongPwd = ConvertTo-SecureString ('Wrong#' + [guid]::NewGuid().ToString('N')) -AsPlainText -Force

try {
	Export-PfxCertificate -Cert $cert -FilePath $pfxPath -Password $pwdSecure | Out-Null

	# 1. 正常签名：加载 PFX（7 走 Get-PfxCertificate，5.1 走 X509Certificate2），校验指纹
	$global:__TestSignedThumbprint = $null
	$global:__TestSignMode = 'Valid'
	function global:Set-AuthenticodeSignature {
		param($FilePath, $Certificate, $TimestampServer, $HashAlgorithm)
		if (-not $Certificate -or -not $Certificate.HasPrivateKey) {
			throw 'Certificate missing or has no private key'
		}
		$global:__TestSignedThumbprint = $Certificate.Thumbprint
		if ($global:__TestSignMode -eq 'InvalidStatus') {
			return [pscustomobject]@{ Status = 'NotSigned'; StatusMessage = 'Simulated invalid status' }
		}
		return [pscustomobject]@{ Status = 'Valid'; StatusMessage = 'Mocked valid signature' }
	}

	$out1 = (& (Join-Path $RepoRoot 'ps12exe.ps1') -inputFile $InputFile -outputFile $OutputFile -Quiet -Locale en-US `
		-Signing @{ Certificate = $pfxPath; Password = $pwdSecure; Timestamp = 'http://ts.example.invalid' } *>&1 | Out-String)
	if ($LASTEXITCODE -ne 0) {
		throw "Valid signing exited with $LASTEXITCODE : $out1"
	}
	if ($out1.Contains($pwdText)) {
		throw 'Plaintext password leaked in signing output'
	}
	if ($global:__TestSignedThumbprint -ne $cert.Thumbprint) {
		throw "Expected thumbprint $($cert.Thumbprint), got $($global:__TestSignedThumbprint)"
	}

	# 2. 签名状态非 Valid：必须正确格式化告警（无参数绑定异常）并返回非零退出码
	$global:__TestSignMode = 'InvalidStatus'
	$outInvalid = Join-Path $WorkDir ("invalid-status-$PID.exe")
	$out2 = (& (Join-Path $RepoRoot 'ps12exe.ps1') -inputFile $InputFile -outputFile $outInvalid -Quiet -Locale en-US `
		-Signing @{ Certificate = $pfxPath; Password = $pwdSecure; Timestamp = 'http://ts.example.invalid' } *>&1 | Out-String)
	if ($LASTEXITCODE -eq 0) {
		throw "Invalid signature status should return nonzero exit code, got 0. Output: $out2"
	}
	if ($out2 -notmatch 'NotSigned' -or $out2 -notmatch 'Simulated invalid status') {
		throw "SigningStatusNotValid warning did not format status/message properly: $out2"
	}

	# 3. 错误密码：必须返回非零退出码，不得伪装成功
	$global:__TestSignMode = 'Valid'
	$outWrong = Join-Path $WorkDir ("wrong-pwd-$PID.exe")
	$out3 = (& (Join-Path $RepoRoot 'ps12exe.ps1') -inputFile $InputFile -outputFile $outWrong -Quiet -Locale en-US `
		-Signing @{ Certificate = $pfxPath; Password = $wrongPwd; Timestamp = 'http://ts.example.invalid' } *>&1 | Out-String)
	if ($LASTEXITCODE -eq 0) {
		throw "Wrong PFX password should return nonzero exit code, got 0. Output: $out3"
	}
}
finally {
	if ($pwdSecure) { $pwdSecure.Dispose() }
	if ($wrongPwd) { $wrongPwd.Dispose() }
	if (Test-Path -LiteralPath $pfxPath) {
		Remove-Item -LiteralPath $pfxPath -Force -ErrorAction SilentlyContinue
	}
	if ($cert -and (Test-Path -LiteralPath $cert.PSPath)) {
		Remove-Item -LiteralPath $cert.PSPath -DeleteKey -Force -ErrorAction SilentlyContinue
	}
}
'@
		[System.IO.File]::WriteAllText($signHarness, $signHarnessCode, [System.Text.UTF8Encoding]::new($true))

		$idx = 0
		foreach ($shell in $shells) {
			$idx++
			$outExe = Join-Path $ctx.WorkDir "signed-$idx.exe"
			$out = (& $shell -NoProfile -NonInteractive -ExecutionPolicy Bypass -File $signHarness `
				-RepoRoot $ctx.RepoRoot -InputFile $srcPs1 -OutputFile $outExe -WorkDir $ctx.WorkDir *>&1 | Out-String)
			Assert-Equal 0 $LASTEXITCODE "[$shell] PFX SecureString 签名回归测试失败：`n$out"
			Assert-FileExists $outExe "[$shell] 未产出目标 exe"
		}
	}
}
