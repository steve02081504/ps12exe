@{
	# 语言元数据
	LangName                       = "简体中文"
	LangID                         = "zh-CN"

	# 右键菜单 / 外壳
	CompileTitle                   = "编译到 EXE"
	OpenInGUI                      = "在 ps12exeGUI 中打开"
	GUICfgFileDesc                 = "ps12exe GUI 配置文件"
	VSCodeExtensionInstalling      = "正在为 {0} 安装 ps12exe 扩展……"
	VSCodeExtensionInstallFailed   = "无法为 {0} 安装 ps12exe 扩展（可能尚未发布）：{1}"
	VSCodeExtensionUninstalling    = "正在为 {0} 卸载 ps12exe 扩展……"
	VSCodeExtensionUninstallFailed = "无法为 {0} 卸载 ps12exe 扩展：{1}"
	AgentSkillInstalling           = "正在向 {0} 安装 ps12exe Agent Skill……"
	AgentSkillInstallFailed        = "无法向 {0} 安装 ps12exe Agent Skill：{1}"
	AgentSkillUninstalling         = "正在从 {0} 移除 ps12exe Agent Skill……"
	AgentSkillUninstallFailed      = "无法从 {0} 移除 ps12exe Agent Skill：{1}"

	# GUI 通用
	ErrorHead                      = "错误："
	CompileResult                  = "编译结果"
	DefaultResult                  = "完成！"
	AskSaveCfg                     = "需要保存配置文件吗？"
	AskSaveCfgTitle                = "保存配置文件"
	CfgFileLabelHead               = "配置文件："
	# GUI 文本
	GUI                            = @{
		Page   = @{
			General   = "通用"
			App       = "应用"
			OS        = "操作系统"
			Build     = "构建"
			Core      = "Core"
			Resources = "资源"
			Signing   = "签名"
			Modes     = "模式"
			About     = "关于"
		}
		Group  = @{
			IO         = "输入输出"
			Target     = "目标"
			Silence    = "静默"
			Console    = "控制台"
			Windowed   = "窗口"
			OS         = "系统"
			Build      = "构建"
			ConstEval  = "常量求值"
			DllExports = "原生 DLL 导出"
			Core       = "Core 选项"
			Resources  = "资源参数"
			Signing    = "代码签名"
			Modes      = "模式"
		}
		Field  = @{
			inputFile      = "编译文件"
			outputFile     = "输出文件"
			Build          = @{
				SyntaxVersion = "语法版本"
				Target        = "目标运行时"
				Platform      = "平台"
				Apartment     = "线程模型"
				Culture       = "区域"
				Options       = "编译参数"
				KeepSource    = "生成调试信息"
				Minify        = "最小化脚本"
				TempDir       = "临时目录"
				ConstEval     = @{
					Enabled = "启用常量求值"
					Timeout = "常量求值超时"
				}
				DllExports    = @{
					Label      = "原生 DLL 导出"
					Help       = "原生 DLL 导出数组（等价于脚本里的 #_DllExport）：每项为 @{funcName=...; returnType=...; params=@(@{type=...;name=...})}。仅 Framework4.0 + x86/x64 生效；AnyCPU 会自动选择位数并告警；arm64/Framework2.0/Core 直接报错。访客模式下被禁用。"
					FuncName   = "函数名"
					ReturnType = "返回类型"
					Params     = "参数"
				}
				Core          = @{
					Backend                = "后端"
					TargetOs               = "目标系统"
					TargetFramework        = "目标框架"
					PowerShellVersion      = "PowerShell 版本"
					SingleFile             = "单文件"
					SelfContained          = "自包含"
					Trimmed                = "裁剪"
					TrimMode               = "裁剪力度"
					ReadyToRun             = "ReadyToRun"
					InvariantGlobalization = "固定区域化"
					Aot                    = "Native AOT"
				}
			}
			App            = @{
				Windowed         = "窗口应用"
				Silence          = "静默输出流"
				OutputEncoding   = "强制 Unicode 输出"
				CredentialGUI    = "凭据 GUI"
				ConHost          = "ConHost 控制台"
				VisualStyles     = "视觉样式"
				DarkMode         = "深色模式"
				ExitOnCancel     = "取消时退出"
				DpiAware         = "DPI 感知"
				WinFormsDpiAware = "WinForms DPI 感知"
			}
			Os             = @{
				Admin      = "请求管理员"
				ModernOS   = "更多 OS 特性"
				LongPaths  = "长路径支持"
				Virtualize = "启用虚拟化"
			}
			ConfigFile     = "生成配置文件"
			Resources      = @{
				Icon        = "图标文件"
				Title       = "标题"
				Description = "描述"
				Company     = "公司"
				Product     = "产品名"
				Copyright   = "版权信息"
				Trademark   = "商标信息"
				Version     = "版本"
			}
			Signing        = @{
				Enabled     = "启用代码签名"
				Certificate = "证书路径 (PFX)"
				Password    = "密码"
				Thumbprint  = "指纹"
				Timestamp   = "时间戳服务器"
			}
			CheckOnly      = "仅检查"
			PreprocessOnly = "仅预处理"
			Golf           = "Golf 模式"
			Sandbox        = "沙盒模式"
			NoUpdateCheck  = "跳过更新检查"
			Quiet          = "静默"
		}
		Button = @{
			Compile      = "编译"
			Cancel       = "取消"
			LoadCfg      = "加载配置"
			SaveCfg      = "保存配置"
			SaveAsCfg    = "配置另存为"
			Browse       = "浏览..."
			DarkMode     = "深色模式"
			BGM          = "背景音乐"
			AddExport    = "添加导出"
			EditExport   = "编辑导出"
			RemoveExport = "移除导出"
		}
		Dialog = @{
			Compile     = @{
				Title  = "选择编译文件"
				Filter = "powershell文件(*.ps1)|*.ps1|powershell数据文件(*.psd1)|*.psd1"
			}
			Output      = @{
				Title  = "选择输出文件"
				Filter = "可执行文件(*.exe)|*.exe"
			}
			Icon        = @{
				Title  = "选择图标文件"
				Filter = "图标文件(*.ico)|*.ico"
			}
			Certificate = @{
				Title  = "选择证书文件"
				Filter = "证书文件(*.pfx)|*.pfx|所有文件(*.*)|*.*"
			}
			OpenCfg     = @{
				Title  = "选择配置文件"
				Filter = "配置文件(*.psccfg)|*.psccfg"
			}
			SaveCfg     = @{
				Title  = "保存配置文件"
				Filter = "配置文件(*.psccfg)|*.psccfg"
			}
			Folder      = @{
				Title = "选择文件夹"
			}
		}
		Window = @{
			Title = "ps12exe GUI"
		}
		Log    = @{
			Ready         = "就绪"
			Compiling     = "编译中..."
			Cancelled     = "已取消"
			Done          = "完成"
			CfgLoadFailed = "加载配置文件失败："
			InvalidFile   = "文件不存在"
			InvalidDir    = "文件夹不存在"
			InvalidValue  = "值非法"
		}
		Label  = @{
			CfgFileHead = "配置文件："
		}
		About  = @{
			Title         = "ps12exe"
			Version       = "版本"
			Description   = "把 PowerShell 脚本编译成独立的 Windows 可执行文件，支持纯脚本 GUI、跨平台 Core 目标等。"
			Repository    = "代码仓库"
			Issues        = "反馈问题"
			Documentation = "文档"
		}
	}

	# Web 服务器
	ServerStarted                  = "HTTP 服务器已启动！"
	ServerStopped                  = "HTTP 服务器已停止！"
	ServerStartFailed              = "HTTP 服务器启动失败！"
	TryRunAsRoot                   = "请尝试以管理员身份运行。"
	ServerListening                = "访问地址："
	ExitServerTip                  = "您随时可以按 Ctrl+C 退出服务器"

	# 控制台帮助 - ps12exe
	ConsoleHelpData                = @{
		title      = "用法："
		Usage      = "[input |] ps12exe [[-inputFile] '<文件名|url>' | -Content '<脚本>'] [-outputFile '<文件名>']
	[-App @{Windowed=`$true; Silence=@('Output','Error'); OutputEncoding='UTF8'|'UTF16LE'|'Default';
	VisualStyles=`$true; DarkMode='Auto'|'On'|'Off'; ExitOnCancel=`$true; CredentialGUI=`$true; DpiAware=`$true; WinFormsDpiAware=`$true; ConHost=`$true}]
	[-Os @{Admin=`$true; ModernOS=`$true; LongPaths=`$true; Virtualize=`$true}]
	[-Build @{Target='Framework4.0'|'Framework2.0'|'Core'; Platform='AnyCpu'|'x64'|'x86'|'arm64'; Apartment='STA'|'MTA';
	Culture='<区域>'; Options='<选项>'; KeepSource=`$true; Minify={<scriptblock>}; TempDir='<文件夹>';
	ConstEval=@{Enabled=`$true; Timeout=`$true};
	Core=@{Backend='Shared'|'Bundled'; TargetOs='Windows'|'Linux'|'MacOS'; TargetFramework='<net8.0>'; PowerShellVersion='<version>';
	SingleFile=`$true; SelfContained=`$true; Trimmed=`$true; TrimMode='partial'|'full'; ReadyToRun=`$true; InvariantGlobalization=`$true; Aot=`$true};
	DllExports=@(@{funcName='<函数名>'; returnType='<类型>'; params=@(@{type='<类型>';name='<参数名>'})})}]
	[-Resources @{Icon='<文件名|url>'; Title='<标题>'; Description='<简介>'; Company='<公司>';
	Product='<产品>'; Copyright='<版权>'; Trademark='<水印>'; Version='<版本>'}]
	[-Signing @{Certificate='<PFX文件路径>'; Password='<PFX密码>'; Thumbprint='<证书指纹>'; Timestamp='<时间戳服务器>'}]
	[-CheckOnly] [-PreprocessOnly] [-Golf] [-Sandbox] [-NoUpdateCheck] [-Quiet] [-Locale '<语言代码>'] [-ConfigFile] [-help]"
		PrarmsData = [ordered]@{
			input          = "PowerShell 脚本文件内容的字符串，与 ``-Content`` 相同。"
			inputFile      = "要转换为可执行文件的 PowerShell 脚本路径或 URL（文件须为 UTF-8 或 UTF-16 编码）。"
			Content        = "要转换为可执行文件的 PowerShell 脚本内容。"
			outputFile     = "输出可执行文件路径或文件夹；默认与输入文件同路径并添加 ``.exe`` 扩展名。"
			App            = [ordered]@{
				Windowed         = "生成的可执行文件将是一个没有控制台窗口的 Windows Forms 应用程序。"
				Silence          = "要静默的输出流；可取 ``'Output'``、``'Verbose'``、``'Error'``、``'Warning'``、``'Debug'`` 中的一个或多个，或 ``'*'`` 表示全部。"
				OutputEncoding   = "控制台输出编码；``'Default'``、``'UTF8'`` 或 ``'UTF16LE'``。"
				VisualStyles     = "为 GUI 应用程序启用视觉样式（默认 `` `$true ``）。"
				DarkMode         = "窗口化 GUI 产物的 WinForms 深色主题；``'Auto'`` 跟随系统主题，``'On'``/``'Off'`` 强制。"
				ExitOnCancel     = "当在 ``Read-Host`` 输入框中选择 Cancel 或 ``'X'`` 时退出程序。"
				CredentialGUI    = "在控制台模式下使用 GUI 提示凭据。"
				DpiAware         = "将编译的可执行文件标记为 DPI 感知。"
				WinFormsDpiAware = "让 WinForms 使用 DPI 缩放（需要 Windows 10 和 .Net 4.7 或更高版本）。"
				ConHost          = "强制使用 conhost 控制台而非 Windows 终端（编译产物以窗口进程启动并自行分配控制台）。会禁用输入/输出/错误重定向。"
			}
			Os             = [ordered]@{
				Admin      = "如果启用了 UAC，编译的可执行文件只能在提升的上下文中运行（如果需要，会出现 UAC 对话框）。"
				ModernOS   = "使用最新 Windows 版本的功能（执行 ``[Environment]::OSVersion`` 以查看差异）。"
				LongPaths  = "如果在 OS 上启用，启用长路径（``> 260`` 个字符）（仅适用于 Windows 10 或更高版本）。"
				Virtualize = "已激活应用程序虚拟化（强制 x86 运行时）。"
			}
			Build          = [ordered]@{
				SyntaxVersion = "CheckOnly 使用的已安装 PowerShell 版本（如 5、5.1 或 7），默认使用当前宿主。"
				Target        = "目标运行时版本，默认为 ``'Framework4.0'``，支持 ``'Framework2.0'`` 与 ``'Core'``；``'Core'`` 编译为 PowerShell Core (.NET) 可执行程序（需要编译机与目标机都装有 PowerShell Core 与 .NET，且产物体积大很多）。"
				Platform      = "仅为特定运行时编译。可能的值为 ``'AnyCpu'``、``'x64'``、``'x86'`` 和 ``'arm64'``（arm64 仅对 ``'Core'`` 有效）。"
				Apartment     = "``'STA'``（单线程单元）或 ``'MTA'``（多线程单元）模式。"
				Culture       = "编译的可执行文件的文化。如果未指定，则为当前用户文化。"
				Options       = "额外的编译器选项（参见 ``https://msdn.microsoft.com/en-us/library/78f4aasd.aspx``）。"
				KeepSource    = "创建有助于调试的信息。"
				Minify        = "在编译之前缩小脚本的脚本块。"
				TempDir       = "存储临时文件的目录（默认为 ``%temp%`` 中随机生成的临时目录）。"
				ConstEval     = [ordered]@{
					Enabled = "声明本脚本不是常量，跳过常量求值。"
					Timeout = "声明本次常量求值已超时，直接按超时回退。"
				}
				Core          = [ordered]@{
					Backend                = "Core 可执行文件获取 PowerShell 的方式。``'Shared'``（默认）从目标机的 pwsh 安装中解析，产物很小；``'Bundled'`` 会打包 PowerShell SDK（``Microsoft.PowerShell.SDK``），目标机无需 pwsh，并可使用 SelfContained/Trimmed/ReadyToRun/InvariantGlobalization/Aot，代价是产物体积大很多。"
					TargetOs               = "Core 可执行文件的目标操作系统：``'Windows'``、``'Linux'`` 或 ``'MacOS'``（默认为构建机所在系统）。GUI/窗口化输出仅在 ``'Windows'`` 下实现。"
					TargetFramework        = "Core 可执行文件的目标 .NET 框架名字对象（例如 ``'net8.0'``）。默认为构建机的运行时（Shared）或映射到 ``PowerShellVersion`` 的框架（Bundled）。"
					PowerShellVersion      = "打包的 PowerShell SDK 版本（仅 Bundled 后端）。默认为构建机的 PowerShell 版本。"
					SingleFile             = "发布单文件可执行程序（默认 `` `$true ``）。为 `` `$false `` 时，可执行文件及其依赖会以文件夹形式写出。"
					SelfContained          = "在产物中包含 .NET 运行时（仅 Bundled 后端；默认 `` `$false ``）。会大幅增大体积，但无需目标机安装运行时。"
					Trimmed                = "启用 IL 裁剪以减小产物体积（仅 Bundled 后端；默认 `` `$false ``）。"
					TrimMode               = "设置 ``Trimmed`` 时的裁剪力度：``'partial'``（默认，安全）或 ``'full'``（激进，可能破坏反射）。"
					ReadyToRun             = "预编译程序集以加快启动（仅 Bundled 后端；产物略大）。"
					InvariantGlobalization = "使用固定区域设置，从自包含构建中移除 ICU 库（仅 Bundled 后端）。依赖特定区域的格式可能失效。"
					Aot                    = "实验性的 Native AOT 编译，生成无 JIT 的二进制（仅 Bundled 后端；需要 ``SelfContained``）。PowerShell 使用的大量反射可能破坏部分脚本。"
				}
				DllExports    = "原生 DLL 导出数组（等价于脚本里的 #_DllExport）：每项为 @{funcName=...; returnType=...; params=@(@{type=...;name=...})}；仅 Framework4.0 + x86/x64 生效，AnyCPU 会自动选择位数并告警，arm64/Framework2.0/Core 直接报错。访客模式下被禁用。"
			}
			Resources      = [ordered]@{
				Icon        = "可执行文件的图标；可以是图标文件路径或 URL。对 .exe/.dll 可用 ,<索引> 选择资源图标（默认 0），如 shell32.dll,3。"
				Title       = "可执行文件的标题（文件说明）。"
				Description = "可执行文件的简要描述。"
				Company     = "可执行文件的公司名称。"
				Product     = "可执行文件的产品名称。"
				Copyright   = "可执行文件的版权声明。"
				Trademark   = "可执行文件的商标信息。"
				Version     = "可执行文件的版本号（例如 ``'1.0.0.0'``）。"
			}
			Signing        = [ordered]@{
				Certificate = "PFX 证书文件路径；必须指定 ``Certificate`` 或 ``Thumbprint`` 之一。"
				Password    = "PFX 证书的密码。"
				Thumbprint  = "证书指纹；必须指定 ``Certificate`` 或 ``Thumbprint`` 之一。"
				Timestamp   = "代码签名使用的时间戳服务器 URL。"
			}
			CheckOnly      = "检查预处理后的语法，对未知命令发出警告，不编译。优先于 PreprocessOnly。"
			PreprocessOnly = "预处理输入脚本并在不编译的情况下返回它"
			Golf           = "启用golf模式，添加缩写和常用函数"
			Sandbox        = "在额外保护下编译脚本，阻止访问本机文件。"
			NoUpdateCheck  = "跳过ps12exe的新版本检查"
			Quiet          = "编译期间抑制信息性（主机）输出；错误和警告仍会显示。"
			Locale         = "界面与消息所使用的语言代码。"
			ConfigFile     = "写一个配置文件（``<outputfile>.exe.config``）"
			Help           = "显示此帮助信息"
		}
	}

	# 控制台帮助 - GUI
	GUIHelpData                    = @{
		title      = "用法："
		Usage      = @"
ps12exeGUI [[-ConfigFile] '<配置文件>'] [-PS1File '<脚本文件>'] [-Locale '<语言代码>'] [-UIMode 'Dark'|'Light'|'Auto'] [-help]

ps12exeGUI [[-PS1File] '<脚本文件>'] [-Locale '<语言代码>'] [-UIMode 'Dark'|'Light'|'Auto'] [-help]
"@
		PrarmsData = [ordered]@{
			ConfigFile = "要加载的配置文件。"
			PS1File    = "要编译的脚本文件。"
			Locale     = "要使用的语言代码。"
			UIMode     = "界面模式。"
			help       = "显示此帮助信息。"
		}
	}

	# 控制台帮助 - 全部集成
	IntegrationHelpData            = @{
		title      = "用法："
		Usage      = "Set-ps12exeIntegration [[-action] 'enable'|'disable'|'reset'] [-Locale '<语言代码>'] [-Skip <'ContextMenu'|'AgentSkill'|'VSCodeExtension'>] [-help]"
		PrarmsData = [ordered]@{
			action = "要执行的操作。"
			Locale = "要使用的语言代码。"
			Skip   = "要跳过的集成项，可包含 ContextMenu、AgentSkill、VSCodeExtension 中的任意个。"
			help   = "显示此帮助信息。"
		}
	}

	# 控制台帮助 - Web 服务器
	WebServerHelpData              = @{
		title      = "用法："
		Usage      = "Start-ps12exeWebServer [[-HostUrl] '<url>'] [-MaxCompileThreads '<uint>'] [-MaxCompileTime '<uint>']
	[-ReqLimitPerMin '<uint>'] [-MaxCachedFileSize '<uint>'] [-MaxScriptFileSize '<uint>'] [-CacheDir '<路径>']
	[-Locale '<语言代码>'] [-help]"
		PrarmsData = [ordered]@{
			HostUrl           = "要注册的 HTTP 服务器地址。"
			MaxCompileThreads = "最大编译线程数。"
			MaxCompileTime    = "最大编译时间（秒）。"
			ReqLimitPerMin    = "每个IP每分钟的请求限制。"
			MaxCachedFileSize = "最大缓存文件大小。"
			MaxScriptFileSize = "最大脚本文件大小。"
			CacheDir          = "缓存目录。"
			Locale            = "服务器端记录要使用的语言代码。"
			help              = "显示此帮助信息。"
		}
	}

	# 控制台帮助 - exe21sp
	exe21spHelpData                = @{
		title      = "用法："
		Usage      = "[input |] exe21sp [[-inputFile] '<exe路径或url>'] [-outputFile '<输出ps1路径>'] [-help]"
		PrarmsData = [ordered]@{
			input      = "要反编译的 ps12exe 生成的 exe 的路径或 URL，与``-inputFile``相同。"
			inputFile  = "要反编译的 ps12exe 生成的 exe 的路径或 URL。"
			outputFile = "可选；写出还原脚本的 ps1 文件路径，不指定则在被重定向时输出到标准输出，否则写入同目录下 ``<exe>.ps1``。"
			help       = "显示此帮助信息。"
		}
	}

	# 编译过程与错误消息
	CompilingI18nData              = @{
		# 输入与预处理
		NoneInput                                 = "未指定输入文件！"
		BothInputAndContentSpecified              = "不能同时输入文件和内容！"
		ReadingFile                               = "正在读取{0}，{1}字节"
		ReadingScriptDone                         = "读取{0}完成，正在开始预处理..."
		PreprocessDone                            = "预处理输入脚本完成"
		PreprocessedScriptSize                    = "预处理脚本 -> {0}字节"
		PreprocessScriptDone                      = "预处理{0}完成"
		SyntaxCheckPassed                         = "PowerShell {0} 语法检查通过。"
		SyntaxVersionUnavailable                  = "PowerShell 版本 {0} 无效或不可用。"
		PreprocessOnlyDone                        = "预处理完成"
		PreprocessUnknownIfCondition              = "未知条件：{0}`n假定为 false."
		PreprocessNestedIfDeadCode                = "嵌套的 #_if {0} 位于 #_if {1} 内：外层条件已决定该分支，另一支是死代码。"
		PreprocessMissingEndIf                    = "缺少endif：{0}"
		PreprocessPsexeBranchCode                 = "#_if PSEXE 分支中的代码既不是 #_!! 也不是注释，直接运行脚本时也会执行。"
		PreprocessPsscriptBranchBang              = "#_if PSScript 分支中的 #_!! 在直接运行脚本时是注释；这里应使用普通代码。"
		# 压缩
		MinifyingScript                           = "正在压缩脚本..."
		MinifyedScriptSize                        = "压缩脚本 -> {0}字节"
		MinifyerError                             = "压缩器错误：{0}"
		MinifyerFailedUsingOriginalScript         = "压缩器失败，使用原始脚本。"
		# 参数与选项冲突
		CombinedArg_Virtualize_requireAdmin       = "-Os @{Virtualize=`$true} 不能与 -Os @{Admin=`$true} 一起使用"
		CombinedArg_Virtualize_supportOS          = "-Os @{Virtualize=`$true} 不能与 -Os @{ModernOS=`$true} 一起使用"
		CombinedArg_Virtualize_longPaths          = "-Os @{Virtualize=`$true} 不能与 -Os @{LongPaths=`$true} 一起使用"
		CombinedArg_NoConfigFile_LongPaths        = "强制生成配置文件，因为选项 -Os @{LongPaths=`$true} 需要此配置文件"
		CombinedArg_NoConfigFile_winFormsDPIAware = "强制生成配置文件，因为选项 -App @{WinFormsDpiAware=`$true} 需要此配置文件"
		InvalidResourceParam                      = "参数 -Resources 的无效Key：{0}"
		InvalidArchitecture                       = "无效的平台 {0}，使用 AnyCpu"
		InvalidBuildPlatform                      = "无效的平台 {0}，使用 AnyCpu。"
		InvalidBuildTarget                        = "无效的目标运行时 {0}，使用 Framework4.0。"
		InvalidCoreBackend                        = "无效的 Build.Core.Backend {0}，使用 Shared。"
		InvalidCoreTargetOs                       = "无效的 Build.Core.TargetOs {0}，使用构建机所在系统。"
		InvalidCoreTargetFramework                = "无效的 Build.Core.TargetFramework {0}，忽略它。"
		InvalidCorePowerShellVersion              = "无效的 PowerShell 版本 {0}。"
		CoreVersionNoMapping                      = "PowerShell {0} 没有对应的 .NET 框架映射；使用 {1}。"
		CoreTargetFrameworkTooLow                 = "目标框架 {0} 低于所选 PowerShell 版本要求的 {1}。"
		CoreOptionsIgnoredNotCore                 = "除非 Build.Target 为 'Core'，否则会忽略 Build.Core 选项。"
		CoreAdvancedRequiresBundled               = "这些选项需要 -Build @{{Core=@{{Backend='Bundled'}}}}：{0}"
		CoreAotNeedsSelfContained                 = "Build.Core.Aot 需要 Build.Core.SelfContained 为 `$true。"
		CoreTrimModeNeedsTrimmed                  = "Build.Core.TrimMode 需要 Build.Core.Trimmed 为 `$true。"
		CoreTargetOsNotWindows                    = "窗口化应用程序和 conhost 仅支持 Windows 目标。"
		CombinedArg_ConHost_NoConsole             = "-App @{ConHost=`$true} 不能与 -App @{Windowed=`$true} 一起使用。"
		# 语法与文件
		InputSyntaxError                          = "脚本语法错误！"
		SyntaxErrorLineStart                      = "第{0}行 第{1}列："
		IdenticalInputOutput                      = "输入文件与输出文件相同！"
		TempFileMissing                           = "找不到临时文件{0}！"
		ReadFileFailed                            = "读取文件失败：{0}"
		# 命令与类型检查
		SomeCmdletsMayNotAvailable                = "使用了可能会在运行时不可用的命令 {0}，确保已检查它们！"
		SomeNotFoundCmdlets                       = "使用了未知的命令 {0}"
		SomeTypesMayNotAvailable                  = "使用了可能会在运行时不可用的类型 {0}，确保已检查它们！"
		# 编译与输出
		CompilingFile                             = "编译中..."
		CompilationFailed                         = "编译失败！"
		OutputFileNotWritten                      = "未写入输出文件 {0}"
		CompiledFileSize                          = "已编译文件 -> {0}字节"
		OutputPath                                = "路径：{0}"
		ConfigFileCreated                         = "创建了 EXE 的配置文件"
		SourceFileCopied                          = "已复制用于调试的源文件名：{0}"
		# 常量与 TinySharp
		ConstEvalStart                            = "正在计算常量..."
		ConstEvalDone                             = "计算常量完成 -> {0}字节"
		ConstEvalTooLongFallback                  = "常量结果太长，退回正常程序框架"
		ConstEvalTimeoutFallback                  = "常量计算{0}秒，超时。退回正常程序框架"
		ConstEvalThrowErrorFallback               = "常量计算抛出错误，退回正常程序框架"
		ConstEvalNotConstFallback                 = "脚本声明自己不是常量，退回正常程序框架"
		TryingTinySharpCompile                    = "结果为常量，尝试 TinySharp 编译器..."
		TinySharpFailedFallback                   = "TinySharp 编译器错误，退回正常程序框架"
		ForceX86byVirtualization                  = "已激活应用程序虚拟化，强制使用x86平台。"
		# 图标与资源
		ExtractingIconFromFile                    = "正在从 {0} 提取图标..."
		IconExtractionFailed                      = "从 {0} 提取图标失败：{1}"
		IconFileNotFound                          = "找不到图标文件：{0}"
		ConvertingImageToIcon                     = "正在将图片转换为图标格式..."
		ImageConvertedToIcon                      = "图片已转换为图标：{0}"
		ImageConversionFailed                     = "图片转换失败：{0}"
		PleaseUseIcoFile                          = "请使用 .ico 文件代替 {0}"
		# 代码签名
		SigningExecutable                         = "正在签名可执行文件..."
		ExecutableSignedSuccessfully              = "可执行文件签名成功。"
		SigningStatusNotValid                     = "签名状态无效：{0} - {1}"
		CertificateNotFoundOrInvalidPassword      = "证书未找到或密码无效。"
		SigningFailed                             = "签名失败：{0}"
		# 版本与异常
		NewVersionAvailable                       = "ps12exe有了新版本：{0}！"
		TryUpgrade                                = "最新版本是{0}，尝试升级?"
		EnterToSubmitIssue                        = "如需帮助，按回车提交issue。"
		OopsSomethingWentWrong                    = "我去，出错了。"
		CoreCompilePublishing                     = "正在使用 .NET SDK 发布单文件可执行程序..."
		CoreCompileNeedDotnet                     = "PowerShell Core 编译需要 .NET SDK（dotnet）。请安装它，或传入 -Build @{Target='Framework4.0'}。"
		CoreCompileUnsupported                    = "PowerShell Core 编译器暂不支持以下选项：{0}"
		CoreCompileNeedPwsh                       = "当前是 Windows PowerShell；-Build @{Target='Core'} 需要安装 PowerShell Core (pwsh) 并加入 PATH。"
		CoreCompileNeedWindowsPowerShell          = "未找到 Windows PowerShell；请传入 -Build @{Target='Core'} 来编译 PowerShell Core 可执行程序。"
		CoreCompileNeedPwshHost                   = "已编译的 ps12exe.exe 无法编译 PowerShell Core 程序；请在 pwsh 下通过模块/脚本运行 ps12exe。"
		CoreCompileHint                           = "如果这是 PowerShell Core 专属脚本，请传入 -Build @{Target='Core'}（需要编译机和目标机都安装 PowerShell Core 与 .NET，且产物体积大很多）。"
		# 访客模式与 Pragma
		GuestModeFileTooLarge                     = "文件{0}太大，无法读取。"
		GuestModeIconFileTooLarge                 = "图标{0}太大，无法读取。"
		GuestModeFtpNotSupported                  = "沙箱模式不支持FTP。"
		GuestModeLocalFileForbidden               = "沙箱模式不允许访问本地文件 {0}。"
		GuestModeUrlForbidden                     = "沙箱模式不允许访问 URL {0}。"
		UnknownPragma                             = "未知的 pragma：{0}"
		PragmaForbiddenInGuestMode                = "已忽略 pragma {0}：沙箱模式下不允许。"
		UnknownPragmaBadParameterType             = "未知的pragma：{0}，无法分析类型{1}。"
		UnknownPragmaBoolValue                    = "未知的pragma值：{0}，无法将其视为bool。"
		PragmaUnsafeExpression                    = "pragma {0} 中的表达式不安全：{1}"
		DllExportDelNoneTypeArg                   = "{0}：{1}是无类型参数，假设它是字符串。"
		DllExportCompiling                        = "正在为 #_DllExport 生成原生 DLL 导出..."
		DllExportToolchainFailed                  = "原生导出所需的 AsmResolver 程序集不可用：{0}"
		DllExportMethodNotFound                   = "在生成程序集中找不到导出方法 {0}"
		DllExportForcePlatform                    = "原生导出不支持 AnyCPU，已自动选择目标平台 {0}。"
		DllExportCoreUnsupported                  = "#_DllExport 不支持 Build.Target='Core'，请使用 Framework4.0。"
		DllExportFramework2Unsupported            = "#_DllExport 不支持 Framework2.0，请使用 Framework4.0。"
		DllExportPlatformUnsupported              = "#_DllExport 不支持平台 {0}（仅支持 x86/x64）。"
	}

	# Web 服务器运行时消息
	WebServerI18nData              = @{
		CompilingUserInput  = "正在编译用户输入：{0}"
		EmptyResponse       = "处理请求时未找到数据，返回空响应"
		InputTooLarge413    = "用户输入太大，返回413错误"
		ReqLimitExceeded429 = "IP {0} 超过每分钟{1}次请求的限制，返回429错误"
	}

	# ps12exe 交互模式（与 exe21sp 交互模式用词统一）
	InteractI18nData               = @{
		# 模式与欢迎
		ModeName                    = "交互模式"
		Welcome                     = "欢迎使用 ps12exe 交互模式。可随时按 Ctrl+C 退出。"
		Prompt                      = " >> "
		ExitMessage                 = "已退出交互模式。"
		# 输入文件
		EnterInputFile              = "请输入输入文件路径或URL："
		InvalidInputFile            = "不是有效的 PS1 文件路径，请重新输入："
		FileDoesNotExist            = "文件不存在。"
		InvalidExtension            = "文件必须具有 '.ps1'、'.psd1' 或 '.tmp' 扩展名。"
		# 输出文件
		EnterOutputFile             = "请输入输出文件路径（留空则使用同目录下 <ps1>.exe）："
		OutputFileExtensionError    = "输出文件必须使用 '.exe' 扩展名。已为您自动添加。"
		# 附加信息
		AddAdditionalInfo           = "是否添加附加信息 (图标、版本等)？"
		AdditionalInfoPrompt        = "[Y/N]"
		CollectingInfo              = "请输入附加信息 (留空则跳过)。"
		IconPath                    = "图标文件路径或URL (支持 .ico, .png, .jpg, .jpeg, .bmp 等，留空则跳过)："
		InvalidIconExtension        = "图标文件必须为 .ico 格式。此项已忽略。"
		IconDoesNotExist            = "图标文件不存在，请重新输入。"
		EnterTitle                  = "标题"
		EnterDescription            = "描述"
		EnterCompany                = "公司名称"
		EnterProduct                = "产品名称"
		EnterCopyright              = "版权"
		EnterTrademark              = "商标"
		EnterResourcePrompt         = "请输入{0}："
		Version                     = "版本 (示例：1.0.0.0)："
		InvalidVersionFormat        = "版本格式无效。已忽略。"
		SkippingAdditionalInfo      = "已跳过附加信息。"
		# 编译选项
		CompileAsGui                = "是否作为 GUI 应用程序编译 (无控制台)？"
		RequireAdmin                = "是否需要管理员权限？"
		EnableCodeSigning           = "是否启用代码签名？"
		# 代码签名
		EnterCertificatePath        = "证书路径或URL (.pfx，留空则跳过)："
		InvalidCertificateExtension = "证书文件必须为 .pfx 格式，请重新输入。"
		CertificateDoesNotExist     = "证书文件不存在，请重新输入。"
		EnterCertificatePassword    = "证书密码 (留空则跳过)："
		EnterCertificateThumbprint  = "证书指纹 (留空则跳过)："
		EnterTimestampServer        = "时间戳服务器 (留空则使用默认值)："
		SkippingCodeSigning         = "已跳过代码签名。"
		# 执行与结果
		BuildingCommand             = "正在生成命令..."
		ExecutingCommand            = "正在执行命令..."
		CompileSuccess              = "文件编译成功。"
		CompileFailed               = "编译失败，退出代码：{0}"
		CompileFailedException      = "编译时发生错误：{0}"
		CompileAnother              = "是否要编译下一个文件？"
		Exiting                     = "正在退出交互模式。"
	}

	# exe21sp 交互模式（与 ps12exe 交互模式键顺序、键名统一）
	exe21spInteractI18nData        = @{
		ModeName                 = "交互模式"
		Welcome                  = "欢迎使用 exe21sp 交互模式。可随时按 Ctrl+C 退出。"
		EnterInputFile           = "请输入输入 exe 的路径或 URL："
		Prompt                   = " >> "
		ExitMessage              = "已退出交互模式。"
		InvalidInputFile         = "请输入有效的 exe 路径或 URL。"
		FileDoesNotExist         = "文件不存在。"
		EnterOutputFile          = "请输入输出文件路径（留空则使用同目录下 <exe>.ps1）："
		OutputFileExtensionError = "输出文件须为 .ps1 扩展名，已自动添加。"
		AdditionalInfoPrompt     = "[Y/N]"
		ConvertAnother           = "是否继续转换其他 exe？"
		Exiting                  = "正在退出交互模式。"
	}

	# exe21sp 反编译消息
	exe21spI18nData                = @{
		NoneInput                    = "未指定输入文件！"
		TinySharpNoTextSection       = "该可执行文件是 .NET 程序集，但不符合 TinySharp 布局（无 .text 节）。"
		TinySharpTextSectionEmpty    = "该可执行文件是 .NET 程序集，但不符合 TinySharp 布局（.text 节为空）。"
		TinySharpCannotReadText      = "该可执行文件是 .NET 程序集，但不符合 TinySharp 布局（无法读取 .text）。"
		TinySharpPayloadNotRecovered = "该可执行文件是 .NET 程序集，但不符合 TinySharp 布局；无法恢复脚本负载。"
		NoEmbeddedScript             = '在 "{0}" 中未找到嵌入脚本（不是 ps12exe 构建的 exe，或无法恢复负载）。'
		CoreExtractNeedsPwsh         = '该 exe 的负载是 Brotli 压缩的（PowerShell Core 构建）。请安装 PowerShell 7 (pwsh) 以便 exe21sp 解压。'
		FileNotFound                 = "文件不存在：{0}"
		InputUrlFailed               = "无法从 URL 读取：{0}"
	}
}
