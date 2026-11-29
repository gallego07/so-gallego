# Mi servidor en producción

**Implementación, administración y fortalecimiento de la seguridad de un servidor Ubuntu Linux.**

## 1. Descripción del proyecto

Este proyecto consiste en la implementación y configuración de un servidor basado en **Ubuntu Server 24.04.3 LTS**, desplegado en un entorno virtualizado mediante **Oracle VM VirtualBox**.

Su propósito es integrar conocimientos de administración de sistemas operativos, gestión de usuarios y permisos, almacenamiento, automatización de tareas, administración de servicios, contenerización y fortalecimiento de la seguridad.

Durante su desarrollo se implementaron diferentes mecanismos de administración y protección, acompañados de pruebas de funcionamiento, validaciones técnicas y auditorías de seguridad para evaluar el estado del servidor.

## 2. Arquitectura del proyecto

El proyecto se desarrolla sobre una infraestructura virtualizada, en la que Ubuntu Server funciona como sistema operativo principal para la administración de los servicios y recursos.

### 2.1. Entorno de ejecución

| Componente | Descripción |
|---|---|
| Sistema anfitrión | Windows 11 |
| Virtualización | Oracle VM VirtualBox |
| Sistema operativo del servidor | Ubuntu Server 24.04.3 LTS |
| Administración remota | SSH |
| Contenerización | Docker |

### 2.2. Componentes implementados

- **Administración de usuarios y permisos:** creación de usuarios, grupos, permisos SGID y listas de control de acceso (ACL).
- **Almacenamiento:** configuración de volúmenes lógicos mediante LVM.
- **Respaldos:** automatización de copias de seguridad mediante scripts y temporizadores de systemd.
- **Administración de servicios:** configuración de servicios para mantener procesos activos y controlar sus recursos.
- **Contenerización:** despliegue de un servidor HTTP en Python mediante Docker.
- **Seguridad:** protección del acceso SSH con Fail2ban y aplicación de restricciones de seguridad.
- **Auditoría:** evaluación del nivel de fortalecimiento del servidor mediante Lynis.

## 3. Estructura del repositorio

El repositorio está organizado en directorios que separan los scripts de administración, las configuraciones de servicios y la documentación técnica.

```text
so-gallego/
│
├── config/
│   ├── estado/
│   │   ├── Dockerfile
│   │   ├── estado.sh
│   │   └── servidor.py
│   │
│   ├── respaldos/
│   │   └── respaldo-proyecto.sh
│   │
│   └── systemd/
│       ├── estado.service
│       ├── respaldo-proyecto.service
│       └── respaldo-proyecto.timer
│
├── docs/
│   ├── fail2ban.md
│   ├── lynis-comparacion.md
│   ├── lynis-final.txt
│   ├── lynis-linea-base.txt
│   └── suid-todos.txt
│
├── scripts/
│   ├── contenedor.sh
│   └── usuarios.sh
│
└── README.md
```

### 3.1. Descripción de los directorios

| Directorio | Contenido |
|---|---|
| `config/` | Archivos de configuración de servicios, Docker y respaldos. |
| `config/estado/` | Archivos para ejecutar el servicio de estado mediante systemd y Docker. |
| `config/respaldos/` | Script para generar copias de seguridad. |
| `config/systemd/` | Unidades de servicios y temporizadores de systemd. |
| `docs/` | Documentación técnica y evidencias de seguridad. |
| `scripts/` | Scripts de administración y despliegue. |

## 4. Tecnologías y herramientas utilizadas

| Tecnología o herramienta | Uso en el proyecto |
|---|---|
| Ubuntu Server 24.04.3 LTS | Sistema operativo del servidor. |
| Oracle VM VirtualBox | Creación y administración de la máquina virtual. |
| SSH | Administración remota del servidor. |
| Bash | Desarrollo de scripts de administración y automatización. |
| Python 3.12 | Desarrollo del servidor HTTP de estado. |
| Docker | Construcción y ejecución de contenedores. |
| systemd | Administración de servicios y programación de tareas. |
| LVM | Administración flexible del almacenamiento mediante volúmenes lógicos. |
| ACL y permisos SGID | Control de acceso a directorios y archivos compartidos. |
| Fail2ban | Protección frente a intentos repetidos de autenticación SSH. |
| Lynis | Auditoría y evaluación de la seguridad del servidor. |
| Git y GitHub | Control de versiones y almacenamiento del código fuente. |

