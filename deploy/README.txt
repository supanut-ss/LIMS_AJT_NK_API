LIMS AJT NK OCR Worker - Install Kit
====================================

Contents
  install.bat        Install / update the Windows service (Run as Administrator)
  uninstall.bat      Remove the service (files are kept)
  start-service.bat  Start the service
  stop-service.bat   Stop the service
  appsettings.json   Default config (used only on first install)
  *.exe / *.dll      Worker binaries (.NET 10 runtime required on the server)

Install
  1. Copy this whole folder (or the zip, extracted) to the server.
  2. Right-click install.bat > Run as administrator.
  3. Files are copied to C:\Services\LIMS-OCR-Worker.
     Existing appsettings.json / appsettings.Production.json are NEVER overwritten.
  4. First install registers the service as Manual and does NOT start it.
     Set the Log On account in services.msc (needs access to the UNC folders),
     edit C:\Services\LIMS-OCR-Worker\appsettings.json, then run start-service.bat.
     For auto start:  sc.exe config LimsAjtNkOcrWorker start= auto

Update
  Run install.bat again. The service is stopped, files are replaced, and it is
  restarted only if it was running before.

Service name : LimsAjtNkOcrWorker
Install path : C:\Services\LIMS-OCR-Worker
