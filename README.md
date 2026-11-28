# Windows Admin & Diagnostics Toolkit

A bilingual Windows PowerShell launcher for Microsoft Sysinternals utilities and built-in Windows administration consoles. It brings common diagnostic and management tools into one searchable desktop interface.

## Features

- Browse recommended and frequently used Sysinternals tools alongside the full detected Suite catalog.
- Open built-in Windows consoles such as Task Scheduler, Services, System Properties, Event Viewer, Device Manager, and Firewall rules.
- Search tool names, descriptions, and commands as you type.
- Switch the interface between Spanish and English.
- Keep console tools open after they finish so their output can be reviewed.

## Requirements

- Windows with Windows PowerShell 5.1, .NET Framework WPF, and a display session.
- Microsoft Sysinternals Suite is optional. When installed, extract it to `C:\SysinternalsSuite`.

## Install and run

1. If needed, download **Sysinternals Suite** from the [official Microsoft downloads page](https://learn.microsoft.com/en-us/sysinternals/downloads/). It is the first download option.
2. If Windows marks the ZIP as downloaded from the internet, open its Properties, select **Unblock** on the General tab if that option appears, then extract it to `C:\`. Confirm the resulting folder is named `C:\SysinternalsSuite`.
3. Run **StartSysinternalsHub.vbs**. The desktop shortcut installed with the local copy requests administrator elevation.

The app checks for the Suite at startup. If it is missing, it shows localized setup instructions and a clickable link to Microsoft. Built-in Windows tools remain available.

## Notes

The elevated launch applies to tools started from the app. Some Windows consoles are available only in certain Windows editions. Use administrative utilities carefully and follow your organization's policies.
