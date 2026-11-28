# Protección SSH con Fail2ban

## Objetivo
Implementar una protección contra intentos repetidos de autenticación fallida en el acceso SSH del servidor Ubuntu.

## Instalación
Se instaló Fail2ban versión 1.0.2-3ubuntu0.1 mediante APT.

Se instalaron cuatro paquetes nuevos:
- fail2ban
- python3-pyasyncore
- python3-pyinotify
- whois

La instalación no actualizó ni eliminó paquetes existentes.

## Configuración SSH

Se verificó la cárcel (jail) sshd.

| Parámetro | Valor | Descripción |
|---|---:|---|
| maxretry | 5 | Intentos fallidos permitidos |
| findtime | 600 segundos | Ventana de detección de 10 minutos |
| bantime | 600 segundos | Bloqueo durante 10 minutos |

## Verificaciones realizadas

- Servicio Fail2ban: active.
- Cárcel sshd: activa.
- Intentos fallidos actuales: 0.
- Direcciones IP bloqueadas actualmente: 0.
- Validación de configuración: correcta.

Comando de validación:

```bash
sudo fail2ban-client -t
```

Resultado: OK: configuration test is successful.

## Justificación técnica

Fail2ban permite detectar intentos repetidos de autenticación fallida y aplicar bloqueos temporales a las direcciones IP involucradas.

Se conservaron los valores predeterminados de 5 intentos, 10 minutos de observación y 10 minutos de bloqueo para mantener una configuración funcional sin aumentar innecesariamente el riesgo de bloquear el acceso administrativo.

No se realizaron pruebas de fuerza bruta ni intentos fallidos artificiales para evitar afectar la conexión SSH.

## Conclusión

Se implementó y verificó Fail2ban como medida de protección adicional para el servicio SSH del servidor.
