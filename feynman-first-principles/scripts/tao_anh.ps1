# Ve mot anh minh hoa bang agy (Nano Banana) va luu vao thu muc cua nguoi hoc.
#
# Cach dung:
#   powershell -File tao_anh.ps1 -TepMoTa <tep .txt UTF-8 chua mo ta anh> -TepAnh <duong dan .png can luu>
#
# Ma thoat: 0 = da luu anh, 2 = agy chay nhung khong tim thay anh, 3 = may khong co agy.
#
# Vi sao script tu chep file: cong cu ve cua agy luu anh vao kho rieng cua no
# (~\.gemini\antigravity-cli\brain). Neu de agy tu chep thi no phai chay lenh shell,
# viec nay can che do auto. Script chep ho de agy chi can ve.

param(
    [Parameter(Mandatory = $true)][string]$TepMoTa,
    [Parameter(Mandatory = $true)][string]$TepAnh,
    [int]$ThoiGianCho = 240
)

if (-not (Get-Command agy -ErrorAction SilentlyContinue)) {
    Write-Output "KHONG_CO_AGY: khong tim thay lenh agy tren may nay."
    exit 3
}
if (-not (Test-Path $TepMoTa)) {
    Write-Output "KHONG_CO_MO_TA: khong tim thay tep $TepMoTa"
    exit 2
}

# Dau nhay kep lam PowerShell 5.1 cat doi tham so khi goi agy, nen doi sang nhay don.
$moTa = (Get-Content -Raw -Encoding UTF8 $TepMoTa) -replace '"', "'"

$loiNhac = @"
Use your image generation tool (Nano Banana) to create exactly ONE image from the description below.
Do not run any shell command. Do not create, copy or convert any file yourself.
When the image has been generated, reply with only the absolute path of the generated image file.

$moTa
"@

$khoAnh = Join-Path $env:USERPROFILE '.gemini\antigravity-cli\brain'
$anh = $null
$cheDoDaDung = $null

# Thu che do it quyen truoc. Chi chuyen sang auto khi che do dau khong ra anh.
foreach ($cheDo in @('accept-edits', 'auto')) {
    $batDau = Get-Date
    $traLoi = agy -p $loiNhac --mode $cheDo --print-timeout "$($ThoiGianCho)s"
    Write-Output "[agy --mode $cheDo] $traLoi"

    # Uu tien duong dan ma agy tra loi: neu hai lan ve chay cung luc thi
    # "anh moi nhat trong kho" co the la anh cua lan ve kia.
    $khop = [regex]::Match(($traLoi | Out-String), '[A-Za-z]:\\[^\r\n"<>|*?]+?\.(jpe?g|png|webp)')
    if ($khop.Success -and (Test-Path -LiteralPath $khop.Value)) {
        $anh = Get-Item -LiteralPath $khop.Value
    }
    elseif (Test-Path $khoAnh) {
        $anh = Get-ChildItem $khoAnh -Recurse -File -Include *.jpg, *.jpeg, *.png, *.webp |
            Where-Object { $_.LastWriteTime -ge $batDau } |
            Sort-Object LastWriteTime -Descending |
            Select-Object -First 1
    }
    if ($anh) { $cheDoDaDung = $cheDo; break }
}

if (-not $anh) {
    Write-Output "KHONG_CO_ANH: agy da chay nhung khong co anh moi trong $khoAnh"
    exit 2
}

$thuMuc = Split-Path -Parent $TepAnh
if ($thuMuc -and -not (Test-Path $thuMuc)) {
    New-Item -ItemType Directory -Force $thuMuc | Out-Null
}

$duoiNguon = $anh.Extension.ToLower()
$duoiDich = [System.IO.Path]::GetExtension($TepAnh).ToLower()

if ($duoiDich -eq '.png' -and ($duoiNguon -eq '.jpg' -or $duoiNguon -eq '.jpeg')) {
    Add-Type -AssemblyName System.Drawing
    $hinh = [System.Drawing.Image]::FromFile($anh.FullName)
    try {
        $hinh.Save($TepAnh, [System.Drawing.Imaging.ImageFormat]::Png)
    }
    finally {
        $hinh.Dispose()
    }
}
else {
    # Dinh dang khac (vi du webp): giu nguyen duoi goc de khong lam hong tep.
    if ($duoiNguon -ne $duoiDich) {
        $TepAnh = [System.IO.Path]::ChangeExtension($TepAnh, $duoiNguon)
    }
    Copy-Item $anh.FullName $TepAnh -Force
}

Write-Output "DA_LUU: $TepAnh (che do agy: $cheDoDaDung)"
exit 0
