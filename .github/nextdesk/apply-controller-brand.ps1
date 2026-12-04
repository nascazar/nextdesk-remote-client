$ErrorActionPreference = 'Stop'
# Called after the existing client branding. Keep the receiving client unchanged.
function Replace-Controller([string]$Path, [string]$Old, [string]$New) {
    $text = (Get-Content -LiteralPath $Path -Raw).Replace("`r`n", "`n")
    if (-not $text.Contains($Old)) { throw "Controller expected text not found in $Path" }
    Set-Content -LiteralPath $Path -Value $text.Replace($Old, $New) -NoNewline -Encoding utf8
}
Replace-Controller 'libs/hbb_common/src/config.rs' 'RwLock::new("NextDeskRemote".to_owned())' 'RwLock::new("NextcomRemoteController".to_owned())'
Replace-Controller 'libs/hbb_common/src/config.rs' 'pub static ref HARD_SETTINGS: RwLock<HashMap<String, String>> = Default::default();' @'
pub static ref HARD_SETTINGS: RwLock<HashMap<String, String>> = RwLock::new(HashMap::from([
        ("conn-type".to_owned(), "outgoing".to_owned()),
        ("disable-settings".to_owned(), "Y".to_owned()),
        ("disable-account".to_owned(), "Y".to_owned()),
        ("disable-ab".to_owned(), "Y".to_owned()),
        ("disable-installation".to_owned(), "Y".to_owned()),
    ]));
'@
Replace-Controller 'libs/hbb_common/src/config.rs' '("incoming-only".to_owned(), "Y".to_owned()),' ''
Replace-Controller 'libs/hbb_common/src/config.rs' 'pub static ref DEFAULT_LOCAL_SETTINGS: RwLock<HashMap<String, String>> = Default::default();' @'
pub static ref DEFAULT_LOCAL_SETTINGS: RwLock<HashMap<String, String>> = RwLock::new(HashMap::from([
        ("lang".to_owned(), "es".to_owned()),
        ("disable-discovery-panel".to_owned(), "Y".to_owned()),
    ]));
'@
# The receiving client has a forced incoming-only UI. The controller must use
# the native role checks, which also prevent accepting incoming sessions.
Replace-Controller 'src/flutter_ffi.rs' "pub fn is_incoming_only() -> SyncReturn<bool> {`n    SyncReturn(true)`n}" "pub fn is_incoming_only() -> SyncReturn<bool> {`n    SyncReturn(config::is_incoming_only())`n}"
foreach ($file in @('Cargo.toml','libs/portable/Cargo.toml','flutter/windows/runner/Runner.rc')) {
    Replace-Controller $file 'NextDesk Remote' 'Nextcom Remote Controlador'
}
Replace-Controller 'flutter/windows/runner/main.cpp' 'L"NextDeskRemote"' 'L"NextcomRemoteController"'
Replace-Controller 'libs/portable/src/main.rs' 'const APP_PREFIX: &str = "rustdesk";' 'const APP_PREFIX: &str = "nextcom-remote-controller";'
Replace-Controller 'libs/portable/src/main.rs' 'RuntimeBroker_rustdesk.exe' 'RuntimeBroker_nextcom_controller.exe'
# Product 1.0.0 must not advertise RustDesk protocol 1.0.0: receiving clients
# select legacy display/keyboard behavior from this field. Preserve the engine
# protocol used by our installed 1.6.4 clients while versioning the product separately.
Replace-Controller 'src/client.rs' 'version: crate::VERSION.to_owned(),' 'version: "1.6.4".to_owned(),'
Replace-Controller 'src/client.rs' 'version: crate::VERSION.to_string(),' 'version: "1.6.4".to_string(),'
# Independent release series; do not bump or replace the customer client.
foreach ($file in @('Cargo.toml','libs/portable/Cargo.toml')) {
    Replace-Controller $file 'version = "1.6.4"' 'version = "1.0.0"'
}
Replace-Controller 'flutter/pubspec.yaml' 'version: 1.6.4' 'version: 1.0.0'
$lock = Get-Content Cargo.lock -Raw
foreach ($name in @('rustdesk','rustdesk-portable-packer')) {
    $pattern = '(?m)(name = "' + $name + '"\r?\nversion = ")1\.6\.4(")'
    if (-not [regex]::IsMatch($lock,$pattern)) { throw "Controller lock version missing: $name" }
    $lock = [regex]::Replace($lock,$pattern,'${1}1.0.0${2}')
}
Set-Content Cargo.lock -Value $lock -NoNewline -Encoding utf8
Write-Host 'Nextcom Remote Controller 1.0.0: outgoing-only, independent identity and extraction folder.'
