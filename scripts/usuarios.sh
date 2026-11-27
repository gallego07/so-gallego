#!/usr/bin/env bash
# usuarios.sh — grupos, usuarios, carpeta del equipo, sudo mínimo y SSH solo con llaves
# Uso: sudo ./scripts/usuarios.sh
# Requisito: su llave pública ya está en ~/.ssh/authorized_keys, porque al final
# se desactivan las contraseñas de SSH.
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Ejecute con sudo"; exit 1
fi

# 1. Grupos (solo si no existen)
getent group desarrollo  >/dev/null || groupadd desarrollo
getent group operaciones >/dev/null || groupadd operaciones

# 2. Usuarios sin contraseña: nadie entra con clave
id ana  >/dev/null 2>&1 || adduser --disabled-password --gecos "" ana
id beto >/dev/null 2>&1 || adduser --disabled-password --gecos "" beto
usermod -aG desarrollo ana
usermod -aG operaciones beto


# 3. Carpetas del equipo: SGID + ACL
apt-get install -y acl rsync

# Carpeta principal del proyecto
mkdir -p /srv/proyecto
chown root:desarrollo /srv/proyecto
chmod 2770 /srv/proyecto
setfacl -m u:ana:rwx,g:operaciones:--x /srv/proyecto

# Carpeta de código
mkdir -p /srv/proyecto/codigo
chown root:desarrollo /srv/proyecto/codigo
chmod 2770 /srv/proyecto/codigo
setfacl -m g:operaciones:r-x /srv/proyecto/codigo

# ACL predeterminadas para archivos y subcarpetas nuevos
setfacl -d -m g:desarrollo:rwx,g:operaciones:r-x /srv/proyecto/codigo


# 4. sudo mínimo de beto: solo reiniciar ssh, sin contraseña (no tiene)
tmp=$(mktemp)
echo 'beto ALL=(root) NOPASSWD: /usr/bin/systemctl restart ssh' > "$tmp"
visudo -cf "$tmp"
install -m 440 "$tmp" /etc/sudoers.d/beto
rm -f "$tmp"

# 5. SSH solo con llaves y sin root
printf 'PasswordAuthentication no\nKbdInteractiveAuthentication no\nPermitRootLogin no\n' \
  > /etc/ssh/sshd_config.d/10-endurecimiento.conf
if ! sshd -t; then
  rm -f /etc/ssh/sshd_config.d/10-endurecimiento.conf
  echo "Sintaxis de SSH inválida: se deshizo el cambio"; exit 1
fi
systemctl restart ssh
echo "usuarios.sh listo"