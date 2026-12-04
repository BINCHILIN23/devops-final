Estudiante: Rafael Ayola Sanchez
Universidad Tecnológica de Pereira – Tecnología en Desarrollo de Software

API REST de tareas construida en Python (Flask + Gunicorn) con base de datos PostgreSQL,
desplegada con Docker Compose en el servidor de clase `178.128.14.98`.

🔗 API en funcionamiento: http://178.128.14.98:8002/health



FASE 1: Conexión al servidor y navegación
el proyecto quedo en el /home/estudiante02/devops-final y los comandos usados fueron:
  -ssh estudiante02@178.128.14.98(me conecte al servidor por medio del ssh)
  -cd ~/estudiante02(se accede a la carpeta de estudiantes)


FASE 2: Variables de entorno, permisos, clonacion y configuracion
  -git clone https://github.com/TU_USUARIO/devops-final.git(se clona el repo)
  -cd devops-final(e ingresamos al repo )
  -cp .env.example .env (Copia la plantilla de configuración y crea tu archivo .env)
  -nano .env (esto Abre el archivo para editar las variables de entorno)
  -chmod 600 .env (esto lo q hace es Permitir que solamente el yo lea y escriba el archivo)
  -git status 	(Muestra los cambios que tiene Git pendientes)

FASE 3:  Docker configuracion y despliegue
en esta fase se revisaron si habian contenedores existentes con estos comandos:
  -docker ps -a                                 # Ver contenedores del servidor
  -docker ps -a --filter "name=est02"           # Filtrar solo mis contenedores

1. Configuración de Docker Compose:
   creación del archivo docker-compose.yml para administrar los dos servicios del proyecto.
3. Servicio PostgreSQL (db):
  - Configuración de la imagen PostgreSQL.
  - Nombre del contenedor est02_db.
  - Creación de un volumen persistente estudiante02_db_data.
  - Configuración de variables de entorno.
  - Sin publicar el puerto PostgreSQL al exterior.
Servicio API (api):
  - Construcción de la imagen utilizando el Dockerfile del repositorio.
  - Nombre del contenedor est02_api.
  - Publicación del puerto 8002:5000.
  - Configuración de las variables de entorno mediante .env.
  - Dependencia del servicio PostgreSQL mediante depends_on y healthcheck.
4. Aislamiento de Docker:
  configuración del nombre del proyecto estudiante02 para evitar conflictos con los contenedores, redes y volúmenes de otros estudiantes.
5. Persistencia de datos:
  utilización de volúmenes para conservar las tareas almacenadas en PostgreSQL.
6. Pruebas de funcionamiento:
  comprobación de la creación y consulta de tareas mediante solicitudes HTTP con curl.

comandos usados:
-nano docker-compose.yml
-docker compose config         
-docker compose up -d --build
-docker compose ps
-docker compose ls           
-docker volume ls | grep estudianteXX
-curl http://localhost:80XX/health
-curl -X POST http://localhost:80XX/tareas -H "Content-Type: application/json" -d '{"titulo":"Primera tarea"}'
-curl http://localhost:80XX/tareas

FASE 4 y 5: Script de seguridad y monitoreo
git pull --rebase origin main        # Traer seguridad.sh creado en GitHub
ls -l seguridad.sh
chmod +x seguridad.sh                # Dar permiso de ejecución
git add seguridad.sh
git commit -m "Da permisos de ejecución a seguridad.sh"
git push origin main
./seguridad.sh escanear              # Ejecutar los análisis de seguridad
ls -lh reportes/
./seguridad.sh monitorear            # Ejecutar el monitoreo
cat monitoreo.log
git add -f reportes/ monitoreo.log   # Forzar subida (están en .gitignore)
git commit -m "Agrega reportes de seguridad y log de monitoreo"
git push origin main
git log --oneline --graph            # Ver historial de commits


