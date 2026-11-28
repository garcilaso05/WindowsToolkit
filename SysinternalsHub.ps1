Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase
$suitePath = 'C:\SysinternalsSuite'
$appPath = 'C:\SysinternalsHub'
$desktop = [Environment]::GetFolderPath('Desktop')
$dark = '#0B1220'
$panel = '#111C2E'
$card = '#152238'
$line = '#263A57'
$blue = '#378BFF'
$muted = '#9AAEC8'

# Practical Spanish descriptions; anything not listed falls back to the executable metadata.
$descriptions = @{
  accesschk='Comprueba permisos efectivos en archivos, claves del Registro, procesos y otros objetos.'
  AccessEnum='Localiza permisos excesivos en carpetas, archivos y claves del Registro.'
  ADExplorer='Explora y edita objetos de Active Directory; permite guardar instantáneas.'
  ADInsight='Monitoriza solicitudes LDAP de aplicaciones cliente de Active Directory.'
  adrestore='Recupera objetos eliminados de Active Directory.'
  Autologon='Configura el inicio de sesión automático de Windows.'
  Autoruns='Revisa y administra programas y componentes configurados para iniciarse automáticamente.'
  autorunsc='Consulta ubicaciones de inicio automático desde la consola.'
  Bginfo='Muestra información del equipo como fondo del escritorio.'
  Cacheset='Consulta y ajusta el tamaño de la caché del sistema de archivos.'
  Clockres='Muestra la resolución del reloj del sistema.'
  Contig='Desfragmenta archivos individuales y crea archivos contiguos.'
  Coreinfo='Muestra la topología de CPU, cachés, NUMA y memoria.'
  CoreinfoEx='Inspecciona la topología de CPU y memoria con una interfaz visual.'
  CPUSTRES='Genera carga de CPU para pruebas de rendimiento y estabilidad.'
  ctrl2cap='Remapea Bloq Mayús como Ctrl mediante un controlador de teclado.'
  Dbgview='Captura y muestra mensajes de depuración del sistema y las aplicaciones.'
  dbgviewcli='Captura mensajes de depuración desde la consola.'
  Desktops='Crea y cambia entre escritorios virtuales.'
  disk2vhd='Convierte discos físicos en discos virtuales VHD.'
  diskext='Muestra la relación entre discos y volúmenes.'
  Diskmon='Monitoriza la actividad de disco.'
  DiskView='Visualiza la distribución de los archivos en el disco.'
  du='Calcula el espacio ocupado por directorios.'
  efsdump='Muestra información de archivos cifrados con EFS.'
  FindLinks='Encuentra vínculos duros asociados a un archivo.'
  handle='Busca qué procesos tienen abiertos archivos u otros identificadores.'
  hex2dec='Convierte números hexadecimales y decimales.'
  junction='Crea y consulta puntos de unión y enlaces de directorio.'
  ldmdump='Inspecciona la base de datos de discos dinámicos de Windows.'
  Listdlls='Lista las DLL cargadas por procesos y su ubicación.'
  livekd='Examina un sistema activo con herramientas de depuración del kernel.'
  LoadOrd='Muestra el orden de carga de los controladores de dispositivo.'
  LoadOrdC='Consulta el orden de carga desde la consola.'
  logonsessions='Lista las sesiones de inicio de sesión activas.'
  movefile='Programa el movimiento o borrado de archivos durante el próximo reinicio.'
  notmyfault='Provoca bloqueos y errores del kernel para pruebas controladas.'
  notmyfaultc='Ejecuta pruebas de fallos del kernel desde la consola.'
  ntfsinfo='Muestra detalles internos de volúmenes NTFS y de la MFT.'
  pendmoves='Lista movimientos y borrados pendientes para el próximo reinicio.'
  pipelist='Lista las tuberías con nombre y sus instancias activas.'
  portmon='Monitoriza actividad de puertos serie y paralelo.'
  procdump='Captura volcados de memoria de procesos, incluso ante bloqueos o picos de CPU.'
  procexp='Explora procesos activos, archivos abiertos, DLL y propietario de cada proceso.'
  Procmon='Monitoriza en tiempo real actividad de archivos, Registro, procesos e hilos.'
  PsExec='Ejecuta procesos localmente o en equipos remotos.'
  psfile='Muestra archivos abiertos de forma remota en un equipo.'
  PsGetsid='Consulta el identificador SID de usuarios y equipos.'
  PsInfo='Obtiene información detallada del sistema local o remoto.'
  pskill='Finaliza procesos locales o remotos.'
  pslist='Lista procesos e información sobre sus hilos.'
  PsLoggedon='Muestra los usuarios conectados a un equipo.'
  psloglist='Consulta y exporta registros del Visor de eventos.'
  pspasswd='Cambia contraseñas de cuentas locales o remotas.'
  psping='Mide latencia, ancho de banda y rendimiento de red.'
  PsService='Consulta y administra servicios de Windows.'
  psshutdown='Apaga, reinicia o cierra sesión en equipos locales o remotos.'
  pssuspend='Suspende o reanuda procesos.'
  RAMMap='Analiza cómo utiliza Windows la memoria física.'
  RDCMan='Administra conexiones de Escritorio remoto.'
  RegDelNull='Localiza y elimina claves del Registro con caracteres nulos incrustados.'
  regjump='Abre el Editor del Registro directamente en una ruta indicada.'
  ru='Calcula el espacio ocupado por claves del Registro.'
  sdelete='Elimina archivos de forma segura y limpia el espacio libre.'
  ShareEnum='Analiza carpetas compartidas de red y sus permisos.'
  ShellRunas='Añade una opción de menú contextual para ejecutar como otro usuario.'
  sigcheck='Consulta versiones, firmas digitales y certificados de archivos.'
  streams='Detecta y administra flujos de datos alternativos NTFS.'
  strings='Busca cadenas de texto ANSI y Unicode dentro de archivos binarios.'
  sync='Vacía los datos almacenados en caché y los escribe en disco.'
  Sysmon='Registra actividad detallada del sistema en el registro de eventos.'
  tcpvcon='Lista conexiones TCP y puertos desde la consola.'
  tcpview='Visualiza conexiones TCP/UDP activas y los procesos asociados.'
  Testlimit='Prueba los límites de recursos y objetos de Windows.'
  vmmap='Analiza el uso de memoria virtual y física de un proceso.'
  Volumeid='Consulta o cambia el identificador de volumen de un disco.'
  whois='Consulta información de registro de dominios y direcciones IP.'
  Winobj='Explora el espacio de nombres del Administrador de objetos de Windows.'
  ZoomIt='Amplía la pantalla y permite dibujar o anotar durante presentaciones.'
}
$titles = @{
  accesschk='AccessChk'; AccessEnum='AccessEnum'; ADExplorer='Active Directory Explorer'; ADInsight='ADInsight'; adrestore='AdRestore'
  Autologon='Autologon'; Autoruns='Autoruns'; autorunsc='Autorunsc'; Bginfo='BgInfo'; Cacheset='CacheSet'; Clockres='ClockRes'; Contig='Contig'
  Coreinfo='Coreinfo'; CoreinfoEx='CoreinfoEx'; CPUSTRES='CPU Stress'; ctrl2cap='Ctrl2Cap'; Dbgview='DebugView'; dbgviewcli='DebugView CLI'
  Desktops='Desktops'; disk2vhd='Disk2vhd'; diskext='DiskExt'; Diskmon='DiskMon'; DiskView='DiskView'; du='Disk Usage (DU)'; efsdump='EFSDump'
  FindLinks='FindLinks'; handle='Handle'; hex2dec='Hex2dec'; junction='Junction'; ldmdump='LDMDump'; Listdlls='ListDLLs'; livekd='LiveKd'
  LoadOrd='LoadOrder'; LoadOrdC='LoadOrderC'; logonsessions='LogonSessions'; movefile='MoveFile'; notmyfault='NotMyFault'; notmyfaultc='NotMyFault CLI'
  ntfsinfo='NTFSInfo'; pendmoves='PendMoves'; pipelist='PipeList'; portmon='PortMon'; procdump='ProcDump'; procexp='Process Explorer'
  Procmon='Process Monitor'; PsExec='PsExec'; psfile='PsFile'; PsGetsid='PsGetSid'; PsInfo='PsInfo'; pskill='PsKill'; pslist='PsList'
  PsLoggedon='PsLoggedOn'; psloglist='PsLogList'; pspasswd='PsPasswd'; psping='PsPing'; PsService='PsService'; psshutdown='PsShutdown'
  pssuspend='PsSuspend'; RAMMap='RAMMap'; RDCMan='Remote Desktop Connection Manager'; RegDelNull='RegDelNull'; regjump='RegJump'; ru='Registry Usage (RU)'
  sdelete='SDelete'; ShareEnum='ShareEnum'; ShellRunas='ShellRunas'; sigcheck='Sigcheck'; streams='Streams'; strings='Strings'; sync='Sync'
  Sysmon='Sysmon'; tcpvcon='Tcpvcon'; tcpview='TCPView'; Testlimit='Testlimit'; vmmap='VMMap'; Volumeid='VolumeId'; whois='Whois'; Winobj='WinObj'; ZoomIt='ZoomIt'
}
$consoleTools = @('accesschk','adrestore','autorunsc','Clockres','Contig','Coreinfo','diskext','du','efsdump','FindLinks','handle','hex2dec','junction','ldmdump','Listdlls','livekd','LoadOrdC','logonsessions','movefile','notmyfaultc','ntfsinfo','pendmoves','pipelist','procdump','PsExec','psfile','PsGetsid','PsInfo','pskill','pslist','PsLoggedon','psloglist','pspasswd','psping','PsService','psshutdown','pssuspend','regjump','ru','sdelete','sigcheck','streams','strings','sync','tcpvcon','Volumeid','whois')
$recommended = @('procexp','Procmon','Autoruns','tcpview','RAMMap','ZoomIt')
$popular = @('handle','procdump','sigcheck','PsExec','RDCMan','du','Sysmon','vmmap')
$windowsTools = @(
  @{Key='Task Scheduler'; Command='taskschd.msc'; EsName='Programador de tareas'; EnName='Task Scheduler'; EsDesc='Crea y administra tareas programadas.'; EnDesc='Create and manage scheduled tasks.'}
  @{Key='Services'; Command='services.msc'; EsName='Servicios'; EnName='Services'; EsDesc='Consulta y administra los servicios de Windows.'; EnDesc='View and manage Windows services.'}
  @{Key='Advanced System Settings'; Command='SystemPropertiesAdvanced.exe'; EsName='Configuración avanzada del sistema'; EnName='Advanced System Settings'; EsDesc='Abre las propiedades del sistema y las variables de entorno.'; EnDesc='Open system properties and environment variables.'}
  @{Key='Windows Defender Firewall'; Command='wf.msc'; EsName='Firewall de Windows Defender'; EnName='Windows Defender Firewall'; EsDesc='Administra las reglas y directivas del firewall.'; EnDesc='Manage firewall rules and policies.'}
  @{Key='Event Viewer'; Command='eventvwr.msc'; EsName='Visor de eventos'; EnName='Event Viewer'; EsDesc='Consulta registros y eventos de diagnóstico de Windows.'; EnDesc='Review Windows logs and diagnostic events.'}
  @{Key='Device Manager'; Command='devmgmt.msc'; EsName='Administrador de dispositivos'; EnName='Device Manager'; EsDesc='Inspecciona y configura dispositivos de hardware.'; EnDesc='Inspect and configure hardware devices.'}
  @{Key='Disk Management'; Command='diskmgmt.msc'; EsName='Administración de discos'; EnName='Disk Management'; EsDesc='Administra discos, particiones y volúmenes.'; EnDesc='Manage disks, partitions, and volumes.'}
  @{Key='Computer Management'; Command='compmgmt.msc'; EsName='Administración de equipos'; EnName='Computer Management'; EsDesc='Abre la consola central de herramientas del sistema.'; EnDesc='Open the central console for system tools.'}
  @{Key='Registry Editor'; Command='regedit.exe'; EsName='Editor del Registro'; EnName='Registry Editor'; EsDesc='Consulta y edita el Registro de Windows.'; EnDesc='View and edit the Windows Registry.'}
  @{Key='System Configuration'; Command='msconfig.exe'; EsName='Configuración del sistema'; EnName='System Configuration'; EsDesc='Configura el inicio y las opciones de solución de problemas.'; EnDesc='Configure startup and troubleshooting options.'}
  @{Key='Resource Monitor'; Command='resmon.exe'; EsName='Monitor de recursos'; EnName='Resource Monitor'; EsDesc='Supervisa el uso de CPU, memoria, disco y red.'; EnDesc='Monitor CPU, memory, disk, and network use.'}
  @{Key='Performance Monitor'; Command='perfmon.msc'; EsName='Monitor de rendimiento'; EnName='Performance Monitor'; EsDesc='Analiza los contadores de rendimiento del sistema.'; EnDesc='Analyze system performance counters.'}
  @{Key='System Information'; Command='msinfo32.exe'; EsName='Información del sistema'; EnName='System Information'; EsDesc='Muestra información detallada de hardware y software.'; EnDesc='View detailed hardware and software information.'}
  @{Key='Network Connections'; Command='ncpa.cpl'; EsName='Conexiones de red'; EnName='Network Connections'; EsDesc='Configura adaptadores y conexiones de red.'; EnDesc='Configure network adapters and connections.'}
  @{Key='Programs and Features'; Command='appwiz.cpl'; EsName='Programas y características'; EnName='Programs and Features'; EsDesc='Desinstala o cambia programas instalados.'; EnDesc='Uninstall or change installed programs.'}
  @{Key='Local Users and Groups'; Command='lusrmgr.msc'; EsName='Usuarios y grupos locales'; EnName='Local Users and Groups'; EsDesc='Administra usuarios y grupos locales (solo ediciones compatibles).'; EnDesc='Manage local users and groups (available editions only).'}
  @{Key='Local Group Policy'; Command='gpedit.msc'; EsName='Directiva de grupo local'; EnName='Local Group Policy'; EsDesc='Edita la directiva local (solo ediciones compatibles).'; EnDesc='Edit local policy (available editions only).'}
  @{Key='Certificates'; Command='certmgr.msc'; EsName='Certificados'; EnName='Certificates'; EsDesc='Administra certificados del usuario actual.'; EnDesc='Manage certificates for the current user.'}
  @{Key='System Properties'; Command='sysdm.cpl'; EsName='Propiedades del sistema'; EnName='System Properties'; EsDesc='Abre las propiedades del nombre del equipo, hardware y sistema.'; EnDesc='Open computer name, hardware, and system properties.'}
  @{Key='Character Map'; Command='charmap.exe'; EsName='Mapa de caracteres'; EnName='Character Map'; EsDesc='Explora y copia caracteres especiales.'; EnDesc='Browse and copy special characters.'}
)