## 5. Implementaciones realizadas

### 5.1. Administración de usuarios y permisos

Se desarrolló un script de administración para crear usuarios y grupos, asignar permisos y establecer controles de acceso sobre los directorios compartidos.

Se implementaron:

- Creación de los grupos `desarrollo` y `operaciones`.
- Creación de los usuarios `ana` y `beto`.
- Asignación de usuarios a sus respectivos grupos.
- Configuración de permisos SGID para conservar el grupo propietario en los elementos creados dentro de los directorios compartidos.
- Implementación de listas de control de acceso (ACL) para establecer permisos específicos.
- Configuración de privilegios administrativos limitados para el usuario `beto`.
- Endurecimiento del acceso SSH mediante autenticación con llaves y desactivación de la autenticación por contraseña y del acceso directo de root.

Script principal: `scripts/usuarios.sh`.

### 5.2. Administración del almacenamiento

Se implementó almacenamiento mediante LVM (Logical Volume Manager), permitiendo administrar el espacio del servidor a través de volúmenes lógicos.

Esta configuración facilita la gestión del almacenamiento y permite realizar operaciones de administración sobre los volúmenes sin depender exclusivamente de particiones tradicionales.

### 5.3. Automatización de respaldos

Se desarrolló un mecanismo de copias de seguridad para el directorio del proyecto, utilizando Bash y herramientas de administración de Linux.

El proceso contempla:

- Creación de archivos comprimidos en formato `.tar.gz`.
- Conservación de ACL, atributos extendidos y propietarios numéricos.
- Ejecución automatizada mediante un servicio systemd.
- Programación diaria a las 02:00 mediante un temporizador systemd.
- Configuración de ejecución persistente para recuperar ejecuciones pendientes cuando el servidor estuvo apagado.

También se realizó una prueba de restauración de respaldos.

### 5.4. Administración y endurecimiento de servicios

Se configuró un servicio systemd denominado `estado`, ejecutado mediante una cuenta dedicada sin privilegios administrativos.

Se establecieron controles para:

- Reiniciar automáticamente el servicio cuando se detiene.
- Limitar el consumo de memoria a 128 MB.
- Limitar la cantidad de tareas a 20.
- Deshabilitar los volcados de memoria (*core dumps*) para este servicio.
- Aplicar restricciones de acceso al sistema de archivos y aislamiento de recursos.

Estas restricciones corresponden específicamente al servicio `estado`.

### 5.5. Implementación de Docker

Se desarrolló un contenedor que ejecuta un servidor HTTP mediante Python 3.12.

El contenedor incorpora medidas de seguridad:

- Ejecución con usuario sin privilegios.
- Eliminación de capacidades de Linux.
- Sistema de archivos de solo lectura.
- Límite de memoria de 128 MB.
- Límite de 20 procesos.
- Restricción de escalamiento de privilegios.
- Publicación del puerto 8081 únicamente en la interfaz local del servidor.

El servicio responde a solicitudes HTTP mediante un mensaje de confirmación de funcionamiento.

### 5.6. Protección del acceso SSH con Fail2ban

Se instaló y configuró Fail2ban para detectar intentos repetidos de autenticación fallida en el servicio SSH.

Se verificó la cárcel `sshd` con los siguientes parámetros:

- Máximo de 5 intentos fallidos.
- Ventana de detección de 10 minutos.
- Tiempo de bloqueo de 10 minutos.

La configuración fue validada mediante `fail2ban-client -t`.

### 5.7. Auditoría de seguridad con Lynis

Se realizaron auditorías de seguridad al servidor Ubuntu para identificar posibles debilidades y evaluar los cambios implementados.

Se conservaron los resultados de las auditorías inicial y final, junto con un documento comparativo que registra los avances, las advertencias y las recomendaciones pendientes.

