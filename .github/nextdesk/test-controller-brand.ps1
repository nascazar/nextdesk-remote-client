$ErrorActionPreference = 'Stop'
function Assert-Controller([string]$Path, [string]$Text) {
    if (-not (Get-Content -LiteralPath $Path -Raw).Contains($Text)) { throw "Controller contract failed: $Path / $Text" }
}
Assert-Controller 'libs/hbb_common/src/config.rs' 'RwLock::new("NextcomRemoteController".to_owned())'
Assert-Controller 'libs/hbb_common/src/config.rs' '("conn-type".to_owned(), "outgoing".to_owned())'
Assert-Controller 'libs/hbb_common/src/config.rs' '("disable-account".to_owned(), "Y".to_owned())'
Assert-Controller 'libs/hbb_common/src/config.rs' 'pub const RENDEZVOUS_SERVERS: &[&str] = &["164.68.96.241"];'
Assert-Controller 'src/flutter_ffi.rs' 'SyncReturn(config::is_incoming_only())'
Assert-Controller 'libs/portable/src/main.rs' 'const APP_PREFIX: &str = "nextcom-remote-controller";'
Assert-Controller 'Cargo.toml' 'ProductName = "Nextcom Remote Controlador"'
Assert-Controller 'flutter/windows/runner/main.cpp' 'L"NextcomRemoteController"'
Assert-Controller 'flutter/lib/desktop/pages/desktop_home_page.dart' 'NextcomControllerPanel'
Assert-Controller 'src/client.rs' 'version: "1.6.4".to_owned(),'
Assert-Controller 'src/client.rs' 'version: "1.6.4".to_string(),'
if ((Get-Content 'libs/hbb_common/src/config.rs' -Raw).Contains('("incoming-only".to_owned(), "Y".to_owned())')) { throw 'Controller still contains incoming-only preset' }
Write-Host 'Controller product, server, native outgoing role and independent storage contract passed.'
