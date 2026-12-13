; Compile after desktop/build_windows.py. The data directory is NEVER installed
; into, overwritten, or deleted by the installer/uninstaller.
#ifndef AppVersion
  #define AppVersion "0.2.0"
#endif
#ifndef AppSourceDir
  #define AppSourceDir "..\dist\windows\CreatorHub"
#endif
#define StagingDir AddBackslash(SourcePath) + "..\build\windows"
#define IconPath StagingDir + "\CreatorHub.ico"
#define Small100 StagingDir + "\installer-small-100.bmp"
#define Small150 StagingDir + "\installer-small-150.bmp"
#define Small200 StagingDir + "\installer-small-200.bmp"
#define Banner100 StagingDir + "\installer-banner-100.bmp"
#define Banner150 StagingDir + "\installer-banner-150.bmp"
#define Banner200 StagingDir + "\installer-banner-200.bmp"

[Setup]
AppId={{93FD4B37-6436-4CE0-8249-BC487CC5A062}
AppName=CreatorHub
AppVersion={#AppVersion}
AppVerName=CreatorHub v{#AppVersion}
AppPublisher=CreatorHub
AppPublisherURL=https://github.com/3441293738/creatorhub
AppSupportURL=https://github.com/3441293738/creatorhub/issues
AppUpdatesURL=https://github.com/3441293738/creatorhub/releases/latest
DefaultDirName={localappdata}\Programs\CreatorHub
DefaultGroupName=CreatorHub
DisableWelcomePage=no
DisableDirPage=no
DisableProgramGroupPage=yes
AppendDefaultDirName=yes
UsePreviousAppDir=yes
DirExistsWarning=no
EnableDirDoesntExistWarning=no
AllowUNCPath=no
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputDir=..\dist\installer
OutputBaseFilename=CreatorHub-Setup-{#AppVersion}-windows-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
WizardSizePercent=118,118
#if FileExists(IconPath)
SetupIconFile={#IconPath}
#endif
#if FileExists(Small100) && FileExists(Small150) && FileExists(Small200)
WizardSmallImageFile={#Small100},{#Small150},{#Small200}
#endif
#if FileExists(Banner100) && FileExists(Banner150) && FileExists(Banner200)
WizardImageFile={#Banner100},{#Banner150},{#Banner200}
#endif
UninstallDisplayIcon={app}\CreatorHub.exe
UninstallDisplayName=CreatorHub
CloseApplications=yes
RestartApplications=no
SetupLogging=yes
ShowLanguageDialog=no
UsePreviousLanguage=no

[Languages]
; English only: the installer always ships with the compiler's default English messages,
; so local and CI builds never depend on extra language packs.
Name: "english"; MessagesFile: "compiler:Default.isl"

[LangOptions]
DialogFontName=Segoe UI
WelcomeFontName=Segoe UI

[CustomMessages]
LaunchCreatorHub=Launch CreatorHub now
InstallingWebView2=Setting up the Microsoft WebView2 runtime. Please keep your network connection active…
WebView2StartFailed=The WebView2 installer could not be started. Please run the installer again.
WebView2Required=The Microsoft WebView2 runtime is required to continue. Check your network connection and try again; your existing CreatorHub data stays untouched.
UninstallKeepData=Uninstalling keeps your account profiles, configuration, downloads and backups.%n%nUser data directory: %1%n%nPlease exit CreatorHub before uninstalling. If you no longer need this data, you can back it up and delete that directory yourself afterwards.
WelcomeSubtitleFresh=This will install CreatorHub v{#AppVersion}, a local-first multi-platform content workbench, on your computer.%n%n• Choose any program install directory (for example D: or another location)%n• Account sessions, configuration, database and downloads are stored separately in your user data directory%n• %1%n%nClick "Next" to choose the install location.
WelcomeSubtitleUpgrade=An existing CreatorHub installation was detected. This will upgrade or reconfigure it to v{#AppVersion}.%n%n• Current install location: %1%n• Upgrade in place, or switch to another drive directory in the next step%n• Existing account sessions, configuration, downloaded media and backups are fully preserved%n• %2%n%nClick "Next" to confirm or change the install location.
WebView2StatusReady=Runtime check: Microsoft WebView2 is ready
WebView2StatusMissing=Runtime check: Microsoft WebView2 is missing and will be installed automatically over the network
SelectDirSubtitle=Keep the default location, or click "Browse" to choose another drive directory (for example D:\CreatorHub).
ResetDefaultDir=Restore default location
SwitchSecondaryDir=Switch to %1
DiskSpaceSufficient=Free space on target drive (%1): %2  ·  Space is sufficient
DiskSpaceLow=Free space on target drive (%1): %2  ·  At least 600 MB is recommended
DiskSpaceUnknown=Please choose a local, writable fixed drive directory
DataIsolationHint=Note: only program files are stored here. Account profiles, configuration and downloads are kept separately in %1, so changing the install directory or upgrading never loses data.
CleanOldDirOption=Automatically remove old program files from the previous install directory after setup (accounts and user data are untouched)
DriveRootConfirm=CreatorHub cannot be installed directly into the root of a drive.%n%nUse a subdirectory automatically:%n%1 ?
ForeignDirConfirm=The selected folder "%1" already contains other files.%n%nTo avoid mixing program files and to keep online delta updates working, installing into a dedicated subdirectory is recommended:%n%2%n%nContinue with this subdirectory?
DataDirConflict=The selected install directory overlaps with the CreatorHub user data directory or contains it:%n%1%n%nTo protect account data during upgrades and uninstalls, choose a separate program install directory (for example D:\CreatorHub or click "Restore default location").
DirNotWritable=The current user cannot write to the selected location:%n%1%n%nCreatorHub installs without administrator rights to support smooth online updates. Avoid system-protected directories (such as C:\Program Files or C:\Windows); choose another drive directory (such as D:\CreatorHub) or click "Restore default location".
AppRunningPrompt=CreatorHub (launcher or background service) is still running.%n%nClick "Stop and exit" in the CreatorHub launcher (or exit from the tray icon in the notification area), then click "Retry" to continue.
ReadySectionMode=Install mode:
ReadyModeFresh=Fresh installation
ReadyModeUpgrade=In-place upgrade (accounts and user data preserved)
ReadyModeRelocate=Install to a new directory (previous location: %1)
ReadyCleanOldYes=Old program files in the previous directory will be removed afterwards
ReadyCleanOldNo=Files in the previous directory will be left untouched
ReadySectionAppDir=Program install location:
ReadySectionDataDir=User data location (kept separately):
ReadySectionRuntime=Runtime status:
ReadySectionShortcuts=Shortcuts:
ReadyShortcutStartMenu=Start menu shortcut (CreatorHub)
ReadyShortcutDesktop=Desktop shortcut
FinishedSummary=CreatorHub v{#AppVersion} has been installed.%n%nProgram install directory: %1%nUser data directory: %2%n%nYou can check for and install updates from the launcher later. Click "Finish" to exit the setup wizard.

[Files]
Source: "..\build\windows\MicrosoftEdgeWebview2Setup.exe"; Flags: dontcopy
Source: "{#AppSourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

; Full-package upgrades also retire the old media stack. These three paths
; belong exclusively to the application, never to user-data or account profiles.
[InstallDelete]
Type: filesandordirs; Name: "{app}\_internal\cv2"
Type: filesandordirs; Name: "{app}\_internal\numpy"
Type: filesandordirs; Name: "{app}\_internal\numpy.libs"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Icons]
Name: "{group}\CreatorHub"; Filename: "{app}\CreatorHub.exe"
Name: "{autodesktop}\CreatorHub"; Filename: "{app}\CreatorHub.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\CreatorHub.exe"; Description: "{cm:LaunchCreatorHub}"; Flags: nowait postinstall skipifsilent

; Delta updates can add application-owned files not in the original install log.
; User data lives outside {app}; never delete the parent/user-data directories.
[UninstallDelete]
Type: filesandordirs; Name: "{app}\_internal"
Type: files; Name: "{app}\CreatorHub.exe"

[Code]
const
  UninstallRegKey = 'Software\Microsoft\Windows\CurrentVersion\Uninstall\{93FD4B37-6436-4CE0-8249-BC487CC5A062}_is1';
  DRIVE_FIXED = 3;
  MinRecommendedBytes = 629145600; { 600 MiB }

var
  PreviousInstallDir: String;
  SecondaryDriveDir: String;
  ResetDirButton: TNewButton;
  AltDriveButton: TNewButton;
  DriveSpaceLabel: TNewStaticText;
  DataHintLabel: TNewStaticText;
  CleanOldDirCheck: TNewCheckBox;

function GetDriveTypeW(lpRootPathName: String): Cardinal;
  external 'GetDriveTypeW@kernel32.dll stdcall';

function NormalizeDir(const Value: String): String;
begin
  Result := Trim(Value);
  if (Length(Result) >= 3) and (Copy(Result, 2, 1) = ':') then
    Result := ExpandFileName(Result);
  if Result <> '' then
    Result := RemoveBackslashUnlessRoot(Result);
end;

function SameDir(const LeftPath, RightPath: String): Boolean;
begin
  Result := (LeftPath <> '') and (RightPath <> '') and
    (CompareText(NormalizeDir(LeftPath), NormalizeDir(RightPath)) = 0);
end;

function IsSubPathOrEqual(const ChildPath, ParentPath: String): Boolean;
var
  NormChild, NormParent, Prefix: String;
begin
  NormChild := NormalizeDir(ChildPath);
  NormParent := NormalizeDir(ParentPath);
  if (NormChild = '') or (NormParent = '') then
  begin
    Result := False;
    Exit;
  end;
  if CompareText(NormChild, NormParent) = 0 then
  begin
    Result := True;
    Exit;
  end;
  Prefix := AddBackslash(NormParent);
  Result := CompareText(Copy(NormChild, 1, Length(Prefix)), Prefix) = 0;
end;

function UserDataDir(): String;
begin
  Result := ExpandConstant('{localappdata}\CreatorHub\user-data');
end;

function DefaultInstallDir(): String;
begin
  Result := ExpandConstant('{localappdata}\Programs\CreatorHub');
end;

function DetectPreviousInstallDir(): String;
var
  Location: String;
begin
  Result := '';
  if RegQueryStringValue(HKCU, UninstallRegKey, 'Inno Setup: App Path', Location) or
     RegQueryStringValue(HKCU, UninstallRegKey, 'InstallLocation', Location) then
  begin
    Location := NormalizeDir(Location);
    if (Location <> '') and FileExists(AddBackslash(Location) + 'CreatorHub.exe') then
      Result := Location;
  end;
end;

function NearestExistingDir(const PathValue: String): String;
var
  Current, Parent: String;
begin
  Current := NormalizeDir(PathValue);
  while (Current <> '') and not DirExists(Current) do
  begin
    Parent := ExtractFileDir(Current);
    if (Parent = '') or (CompareText(Parent, Current) = 0) then
    begin
      Current := '';
      Break;
    end;
    Current := Parent;
  end;
  Result := Current;
end;

function CanWriteTargetDir(const TargetDir: String): Boolean;
var
  BaseDir, ProbeDir, ProbeFile: String;
  Suffix: String;
begin
  Result := False;
  Suffix := GetDateTimeString('hhnnss', #0, #0) + '-' + IntToStr(Random(1000000));
  if DirExists(TargetDir) then
  begin
    ProbeFile := AddBackslash(TargetDir) + '.creatorhub-probe-' + Suffix + '.tmp';
    if SaveStringToFile(ProbeFile, 'ok', False) then
    begin
      DeleteFile(ProbeFile);
      Result := True;
    end;
    Exit;
  end;
  BaseDir := NearestExistingDir(TargetDir);
  if BaseDir = '' then
    Exit;
  ProbeDir := AddBackslash(BaseDir) + '.creatorhub-probe-' + Suffix;
  if CreateDir(ProbeDir) then
  begin
    ProbeFile := AddBackslash(ProbeDir) + 'probe.tmp';
    if SaveStringToFile(ProbeFile, 'ok', False) then
    begin
      DeleteFile(ProbeFile);
      Result := True;
    end;
    RemoveDir(ProbeDir);
  end;
end;

function FindSecondaryDriveInstallDir(): String;
var
  SystemDrive, CandidateRoot, CandidateDir: String;
  DriveLetter: Integer;
begin
  Result := '';
  SystemDrive := Uppercase(ExtractFileDrive(ExpandConstant('{win}')));
  for DriveLetter := Ord('D') to Ord('Z') do
  begin
    CandidateRoot := Chr(DriveLetter) + ':\';
    if Uppercase(Chr(DriveLetter) + ':') = SystemDrive then
      Continue;
    CandidateDir := CandidateRoot + 'CreatorHub';
    if (GetDriveTypeW(CandidateRoot) = DRIVE_FIXED) and DirExists(CandidateRoot) and
       CanWriteTargetDir(CandidateDir) then
    begin
      Result := CandidateDir;
      Exit;
    end;
  end;
end;

function HasWebView2(): Boolean;
var
  Version: String;
  Key: String;
begin
  Key := 'Software\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}';
  Result := RegQueryStringValue(HKLM32, Key, 'pv', Version) and
    (Version <> '') and (Version <> '0.0.0.0');
  if not Result then
    Result := RegQueryStringValue(HKCU, Key, 'pv', Version) and
      (Version <> '') and (Version <> '0.0.0.0');
end;

function IsLockFileHeld(const LockPath: String): Boolean;
var
  Stream: TFileStream;
begin
  Result := False;
  if not FileExists(LockPath) then
    Exit;
  try
    Stream := TFileStream.Create(LockPath, fmOpenRead or fmShareExclusive);
    Stream.Free;
  except
    Result := True;
  end;
end;

function IsCreatorHubRunning(): Boolean;
var
  RuntimeDir: String;
begin
  RuntimeDir := AddBackslash(UserDataDir()) + 'runtime\';
  Result := IsLockFileHeld(RuntimeDir + 'desktop.lock') or
            IsLockFileHeld(RuntimeDir + 'service.lock');
end;

function EnsureCreatorHubStopped(): Boolean;
begin
  while IsCreatorHubRunning() do
  begin
    if MsgBox(CustomMessage('AppRunningPrompt'), mbConfirmation, MB_RETRYCANCEL) <> IDRETRY then
    begin
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

function FormatBytes(const Bytes: Int64): String;
var
  Whole, Tenth: Int64;
begin
  if Bytes >= 1073741824 then
  begin
    Whole := Bytes div 1073741824;
    Tenth := ((Bytes mod 1073741824) * 10) div 1073741824;
    Result := Format('%d.%d GB', [Whole, Tenth]);
  end
  else
  begin
    Whole := Bytes div 1048576;
    Result := Format('%d MB', [Whole]);
  end;
end;

function IsDriveRoot(const PathValue: String): Boolean;
var
  Norm, Drive: String;
begin
  Norm := NormalizeDir(PathValue);
  Drive := ExtractFileDrive(Norm);
  Result := (Drive <> '') and (CompareText(Norm, AddBackslash(Drive)) = 0);
end;

function IsExistingCreatorHubDir(const DirPath: String): Boolean;
begin
  Result := FileExists(AddBackslash(DirPath) + 'CreatorHub.exe') or
            DirExists(AddBackslash(DirPath) + '_internal');
end;

function HasForeignEntries(const DirPath: String): Boolean;
var
  FindRec: TFindRec;
begin
  Result := False;
  if not DirExists(DirPath) or IsExistingCreatorHubDir(DirPath) then
    Exit;
  if FindFirst(AddBackslash(DirPath) + '*', FindRec) then
  begin
    try
      repeat
        if (FindRec.Name <> '.') and (FindRec.Name <> '..') then
        begin
          Result := True;
          Break;
        end;
      until not FindNext(FindRec);
    finally
      FindClose(FindRec);
    end;
  end;
end;

function IsRelocatingInstall(): Boolean;
begin
  Result := (PreviousInstallDir <> '') and not SameDir(WizardDirValue, PreviousInstallDir);
end;

procedure UpdateDirectoryControls();
var
  CurrentDir, ExistingBase, DriveName: String;
  FreeBytes, TotalBytes: Int64;
begin
  CurrentDir := Trim(WizardForm.DirEdit.Text);
  ResetDirButton.Enabled := not SameDir(CurrentDir, DefaultInstallDir());
  if AltDriveButton.Visible then
    AltDriveButton.Enabled := not SameDir(CurrentDir, SecondaryDriveDir);

  CleanOldDirCheck.Visible := (PreviousInstallDir <> '') and
    (CurrentDir <> '') and not SameDir(CurrentDir, PreviousInstallDir);

  ExistingBase := NearestExistingDir(CurrentDir);
  DriveName := Uppercase(ExtractFileDrive(CurrentDir));
  if (ExistingBase <> '') and GetSpaceOnDisk64(ExistingBase, FreeBytes, TotalBytes) then
  begin
    if FreeBytes >= MinRecommendedBytes then
    begin
      DriveSpaceLabel.Caption := FmtMessage(
        CustomMessage('DiskSpaceSufficient'), [DriveName, FormatBytes(FreeBytes)]);
      DriveSpaceLabel.Font.Color := $004E8A0D;
    end
    else
    begin
      DriveSpaceLabel.Caption := FmtMessage(
        CustomMessage('DiskSpaceLow'), [DriveName, FormatBytes(FreeBytes)]);
      DriveSpaceLabel.Font.Color := $000953B4;
    end;
  end
  else
  begin
    DriveSpaceLabel.Caption := CustomMessage('DiskSpaceUnknown');
    DriveSpaceLabel.Font.Color := $00665852;
  end;
end;

procedure DirEditChange(Sender: TObject);
begin
  UpdateDirectoryControls();
end;

procedure ResetDefaultDirClick(Sender: TObject);
begin
  WizardForm.DirEdit.Text := DefaultInstallDir();
  UpdateDirectoryControls();
end;

procedure SwitchSecondaryDirClick(Sender: TObject);
begin
  if SecondaryDriveDir <> '' then
  begin
    WizardForm.DirEdit.Text := SecondaryDriveDir;
    UpdateDirectoryControls();
  end;
end;

procedure RefreshWelcomeCopy();
var
  RuntimeLine: String;
begin
  if HasWebView2() then
    RuntimeLine := CustomMessage('WebView2StatusReady')
  else
    RuntimeLine := CustomMessage('WebView2StatusMissing');

  if PreviousInstallDir <> '' then
    WizardForm.WelcomeLabel2.Caption := FmtMessage(
      CustomMessage('WelcomeSubtitleUpgrade'), [PreviousInstallDir, RuntimeLine])
  else
    WizardForm.WelcomeLabel2.Caption := FmtMessage(
      CustomMessage('WelcomeSubtitleFresh'), [RuntimeLine]);
end;

procedure InitializeWizard();
var
  ContentWidth, LeftEdge, RowTop: Integer;
begin
  PreviousInstallDir := DetectPreviousInstallDir();
  SecondaryDriveDir := FindSecondaryDriveInstallDir();

  WizardForm.SelectDirBrowseLabel.Caption := CustomMessage('SelectDirSubtitle');

  LeftEdge := WizardForm.DirEdit.Left;
  ContentWidth := (WizardForm.DirBrowseButton.Left + WizardForm.DirBrowseButton.Width) - LeftEdge;
  RowTop := WizardForm.DirEdit.Top + WizardForm.DirEdit.Height + ScaleY(10);

  ResetDirButton := TNewButton.Create(WizardForm);
  ResetDirButton.Parent := WizardForm.SelectDirPage;
  ResetDirButton.Left := LeftEdge;
  ResetDirButton.Top := RowTop;
  ResetDirButton.Width := ScaleX(116);
  ResetDirButton.Height := WizardForm.DirBrowseButton.Height;
  ResetDirButton.Caption := CustomMessage('ResetDefaultDir');
  ResetDirButton.OnClick := @ResetDefaultDirClick;

  AltDriveButton := TNewButton.Create(WizardForm);
  AltDriveButton.Parent := WizardForm.SelectDirPage;
  AltDriveButton.Left := ResetDirButton.Left + ResetDirButton.Width + ScaleX(8);
  AltDriveButton.Top := RowTop;
  AltDriveButton.Width := ScaleX(172);
  AltDriveButton.Height := WizardForm.DirBrowseButton.Height;
  AltDriveButton.Visible := SecondaryDriveDir <> '';
  if SecondaryDriveDir <> '' then
    AltDriveButton.Caption := FmtMessage(CustomMessage('SwitchSecondaryDir'), [SecondaryDriveDir]);
  AltDriveButton.OnClick := @SwitchSecondaryDirClick;

  RowTop := ResetDirButton.Top + ResetDirButton.Height + ScaleY(12);
  DriveSpaceLabel := TNewStaticText.Create(WizardForm);
  DriveSpaceLabel.Parent := WizardForm.SelectDirPage;
  DriveSpaceLabel.Left := LeftEdge;
  DriveSpaceLabel.Top := RowTop;
  DriveSpaceLabel.Width := ContentWidth;
  DriveSpaceLabel.Height := ScaleY(20);
  DriveSpaceLabel.AutoSize := False;
  DriveSpaceLabel.WordWrap := False;
  DriveSpaceLabel.Anchors := [akLeft, akTop, akRight];

  RowTop := DriveSpaceLabel.Top + DriveSpaceLabel.Height + ScaleY(6);
  DataHintLabel := TNewStaticText.Create(WizardForm);
  DataHintLabel.Parent := WizardForm.SelectDirPage;
  DataHintLabel.Left := LeftEdge;
  DataHintLabel.Top := RowTop;
  DataHintLabel.Width := ContentWidth;
  DataHintLabel.Height := ScaleY(38);
  DataHintLabel.AutoSize := False;
  DataHintLabel.WordWrap := True;
  DataHintLabel.Font.Color := $00665852;
  DataHintLabel.Caption := FmtMessage(CustomMessage('DataIsolationHint'), [UserDataDir()]);
  DataHintLabel.Anchors := [akLeft, akTop, akRight];

  RowTop := DataHintLabel.Top + DataHintLabel.Height + ScaleY(6);
  CleanOldDirCheck := TNewCheckBox.Create(WizardForm);
  CleanOldDirCheck.Parent := WizardForm.SelectDirPage;
  CleanOldDirCheck.Left := LeftEdge;
  CleanOldDirCheck.Top := RowTop;
  CleanOldDirCheck.Width := ContentWidth;
  CleanOldDirCheck.Height := ScaleY(22);
  CleanOldDirCheck.Caption := CustomMessage('CleanOldDirOption');
  CleanOldDirCheck.Checked := True;
  CleanOldDirCheck.Visible := False;
  CleanOldDirCheck.Anchors := [akLeft, akTop, akRight];

  WizardForm.DirEdit.OnChange := @DirEditChange;
  RefreshWelcomeCopy();
  UpdateDirectoryControls();
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  if CurPageID = wpWelcome then
    RefreshWelcomeCopy()
  else if CurPageID = wpSelectDir then
    UpdateDirectoryControls()
  else if CurPageID = wpFinished then
    WizardForm.FinishedLabel.Caption := FmtMessage(
      CustomMessage('FinishedSummary'), [ExpandConstant('{app}'), UserDataDir()]);
end;

function NextButtonClick(CurPageID: Integer): Boolean;
var
  SelectedDir, SuggestedDir, DataDir: String;
begin
  Result := True;
  if WizardSilent then
    Exit;

  if CurPageID = wpWelcome then
  begin
    Result := EnsureCreatorHubStopped();
    Exit;
  end;

  if CurPageID = wpSelectDir then
  begin
    SelectedDir := NormalizeDir(WizardForm.DirEdit.Text);
    if SelectedDir = '' then
      Exit;

    if IsDriveRoot(SelectedDir) then
    begin
      SuggestedDir := AddBackslash(SelectedDir) + 'CreatorHub';
      if MsgBox(FmtMessage(CustomMessage('DriveRootConfirm'), [SuggestedDir]),
        mbConfirmation, MB_YESNO) = IDYES then
      begin
        WizardForm.DirEdit.Text := SuggestedDir;
        SelectedDir := NormalizeDir(SuggestedDir);
        UpdateDirectoryControls();
      end
      else
      begin
        Result := False;
        Exit;
      end;
    end;

    DataDir := UserDataDir();
    if IsSubPathOrEqual(SelectedDir, DataDir) or IsSubPathOrEqual(DataDir, SelectedDir) then
    begin
      MsgBox(FmtMessage(CustomMessage('DataDirConflict'), [DataDir]), mbError, MB_OK);
      Result := False;
      Exit;
    end;

    if HasForeignEntries(SelectedDir) then
    begin
      SuggestedDir := AddBackslash(SelectedDir) + 'CreatorHub';
      if MsgBox(FmtMessage(CustomMessage('ForeignDirConfirm'), [SelectedDir, SuggestedDir]),
        mbConfirmation, MB_YESNO) = IDYES then
      begin
        WizardForm.DirEdit.Text := SuggestedDir;
        SelectedDir := NormalizeDir(SuggestedDir);
        UpdateDirectoryControls();
        if IsSubPathOrEqual(SelectedDir, DataDir) or IsSubPathOrEqual(DataDir, SelectedDir) then
        begin
          MsgBox(FmtMessage(CustomMessage('DataDirConflict'), [DataDir]), mbError, MB_OK);
          Result := False;
          Exit;
        end;
      end
      else
      begin
        Result := False;
        Exit;
      end;
    end;

    if not CanWriteTargetDir(SelectedDir) then
    begin
      MsgBox(FmtMessage(CustomMessage('DirNotWritable'), [SelectedDir]), mbError, MB_OK);
      Result := False;
      Exit;
    end;
  end;
end;

function UpdateReadyMemo(Space, NewLine, MemoUserInfoInfo, MemoDirInfo, MemoTypeInfo,
  MemoComponentsInfo, MemoGroupInfo, MemoTasksInfo: String): String;
var
  Lines: String;
begin
  Lines := CustomMessage('ReadySectionMode') + NewLine;
  if PreviousInstallDir = '' then
    Lines := Lines + Space + CustomMessage('ReadyModeFresh') + NewLine
  else if SameDir(WizardDirValue, PreviousInstallDir) then
    Lines := Lines + Space + CustomMessage('ReadyModeUpgrade') + NewLine
  else
  begin
    Lines := Lines + Space + FmtMessage(CustomMessage('ReadyModeRelocate'), [PreviousInstallDir]) + NewLine;
    if CleanOldDirCheck.Checked then
      Lines := Lines + Space + CustomMessage('ReadyCleanOldYes') + NewLine
    else
      Lines := Lines + Space + CustomMessage('ReadyCleanOldNo') + NewLine;
  end;

  Lines := Lines + NewLine + CustomMessage('ReadySectionAppDir') + NewLine +
    Space + NormalizeDir(WizardDirValue) + NewLine;

  Lines := Lines + NewLine + CustomMessage('ReadySectionDataDir') + NewLine +
    Space + UserDataDir() + NewLine;

  Lines := Lines + NewLine + CustomMessage('ReadySectionRuntime') + NewLine;
  if HasWebView2() then
    Lines := Lines + Space + CustomMessage('WebView2StatusReady') + NewLine
  else
    Lines := Lines + Space + CustomMessage('WebView2StatusMissing') + NewLine;

  Lines := Lines + NewLine + CustomMessage('ReadySectionShortcuts') + NewLine +
    Space + CustomMessage('ReadyShortcutStartMenu');
  if WizardIsTaskSelected('desktopicon') then
    Lines := Lines + NewLine + Space + CustomMessage('ReadyShortcutDesktop');

  Result := Lines;
end;

procedure CleanupRelocatedOldInstall();
var
  OldDir: String;
  FindRec: TFindRec;
begin
  if WizardSilent or not IsRelocatingInstall() or not CleanOldDirCheck.Checked then
    Exit;
  OldDir := PreviousInstallDir;
  if (OldDir = '') or SameDir(OldDir, ExpandConstant('{app}')) or
     IsSubPathOrEqual(OldDir, UserDataDir()) or IsSubPathOrEqual(UserDataDir(), OldDir) then
    Exit;

  Log('Cleaning previous application files after relocation: ' + OldDir);
  DelTree(AddBackslash(OldDir) + '_internal', True, True, True);
  DeleteFile(AddBackslash(OldDir) + 'CreatorHub.exe');
  if FindFirst(AddBackslash(OldDir) + 'unins*.*', FindRec) then
  begin
    try
      repeat
        if (FindRec.Attributes and FILE_ATTRIBUTE_DIRECTORY) = 0 then
          DeleteFile(AddBackslash(OldDir) + FindRec.Name);
      until not FindNext(FindRec);
    finally
      FindClose(FindRec);
    end;
  end;
  RemoveDir(OldDir);
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
    CleanupRelocatedOldInstall();
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  ResultCode: Integer;
  Attempt: Integer;
begin
  Result := '';
  if not WizardSilent and not EnsureCreatorHubStopped() then
  begin
    Result := CustomMessage('AppRunningPrompt');
    Exit;
  end;
  if HasWebView2() then Exit;
  WizardForm.StatusLabel.Caption := CustomMessage('InstallingWebView2');
  ExtractTemporaryFile('MicrosoftEdgeWebview2Setup.exe');
  if not Exec(ExpandConstant('{tmp}\MicrosoftEdgeWebview2Setup.exe'),
    '/silent /install', '', SW_HIDE, ewWaitUntilTerminated, ResultCode) then
  begin
    Result := CustomMessage('WebView2StartFailed');
    Exit;
  end;
  Log(Format('WebView2 bootstrapper exit code: %d', [ResultCode]));
  for Attempt := 1 to 60 do
  begin
    if HasWebView2() then Exit;
    Sleep(1000);
  end;
  Result := CustomMessage('WebView2Required');
end;

function InitializeUninstall(): Boolean;
begin
  Result := True;
  if not UninstallSilent then
  begin
    if not EnsureCreatorHubStopped() then
    begin
      Result := False;
      Exit;
    end;
    MsgBox(FmtMessage(CustomMessage('UninstallKeepData'), [ExpandConstant('{localappdata}\CreatorHub\user-data')]), mbInformation, MB_OK);
  end;
end;
