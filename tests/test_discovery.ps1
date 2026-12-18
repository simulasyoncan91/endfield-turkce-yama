$ErrorActionPreference='Stop'
$workspace=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
[void][IO.Directory]::CreateDirectory((Join-Path $workspace 'state\tests\review'))
. "$workspace\bin\Find-Endfield.ps1"
$root=Join-Path $workspace ('state\tests\discovery_fixture_'+[Guid]::NewGuid().ToString('N'))
[void][IO.Directory]::CreateDirectory($root)
function Assert-True([bool]$condition,[string]$message){if(-not $condition){throw $message}}
function New-FakeGame([string]$folder){$data=Join-Path $folder 'Endfield_Data';[void][IO.Directory]::CreateDirectory((Join-Path $data 'StreamingAssets\VFS'));[IO.File]::WriteAllBytes((Join-Path $folder 'GameAssembly.dll'),[byte[]]@());[IO.File]::WriteAllBytes((Join-Path $folder 'UnityPlayer.dll'),[byte[]]@());return $data}
$noEpic=Join-Path $root 'no_epic';$direct=Join-Path $root 'Direct';$data=New-FakeGame $direct
$x=@(Get-EndfieldInstallations -EpicManifestDirectory $noEpic -DirectRoots @($direct) -SkipRegistry -SkipKnownRoots);Assert-True ($x.Count -eq 1 -and $x[0].Platform -eq 'Direct') 'Direct discovery failed'
$x=@(Get-EndfieldInstallations -GameData $data -EpicManifestDirectory $noEpic -SkipRegistry -SkipKnownRoots);Assert-True ($x.Count -eq 1 -and $x[0].GameData -eq $data) 'Explicit discovery failed'
$epic=Join-Path $root 'epic';[void][IO.Directory]::CreateDirectory($epic);@{DisplayName='Arknights: Endfield';InstallLocation=$direct;bIsIncompleteInstall=$false}|ConvertTo-Json|Set-Content -LiteralPath (Join-Path $epic 'endfield.item')
$x=@(Get-EndfieldInstallations -EpicManifestDirectory $epic -DirectRoots @($direct) -SkipRegistry -SkipKnownRoots);Assert-True ($x.Count -eq 1 -and $x[0].Platform -eq 'Epic') 'Epic evidence/dedup failed'
$steam=Join-Path $root 'Steam';$lib=Join-Path $root 'OtherLibrary';$steamGame=Join-Path $lib 'steamapps\common\Endfield';$steamData=New-FakeGame $steamGame;[void][IO.Directory]::CreateDirectory((Join-Path $steam 'steamapps'))
$escaped=$lib.Replace('\','\\');[IO.File]::WriteAllText((Join-Path $steam 'steamapps\libraryfolders.vdf'),('"libraryfolders" { "0" { "path" "'+$escaped+'" } }'))
[IO.File]::WriteAllText((Join-Path $lib 'steamapps\appmanifest_4732690.acf'),'"AppState" { "appid" "4732690" "installdir" "Endfield" }')
$x=@(Get-EndfieldInstallations -EpicManifestDirectory $noEpic -SteamRoots @($steam) -SkipRegistry -SkipKnownRoots);Assert-True ($x.Count -eq 1 -and $x[0].Platform -eq 'Steam' -and $x[0].LaunchUri -eq 'steam://rungameid/4732690') 'Steam VDF/library discovery failed'
$x=@(Get-EndfieldInstallations -EpicManifestDirectory $epic -SteamRoots @($steam) -SkipRegistry -SkipKnownRoots);Assert-True ($x.Count -eq 2) 'Multiple installs silently selected'
$x=@(Get-EndfieldInstallations -GameData $steamData -EpicManifestDirectory $epic -SteamRoots @($steam) -SkipRegistry -SkipKnownRoots);Assert-True ($x.Count -eq 1 -and $x[0].Platform -eq 'Steam') 'Explicit multi-install selection failed'
[IO.File]::WriteAllText((Join-Path $lib 'steamapps\appmanifest_4732690.acf'),'"AppState" { "appid" "4732690" "installdir" "..\\..\\escape" }')
$x=@(Get-EndfieldInstallations -EpicManifestDirectory $noEpic -SteamRoots @($steam) -SkipRegistry -SkipKnownRoots);Assert-True ($x.Count -eq 0) 'Steam traversal not refused'
$threw=$false;try{ConvertFrom-EndfieldValveKeyValues '"x" { "key" "a" "key" "b" }'|Out-Null}catch{$threw=$true};Assert-True $threw 'Duplicate VDF key not refused'

# New Epic launcher: the journal can contain a header, historical states, and a partial last line.
$journal = Join-Path $root 'installations.jsonl'
$v2 = Join-Path $root 'Custom Epic folder'
$v2Game = Join-Path $v2 'games\Arknights Endfield'
$v2Data = New-FakeGame $v2Game
[IO.File]::WriteAllBytes((Join-Path $v2 'Launcher.exe'),[byte[]]@())
$other = Join-Path $root 'ArknightsEndfieldTest'
$otherData = New-FakeGame $other
$opts = @{ EpicManifestDirectory=$noEpic; EpicInstallationsPath=$journal; SkipRegistry=$true; SkipKnownRoots=$true }
function New-EpicJournalLine([hashtable]$Changes = @{}) {
    $row = @{ installationId='test-a'; complete=$true; dir=$v2; platform='Windows'; artifactId='example'
        version='1.0.0'; launchExecutable='Launcher.exe'; writtenAt='2026-01-01T10:00:00Z' }
    foreach ($key in $Changes.Keys) { $row[$key] = $Changes[$key] }
    ConvertTo-Json -InputObject $row -Compress
}
$first = New-EpicJournalLine
$pending = New-EpicJournalLine @{complete=$false; writtenAt='2026-01-01T10:01:00Z'}
$done = New-EpicJournalLine @{writtenAt='2026-01-01T10:02:00Z'}
@('{"version":1,"entries":1}', $first, '{broken', $pending, $done, '{"dir":') | Set-Content -LiteralPath $journal
$x = @(Get-EndfieldInstallations @opts -DirectRoots @($v2))
Assert-True ($x.Count -eq 1 -and $x[0].Platform -eq 'Epic' -and $x[0].GameData -eq $v2Data -and
    $x[0].Manifest -eq $journal -and $x[0].OfficialLauncher -eq (Join-Path $v2 'Launcher.exe')) 'Epic journal discovery failed'
@($pending, $first) | Set-Content -LiteralPath $journal
$x = @(Get-EndfieldInstallations @opts -DirectRoots @($v2Game))
Assert-True ($x.Count -eq 0) 'Stale or direct evidence revived a pending Epic installation'
@($first,(New-EpicJournalLine @{complete=$false})) | Set-Content -LiteralPath $journal
$x = @(Get-EndfieldInstallations @opts)
Assert-True ($x.Count -eq 0) 'Last Epic state did not win a timestamp tie'
@($first,(New-EpicJournalLine @{dir=$other; writtenAt='2026-01-01T10:01:00Z'})) | Set-Content -LiteralPath $journal
$x = @(Get-EndfieldInstallations @opts)
Assert-True ($x.Count -eq 1 -and $x[0].GameData -eq $otherData) 'Moved Epic installation returned its previous path'
@($first,(New-EpicJournalLine @{installationId='test-b'; dir=($v2+'\')})) | Set-Content -LiteralPath $journal
$x = @(Get-EndfieldInstallations @opts)
Assert-True ($x.Count -eq 1 -and $x[0].GameData -eq $v2Data) 'Duplicate Epic entries were not merged'
@(
    New-EpicJournalLine @{installationId='wrong-title'; dir=$direct}
    New-EpicJournalLine @{installationId='array-dir'; dir=@($v2)}
    New-EpicJournalLine @{dir='.\ArknightsEndfieldTest'}
    New-EpicJournalLine @{installationId='traversal'; dir=($other+'\..\ArknightsEndfieldTest')}
    New-EpicJournalLine @{dir=42}
    New-EpicJournalLine @{installationId='wrong-bool'; complete='false'}
    New-EpicJournalLine @{writtenAt='bad'}
    New-EpicJournalLine @{installationId=''}
    New-EpicJournalLine @{installationId='bad-platform'; platform='Linux'}
    New-EpicJournalLine @{installationId='bad-game'; launchExecutable='OtherGame.exe'}
    New-EpicJournalLine @{installationId='bad-exe'; launchExecutable='..\Launcher.exe'}
    New-EpicJournalLine @{installationId='missing-files'; dir=(Join-Path $root 'ArknightsEndfieldBad')}
    'null'
    '[' + $first + ']'
) | Set-Content -LiteralPath $journal
$x = @(Get-EndfieldInstallations @opts)
Assert-True ($x.Count -eq 0) 'Invalid Epic record, path, title or platform accepted'
@($first,(New-EpicJournalLine @{complete='false'}),'{') | Set-Content -LiteralPath $journal
$x = @(Get-EndfieldInstallations @opts -GameData $v2Data)
Assert-True ($x.Count -eq 1 -and $x[0].Platform -eq 'Epic') 'Malformed entries hid an explicit Epic installation'
$opts.EpicManifestDirectory = $epic
@{DisplayName='Arknights: Endfield'; InstallLocation=$v2; bIsIncompleteInstall=$false} |
    ConvertTo-Json | Set-Content -LiteralPath (Join-Path $epic 'same.item')
$x = @(Get-EndfieldInstallations @opts)
Assert-True ($x.Count -eq 2 -and @($x | Where-Object GameData -eq $v2Data).Count -eq 1) 'Legacy and journal evidence failed to coexist'
$pending | Set-Content -LiteralPath $journal
$x = @(Get-EndfieldInstallations @opts)
Assert-True ($x.Count -eq 1 -and $x[0].GameData -eq $data) 'Stale .item revived an incomplete Epic install'
@{status='PASS';tests=17;fixture=$root;game_launches=0;game_writes=0}|ConvertTo-Json|Set-Content -LiteralPath (Join-Path $workspace 'state\tests\review\discovery_test_result.json')
Write-Output 'PASS: 17 synthetic discovery checks; no launcher/game executed.'
