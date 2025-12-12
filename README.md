A disabled by default service in windows needs to be enabled and ran automatically on startup.
Set-Service dot3svc -StartupType Automatic; Start-Service dot3svc
The above powershell command will start the Wired-AutoConfig service in windows, which will log events in eventviewer pertaining to the following:
Event ID 15501 — The network adapter has been connected.
Event ID 15500 — The network adapter has been unplugged.

The Scheduled tasks must then be imported into the task scheduler, and configured to be ran with an account that has either Administrator priviledges, or 
Network Configurator priviledges. 

The enable and disable scripts must be stored "C:\Wifi Scripts\"
