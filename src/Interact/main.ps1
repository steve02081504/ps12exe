param ($Locale)

#_if PSScript
# 加载本地化数据
. "$PSScriptRoot\..\predicate.ps1"
. "$PSScriptRoot\..\TaskbarProgress.ps1"
. "$PSScriptRoot\..\WriteI18n.ps1"
$LocalizeData = . "$PSScriptRoot\..\LocaleLoader.ps1" -Locale $Locale
Set-I18nData -I18nData $LocalizeData.InteractI18nData
$I18n = $LocalizeData.InteractI18nData

# 为交互模式设置窗口标题
$OldTitle = $Host.UI.RawUI.WindowTitle
$Host.UI.RawUI.WindowTitle = "ps12exe - $($I18n.ModeName)"

try {
	Write-SymboledWelcomeI18n Welcome

	while ($true) {
		$compileParams = @{}
		$ownedCertPassword = $null
		Write-TaskbarProgress -Percent 0

		# 输入文件提示
		do {
			Write-SymboledInfoI18n EnterInputFile
			Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
			$inputFile = Read-Host
			if (-not $inputFile) {
				Write-SymboledErrorI18n InvalidInputFile
			}
			elseif ($inputFile -match "^(https?|ftp)://") {
				# URL：使用 HEAD 请求验证文件是否存在
				try {
					$null = Invoke-WebRequest -Uri $inputFile -Method Head -ErrorAction Stop
					# 对于 URL，扩展名检查是可选的（URL 可能没有扩展名）；但如果查询字符串或片段之前有扩展名，则它应当是有效的
					$urlWithoutQuery = $inputFile -replace '[?#].*$', ''
					if ($urlWithoutQuery -match "\.[^./]+$" -and $urlWithoutQuery -notmatch "\.(ps1|psd1|tmp)$") {
						# URL 有扩展名但无效
						Write-SymboledErrorI18n InvalidExtension
						$inputFile = ''
					}
					# 如果没有扩展名，则接受它（URL 没有扩展名也可能可用）
				}
				catch {
					Write-SymboledErrorI18n FileDoesNotExist
					$inputFile = ''
				}
			}
			else {
				# 本地文件路径
				if (-not (Test-Path -LiteralPath $inputFile -PathType Leaf)) {
					Write-SymboledErrorI18n FileDoesNotExist
					$inputFile = ''
				}
				elseif ($inputFile -notmatch "\.(ps1|psd1|tmp)$") {
					Write-SymboledErrorI18n InvalidExtension
					$inputFile = ''
				}
			}
		} while (-not $inputFile)
		$compileParams.inputFile = $inputFile
		Write-TaskbarProgress -Percent 15

		# 输出文件提示
		Write-SymboledInfoI18n EnterOutputFile
		Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
		$outputFile = Read-Host
		if ($outputFile) {
			if ($outputFile -notmatch "\.(exe|com|scr|bin|bat|cmd)$") {
				Write-SymboledErrorI18n OutputFileExtensionError
				$outputFile += ".exe"
			}
			$compileParams.outputFile = $outputFile
		}
		Write-TaskbarProgress -Percent 30

		# 附加信息提示
		Write-SymboledQuestionI18n AddAdditionalInfo AdditionalInfoPrompt
		Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
		if (IsEnable(Read-Host)) {
			Write-SymboledProgressI18n CollectingInfo
			$resources = @{}

			# 图标
			do {
				Write-SymboledInfoI18n IconPath
				Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
				$iconInput = Read-Host
				if ($iconInput) {
					$isValid = $false
					if ($iconInput -match "^(https?|ftp)://") {
						# URL：使用 HEAD 请求验证文件是否存在
						try {
							$null = Invoke-WebRequest -Uri $iconInput -Method Head -ErrorAction Stop
							$isValid = $true
						}
						catch {
							Write-SymboledErrorI18n IconDoesNotExist
						}
					}
					else {
						# 本地文件路径
						if (Test-Path -LiteralPath $iconInput -PathType Leaf) {
							$isValid = $true
						}
						else {
							Write-SymboledErrorI18n IconDoesNotExist
						}
					}

					if ($isValid) {
						$resources.Icon = $iconInput
						break
					}
				}
				else {
					# 用户留空以跳过图标
					break
				}
			} while ($true)

			# 其他资源
			$resourcePrompts = [ordered]@{
				Title       = $I18n.EnterTitle
				Description = $I18n.EnterDescription
				Company     = $I18n.EnterCompany
				Product     = $I18n.EnterProduct
				Copyright   = $I18n.EnterCopyright
				Trademark   = $I18n.EnterTrademark
			}
			foreach ($key in $resourcePrompts.Keys) {
				Write-SymboledInfoI18n EnterResourcePrompt -MessageFormatArgs $resourcePrompts[$key]
				Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
				$value = Read-Host
				if ($value) { $resources[$key] = $value }
			}

			# 版本
			Write-SymboledInfoI18n Version
			Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
			$version = Read-Host
			if ($version) {
				if ($version -notmatch '^\d+(\.\d+){0,3}$') {
					Write-SymboledInvalidI18n InvalidVersionFormat
				}
				else {
					$resources.Version = $version
				}
			}

			if ($resources.Count -gt 0) {
				$compileParams.Resources = $resources
			}
		}
		else {
			Write-SymboledProgressI18n SkippingAdditionalInfo
		}
		Write-TaskbarProgress -Percent 50

		# 其他选项
		Write-SymboledQuestionI18n CompileAsGui AdditionalInfoPrompt
		Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
		if (IsEnable(Read-Host)) {
			$compileParams.App = @{ Windowed = $true }
		}
		Write-TaskbarProgress -Percent 60

		Write-SymboledQuestionI18n RequireAdmin AdditionalInfoPrompt
		Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
		if (IsEnable(Read-Host)) {
			$compileParams.Os = @{ Admin = $true }
		}
		Write-TaskbarProgress -Percent 70

		# 代码签名
		Write-SymboledQuestionI18n EnableCodeSigning AdditionalInfoPrompt
		Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
		if (IsEnable(Read-Host)) {
			$codeSigningParams = @{}

			# 证书路径
			do {
				Write-SymboledInfoI18n EnterCertificatePath
				Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
				$certPathInput = Read-Host
				if ($certPathInput) {
					$isValid = $false
					if ($certPathInput -notmatch '\.pfx$') {
						Write-SymboledErrorI18n InvalidCertificateExtension
					}
					elseif ($certPathInput -match "^(https?|ftp)://") {
						# URL：使用 HEAD 请求验证文件是否存在
						try {
							$null = Invoke-WebRequest -Uri $certPathInput -Method Head -ErrorAction Stop
							$isValid = $true
						}
						catch {
							Write-SymboledErrorI18n CertificateDoesNotExist
						}
					}
					else {
						# 本地文件路径
						if (Test-Path -LiteralPath $certPathInput -PathType Leaf) {
							$isValid = $true
						}
						else {
							Write-SymboledErrorI18n CertificateDoesNotExist
						}
					}

					if ($isValid) {
						$codeSigningParams.Certificate = $certPathInput

						# 证书密码（保持 SecureString，不转为明文）
						Write-SymboledInfoI18n EnterCertificatePassword
						Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
						$certPassword = Read-Host -AsSecureString
						if ($certPassword -and $certPassword.Length -gt 0) {
							$ownedCertPassword = $certPassword
							$codeSigningParams.Password = $certPassword
						}
						elseif ($certPassword) {
							$certPassword.Dispose()
						}
						break
					}
				}
				else {
					# 用户留空以跳过证书路径
					break
				}
			} while ($true)

			# 证书指纹
			Write-SymboledInfoI18n EnterCertificateThumbprint
			Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
			$thumbprint = Read-Host
			if ($thumbprint) {
				$codeSigningParams.Thumbprint = $thumbprint
			}

			# 时间戳服务器
			Write-SymboledInfoI18n EnterTimestampServer
			Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
			$timestampServer = Read-Host
			if ($codeSigningParams.Count -gt 0) {
				if ($timestampServer) {
					$codeSigningParams.Timestamp = $timestampServer
				}
				else {
					# 使用默认时间戳服务器
					$codeSigningParams.Timestamp = "http://timestamp.digicert.com"
				}
				$compileParams.Signing = $codeSigningParams
			}
		}
		else {
			Write-SymboledProgressI18n SkippingCodeSigning
		}
		Write-TaskbarProgress -Percent 85

		# 通过结构化参数 splatting 执行编译（不拼接命令字符串、不回显敏感参数）
		Write-SymboledProgressI18n ExecutingCommand
		Write-TaskbarProgress -Percent 90

		try {
			Write-TaskbarProgress
			$global:LASTEXITCODE = 0
			try {
				if (Get-Command ps12exe -ErrorAction SilentlyContinue) {
					ps12exe @compileParams
				}
				else {
					$scriptPath = Join-Path $PSScriptRoot '..\..\ps12exe.ps1'
					& $scriptPath @compileParams
				}
			}
			finally {
				if ($ownedCertPassword) {
					$ownedCertPassword.Dispose()
					$ownedCertPassword = $null
				}
				# 同模块作用域内调用 ps12exe 会覆写 WriteI18n 的 I18nData，返回后恢复交互模式文案
				Set-I18nData -I18nData $I18n
			}
			if ($LASTEXITCODE -eq 0) {
				Write-TaskbarProgressClear
				Write-SymboledSuccessI18n CompileSuccess
			}
			else {
				Write-TaskbarProgressError
				Write-SymboledErrorI18n CompileFailed -MessageFormatArgs $LASTEXITCODE
			}
		}
		catch {
			Write-TaskbarProgressError
			Write-SymboledErrorI18n CompileFailedException -MessageFormatArgs $_.Exception.Message
		}

		Write-SymboledQuestionI18n CompileAnother AdditionalInfoPrompt
		Write-Host -ForegroundColor Gray $I18n.Prompt -NoNewline
		if (-not (IsEnable(Read-Host))) {
			break
		}
	}

	Write-SymboledExitI18n ExitMessage
}
finally {
	Write-TaskbarProgressClear
	$Host.UI.RawUI.WindowTitle = $OldTitle
}
#_else
#_require ps12exe
#_pragma Resources.Icon $PSScriptRoot/../../img/icon.ico
#_pragma Resources.Title ps12exe - Interact
#_pragma Resources.Description 'A super cool tool for compile powershell scripts'
#_!!Enter-ps12exeInteract @PSBoundParameters
#_endif
