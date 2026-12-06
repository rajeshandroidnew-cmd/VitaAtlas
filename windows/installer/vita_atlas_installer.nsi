!include "MUI2.nsh"

Name "VitaAtlas v1.3.0"
OutFile "../../dist/VitaAtlas-Windows-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\VitaAtlas"
InstallDirRegKey HKCU "Software\VitaAtlas" "InstallDir"
RequestExecutionLevel user
SetCompressor /SOLID lzma
Unicode true

!define MUI_ICON "../runner/resources/app_icon.ico"
!define MUI_UNICON "../runner/resources/app_icon.ico"
!define MUI_ABORTWARNING
!define MUI_FINISHPAGE_RUN "$INSTDIR\vita_atlas.exe"
!define MUI_FINISHPAGE_RUN_TEXT "Launch VitaAtlas now"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES

!insertmacro MUI_LANGUAGE "English"

Section "VitaAtlas" SecMain
  SetOutPath "$INSTDIR"
  File /r "../../dist/win_native/*.*"

  WriteRegStr HKCU "Software\VitaAtlas" "InstallDir" "$INSTDIR"
  WriteUninstaller "$INSTDIR\Uninstall.exe"

  ; Start Menu shortcuts
  CreateDirectory "$SMPROGRAMS\VitaAtlas"
  CreateShortcut "$SMPROGRAMS\VitaAtlas\VitaAtlas.lnk" "$INSTDIR\vita_atlas.exe" "" "$INSTDIR\vita_atlas.exe" 0
  CreateShortcut "$SMPROGRAMS\VitaAtlas\Uninstall VitaAtlas.lnk" "$INSTDIR\Uninstall.exe"

  ; Desktop shortcut
  CreateShortcut "$DESKTOP\VitaAtlas.lnk" "$INSTDIR\vita_atlas.exe" "" "$INSTDIR\vita_atlas.exe" 0

  ; Windows Installed Apps / Add-Remove Programs entry (per-user HKCU)
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\VitaAtlas" "DisplayName" "VitaAtlas - Human Organ Health Atlas"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\VitaAtlas" "DisplayVersion" "1.3.0"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\VitaAtlas" "Publisher" "VitaAtlas Health"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\VitaAtlas" "DisplayIcon" "$INSTDIR\vita_atlas.exe"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\VitaAtlas" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\VitaAtlas" "NoModify" 1
  WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\VitaAtlas" "NoRepair" 1
SectionEnd

Section "Uninstall"
  Delete "$DESKTOP\VitaAtlas.lnk"
  Delete "$SMPROGRAMS\VitaAtlas\VitaAtlas.lnk"
  Delete "$SMPROGRAMS\VitaAtlas\Uninstall VitaAtlas.lnk"
  RMDir "$SMPROGRAMS\VitaAtlas"

  RMDir /r "$INSTDIR"

  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\VitaAtlas"
  DeleteRegKey HKCU "Software\VitaAtlas"
SectionEnd