## 6. Resultados y verificaciones

Durante el desarrollo del proyecto se realizaron pruebas de funcionamiento y validaciones técnicas para comprobar las configuraciones implementadas.

### 6.1. Administración de usuarios y permisos

Se verificó la existencia de los usuarios y grupos configurados, así como su pertenencia a los grupos correspondientes.

También se comprobaron los permisos SGID, las listas de control de acceso (ACL), las ACL predeterminadas y los privilegios administrativos limitados del usuario `beto`.

La configuración efectiva de SSH confirmó los siguientes parámetros:

| Parámetro | Valor verificado |
|---|---|
| `permitrootlogin` | `no` |
| `passwordauthentication` | `no` |
| `kbdinteractiveauthentication` | `no` |

Estos resultados confirman que el acceso directo de root y los métodos de autenticación por contraseña e interactiva están deshabilitados.

### 6.2. Servicios y automatización

Se implementaron servicios y temporizadores de systemd para administrar el servicio de estado y automatizar los respaldos del proyecto.

Se verificó que:

- El servicio `estado.service` se encontraba activo.
- El temporizador `respaldo-proyecto.timer` estaba habilitado y activo.
- El servicio de respaldo finalizó correctamente, con resultado `success` y código de salida `0`.
- Se generaron archivos de respaldo en el volumen destinado a esta función.

También se realizó una prueba de restauración de una copia de seguridad, recuperando los archivos del proyecto en una ubicación temporal y comprobando su contenido.

### 6.3. Contenerización

Se implementó un servidor HTTP en Python dentro de un contenedor Docker, con restricciones de recursos y privilegios.

Se comprobó que el contenedor `estadoc` permanecía en ejecución y que el servicio respondía correctamente a las solicitudes HTTP.

La prueba realizada mediante `curl` devolvió:

```text
HTTP/1.0 200 OK

El servicio estado en Docker esta funcionando correctamente
```

El puerto 8081 se encuentra publicado únicamente mediante la interfaz local del servidor (`127.0.0.1`).

### 6.4. Protección SSH con Fail2ban

Se comprobó el funcionamiento de la configuración de Fail2ban y la activación de la cárcel `sshd`.

La consulta de estado permitió verificar que la protección se encontraba activa, con los siguientes resultados durante la comprobación:

- Intentos fallidos actuales: 0.
- Intentos fallidos acumulados: 0.
- Direcciones IP bloqueadas actualmente: 0.
- Direcciones IP bloqueadas acumuladas: 0.

Estos resultados corresponden al estado observado durante la verificación y no representan una prueba de bloqueo mediante intentos de acceso deliberadamente fallidos.

### 6.5. Comparación de auditorías Lynis

Los resultados de las auditorías permitieron identificar cambios en el nivel de fortalecimiento de seguridad del servidor.

| Indicador | Auditoría inicial | Auditoría final |
|---|---:|---:|
| Hardening Index | 57 | 59 |
| Advertencias | 2 | 1 |
| Sugerencias | 48 | 49 |
| Pruebas realizadas | No registrado | 261 |

Los resultados muestran una mejora de dos puntos en el índice de fortalecimiento y una reducción de las advertencias detectadas.

La auditoría final también permitió identificar recomendaciones que todavía requieren atención, por lo que el resultado no representa la eliminación total de los riesgos de seguridad.

### 6.6. Verificación posterior al reinicio del servidor

Después de reiniciar la máquina virtual, se realizaron comprobaciones adicionales para verificar la continuidad de los servicios y configuraciones implementadas.

Se confirmó que:

- El sistema Ubuntu inició correctamente.
- El volumen lógico de respaldos continuó montado en `/srv/respaldos`.
- El servicio `estado.service` permaneció activo.
- El contenedor Docker `estadoc` volvió a estar en ejecución.
- El servidor HTTP respondió correctamente con el código `200 OK`.
- Fail2ban permaneció activo y la cárcel `sshd` continuó disponible.
- La configuración efectiva de SSH mantuvo deshabilitados el acceso directo de root y la autenticación por contraseña e interactiva.

Estas comprobaciones permitieron verificar la continuidad de los componentes principales del servidor después del reinicio.

