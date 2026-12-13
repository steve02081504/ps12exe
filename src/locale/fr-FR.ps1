@{
	LangName                       = "Français"
	LangID                         = "fr-FR"
	# Right click Menu
	CompileTitle                   = "Compiler en EXE"
	OpenInGUI                      = "Ouvrir dans ps12exeGUI"
	GUICfgFileDesc                 = "Fichier de configuration ps12exe GUI"
	VSCodeExtensionInstalling      = "Installation de l'extension ps12exe pour {0}..."
	VSCodeExtensionInstallFailed   = "Impossible d'installer l'extension ps12exe pour {0} (elle n'est peut-être pas encore publiée) : {1}"
	VSCodeExtensionUninstalling    = "Désinstallation de l'extension ps12exe pour {0}..."
	VSCodeExtensionUninstallFailed = "Impossible de désinstaller l'extension ps12exe pour {0} : {1}"
	AgentSkillInstalling           = "Installation du Agent Skill ps12exe dans {0}..."
	AgentSkillInstallFailed        = "Impossible d'installer le Agent Skill ps12exe dans {0} : {1}"
	AgentSkillUninstalling         = "Suppression du Agent Skill ps12exe de {0}..."
	AgentSkillUninstallFailed      = "Impossible de supprimer le Agent Skill ps12exe de {0} : {1}"
	# Web Server
	ErrorHead                      = "Erreur :"
	CompileResult                  = "Résultat de la compilation"
	DefaultResult                  = "Terminé !"
	AskSaveCfg                     = "Faut-il enregistrer le fichier de configuration ?"
	AskSaveCfgTitle                = "Enregistrer le fichier de configuration"
	CfgFileLabelHead               = "Fichier de configuration :"
	# Textes de l'interface
	GUI                            = @{
		Page   = @{
			General   = "Général"
			App       = "Application"
			OS        = "OS"
			Build     = "Compilation"
			Core      = "Core"
			Resources = "Ressources"
			Signing   = "Signature"
			Modes     = "Modes"
			About     = "À propos"
		}
		Group  = @{
			IO         = "Entrée / Sortie"
			Target     = "Cible"
			Silence    = "Silence"
			Console    = "Console"
			Windowed   = "Fenêtre"
			OS         = "Système"
			Build      = "Compilation"
			ConstEval  = "Évaluation des constantes"
			DllExports = "Exports DLL natifs"
			Core       = "Options Core"
			Resources  = "Paramètres de ressources"
			Signing    = "Signature de code"
			Modes      = "Modes"
		}
		Field  = @{
			inputFile      = "Fichier de compilation"
			outputFile     = "Fichier de sortie"
			Build          = @{
				SyntaxVersion = "Version de syntaxe"
				Target        = "Runtime cible"
				Platform      = "Plateforme"
				Apartment     = "Modèle de thread"
				Culture       = "Culture"
				Options       = "Paramètres de compilation"
				KeepSource    = "Informations de débogage"
				Minify        = "Minifier le script"
				TempDir       = "Répertoire temporaire"
				ConstEval     = @{
					Enabled = "Activer l'évaluation des constantes"
					Timeout = "Évaluation expirée"
				}
				DllExports    = @{
					Label      = "Exports DLL natifs"
					Help       = "Tableau d'exports DLL natifs (équivalent à #_DllExport dans le script) : chaque élément est @{funcName=...; returnType=...; params=@(@{type=...;name=...})}. Ne fonctionne qu'avec Framework4.0 + x86/x64 ; AnyCPU choisit automatiquement l'architecture et avertit ; arm64/Framework2.0/Core échouent. Désactivé en mode Sandbox."
					FuncName   = "Nom de la fonction"
					ReturnType = "Type de retour"
					Params     = "Paramètres"
				}
				Core          = @{
					Backend                = "Backend"
					TargetOs               = "OS cible"
					TargetFramework        = "Framework cible"
					PowerShellVersion      = "Version de PowerShell"
					SingleFile             = "Fichier unique"
					SelfContained          = "Autonome"
					Trimmed                = "Découpé"
					TrimMode               = "Mode de découpage"
					ReadyToRun             = "ReadyToRun"
					InvariantGlobalization = "Globalisation invariante"
					Aot                    = "Native AOT"
				}
			}
			App            = @{
				Windowed         = "Application fenêtrée"
				Silence          = "Rendre les flux silencieux"
				OutputEncoding   = "Forcer la sortie Unicode"
				CredentialGUI    = "GUI des informations d'identification"
				ConHost          = "Console ConHost"
				VisualStyles     = "Styles visuels"
				DarkMode         = "Thème sombre"
				ExitOnCancel     = "Quitter si Annuler"
				DpiAware         = "Compatible DPI"
				WinFormsDpiAware = "WinForms compatible DPI"
			}
			Os             = @{
				Admin      = "Demander l'administrateur"
				ModernOS   = "Plus de fonctionnalités du SE"
				LongPaths  = "Prise en charge des chemins longs"
				Virtualize = "Activer la virtualisation"
			}
			ConfigFile     = "Générer un fichier de configuration"
			Resources      = @{
				Icon        = "Fichier d'icône"
				Title       = "Titre"
				Description = "Description"
				Company     = "Société"
				Product     = "Nom du produit"
				Copyright   = "Informations sur le copyright"
				Trademark   = "Informations sur la marque déposée"
				Version     = "Version"
			}
			Signing        = @{
				Enabled     = "Activer la signature de code"
				Certificate = "Chemin du certificat (PFX)"
				Password    = "Mot de passe"
				Thumbprint  = "Empreinte"
				Timestamp   = "Serveur d'horodatage"
			}
			CheckOnly      = "Vérifier uniquement"
			PreprocessOnly = "Prétraiter seulement"
			Golf           = "Mode golf"
			Sandbox        = "Mode Sandbox"
			NoUpdateCheck  = "Ignorer la vérification des mises à jour"
			Quiet          = "Silencieux"
		}
		Button = @{
			Compile      = "Compiler"
			Cancel       = "Annuler"
			LoadCfg      = "Charger la configuration"
			SaveCfg      = "Enregistrer la configuration"
			SaveAsCfg    = "Enregistrer la configuration sous"
			Browse       = "Parcourir..."
			DarkMode     = "Thème sombre"
			BGM          = "Musique de fond"
			AddExport    = "Ajouter une exportation"
			EditExport   = "Modifier l'exportation"
			RemoveExport = "Supprimer l'exportation"
		}
		Dialog = @{
			Compile     = @{
				Title  = "Sélectionner le fichier à compiler"
				Filter = "Fichier PowerShell(*.ps1)|*.ps1|Fichier de données PowerShell(*.psd1)|*.psd1"
			}
			Output      = @{
				Title  = "Sélectionner le fichier de sortie"
				Filter = "Fichier exécutable(*.exe)|*.exe"
			}
			Icon        = @{
				Title  = "Sélectionner le fichier d'icône"
				Filter = "Fichier d'icône(*.ico)|*.ico"
			}
			Certificate = @{
				Title  = "Sélectionner le fichier de certificat"
				Filter = "Fichier de certificat(*.pfx)|*.pfx|Tous les fichiers(*.*)|*.*"
			}
			OpenCfg     = @{
				Title  = "Sélectionner un fichier de configuration"
				Filter = "Fichier de configuration(*.psccfg)|*.psccfg"
			}
			SaveCfg     = @{
				Title  = "Enregistrer le fichier de configuration"
				Filter = "Fichier de configuration(*.psccfg)|*.psccfg"
			}
			Folder      = @{
				Title = "Sélectionner un dossier"
			}
		}
		Window = @{
			Title = "ps12exe GUI"
		}
		Log    = @{
			Ready         = "Prêt"
			Compiling     = "Compilation..."
			Cancelled     = "Annulé"
			Done          = "Terminé"
			CfgLoadFailed = "Échec du chargement du fichier de configuration : "
			InvalidFile   = "Fichier introuvable"
			InvalidDir    = "Dossier introuvable"
			InvalidValue  = "Valeur non valide"
		}
		Label  = @{
			CfgFileHead = "Fichier de configuration :"
		}
		About  = @{
			Title         = "ps12exe"
			Version       = "Version"
			Description   = "Compilez des scripts PowerShell en exécutables Windows autonomes, avec une interface en pur script, une cible Core multiplateforme, etc."
			Repository    = "Dépôt"
			Issues        = "Signaler un problème"
			Documentation = "Documentation"
		}
	}
	# Console
	ServerStarted                  = "Serveur HTTP démarré !"
	ServerStopped                  = "Serveur HTTP arrêté !"
	ServerStartFailed              = "Échec du démarrage du serveur HTTP !"
	TryRunAsRoot                   = "Veuillez essayer d’exécuter en tant qu’administrateur."
	ServerListening                = "Adresse d’accès :"
	ExitServerTip                  = "Vous pouvez quitter le serveur à tout moment en appuyant sur Ctrl+C"
	# GUI
	ConsoleHelpData                = @{
		title      = "Utilisation :"
		Usage      = "[input |] ps12exe [[-inputFile] '<nom_de_fichier|url>' | -Content '<script>'] [-outputFile '<nom_de_fichier>']
	[-App @{Windowed=`$true; Silence=@('Output','Error'); OutputEncoding='UTF8'|'UTF16LE'|'Default';
	VisualStyles=`$true; DarkMode='Auto'|'On'|'Off'; ExitOnCancel=`$true; CredentialGUI=`$true; DpiAware=`$true; WinFormsDpiAware=`$true; ConHost=`$true}]
	[-Os @{Admin=`$true; ModernOS=`$true; LongPaths=`$true; Virtualize=`$true}]
	[-Build @{Target='Framework4.0'|'Framework2.0'|'Core'; Platform='AnyCpu'|'x64'|'x86'|'arm64'; Apartment='STA'|'MTA';
	Culture='<culture>'; Options='<options>'; KeepSource=`$true; Minify={<scriptblock>}; TempDir='<dossier>';
	ConstEval=@{Enabled=`$true; Timeout=`$true};
	Core=@{Backend='Shared'|'Bundled'; TargetOs='Windows'|'Linux'|'MacOS'; TargetFramework='<net8.0>'; PowerShellVersion='<version>';
	SingleFile=`$true; SelfContained=`$true; Trimmed=`$true; TrimMode='partial'|'full'; ReadyToRun=`$true; InvariantGlobalization=`$true; Aot=`$true};
	DllExports=@(@{funcName='<nom de la fonction>'; returnType='<type>'; params=@(@{type='<type>';name='<nom du paramètre>'})})}]
	[-Resources @{Icon='<nom_de_fichier|url>'; Title='<titre>'; Description='<description>'; Company='<société>';
	Product='<produit>'; Copyright='<copyright>'; Trademark='<marque_déposée>'; Version='<version>'}]
	[-Signing @{Certificate='<chemin_du_fichier_PFX>'; Password='<mot_de_passe_PFX>'; Thumbprint='<empreinte_numérique_de_certificat>'; Timestamp='<serveur_de_timestamp>'}]
	[-CheckOnly] [-PreprocessOnly] [-Golf] [-Sandbox] [-NoUpdateCheck] [-Quiet] [-Locale '<code_de_langue>'] [-ConfigFile] [-help]"
		PrarmsData = [ordered]@{
			input          = "Chaîne de caractères du contenu du fichier de script PowerShell, identique à ``-Content``."
			inputFile      = "Chemin d’accès ou URL du fichier de script PowerShell que vous voulez convertir en exécutable (le fichier doit être encodé en UTF8 ou UTF16)."
			Content        = "Contenu du script PowerShell que vous voulez convertir en exécutable."
			outputFile     = "Nom du fichier exécutable cible ou dossier, par défaut ``inputFile`` avec l’extension ``'.exe'``."
			App            = [ordered]@{
				Windowed         = "Le fichier exécutable généré sera une application Windows Forms sans fenêtre de console."
				Silence          = "Noms des flux à rendre silencieux ; un ou plusieurs parmi ``'Output'``, ``'Verbose'``, ``'Error'``, ``'Warning'``, ``'Debug'``, ou ``'*'`` pour tous."
				OutputEncoding   = "Encodage de sortie de la console ; ``'Default'``, ``'UTF8'`` ou ``'UTF16LE'``."
				VisualStyles     = "Active les styles visuels pour les applications GUI (par défaut `` `$true ``)."
				DarkMode         = "Thème sombre pour les fenêtres WinForms des applications GUI ; ``'Auto'`` suit le thème du système, ``'On'``/``'Off'`` le force."
				ExitOnCancel     = "Quitte le programme lorsqu'Annuler ou ``'X'`` est sélectionné dans la boîte de dialogue ``Read-Host``."
				CredentialGUI    = "Utilise une invite GUI pour les informations d'identification en mode console."
				DpiAware         = "Marque le fichier exécutable compilé comme compatible DPI."
				WinFormsDpiAware = "Laisse WinForms utiliser la mise à l'échelle DPI (nécessite Windows 10 et .Net 4.7 ou supérieur)."
				ConHost          = "Force une console conhost au lieu de Windows Terminal (l'exécutable compilé est lancé en tant que processus fenêtré et alloue lui-même une console). Désactive la redirection des entrées/sorties/erreurs."
			}
			Os             = [ordered]@{
				Admin      = "Si UAC est activé, l'exécutable compilé ne peut s'exécuter que dans un contexte élevé (une boîte de dialogue UAC apparaîtra si nécessaire)."
				ModernOS   = "Utilise les fonctionnalités de la dernière version de Windows (exécutez ``[Environment]::OSVersion`` pour voir la différence)."
				LongPaths  = "Active les chemins longs (``> 260`` caractères) si activé sur l'OS (ne fonctionne qu'avec Windows 10 ou plus récent)."
				Virtualize = "La virtualisation de l'application est activée (force le runtime x86)."
			}
			Build          = [ordered]@{
				SyntaxVersion = "Version installée de PowerShell pour CheckOnly (5, 5.1 ou 7). Par défaut, utilise l’hôte actuel."
				Target        = "Version du runtime cible, par défaut ``'Framework4.0'``, prend également en charge ``'Framework2.0'`` et ``'Core'``. ``'Core'`` produit un exécutable PowerShell Core (.NET) (nécessite PowerShell Core et .NET sur les machines de compilation et cible ; le résultat est bien plus volumineux)."
				Platform      = "Compile uniquement pour un runtime spécifique. Les valeurs possibles sont ``'AnyCpu'``, ``'x64'``, ``'x86'`` et ``'arm64'`` (arm64 n'est valide que pour ``'Core'``)."
				Apartment     = "Mode ``'Appartement à un seul thread'`` ou ``'Appartement à plusieurs threads'``."
				Culture       = "Culture du fichier exécutable compilé. Si non spécifié, la culture de l'utilisateur actuel sera utilisée."
				Options       = "Options de compilation supplémentaires (voir ``https://msdn.microsoft.com/en-us/library/78f4aasd.aspx``)."
				KeepSource    = "Crée des informations utiles pour le débogage."
				Minify        = "Bloc de script pour réduire la taille du script avant la compilation."
				TempDir       = "Répertoire pour stocker les fichiers temporaires (par défaut un répertoire temporaire aléatoire généré dans ``%temp%``)."
				ConstEval     = [ordered]@{
					Enabled = "Déclare que ce script n'est pas une constante ; ignore l'évaluation des constantes."
					Timeout = "Déclare que cette évaluation de constante a déjà expiré ; applique le même repli qu'en cas de délai dépassé."
				}
				Core          = [ordered]@{
					Backend                = "Comment l'exécutable Core obtient PowerShell. ``'Shared'`` (par défaut) le résout depuis l'installation pwsh de la machine cible et garde la sortie petite ; ``'Bundled'`` embarque le SDK PowerShell (``Microsoft.PowerShell.SDK``), donc la machine cible n'a pas besoin de pwsh et SelfContained/Trimmed/ReadyToRun/InvariantGlobalization/Aot deviennent disponibles, au prix d'une sortie beaucoup plus volumineuse."
					TargetOs               = "Système d'exploitation cible pour l'exécutable Core : ``'Windows'``, ``'Linux'`` ou ``'MacOS'`` (par défaut : l'OS de la machine de compilation). La sortie GUI/fenêtrée n'est possible qu'avec ``'Windows'``."
					TargetFramework        = "Moniker de framework .NET cible pour l'exécutable Core (par exemple ``'net8.0'``). Par défaut, le runtime de la machine de compilation (Shared) ou le framework associé à ``PowerShellVersion`` (Bundled)."
					PowerShellVersion      = "Version du SDK PowerShell embarqué (backend Bundled uniquement). Par défaut, la version de PowerShell de la machine de compilation."
					SingleFile             = "Publie un exécutable à fichier unique (par défaut `` `$true ``). Si `` `$false ``, l'exécutable et ses dépendances sont écrits sous forme de dossier."
					SelfContained          = "Inclut le runtime .NET dans la sortie (backend Bundled uniquement ; par défaut `` `$false ``). Augmente fortement la taille mais supprime le besoin d'un runtime installé."
					Trimmed                = "Active le découpage IL pour réduire la taille de la sortie (backend Bundled uniquement ; par défaut `` `$false ``)."
					TrimMode               = "Agressivité du découpage lorsque ``Trimmed`` est défini : ``'partial'`` (par défaut, sûr) ou ``'full'`` (agressif, peut casser la réflexion)."
					ReadyToRun             = "Précompile les assemblys pour un démarrage plus rapide (backend Bundled uniquement ; sortie légèrement plus volumineuse)."
					InvariantGlobalization = "Utilise la globalisation invariante, en supprimant les bibliothèques ICU des builds autonomes (backend Bundled uniquement). Le formatage propre à une culture peut être cassé."
					Aot                    = "Compilation Native AOT expérimentale pour un binaire sans JIT (backend Bundled uniquement ; nécessite ``SelfContained``). La réflexion intensive utilisée par PowerShell peut casser certains scripts."
				}
				DllExports    = "Tableau d'exports DLL natifs (équivalent à #_DllExport dans le script) : chaque élément est @{funcName=...; returnType=...; params=@(@{type=...;name=...})}. Ne fonctionne qu'avec Framework4.0 + x86/x64 ; AnyCPU choisit automatiquement l'architecture et avertit ; arm64/Framework2.0/Core échouent. Désactivé en mode Sandbox."
			}
			Resources      = [ordered]@{
				Icon        = "Icône de l'exécutable ; peut être un chemin de fichier ou une URL. Pour un .exe/.dll, ajoutez ,<index> pour choisir une icône de ressource (0 par défaut), par ex. shell32.dll,3."
				Title       = "Titre (description du fichier) de l'exécutable."
				Description = "Brève description de l'exécutable."
				Company     = "Nom de la société de l'exécutable."
				Product     = "Nom du produit de l'exécutable."
				Copyright   = "Mention de droits d'auteur de l'exécutable."
				Trademark   = "Informations sur la marque de l'exécutable."
				Version     = "Numéro de version de l'exécutable (par exemple ``'1.0.0.0'``)."
			}
			Signing        = [ordered]@{
				Certificate = "Chemin du fichier de certificat PFX ; vous devez spécifier ``Certificate`` ou ``Thumbprint``."
				Password    = "Mot de passe du certificat PFX."
				Thumbprint  = "Empreinte du certificat ; vous devez spécifier ``Certificate`` ou ``Thumbprint``."
				Timestamp   = "URL du serveur d'horodatage utilisé pour la signature de code."
			}
			CheckOnly      = "Vérifie la syntaxe après prétraitement et signale les commandes inconnues sans compiler. Prioritaire sur PreprocessOnly."
			PreprocessOnly = "Prétraite le script d'entrée et le retourne sans compilation."
			Golf           = "Activer le mode golf : ajoute des abréviations et des fonctions courantes au script."
			Sandbox        = "Compiler le script avec une protection supplémentaire, empêchant l’accès aux fichiers natifs."
			NoUpdateCheck  = "Ignorer la vérification de la nouvelle version de ps12exe."
			Quiet          = "Supprime la sortie d'information (hôte) pendant la compilation ; les erreurs et avertissements restent affichés."
			Locale         = "Spécifier la langue de localisation."
			ConfigFile     = "Écrire un fichier de configuration (``<fichier_de_sortie>.exe.config``)."
			Help           = "Affiche cette aide."
		}
	}
	GUIHelpData                    = @{
		title      = "Utilisation :"
		Usage      = @"
ps12exeGUI [[-ConfigFile] '<fichier_de_configuration>'] [-PS1File '<fichier_de_script>'] [-Locale '<code_de_langue>'] [-UIMode 'Dark'|'Light'|'Auto'] [-help]

ps12exeGUI [[-PS1File] '<fichier_de_script>'] [-Locale '<code_de_langue>'] [-UIMode 'Dark'|'Light'|'Auto'] [-help]
"@
		PrarmsData = [ordered]@{
			ConfigFile	= "Fichier de configuration à charger."
			PS1File    = "Fichier de script à compiler."
			Locale     = "Code de langue à utiliser."
			UIMode     = "Mode d’interface utilisateur."
			help       = "Affiche cette aide."
		}
	}
	IntegrationHelpData            = @{
		title      = "Utilisation :"
		Usage      = "Set-ps12exeIntegration [[-action] 'enable'|'disable'|'reset'] [-Locale '<code_de_langue>'] [-Skip <'ContextMenu'|'AgentSkill'|'VSCodeExtension'>] [-help]"
		PrarmsData = [ordered]@{
			action = "Action à exécuter."
			Locale = "Code de langue à utiliser."
			Skip   = "Éléments d'intégration à ignorer ; 'ContextMenu', 'AgentSkill' et/ou 'VSCodeExtension'."
			help   = "Affiche cette aide."
		}
	}
	WebServerHelpData              = @{
		title      = "Utilisation :"
		Usage      = "Start-ps12exeWebServer [[-HostUrl] '<url>'] [-MaxCompileThreads '<uint>'] [-MaxCompileTime '<uint>']
	[-ReqLimitPerMin '<uint>'] [-MaxCachedFileSize '<uint>'] [-MaxScriptFileSize '<uint>'] [-CacheDir '<chemin>']
	[-Locale '<code_de_langue>'] [-help]"
		PrarmsData = [ordered]@{
			HostUrl           = "Adresse du serveur HTTP à enregistrer."
			MaxCompileThreads = "Nombre maximal de threads de compilation."
			MaxCompileTime    = "Temps de compilation maximal (secondes)."
			ReqLimitPerMin    = "Limite de requêtes par minute et par adresse IP."
			MaxCachedFileSize = "Taille maximale du fichier mis en cache."
			MaxScriptFileSize = "Taille maximale du fichier script."
			CacheDir          = "Répertoire du cache."
			Locale            = "Code de langue à utiliser pour les journaux du côté serveur."
			help              = "Affiche cette aide."
		}
	}
	exe21spHelpData                = @{
		title      = "Utilisation :"
		Usage      = "[input |] exe21sp [[-inputFile] '<chemin ou url exe>'] [-outputFile '<chemin .ps1>'] [-help]"
		PrarmsData = [ordered]@{
			input      = "Chemin ou URL vers l'exe généré par ps12exe à décompiler, identique à ``-inputFile``."
			inputFile  = "Chemin ou URL vers l'exe généré par ps12exe à décompiler."
			outputFile = "Optionnel ; chemin du script .ps1 récupéré. Si omis : sortie sur stdout si redirigé, sinon écriture dans ``<exe>.ps1`` dans le même dossier."
			help       = "Afficher cette aide."
		}
	}
	CompilingI18nData              = @{
		NewVersionAvailable                       = "Une nouvelle version de ps12exe est disponible : {0} !"
		NoneInput                                 = "Aucun fichier d'entrée spécifié !"
		BothInputAndContentSpecified              = "Impossible de spécifier à la fois un fichier et du contenu !"
		PreprocessDone                            = "Prétraitement du script d’entrée terminé."
		PreprocessedScriptSize                    = "Script prétraité -> {0} octets."
		MinifyingScript                           = "Compression du script en cours..."
		MinifyedScriptSize                        = "Script compressé -> {0} octets."
		MinifyerError                             = "Erreur du compresseur : {0}"
		MinifyerFailedUsingOriginalScript         = "Échec du compresseur, utilisation du script d’origine."
		TempFileMissing                           = "Fichier temporaire introuvable {0} !"
		SyntaxCheckPassed                         = "Syntaxe valide pour PowerShell {0}."
		SyntaxVersionUnavailable                  = "PowerShell {0} est invalide ou indisponible."
		PreprocessOnlyDone                        = "Prétraitement seulement terminé."
		InvalidResourceParam                      = "Clé non valide pour le paramètre -Resources : {0}"
		InputSyntaxError                          = "Erreur de syntaxe du script !"
		SyntaxErrorLineStart                      = "Ligne {0}, colonne {1} :"
		IdenticalInputOutput                      = "Le fichier d’entrée est identique au fichier de sortie !"
		CombinedArg_Virtualize_requireAdmin       = "-Os @{Virtualize=`$true} ne peut pas être utilisé avec -Os @{Admin=`$true}"
		CombinedArg_Virtualize_supportOS          = "-Os @{Virtualize=`$true} ne peut pas être utilisé avec -Os @{ModernOS=`$true}"
		CombinedArg_Virtualize_longPaths          = "-Os @{Virtualize=`$true} ne peut pas être utilisé avec -Os @{LongPaths=`$true}"
		CombinedArg_NoConfigFile_LongPaths        = "La génération d’un fichier de configuration est forcée, car l’option -Os @{LongPaths=`$true} nécessite ce fichier."
		CombinedArg_NoConfigFile_winFormsDPIAware = "La génération d’un fichier de configuration est forcée, car l’option -App @{WinFormsDpiAware=`$true} nécessite ce fichier."
		SomeCmdletsMayNotAvailable                = "Des commandes susceptibles de ne pas être disponibles au moment de l’exécution ont été utilisées {0}, assurez-vous de les avoir vérifiées !"
		SomeNotFoundCmdlets                       = "Les commandes inconnues {0} ont été utilisées."
		SomeTypesMayNotAvailable                  = "Des types susceptibles de ne pas être disponibles au moment de l’exécution ont été utilisés {0}, assurez-vous de les avoir vérifiés !"
		CompilingFile                             = "Compilation en cours..."
		CompilationFailed                         = "Échec de la compilation !"
		OutputFileNotWritten                      = "Fichier de sortie non écrit {0}"
		CompiledFileSize                          = "Fichier compilé -> {0} octets"
		OopsSomethingWentWrong                    = "Oups, quelque chose s’est mal passé."
		TryUpgrade                                = "La dernière version est {0}, essayer de mettre à niveau ?"
		EnterToSubmitIssue                        = "Appuyez sur Entrée pour soumettre un problème pour obtenir de l’aide."
		GuestModeFileTooLarge                     = "Le fichier {0} est trop grand pour être lu."
		GuestModeIconFileTooLarge                 = "L’icône {0} est trop grande pour être lue."
		GuestModeFtpNotSupported                  = "FTP n’est pas pris en charge en mode Sandbox."
		GuestModeLocalFileForbidden               = "Le fichier local {0} n’est pas autorisé en mode Sandbox."
		GuestModeUrlForbidden                     = "L’URL {0} n’est pas autorisée en mode Sandbox."
		ExtractingIconFromFile                    = "Extraction de l’icône depuis {0}..."
		IconExtractionFailed                      = "Échec de l’extraction de l’icône depuis {0} : {1}"
		IconFileNotFound                          = "Fichier d’icône introuvable : {0}"
		ReadFileFailed                            = "Échec de la lecture du fichier : {0}"
		PreprocessUnknownIfCondition              = "Condition inconnue : {0}\nSupposé être faux."
		PreprocessNestedIfDeadCode                = "#_if {0} imbriqué dans #_if {1} : la condition externe fixe déjà cette branche, donc un côté est du code mort."
		PreprocessMissingEndIf                    = "Fin de if manquante : {0}"
		PreprocessPsexeBranchCode                 = "Le code d’une branche #_if PSEXE n’est ni #_!! ni un commentaire ; il s’exécute donc aussi lorsque le script est exécuté directement."
		PreprocessPsscriptBranchBang              = "#_!! dans une branche #_if PSScript est un commentaire lors de l’exécution directe du script ; utilisez du code normal ici."
		ConfigFileCreated                         = "Fichier de configuration créé pour l’EXE."
		SourceFileCopied                          = "Nom du fichier source copié pour le débogage : {0}"
		CoreCompilePublishing                     = "Publishing single-file executable with the .NET SDK..."
		CoreCompileNeedDotnet                     = "PowerShell Core compilation requires the .NET SDK (dotnet). Install it, or pass -Build @{Target='Framework4.0'}."
		CoreCompileUnsupported                    = "These options are not supported by the PowerShell Core compiler yet: {0}"
		CoreCompileNeedPwsh                       = "This is Windows PowerShell; -Build @{Target='Core'} needs PowerShell Core (pwsh) installed and on PATH."
		CoreCompileNeedWindowsPowerShell          = "Windows PowerShell was not found; pass -Build @{Target='Core'} to compile a PowerShell Core executable."
		CoreCompileNeedPwshHost                   = "The compiled ps12exe executable cannot build PowerShell Core executables; run ps12exe from the script/module under pwsh instead."
		CoreCompileHint                           = "If this is a PowerShell Core-only script, pass -Build @{Target='Core'} (requires PowerShell Core and .NET on the build and target machines; the resulting exe is much larger)."
		ReadingFile                               = "Lecture de {0}, {1} octets."
		ForceX86byVirtualization                  = "La virtualisation d’application est activée, forçant l’utilisation de la plateforme x86."
		TryingTinySharpCompile                    = "Le résultat est une constante, essayez le compilateur TinySharp..."
		TinySharpFailedFallback                   = "Erreur du compilateur TinySharp, retour au framework du programme normal."
		OutputPath                                = "Chemin d’accès : {0}"
		ReadingScriptDone                         = "Lecture de {0} terminée, début du prétraitement..."
		PreprocessScriptDone                      = "Prétraitement de {0} terminé."
		ConstEvalStart                            = "Calcul de la constante en cours..."
		ConstEvalDone                             = "Calcul de la constante terminé -> {0} octets."
		ConstEvalTooLongFallback                  = "Le résultat de la constante est trop long, retour au framework de programme normal."
		ConstEvalTimeoutFallback                  = "Le calcul de la constante a pris {0} secondes, délai dépassé. Retour au framework de programme normal."
		ConstEvalThrowErrorFallback               = "Une erreur s’est produite lors du calcul de la constante, retour au framework de programme normal."
		ConstEvalNotConstFallback                 = "Le script s'est déclaré non constant, retour au framework de programme normal."
		InvalidArchitecture                       = "Plateforme {0} non valide, utilisation de AnyCpu."
		InvalidBuildPlatform                      = "Plateforme {0} non valide, utilisation de AnyCpu."
		InvalidBuildTarget                        = "Runtime cible {0} non valide, utilisation de Framework4.0."
		InvalidCoreBackend                        = "Build.Core.Backend {0} non valide, utilisation de Shared."
		InvalidCoreTargetOs                       = "Build.Core.TargetOs {0} non valide, utilisation de l'OS de la machine de compilation."
		InvalidCoreTargetFramework                = "Build.Core.TargetFramework {0} non valide, il est ignoré."
		InvalidCorePowerShellVersion              = "Version de PowerShell {0} non valide."
		CoreVersionNoMapping                      = "Aucun mappage de framework .NET pour PowerShell {0} ; utilisation de {1}."
		CoreTargetFrameworkTooLow                 = "Le framework cible {0} est inférieur à {1}, requis par la version de PowerShell sélectionnée."
		CoreOptionsIgnoredNotCore                 = "Les options Build.Core sont ignorées sauf si Build.Target est 'Core'."
		CoreAdvancedRequiresBundled               = "Ces options nécessitent -Build @{{Core=@{{Backend='Bundled'}}}} : {0}"
		CoreAotNeedsSelfContained                 = "Build.Core.Aot nécessite que Build.Core.SelfContained soit `$true."
		CoreTrimModeNeedsTrimmed                  = "Build.Core.TrimMode nécessite que Build.Core.Trimmed soit `$true."
		CoreTargetOsNotWindows                    = "Les applications fenêtrées et conhost ne sont prises en charge qu'avec une cible Windows."
		CombinedArg_ConHost_NoConsole             = "-App @{ConHost=`$true} ne peut pas être utilisé avec -App @{Windowed=`$true}."
		UnknownPragma                             = "Pragma inconnu : {0}."
		PragmaForbiddenInGuestMode                = "Pragma {0} ignoré : non autorisé en mode Sandbox."
		UnknownPragmaBadParameterType             = "Pragma inconnu : {0}, impossible d’analyser le type {1}."
		UnknownPragmaBoolValue                    = "Valeur pragma inconnue : {0}, impossible de la traiter comme un booléen."
		PragmaUnsafeExpression                    = "Expression non sécurisée dans le pragma {0} : {1}"
		DllExportDelNoneTypeArg                   = "{0} : {1} est un argument sans type, on suppose qu’il s’agit d’une chaîne."
		DllExportCompiling                        = "Génération des exports DLL natifs pour #_DllExport..."
		DllExportToolchainFailed                  = "Les assemblys AsmResolver requis pour l'export natif sont introuvables : {0}"
		DllExportMethodNotFound                   = "Méthode exportée {0} introuvable dans l'assembly généré."
		DllExportForcePlatform                    = "Les exports natifs ne prennent pas en charge AnyCPU ; plateforme cible définie sur {0}."
		DllExportCoreUnsupported                  = "#_DllExport ne prend pas en charge Build.Target='Core' ; utilisez Framework4.0."
		DllExportFramework2Unsupported            = "#_DllExport ne prend pas en charge Framework2.0 ; utilisez Framework4.0."
		DllExportPlatformUnsupported              = "#_DllExport ne prend pas en charge la plateforme {0} (x86/x64 uniquement)."
	}
	WebServerI18nData              = @{
		CompilingUserInput  = "Compilation de la saisie utilisateur en cours : {0}"
		EmptyResponse       = "Aucune donnée n’a été trouvée lors du traitement de la demande, renvoi d’une réponse vide."
		InputTooLarge413    = "La saisie utilisateur est trop grande, renvoi d’une erreur 413."
		ReqLimitExceeded429 = "L’adresse IP {0} a dépassé la limite de {1} requêtes par minute, renvoi d’une erreur 429."
	}
	InteractI18nData               = @{
		ModeName                    = "Mode interactif"
		Welcome                     = "Bienvenue au mode interactif ps12exe. Appuyez sur Ctrl+C pour quitter à tout moment."
		EnterInputFile              = "Veuillez entrer le chemin ou l'URL du fichier d'entrée :"
		Prompt                      = " >> "
		ExitMessage                 = "Mode interactif quitté."
		InvalidInputFile            = "Le chemin du fichier PS1 n'est pas valide. Veuillez réessayer :"
		FileDoesNotExist            = "Le fichier n'existe pas."
		InvalidExtension            = "Le fichier doit avoir l'extension '.ps1', '.psd1' ou '.tmp'."
		EnterOutputFile             = "Veuillez entrer le chemin du fichier de sortie (laisser vide pour <ps1>.exe dans le même dossier) :"
		OutputFileExtensionError    = "Le fichier de sortie doit avoir l'extension '.exe'. L'extension sera ajoutée."
		AddAdditionalInfo           = "Ajouter des informations supplémentaires (icône, version, etc.) ?"
		AdditionalInfoPrompt        = "[Y/N]"
		CollectingInfo              = "Collecte d'informations supplémentaires. Laisser vide si non nécessaire."
		IconPath                    = "Chemin du fichier d'icône ou URL (prend en charge .ico, .png, .jpg, .jpeg, .bmp, etc., laisser vide pour ignorer) :"
		InvalidIconExtension        = "Le fichier doit être au format '.ico'. L'icône sera ignorée."
		IconDoesNotExist            = "Le fichier d'icône n'existe pas, veuillez réessayer."
		EnterTitle                  = "Titre"
		EnterDescription            = "Description"
		EnterCompany                = "Nom de l'entreprise"
		EnterProduct                = "Nom du produit"
		EnterCopyright              = "Copyright"
		EnterTrademark              = "Marque déposée"
		EnterResourcePrompt         = "Veuillez entrer {0}"
		Version                     = "Version (par exemple, 1.0.0.0) :"
		InvalidVersionFormat        = "Format de version invalide. Valeur ignorée."
		SkippingAdditionalInfo      = "Informations supplémentaires ignorées."
		CompileAsGui                = "Compiler en tant qu'application graphique (sans console) ?"
		RequireAdmin                = "Requiert les privilèges administrateur ?"
		EnableCodeSigning           = "Activer la signature de code ?"
		EnterCertificatePath        = "Chemin du certificat ou URL (.pfx, laisser vide pour ignorer) :"
		InvalidCertificateExtension = "Le fichier de certificat doit être au format .pfx, veuillez réessayer."
		CertificateDoesNotExist     = "Le fichier de certificat n'existe pas, veuillez réessayer."
		EnterCertificatePassword    = "Mot de passe du certificat (laisser vide pour ignorer) :"
		EnterCertificateThumbprint  = "Empreinte du certificat (laisser vide pour ignorer) :"
		EnterTimestampServer        = "Serveur d'horodatage (laisser vide pour la valeur par défaut) :"
		SkippingCodeSigning         = "Signature de code ignorée."
		BuildingCommand             = "Préparation de la commande..."
		ExecutingCommand            = "Exécution de la commande..."
		CompileSuccess              = "Fichier compilé avec succès"
		CompileFailed               = "La compilation a échoué avec le code de sortie {0}"
		CompileFailedException      = "Échec de la compilation : {0}"
		CompileAnother              = "Compiler un autre fichier ?"
		Exiting                     = "Quittant le mode interactif."
	}
	exe21spInteractI18nData        = @{
		ModeName                 = "Mode interactif"
		Welcome                  = "Bienvenue au mode interactif exe21sp. Appuyez sur Ctrl+C pour quitter à tout moment."
		EnterInputFile           = "Veuillez entrer le chemin ou l'URL de l'exe d'entrée :"
		Prompt                   = " >> "
		ExitMessage              = "Mode interactif quitté."
		InvalidInputFile         = "Veuillez entrer un chemin ou une URL d'exe valide."
		FileDoesNotExist         = "Le fichier n'existe pas."
		EnterOutputFile          = "Veuillez entrer le chemin du fichier de sortie (laisser vide pour <exe>.ps1 dans le même dossier) :"
		OutputFileExtensionError	= "Le fichier de sortie doit avoir l'extension '.ps1'. L'extension sera ajoutée."
		AdditionalInfoPrompt     = "[Y/N]"
		ConvertAnother           = "Convertir un autre exe ?"
		Exiting                  = "Quittant le mode interactif."
	}
	exe21spI18nData                = @{
		NoneInput                    = "Aucun fichier d'entrée spécifié !"
		TinySharpNoTextSection       = "L'exécutable est un assembly .NET mais ne correspond pas au layout TinySharp (pas de section .text)."
		TinySharpTextSectionEmpty    = "L'exécutable est un assembly .NET mais ne correspond pas au layout TinySharp (section .text vide)."
		TinySharpCannotReadText      = "L'exécutable est un assembly .NET mais ne correspond pas au layout TinySharp (impossible de lire .text)."
		TinySharpPayloadNotRecovered = "L'exécutable est un assembly .NET mais ne correspond pas au layout TinySharp ; charge utile du script non récupérable."
		NoEmbeddedScript             = "Aucun script incorporé dans « {0} » (exe non construit par ps12exe ou charge utile non récupérable)."
		CoreExtractNeedsPwsh         = "La charge utile de cet exe est compressée en Brotli (build PowerShell Core). Installez PowerShell 7 (pwsh) pour qu'exe21sp puisse la décompresser."
		FileNotFound                 = "Fichier introuvable : {0}"
		InputUrlFailed               = "Échec de la lecture depuis l'URL : {0}"
	}
}
