#!/usr/bin/env bash
set -euo pipefail

# Uso: curl -fsSL https://get.seudominio.com/install.sh | bash
RELEASE_REPO="${FAC_RELEASE_REPO:-Le0odev/fac-installer}"
INSTALL_DIR="${FAC_INSTALL_DIR:-/opt/fac}"
VERSION="${FAC_VERSION:-latest}"

echo "=================================================================="
echo "   FAC — Baixando pacote oficial de implantacao..."
echo "=================================================================="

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