$L = @{
  Es=@{Tag='ES'; Subtitle='Herramientas de administración y diagnóstico, en un solo lugar'; Search='Buscar por nombre, descripción o comando'; Recommended='RECOMENDADAS'; Popular='MÁS UTILIZADAS'; All='HERRAMIENTAS SYSINTERNALS'; Builtin='HERRAMIENTAS INTEGRADAS DE WINDOWS'; Open='Abrir'; Console='CONSOLA'; Gui='INTERFAZ'; Windows='WINDOWS'; AppName='Kit de administración y diagnóstico de Windows'; Language='IDIOMA'; Close='Cerrar'; Results='resultados'; CmdLabel='Comando: '; ExeLabel='Ejecutable: '; Started='Iniciada: {0}. Puedes volver a abrirla para lanzar otra instancia.'; Failed='No se pudo iniciar {0}: {1}'; Ready='Haz clic en Abrir para iniciar una herramienta. Cada clic puede crear una instancia nueva.'; SuiteCount='{0} herramientas Sysinternals'; NoSuiteCount='Suite no detectada'; MissingTitle='Falta Sysinternals Suite'; MissingIntro='No se encontró la carpeta C:\SysinternalsSuite. Las herramientas integradas de Windows siguen disponibles.'; MissingLink='Abrir descargas de Microsoft Sysinternals'; MissingSteps="1. Descarga 'Sysinternals Suite' (la primera opción).`n2. Abre las propiedades del ZIP descargado y, en General, marca 'Desbloquear' si aparece.`n3. Extrae el ZIP en C:\.`n4. Comprueba que la carpeta resultante se llama SysinternalsSuite."; Wait='Pulsa una tecla para cerrar esta ventana...'; InstallPrompt='Instala la suite y reinicia la aplicación para cargar sus herramientas.'}
  En=@{Tag='EN'; Subtitle='Windows administration and diagnostics, all in one place'; Search='Search by name, description, or command'; Recommended='RECOMMENDED'; Popular='MOST USED'; All='SYSINTERNALS TOOLS'; Builtin='BUILT-IN WINDOWS TOOLS'; Open='Open'; Console='CONSOLE'; Gui='GUI'; Windows='WINDOWS'; AppName='Windows Admin & Diagnostics Toolkit'; Language='LANGUAGE'; Close='Close'; Results='results'; CmdLabel='Command: '; ExeLabel='Executable: '; Started='Started: {0}. Open it again to launch another instance.'; Failed='Could not start {0}: {1}'; Ready='Select Open to start a tool. Each click can launch a new instance.'; SuiteCount='{0} Sysinternals tools'; NoSuiteCount='Suite not detected'; MissingTitle='Sysinternals Suite is missing'; MissingIntro='The C:\SysinternalsSuite folder was not found. Built-in Windows tools are still available.'; MissingLink='Open Microsoft Sysinternals downloads'; MissingSteps="1. Download 'Sysinternals Suite' (the first option).`n2. Open the downloaded ZIP properties and, on General, select 'Unblock' if shown.`n3. Extract the ZIP to C:\.`n4. Check that the resulting folder is named SysinternalsSuite."; Wait='Press any key to close this window...'; InstallPrompt='Install the Suite and restart the app to load its tools.'}
}
$script:langCode = 'Es'