## 7. Limitaciones y tareas pendientes

Durante las auditorías y pruebas realizadas se identificaron algunos aspectos que requieren seguimiento y que no fueron modificados durante el desarrollo del proyecto.

### 7.1. Paquetes con actualizaciones de seguridad pendientes

La auditoría final de Lynis mantuvo la advertencia `PKGS-7392`, relacionada con paquetes que presentan actualizaciones de seguridad pendientes.

Se decidió no realizar una actualización masiva del sistema durante esta etapa, debido a los bloqueos y mensajes de error relacionados con la estabilidad de la máquina virtual.

Por esta razón, se deja registrada esta situación como una tarea pendiente de mantenimiento.

### 7.2. Recomendaciones de Lynis

La auditoría final registró 49 sugerencias de fortalecimiento.

Estas recomendaciones requieren revisión individual para determinar su pertinencia y aplicar únicamente los cambios compatibles con los servicios y necesidades del servidor.

### 7.3. Continuidad del fortalecimiento

Aunque se implementaron controles de acceso, restricciones de servicios, protección SSH y auditorías de seguridad, el fortalecimiento de un servidor es un proceso continuo.

Se recomienda mantener actualizados los paquetes, revisar periódicamente los registros, comprobar los respaldos y ejecutar nuevas auditorías de seguridad.

## 8. Requisitos e instalación

### 8.1. Requisitos del entorno

Para desarrollar y administrar el proyecto se utilizaron las siguientes herramientas:

- Windows 11 como sistema anfitrión.
- Oracle VM VirtualBox.
- Máquina virtual con Ubuntu Server 24.04.3 LTS.
- Acceso administrativo mediante una cuenta con privilegios `sudo`.
- Conexión SSH para la administración remota.
- Git para el control de versiones.
- Docker para la ejecución de contenedores.

### 8.2. Obtener el proyecto

Clonar el repositorio desde GitHub:

```bash
git clone https://github.com/gallego07/so-gallego.git
cd so-gallego
```

### 8.3. Organización de la implementación

Los scripts y archivos de configuración se encuentran separados según su función:

- `scripts/usuarios.sh`: administración de usuarios, grupos, permisos y configuración SSH.
- `scripts/contenedor.sh`: construcción y ejecución del contenedor Docker.
- `config/respaldos/respaldo-proyecto.sh`: generación de copias de seguridad.
- `config/systemd/`: archivos de configuración de los servicios y temporizadores de systemd.
- `config/estado/`: archivos necesarios para el servicio de estado y el servidor HTTP.
- `docs/`: documentación técnica y resultados de las auditorías.

### 8.4. Consideraciones de ejecución

Los scripts requieren permisos y dependencias específicas para su funcionamiento.

Antes de ejecutar `scripts/usuarios.sh`, se debe configurar y comprobar el acceso SSH mediante llaves públicas. El script desactiva la autenticación SSH mediante contraseña, por lo que una configuración incorrecta de las llaves podría impedir el acceso remoto.

La ejecución de los scripts de despliegue y la instalación de servicios deben realizarse con los privilegios correspondientes y después de revisar su contenido y las rutas utilizadas.

Los archivos de configuración incluidos en el repositorio sirven como referencia para reproducir la implementación en un entorno Ubuntu compatible.

## 9. Conclusiones

El desarrollo de este proyecto permitió integrar conocimientos de administración de sistemas operativos mediante la implementación de un servidor Ubuntu Linux en un entorno virtualizado.

Se trabajó con herramientas y tecnologías como Bash, SSH, Docker, systemd, LVM, ACL, Fail2ban y Lynis, abordando tareas de administración, automatización, almacenamiento y fortalecimiento de la seguridad.

Las pruebas realizadas permitieron verificar las configuraciones implementadas, comprobar el funcionamiento de los servicios y la restauración de respaldos, e identificar aspectos que requieren mantenimiento y seguimiento.

Como resultado, se obtuvo un entorno de servidor con diferentes servicios y mecanismos de protección, acompañado de documentación técnica que registra su implementación, funcionamiento y evaluación.