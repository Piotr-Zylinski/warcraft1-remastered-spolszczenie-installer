[Setup]
AppName=Warcraft I: Remastered - Spolszczenie
AppVersion=1.1
AppPublisher=Piopal
DefaultDirName={code:FindGameDir}
DisableDirPage=no
DisableProgramGroupPage=yes
OutputDir=wynik
OutputBaseFilename=Warcraft_I_Remastered_Spolszczenie_v1.1
Compression=lzma2
SolidCompression=yes
DirExistsWarning=no
UninstallFilesDir={app}\_spolszczenie_deinstalator

[Languages]
Name: "polish"; MessagesFile: "compiler:Languages\Polish.isl"

[Messages]
ConfirmUninstall=Czy na pewno chcesz usunąć program %1?%n%nPo deinstalacji powróci zastąpiona oryginalna angielska wersja językowa gry.

[Files]
Source: "pliki\data\*"; DestDir: "{app}\data"; Flags: ignoreversion recursesubdirs createallsubdirs

[Tasks]
Name: "skrot"; Description: "Utwórz / napraw skrót gry na pulpicie (uruchamianie przez Battle.net)"; Check: JestBattleNet

[Icons]
Name: "{app}\Usunięcie spolszczenia"; Filename: "{uninstallexe}"

[Code]
var
  ScanButton: TNewButton;

function CheckGameExe(Dir: String): Boolean;
begin
  Result := (Dir <> '') and FileExists(AddBackslash(Dir) + 'Warcraft.exe');
end;

{ Zwraca folder z plikiem Warcraft.exe: podany folder albo jego podfolder x86
  (od wersji gry 1.0.0.2762 plik Warcraft.exe i folder data leza w podfolderze x86). }
function ResolveGameDir(Dir: String): String;
begin
  Result := '';
  if Dir = '' then
    Exit;
  Dir := RemoveBackslashUnlessRoot(Dir);
  if CheckGameExe(AddBackslash(Dir) + 'x86') then
    Result := AddBackslash(Dir) + 'x86'
  else if CheckGameExe(Dir) then
    Result := Dir;
end;

function ScanDrivesForGame(): String;
var
  DriveCode: Integer;
  RootPath, Candidate: String;
  SubFolders: TArrayOfString;
  I: Integer;
begin
  Result := '';
  SetArrayLength(SubFolders, 6);
  SubFolders[0] := 'Warcraft I Remastered';
  SubFolders[1] := 'Program Files (x86)\Warcraft I Remastered';
  SubFolders[2] := 'Program Files\Warcraft I Remastered';
  SubFolders[3] := 'Games\Warcraft I Remastered';
  SubFolders[4] := 'Gry\Warcraft I Remastered';
  SubFolders[5] := 'Battle.net\Warcraft I Remastered';

  for DriveCode := Ord('C') to Ord('Z') do
  begin
    RootPath := Chr(DriveCode) + ':\';
    if DirExists(RootPath) then
    begin
      for I := 0 to GetArrayLength(SubFolders) - 1 do
      begin
        Candidate := ResolveGameDir(RootPath + SubFolders[I]);
        if Candidate <> '' then
        begin
          Result := Candidate;
          Exit;
        end;
      end;
    end;
  end;
end;

function FindGameDir(Param: String): String;
var
  InstallPath: String;
