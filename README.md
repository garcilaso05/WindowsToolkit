# Windows Admin & Diagnostics Toolkit

Windows Admin & Diagnostics Toolkit is a small Windows PowerShell 5.1 desktop app for opening Microsoft Sysinternals utilities and useful Windows administration consoles from one searchable interface. The app has Spanish and English UI text.

## Repository files

Keep these files together in the same folder after cloning the repository:

- SysinternalsHub.ps1 — the WPF application, tool catalog, search, language selector, and launch behavior.
- StartSysinternalsHub.vbs — the quiet launcher. It starts Windows PowerShell in STA mode and requests administrator elevation, which is inherited by tools started from the app.
- README.md — this guide.

Example folder layout:

    Windows-Admin-Diagnostics-Toolkit\
        README.md
        SysinternalsHub.ps1
        StartSysinternalsHub.vbs

Do not put the application files inside the Sysinternals Suite folder. The app is designed to run independently so it can show installation instructions even when the Suite is absent.

## Requirements

- Windows with Windows PowerShell 5.1, WPF, and a normal interactive desktop session.
- Administrator approval when Windows displays the elevation prompt.
- Microsoft Sysinternals Suite is optional. Its tools are discovered when the folder C:\SysinternalsSuite exists.

## Install the optional Sysinternals Suite

1. Open the official Microsoft downloads page: https://learn.microsoft.com/en-us/sysinternals/downloads/.
2. Download “Sysinternals Suite”, the first download option.
3. In File Explorer, right-click the downloaded ZIP and open Properties. On the General tab, select Unblock if that option is shown, then select Apply.
4. Extract the ZIP directly into C:\. Check that the extracted folder is named exactly C:\SysinternalsSuite.
5. Restart the application. The Sysinternals catalog is then built from the EXE files in that folder.

If the Suite is not installed, the app still opens and keeps the built-in Windows tools available. It displays localized setup instructions and a clickable link to Microsoft's download page.

## Run the application

1. Clone or download the repository to a permanent local folder. Keep the PS1 and VBS files together.
2. Double-click StartSysinternalsHub.vbs.
3. Approve the Windows administrator prompt. The app window opens without leaving a PowerShell console behind.
4. Use the language selector at the top right to switch between Spanish and English. Search matches tool names, descriptions, and commands.
5. Select Open on a tool card. GUI tools open directly. Console tools open in a command window and wait for a key after the tool exits so its output can be read.

## Create a desktop shortcut

The VBS launcher can be run directly. To make a shortcut:

1. In File Explorer, open the folder where you cloned the repository.
2. Right-click StartSysinternalsHub.vbs and choose Show more options, then Create shortcut. On versions of Windows with a direct Create shortcut option, use that.
3. If Windows creates the shortcut in the repository folder, move that shortcut to the Desktop.
4. Rename the shortcut to Windows Admin & Diagnostics Toolkit.
5. Double-click the shortcut and approve the elevation prompt. The VBS launcher requests elevation itself, so you do not need to change the shortcut target or hard-code your user name into it.

If creating the shortcut through the wizard, use this target, replacing the example repository path with the actual clone location:

    C:\Windows\System32\wscript.exe "D:\Projects\Windows-Admin-Diagnostics-Toolkit\StartSysinternalsHub.vbs"

Set the shortcut's Start in folder to the cloned repository folder. The VBS file locates the PS1 beside itself, so moving only one of the two application files will break the launcher.

## Tools included in the interface

### Recommended Sysinternals

These cards highlight common utilities from the Suite:

- Process Explorer — inspect running processes, loaded DLLs, open handles, and process ownership.
- Process Monitor — capture file system, Registry, process, and thread activity in real time.
- Autoruns — review programs and components configured to start automatically.
- TCPView — inspect active TCP and UDP connections and the processes that own them.
- RAMMap — analyze how Windows is using physical memory.
- ZoomIt — zoom, draw, and annotate the screen during presentations.

### Frequently used Sysinternals

- Handle — find which process has a file or other object open.
- ProcDump — capture process memory dumps for troubleshooting.
- Sigcheck — inspect file versions, signatures, and certificates.
- PsExec — run processes locally or on remote computers.
- Remote Desktop Connection Manager (RDCMan) — organize Remote Desktop connections.
- Disk Usage (DU) — report directory space usage.
- Sysmon — record detailed system activity in the Windows event log.
- VMMap — analyze a process's virtual and physical memory usage.

The full Sysinternals section is discovered from the EXE files present in the installed Suite, so its exact contents vary with the Suite version. Search the full catalog by tool name, description, or executable name. Console utilities are marked CONSOLE; graphical utilities are marked GUI.

### Built-in Windows tools

These entries do not require Sysinternals Suite. Each card shows its command and a short description:

| Tool | Command | Purpose |
| --- | --- | --- |
| Task Scheduler | taskschd.msc | Create and manage scheduled tasks. |
| Services | services.msc | View and manage Windows services. |
| Advanced System Settings | SystemPropertiesAdvanced.exe | Open advanced system settings and environment variables. |
| Windows Defender Firewall | wf.msc | Manage firewall rules and policies. |
| Event Viewer | eventvwr.msc | Review Windows logs and diagnostic events. |
| Device Manager | devmgmt.msc | Inspect and configure hardware devices. |
| Disk Management | diskmgmt.msc | Manage disks, partitions, and volumes. |
| Computer Management | compmgmt.msc | Open the central system-management console. |
| Registry Editor | regedit.exe | View and edit the Windows Registry. |
| System Configuration | msconfig.exe | Configure startup and troubleshooting options. |
| Resource Monitor | resmon.exe | Monitor CPU, memory, disk, and network usage. |
| Performance Monitor | perfmon.msc | Analyze performance counters. |
| System Information | msinfo32.exe | View detailed hardware and software information. |
| Network Connections | ncpa.cpl | Configure network adapters and connections. |
| Programs and Features | appwiz.cpl | Change or uninstall installed programs. |
| Local Users and Groups | lusrmgr.msc | Manage local users and groups where supported. |
| Local Group Policy | gpedit.msc | Edit local policy where supported. |
| Certificates | certmgr.msc | Manage certificates for the current user. |
| System Properties | sysdm.cpl | Open computer name, hardware, and system properties. |
| Character Map | charmap.exe | Browse and copy special characters. |

Some consoles are available only in particular Windows editions. Administrative changes made by these tools affect the system.

## Screenshot

<img width="1422" height="914" alt="imagen" src="https://github.com/user-attachments/assets/97eeb446-bd06-44fc-9b1e-376c450e4389" />