function Get-ToolCatalog {
  if (-not (Test-Path -LiteralPath $suitePath -PathType Container)) { return @() }
  $files = Get-ChildItem -LiteralPath $suitePath -Filter '*.exe' -File -ErrorAction SilentlyContinue
  $groups = @{}
  foreach ($file in $files) {
    $key = $file.BaseName -replace '(?i)64$','' -replace '(?i)-x86$',''
    if (-not $groups.ContainsKey($key)) { $groups[$key] = New-Object 'System.Collections.Generic.List[object]' }
    $groups[$key].Add($file)
  }
  $items = foreach ($key in $groups.Keys) {
    $variants = $groups[$key]
    $chosen = $variants | Sort-Object @{Expression={ if ($_.BaseName -match '(?i)-x86$') { 1 } else { 0 } }}, Name | Select-Object -First 1
    $desc = $descriptions[$key]
    if (-not $desc) { $meta = $chosen.VersionInfo.FileDescription; if ($meta) { $desc = "Utilidad Sysinternals: $meta." } else { $desc = 'Herramienta de administración y diagnóstico de Windows.' } }
    [pscustomobject]@{Key=$key; Name=$(if ($titles[$key]) {$titles[$key]} else {$key}); Description=$desc; Path=$chosen.FullName; Kind=$(if ($consoleTools -contains $key) {'Console'} else {'Gui'})}
  }
  @($items | Sort-Object Name)
}