begin
  Result := '';
  if RegQueryStringValue(HKLM64, 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Warcraft I Remastered', 'InstallLocation', InstallPath) then
    Result := ResolveGameDir(InstallPath);
  if (Result = '') and RegQueryStringValue(HKLM32, 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Warcraft I Remastered', 'InstallLocation', InstallPath) then
    Result := ResolveGameDir(InstallPath);
  if Result = '' then
    Result := ScanDrivesForGame();
  if Result = '' then
    Result := ExpandConstant('{commonpf32}\Warcraft I Remastered\x86');
end;

procedure ScanButtonClick(Sender: TObject);
var
  FoundPath: String;
begin
  ScanButton.Enabled := False;
  ScanButton.Caption := 'Szukam...';
  try
    FoundPath := ScanDrivesForGame();
    if FoundPath <> '' then
    begin
      WizardForm.DirEdit.Text := FoundPath;
      MsgBox('Znaleziono folder z grą:' + #13#10 + FoundPath, mbInformation, MB_OK);
    end
    else
      MsgBox('Nie znaleziono gry Warcraft I: Remastered w standardowych folderach. Wskaż katalog gry ręcznie przyciskiem Przeglądaj.', mbError, MB_OK);
  finally
    ScanButton.Caption := 'Skanuj dyski';
    ScanButton.Enabled := True;
  end;
end;

procedure InitializeWizard();
begin
  ScanButton := TNewButton.Create(WizardForm);
  ScanButton.Parent := WizardForm.SelectDirPage;
  ScanButton.Width := WizardForm.DirBrowseButton.Width + ScaleX(25);
  ScanButton.Left := WizardForm.DirBrowseButton.Left - ScaleX(25);
  ScanButton.Top := WizardForm.DirBrowseButton.Top + WizardForm.DirBrowseButton.Height + ScaleY(8);
  ScanButton.Height := WizardForm.DirBrowseButton.Height;
  ScanButton.Caption := 'Skanuj dyski';
  ScanButton.OnClick := @ScanButtonClick;
end;

function NextButtonClick(CurPageID: Integer): Boolean;
var
  SelectedDir: String;
begin
  Result := True;
  if CurPageID = wpSelectDir then
  begin
    SelectedDir := ResolveGameDir(WizardForm.DirEdit.Text);
    if SelectedDir = '' then
    begin
      MsgBox('W wybranym folderze (ani w jego podfolderze x86) nie znaleziono pliku Warcraft.exe.' + #13#10 + 'Wskaż główny katalog gry Warcraft I: Remastered.', mbError, MB_OK);
      Result := False;
      Exit;
    end;
    WizardForm.DirEdit.Text := SelectedDir;

    if FileExists(AddBackslash(SelectedDir) + 'data\strings\enUS.json.bak') then
    begin
      if MsgBox('Spolszczenie zostało już zainstalowane w tej lokalizacji.' + #13#10 + 'Czy chcesz zainstalować je ponownie?', mbConfirmation, MB_YESNO) = IDNO then
        Result := False;
    end;
  end;
end;

procedure BackupOriginalFile(FilePath: String);
begin
  if FileExists(FilePath) and not FileExists(FilePath + '.bak') then
    CopyFile(FilePath, FilePath + '.bak', False);
end;

procedure RestoreOriginalFile(FilePath: String);
begin
  if FileExists(FilePath + '.bak') then
  begin
    DeleteFile(FilePath);
    RenameFile(FilePath + '.bak', FilePath);
  end;
end;

{ ---- Skrot gry na pulpicie (wersja z Battle.net) ----
  Battle.net tworzy na pulpicie skrot uruchamiajacy plik gry bezposrednio, co konczy sie
  bledem lub utrata polaczenia z Battle.net. Prawidlowy skrot uruchamia gre przez Battle.net. }
const
  SkrotNazwa = 'Warcraft I Remastered.lnk';
  SkrotKod = 'W1R';
  SkrotHint = 'Battle.net domyślnie tworzy na pulpicie błędny skrót. Grę i tak trzeba uruchamiać przez Battle.net. Ta opcja tworzy skrót, który uruchamia grę przez Battle.net, dzięki czemu możesz ją włączać z ikony na pulpicie bez utraty połączenia z Battle.net.';

function BattleNetDir(): String;
var
  P: String;
begin
  Result := '';
  if RegQueryStringValue(HKLM32, 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Battle.net', 'InstallLocation', P) then
  begin
    P := RemoveBackslashUnlessRoot(P);
    if (P <> '') and FileExists(AddBackslash(P) + 'Battle.net.exe') then
      Result := P;
  end;
end;

function GameRootDir(): String;
var
  A: String;
begin
  Result := '';
  A := RemoveBackslashUnlessRoot(ExpandConstant('{app}'));
  if FileExists(AddBackslash(A) + '.product.db') then
    Result := A
  else if FileExists(AddBackslash(ExtractFileDir(A)) + '.product.db') then
    Result := ExtractFileDir(A);
end;

function JestBattleNet(): Boolean;
begin
  Result := (GameRootDir() <> '') and (BattleNetDir() <> '');
end;

function SkrotPoprawny(Sk: Variant): Boolean;
var
  T, A: String;
begin
  T := Lowercase(ExtractFileName(Sk.TargetPath));
  A := Lowercase(Sk.Arguments);
  Result := ((T = 'battle.net.exe') or (T = 'battle.net launcher.exe')) and (Pos('launch ' + Lowercase(SkrotKod), A) > 0);
end;

procedure UstawSkrot(Sk: Variant; BNet: String);
begin
  Sk.TargetPath := AddBackslash(BNet) + 'Battle.net.exe';
  Sk.Arguments := '--exec="launch ' + SkrotKod + '"';
  Sk.WorkingDirectory := BNet;
  Sk.IconLocation := AddBackslash(ExpandConstant('{app}')) + 'Warcraft.exe,0';
  Sk.Save;
end;

procedure NaprawSkrot();
var
  Sh, Sk: Variant;
  BNet, P: String;
  Pulpity: TArrayOfString;
  I: Integer;
  Jest: Boolean;
begin
  BNet := BattleNetDir();
  if BNet = '' then
    Exit;
  SetArrayLength(Pulpity, 2);
  Pulpity[0] := ExpandConstant('{commondesktop}');
  Pulpity[1] := ExpandConstant('{userdesktop}');
  Jest := False;
  try
    Sh := CreateOleObject('WScript.Shell');
    for I := 0 to 1 do
    begin
      if (I = 1) and (CompareText(Pulpity[0], Pulpity[1]) = 0) then
        Break;
      P := AddBackslash(Pulpity[I]) + SkrotNazwa;
      if FileExists(P) then
      begin
        Jest := True;
        Sk := Sh.CreateShortcut(P);
        if SkrotPoprawny(Sk) then
          Log('Skrot prawidlowy, bez zmian: ' + P)
        else
        begin
          UstawSkrot(Sk, BNet);
          Log('Skrot poprawiony: ' + P);
        end;
      end;
    end;
    if not Jest then
    begin
      P := AddBackslash(Pulpity[0]) + SkrotNazwa;
      Sk := Sh.CreateShortcut(P);
      UstawSkrot(Sk, BNet);
      Log('Skrot utworzony: ' + P);
    end;
  except
    Log('Nie udalo sie utworzyc/poprawic skrotu: ' + GetExceptionMessage);
  end;
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  if CurPageID = wpSelectTasks then
  begin
    WizardForm.TasksList.Hint := SkrotHint;
    WizardForm.TasksList.ShowHint := True;
  end;
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
  AppDir: String;
begin
  if CurStep = ssInstall then
  begin
    AppDir := ExpandConstant('{app}');
    BackupOriginalFile(AppDir + '\data\fonts\BLQ55.ttf');
    BackupOriginalFile(AppDir + '\data\fonts\NotoSans-Regular.ttf');
    BackupOriginalFile(AppDir + '\data\strings\enUS.json');
  end;
  if (CurStep = ssPostInstall) and WizardIsTaskSelected('skrot') then
    NaprawSkrot();
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  AppDir: String;
begin
  if CurUninstallStep = usPostUninstall then
  begin
    AppDir := ExpandConstant('{app}');
    RestoreOriginalFile(AppDir + '\data\fonts\BLQ55.ttf');
    RestoreOriginalFile(AppDir + '\data\fonts\NotoSans-Regular.ttf');
    RestoreOriginalFile(AppDir + '\data\strings\enUS.json');
  end;
end;