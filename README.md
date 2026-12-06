# FAC - Instalador Oficial On-Premise

Repositorio publico contendo apenas os scripts de instalacao do **Projeto FAC** (o codigo-fonte da aplicacao permanece privado).

## Instalacao em 1 Comando

### Windows (PowerShell)
```powershell
$env:FAC_TOKEN="CHAVE_FORNECIDA_PELO_SUPORTE"; irm https://raw.githubusercontent.com/Le0odev/fac-installer/main/install.ps1 | iex
```

### Linux (Bash)
```bash
FAC_TOKEN="CHAVE_FORNECIDA_PELO_SUPORTE" curl -fsSL https://raw.githubusercontent.com/Le0odev/fac-installer/main/install.sh | bash
```

## Download Manual do Pacote
- **Windows (.zip):** https://github.com/Le0odev/fac-installer/releases/latest/download/fac-deploy.zip
- **Linux (.tar.gz):** https://github.com/Le0odev/fac-installer/releases/latest/download/fac-deploy.tar.gz
