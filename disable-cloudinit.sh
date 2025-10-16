#!/bin/bash
# =============================================
# Script para desativar completamente o Cloud-Init
# Compatível com Debian, Ubuntu e derivados
# =============================================

echo "🔧 Desativando serviços Cloud-Init..."

# Faz backup das configs (por segurança)
mkdir -p /root/backup-cloudinit
cp -a /etc/cloud /root/backup-cloudinit/ 2>/dev/null
cp -a /var/lib/cloud /root/backup-cloudinit/ 2>/dev/null

# Para o serviço se estiver rodando
systemctl stop cloud-init 2>/dev/null

# Desabilita e mascara todas as fases do Cloud-Init
for svc in cloud-init cloud-init-local cloud-config cloud-final; do
    systemctl disable $svc 2>/dev/null
    systemctl mask $svc 2>/dev/null
done

# Cria o arquivo que impede o Cloud-Init de rodar novamente
mkdir -p /etc/cloud
touch /etc/cloud/cloud-init.disabled

# Limpa dados antigos do Cloud-Init
rm -rf /var/lib/cloud
rm -rf /var/log/cloud-init.log /var/log/cloud-init-output.log

echo "✅ Cloud-Init desativado completamente."
echo "ℹ️  Se quiser reativar, remova o arquivo /etc/cloud/cloud-init.disabled e desmascare os serviços:"
echo "    systemctl unmask cloud-init cloud-init-local cloud-config cloud-final"