function Show-InstallNotice {
  $t = $L[$script:langCode]
  $dlg = New-Object System.Windows.Window
  $dlg.Title=$t.MissingTitle; $dlg.Width=600; $dlg.SizeToContent='Height'; $dlg.WindowStartupLocation='CenterScreen'; $dlg.ResizeMode='NoResize'; $dlg.Background='#111B2B'; $dlg.Foreground='White'; $dlg.FontFamily='Segoe UI'
  $stack=New-Object System.Windows.Controls.StackPanel; $stack.Margin='28'; $dlg.Content=$stack
  $intro=New-Object System.Windows.Controls.TextBlock; $intro.Text=$t.MissingIntro; $intro.TextWrapping='Wrap'; $intro.Margin='0,0,0,12'; $stack.Children.Add($intro)|Out-Null
  $linkText=New-Object System.Windows.Documents.Run($t.MissingLink); $link=New-Object System.Windows.Documents.Hyperlink($linkText); $link.NavigateUri=[uri]'https://learn.microsoft.com/en-us/sysinternals/downloads/'; $link.Add_RequestNavigate({ param($s,$e) Start-Process $e.Uri.AbsoluteUri; $e.Handled=$true }.GetNewClosure())
  $para=New-Object System.Windows.Controls.TextBlock; $para.Foreground='#65A9FF'; $para.Margin='0,0,0,14'; $para.Inlines.Add($link)|Out-Null; $stack.Children.Add($para)|Out-Null
  $steps=New-Object System.Windows.Controls.TextBlock; $steps.Text=$t.MissingSteps; $steps.TextWrapping='Wrap'; $steps.Margin='0,0,0,18'; $stack.Children.Add($steps)|Out-Null
  $ok=New-Object System.Windows.Controls.Button; $ok.Content=$t.Close; $ok.Width=90; $ok.HorizontalAlignment='Right'; $ok.Padding='12,5'; $ok.Add_Click({$dlg.Close()}.GetNewClosure()); $stack.Children.Add($ok)|Out-Null
  $null=$dlg.ShowDialog()
}

