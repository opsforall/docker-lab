#!/usr/bin/env bash
# Exécuté une seule fois, à la création du codespace
set -uo pipefail

case "$(uname -m)" in
  x86_64)  A_HADO=x86_64; A_DIVE=amd64 ;;
  aarch64) A_HADO=arm64;  A_DIVE=arm64 ;;
esac

# hadolint : linter de Dockerfile
echo "Installation de hadolint..."
sudo curl -fsSL -o /usr/local/bin/hadolint \
  "https://github.com/hadolint/hadolint/releases/latest/download/hadolint-Linux-${A_HADO}" \
  && sudo chmod +x /usr/local/bin/hadolint \
  || echo "hadolint non installé"

# dive : exploration des couches d'une image
echo "Installation de dive..."
DIVE_V=$(curl -fsSL https://api.github.com/repos/wagoodman/dive/releases/latest | grep -oP '"tag_name":\s*"v\K[^"]+')
if [ -n "${DIVE_V:-}" ]; then
  curl -fsSL "https://github.com/wagoodman/dive/releases/download/v${DIVE_V}/dive_${DIVE_V}_linux_${A_DIVE}.tar.gz" \
    | sudo tar -xz -C /usr/local/bin dive \
    || echo "dive non installé"
else
  echo "dive non installé"
fi

# trivy : scan de vulnérabilités des images
echo "Installation de trivy..."
curl -fsSL https://raw.githubusercontent.com/aquasecurity/trivy/main/contrib/install.sh \
  | sudo sh -s -- -b /usr/local/bin >/dev/null \
  || echo "trivy non installé"

# Autocomplétion et raccourcis
if ! grep -q '# --- docker-lab ---' ~/.bashrc; then
  cat >> ~/.bashrc <<'EOF'
# --- docker-lab ---
source <(docker completion bash) 2>/dev/null
alias d=docker
complete -F __start_docker d 2>/dev/null
alias dc='docker compose'
EOF
fi

# Vim réglé pour Dockerfile et YAML
cat > ~/.vimrc <<'EOF'
set expandtab
set tabstop=2
set shiftwidth=2
set number
syntax on
EOF

echo
echo "Outils installés :"
for t in docker hadolint dive trivy; do
  printf '  %-9s ' "$t"; command -v "$t" >/dev/null && echo OK || echo "absent"
done
