#!/usr/bin/env bash
set -euo pipefail

# Uso: FAC_TOKEN="SEU_TOKEN" curl -fsSL https://raw.githubusercontent.com/Le0odev/fac-installer/main/install.sh | bash
RELEASE_REPO="${FAC_RELEASE_REPO:-Le0odev/fac-installer}"
INSTALL_DIR="${FAC_INSTALL_DIR:-/opt/fac}"
VERSION="${FAC_VERSION:-latest}"
GHCR_USER="${FAC_USER:-Le0odev}"

echo "=================================================================="
echo "   FAC - Baixando pacote oficial de implantacao..."
echo "=================================================================="

if [ -n "${FAC_TOKEN:-}" ]; then
  echo "[Auth] Autenticando automaticamente no Registry (ghcr.io)..."
  echo "${FAC_TOKEN}" | docker login ghcr.io -u "${GHCR_USER}" --password-stdin >/dev/null 2>&1 && \
    echo "  [OK] Autenticacao concluida."
fi

mkdir -p "${INSTALL_DIR}"

if [ "${VERSION}" = "latest" ]; then
  TAR_URL="https://github.com/${RELEASE_REPO}/releases/latest/download/fac-deploy.tar.gz"
else
  TAR_URL="https://github.com/${RELEASE_REPO}/releases/download/v${VERSION#v}/fac-deploy.tar.gz"
fi

echo "Baixando de ${TAR_URL} ..."
curl -fsSL "${TAR_URL}" | tar -xz -C "${INSTALL_DIR}"
chmod +x "${INSTALL_DIR}/scripts/"*.sh

exec bash "${INSTALL_DIR}/scripts/instalar.sh"