function New-ToolCard($tool) {
  $box=New-Object System.Windows.Controls.Border; $box.Width=286; $box.Height=184; $box.Margin='0,0,14,14'; $box.Padding='16'; $box.CornerRadius='12'; $box.Background='#14243A'; $box.BorderBrush='#263850'; $box.BorderThickness='1'
  $stack=New-Object System.Windows.Controls.StackPanel
  $top=New-Object System.Windows.Controls.DockPanel
  $tag=New-Object System.Windows.Controls.TextBlock; $tag.Text=$tool.KindLabel; $tag.FontSize=9; $tag.FontWeight='Bold'; $tag.Foreground='#78B6FF'; $tag.Background='#1B3555'; $tag.Padding='7,3'; $tag.Margin='0,1,0,9'; [System.Windows.Controls.DockPanel]::SetDock($tag,'Right'); $top.Children.Add($tag)|Out-Null
  $name=New-Object System.Windows.Controls.TextBlock; $name.Text=$tool.Name; $name.FontSize=16; $name.FontWeight='SemiBold'; $name.Foreground='White'; $name.TextTrimming='CharacterEllipsis'; $name.Margin='0,0,4,6'; $top.Children.Add($name)|Out-Null; $stack.Children.Add($top)|Out-Null
  $desc=New-Object System.Windows.Controls.TextBlock; $desc.Text=$tool.Description; $desc.FontSize=12; $desc.Foreground='#A6B7CC'; $desc.TextWrapping='Wrap'; $desc.Height=48; $stack.Children.Add($desc)|Out-Null
  $cmd=New-Object System.Windows.Controls.TextBlock; $cmd.Text=$tool.CommandLabel; $cmd.FontSize=10; $cmd.Foreground='#8296B2'; $cmd.Margin='0,3,0,0'; $stack.Children.Add($cmd)|Out-Null
  $currentLang=$script:langCode; $button=New-Object System.Windows.Controls.Button; $button.Content=$L[$currentLang].Open; $button.Height=32; $button.HorizontalAlignment='Left'; $button.Padding='12,2'; $button.Margin='0,7,0,0'; $button.Foreground='White'; $button.Background='#378BFF'; $button.BorderThickness='0'; $button.Cursor='Hand'
  $target=$tool.Path; $work=$suitePath; if ($tool.IsWindows) {$target=$tool.Command; $work=$appPath}
  $button.Add_Click({
    try {
      if (-not $tool.IsWindows -and $tool.Kind -eq 'Console') {
        $wait=$L[$currentLang].Wait; $arg='/d /s /k ""{0}" & echo. & echo {1} & pause >nul"' -f $target,$wait
        Start-Process -FilePath $env:ComSpec -ArgumentList $arg -WorkingDirectory $work -ErrorAction Stop
      } else { Start-Process -FilePath $target -WorkingDirectory $work -ErrorAction Stop }
      $status.Text=[string]::Format($L[$currentLang].Started,$tool.Name)
    } catch { $status.Text=[string]::Format($L[$currentLang].Failed,$tool.Name,$_.Exception.Message) }
  }.GetNewClosure())
  $stack.Children.Add($button)|Out-Null; $box.Child=$stack; return $box
}

