# Comparación de auditorías de seguridad con Lynis

## Objetivo

Comparar los resultados de la auditoría inicial y la auditoría final de Lynis en el servidor Ubuntu, con el propósito de identificar los avances obtenidos durante el proceso de configuración y fortalecimiento de la seguridad.

## Resultados generales

| Indicador | Auditoría inicial | Auditoría final |
|---|---:|---:|
| Índice de hardening | 57 | 59 |
| Advertencias | 2 | 1 |
| Sugerencias | 48 | 49 |
| Pruebas realizadas | No registrado | 261 |

El índice de hardening aumentó dos puntos, pasando de 57 a 59. También se redujo el número de advertencias de dos a una.

La cantidad de sugerencias aumentó de 48 a 49. Estas sugerencias corresponden a recomendaciones de Lynis que pueden requerir evaluaciones adicionales y no representan necesariamente fallos de seguridad.

## Cambios identificados

### Advertencia del firewall

En la auditoría inicial se reportó la advertencia FIRE-4512, relacionada con módulos de iptables cargados sin reglas activas.

En la auditoría final esta advertencia ya no aparece. Lynis identifica el componente de firewall como activo.

### Paquetes vulnerables

La advertencia PKGS-7392 aparece tanto en la auditoría inicial como en la final. Esto indica que todavía existen paquetes que Lynis identifica como vulnerables y que requieren revisión.

Se decidió aplazar una actualización masiva de paquetes debido a problemas de estabilidad observados en la máquina virtual durante las pruebas. Se registraron bloqueos del sistema y mensajes de CPU soft lockup, por lo que se priorizó conservar la estabilidad del servidor.

Esta advertencia queda como una actividad pendiente y no se considera resuelta.

## Controles y configuraciones implementados

Durante el fortalecimiento del servidor se implementaron y verificaron diferentes medidas:

- Configuración de usuarios, grupos y permisos de acceso.
- Uso de ACL y permisos SGID para controlar el acceso a directorios compartidos.
- Configuración de almacenamiento mediante LVM.
- Implementación de respaldos automáticos con servicios y temporizadores de systemd.
- Prueba de restauración de respaldos.
- Configuración de un servicio systemd con restricciones de recursos y medidas de aislamiento.
- Implementación de un contenedor Docker con restricciones de capacidades, memoria, procesos y escritura.
- Protección del acceso SSH mediante Fail2ban.
- Configuración de LimitCORE=0 para el servicio estado.

En la auditoría final se identificó que Fail2ban tiene sus jails habilitadas, el firewall aparece activo y el servicio estado obtiene una clasificación MEDIUM en el análisis de seguridad de systemd.

La configuración LimitCORE=0 se aplicó específicamente al servicio estado. Por lo tanto, no representa una configuración global de límites de core dumps para todo el sistema.

## Aspectos pendientes

La auditoría final presenta 49 sugerencias. Entre ellas se encuentran recomendaciones relacionadas con:

- Fortalecimiento adicional de la configuración SSH.
- Instalación de herramientas de auditoría e integridad de archivos.
- Revisión de parámetros del kernel.
- Configuración de registros y mecanismos de auditoría.
- Revisión y actualización de paquetes vulnerables.

Estas recomendaciones quedan documentadas para una revisión posterior, evaluando su necesidad y el impacto que podrían tener sobre la estabilidad y el funcionamiento del servidor.

## Conclusión

La comparación de las auditorías evidencia una mejora en el fortalecimiento de la seguridad del servidor Ubuntu. El índice de hardening pasó de 57 a 59 y las advertencias disminuyeron de dos a una.

Además de los resultados de Lynis, se implementaron controles de acceso, almacenamiento, respaldos, servicios, contenedores y protección SSH. Aunque todavía existen recomendaciones y una advertencia relacionada con paquetes vulnerables, estas quedaron identificadas y documentadas como tareas pendientes.

El resultado final refleja un avance en la configuración y protección del servidor, manteniendo como prioridad su estabilidad y funcionamiento.