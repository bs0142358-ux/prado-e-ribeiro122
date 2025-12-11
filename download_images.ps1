# Script para baixar arquivos do Google Drive
$files = @{
    'dna-video.mp4' = '1HymXxsZfqqx7M1lH-ZzYZgiEM3kiClob'
    'foto-depoimentos.jpg' = '19AfyUQd3pyOVbENO3fGr8l1v0VTcKNUo'
    'foto-jornada.jpg' = '1hzT69L1g12Cemfs-ziiG-35vf6fIUirw'
    'foto-minicurso.jpg' = '1ZV8dPw0Up53NGOpYMJfbYNBfVuDT8c2Y'
    'foto-notícia.jpg' = '1Tqjdrgb0Xf2xHZ3efnPl2K4q4qpd6b4f'
    'logo-footer.png' = '1OfM9XtQ-wL8ROttte0XSbgp6vtQnA6p6'
    'ong-logo.jpg' = '1BXb2iH1qWCqpyFRiYwGt0MVyQ7oIKqYo'
}

$basePath = Join-Path (Get-Location) "images"
if (-not (Test-Path $basePath)) {
    New-Item -ItemType Directory -Path $basePath | Out-Null
}

foreach ($file in $files.GetEnumerator()) {
    $fileId = $file.Value
    $fileName = $file.Key
    $outPath = Join-Path $basePath $fileName
    
    $url = "https://drive.google.com/uc?export=download&id=$fileId&confirm=t"
    
    Write-Host "Baixando $fileName..."
    
    try {
        Invoke-WebRequest -Uri $url -OutFile $outPath -UseBasicParsing
        if (Test-Path $outPath) {
            $size = (Get-Item $outPath).Length
            Write-Host "✓ $fileName ($([math]::Round($size / 1MB, 2)) MB) baixado com sucesso"
        } else {
            Write-Host "✗ Erro ao baixar $fileName"
        }
    } catch {
        Write-Host "✗ Erro ao baixar $fileName : $_"
    }
}

Write-Host "`nDownload concluído!"