[xml]$xaml=@'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
 Title="Windows Admin &amp; Diagnostics Toolkit" Height="880" Width="1380" MinHeight="680" MinWidth="1200"
 WindowStartupLocation="CenterScreen" Background="#0A1020" Foreground="#F3F7FC" FontFamily="Segoe UI">
 <Window.Resources>
  <Style TargetType="Button">
   <Setter Property="MinHeight" Value="34"/><Setter Property="Padding" Value="14,6"/><Setter Property="Foreground" Value="White"/>
   <Setter Property="Background" Value="#4EA1FF"/><Setter Property="BorderThickness" Value="0"/><Setter Property="Cursor" Value="Hand"/>
   <Setter Property="FontWeight" Value="SemiBold"/>
   <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button">
    <Border x:Name="surface" Background="{TemplateBinding Background}" CornerRadius="7" Padding="{TemplateBinding Padding}">
     <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
    </Border>
    <ControlTemplate.Triggers>
     <Trigger Property="IsMouseOver" Value="True"><Setter TargetName="surface" Property="Background" Value="#6AB3FF"/></Trigger>
     <Trigger Property="IsPressed" Value="True"><Setter TargetName="surface" Property="Opacity" Value="0.78"/></Trigger>
     <Trigger Property="IsEnabled" Value="False"><Setter TargetName="surface" Property="Opacity" Value="0.45"/></Trigger>
    </ControlTemplate.Triggers>
   </ControlTemplate></Setter.Value></Setter>
  </Style>
  <Style TargetType="ComboBox">
   <Setter Property="Background" Value="#17263B"/><Setter Property="Foreground" Value="#F3F7FC"/>
   <Setter Property="BorderBrush" Value="#344A63"/><Setter Property="BorderThickness" Value="1"/>
   <Setter Property="Padding" Value="7,3"/>
  </Style>
  <Style TargetType="ComboBoxItem">
   <Setter Property="Background" Value="#17263B"/><Setter Property="Foreground" Value="#F3F7FC"/>
   <Setter Property="Padding" Value="8,5"/>
  </Style>
 </Window.Resources>
 <Grid Margin="32">
  <Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/><RowDefinition Height="*"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
  <Grid Grid.Row="0" Margin="0,0,0,24">
   <Grid.ColumnDefinitions><ColumnDefinition Width="Auto"/><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
   <Border Width="54" Height="54" CornerRadius="15" Background="#17345A" Margin="0,0,16,0" VerticalAlignment="Center">
    <TextBlock Text="W" FontSize="27" FontWeight="Bold" Foreground="#75BCFF" HorizontalAlignment="Center" VerticalAlignment="Center"/>
   </Border>
   <StackPanel Grid.Column="1" VerticalAlignment="Center">
    <TextBlock x:Name="appTitle" FontSize="21" FontWeight="Bold" Foreground="#F3F7FC" TextTrimming="CharacterEllipsis"/>
    <TextBlock x:Name="subtitle" Foreground="#A6B7CC" FontSize="12" Margin="0,4,0,0"/>
    <TextBlock x:Name="inventory" Foreground="#78B6FF" FontSize="11" FontWeight="SemiBold" Margin="0,5,0,0"/>
   </StackPanel>
   <Border Grid.Column="2" Background="#111B2B" BorderBrush="#263850" BorderThickness="1" CornerRadius="10" Padding="12,8" VerticalAlignment="Center" Margin="16,0,0,0">
    <StackPanel><TextBlock x:Name="languageLabel" Text="LANGUAGE" FontSize="9" FontWeight="Bold" Foreground="#8296B2" Margin="2,0,0,5"/>
     <ComboBox x:Name="language" Width="142" Height="32" SelectedIndex="0" Background="#EAF1F8" Foreground="#17263B"><ComboBoxItem Content="Español"/><ComboBoxItem Content="English"/></ComboBox>
    </StackPanel>
   </Border>
  </Grid>
  <Border Grid.Row="1" Background="#111B2B" BorderBrush="#263850" BorderThickness="1" CornerRadius="11" Padding="15" Margin="0,0,0,23">
   <Grid><Grid.ColumnDefinitions><ColumnDefinition Width="Auto"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
    <TextBlock Grid.Column="0" Text="⌕" FontSize="23" Foreground="#75BCFF" VerticalAlignment="Center" Margin="2,0,13,0"/>
    <TextBox x:Name="searchBox" Grid.Column="1" BorderThickness="0" Background="Transparent" Foreground="#F3F7FC" FontSize="14" VerticalContentAlignment="Center" CaretBrush="White"/>
    <TextBlock x:Name="searchHint" Grid.Column="1" Text="Search by name, description, or command" Foreground="#8296B2" FontSize="13" VerticalAlignment="Center" IsHitTestVisible="False"/>
   </Grid>
  </Border>
  <ScrollViewer Grid.Row="2" VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled">
   <StackPanel>
    <StackPanel x:Name="recommendedSection" Margin="0,0,0,16">
     <TextBlock x:Name="recommendedTitle" FontSize="12" FontWeight="Bold" Foreground="#78B6FF" Margin="0,0,0,11"/>
     <WrapPanel x:Name="recommendedCards"/>
    </StackPanel>
    <StackPanel x:Name="popularSection" Margin="0,0,0,16">
     <TextBlock x:Name="popularTitle" FontSize="12" FontWeight="Bold" Foreground="#78B6FF" Margin="0,0,0,11"/>
     <WrapPanel x:Name="popularCards"/>
    </StackPanel>
    <StackPanel x:Name="windowsSection" Margin="0,0,0,16">
     <DockPanel Margin="0,0,0,11"><TextBlock x:Name="windowsTitle" FontSize="12" FontWeight="Bold" Foreground="#78B6FF"/><TextBlock x:Name="windowsCount" DockPanel.Dock="Right" Foreground="#A6B7CC" FontSize="11"/></DockPanel>
     <WrapPanel x:Name="windowsCards"/>
    </StackPanel>
    <StackPanel>
     <DockPanel Margin="0,0,0,11"><TextBlock x:Name="allTitle" FontSize="12" FontWeight="Bold" Foreground="#78B6FF"/><TextBlock x:Name="resultCount" DockPanel.Dock="Right" Foreground="#A6B7CC" FontSize="11"/></DockPanel>
     <WrapPanel x:Name="allCards"/>
    </StackPanel>
   </StackPanel>
  </ScrollViewer>
  <Border Grid.Row="3" BorderBrush="#263850" BorderThickness="0,1,0,0" Padding="0,12,0,0" Margin="0,14,0,0">
   <TextBlock x:Name="status" Foreground="#A6B7CC" FontSize="11" TextWrapping="Wrap"/>
  </Border>
 </Grid>
</Window>

'@
$reader=New-Object System.Xml.XmlNodeReader($xaml); $window=[System.Windows.Markup.XamlReader]::Load($reader)
foreach($n in @('language','languageLabel','appTitle','subtitle','inventory','searchBox','searchHint','recommendedSection','recommendedTitle','recommendedCards','popularSection','popularTitle','popularCards','windowsSection','windowsTitle','windowsCount','windowsCards','allTitle','resultCount','allCards','status')){Set-Variable -Name $n -Value $window.FindName($n)}
$catalog=Get-ToolCatalog
$windowItems=@($windowsTools | ForEach-Object { [pscustomobject]@{Key=$_.Key;Name=$_.EsName;NameEn=$_.EnName;Description=$_.EsDesc;DescriptionEn=$_.EnDesc;Command=$_.Command;IsWindows=$true;Kind='Windows'} })

function Invoke-HubRender { & $script:render }

function Apply-Language {
  $currentLang=$script:langCode; $t=$L[$currentLang]; $window.Title=$t.AppName; $appTitle.Text=$t.AppName; $languageLabel.Text=$t.Language; $subtitle.Text=$t.Subtitle; $searchBox.ToolTip=$t.Search; $searchHint.Text=$t.Search
  $recommendedTitle.Text=$t.Recommended; $popularTitle.Text=$t.Popular; $windowsTitle.Text=$t.Builtin; $allTitle.Text=$t.All; $status.Text=$t.Ready
  $inventory.Text=if($catalog.Count){[string]::Format($t.SuiteCount,$catalog.Count)}else{$t.NoSuiteCount}
  $script:render={
    $q=$searchBox.Text.Trim(); $searchHint.Visibility=if($q){'Collapsed'}else{'Visible'}
    $localizedWindows=@($windowItems | ForEach-Object { $nm=if($currentLang -eq 'Es'){$_.Name}else{$_.NameEn}; $ds=if($currentLang -eq 'Es'){$_.Description}else{$_.DescriptionEn}; [pscustomobject]@{Key=$_.Key;Name=$nm;Description=$ds;Command=$_.Command;CommandLabel=($L[$currentLang].CmdLabel+$_.Command);IsWindows=$true;KindLabel=$L[$currentLang].Windows} })
    $allSys=@($catalog | ForEach-Object { [pscustomobject]@{Key=$_.Key;Name=$_.Name;Description=$_.Description;Path=$_.Path;Kind=$_.Kind;KindLabel=$(if($_.Kind -eq 'Console'){$L[$currentLang].Console}else{$L[$currentLang].Gui});CommandLabel=($L[$currentLang].ExeLabel+[IO.Path]::GetFileName($_.Path));IsWindows=$false} })
    $match={param($x) (-not $q) -or $x.Name.IndexOf($q,[StringComparison]::OrdinalIgnoreCase)-ge 0 -or $x.Description.IndexOf($q,[StringComparison]::OrdinalIgnoreCase)-ge 0 -or $x.CommandLabel.IndexOf($q,[StringComparison]::OrdinalIgnoreCase)-ge 0}
    $filtered=@($allSys | Where-Object { & $match $_ }); $filteredWindows=@($localizedWindows | Where-Object { & $match $_ })
    $recommendedCards.Children.Clear();$popularCards.Children.Clear();$allCards.Children.Clear();$windowsCards.Children.Clear()
    $rec=@($filtered | Where-Object {$recommended -contains $_.Key});$pop=@($filtered | Where-Object {$popular -contains $_.Key -and $recommended -notcontains $_.Key})
    foreach($x in $rec){$recommendedCards.Children.Add((New-ToolCard $x))|Out-Null};foreach($x in $pop){$popularCards.Children.Add((New-ToolCard $x))|Out-Null};foreach($x in $filtered){$allCards.Children.Add((New-ToolCard $x))|Out-Null};foreach($x in $filteredWindows){$windowsCards.Children.Add((New-ToolCard $x))|Out-Null}
    $recommendedSection.Visibility=if($rec.Count -and -not $q){'Visible'}else{'Collapsed'};$popularSection.Visibility=if($pop.Count -and -not $q){'Visible'}else{'Collapsed'}
    $windowsSection.Visibility=if($filteredWindows.Count){'Visible'}else{'Collapsed'};$windowsCount.Text=$filteredWindows.Count.ToString();$resultCount.Text="$($filtered.Count) $($L[$currentLang].Results)"
  }.GetNewClosure()
  & $script:render
}
function Set-HubLanguage([string]$code) { $script:langCode=$code; Apply-Language }
$language.Add_SelectionChanged({ param($sender,$eventArgs) if($sender.SelectedIndex -eq 1){Set-HubLanguage 'En'}else{Set-HubLanguage 'Es'} })
$suitePath='C:\SysinternalsSuite'
if(-not (Test-Path -LiteralPath $suitePath -PathType Container)){Show-InstallNotice}
Apply-Language
$searchBox.Add_TextChanged({ Invoke-HubRender })
$null=$window.ShowDialog()









