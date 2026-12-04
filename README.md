FASE 1:
el proyecto quedo en el /home/estudiante02/devops-final y los comandos usados fueron:
ssh estudiante02@178.128.14.98(me conecte al servidor por medio del ssh)
cd ~/estudiante02(se accede a la carpeta de estudiantes)
git clone https://github.com/TU_USUARIO/devops-final.git(se clona el repo)
cd devops-final(e ingresamos al repo )

FASE 2:
cp .env.example .env(Copia la plantilla de configuración y crea tu archivo .env)
nano .env(esto Abre el archivo para editar las variables de entorno)
chmod 600 .env(esto lo q hace es Permitir que solamente el yo lea y escriba el archivo)
git status 	(Muestra los cambios que tiene Git pendientes)

FASE 3:  Docker configuracion y despliegue
1. Configuración de Docker Compose: creación del archivo docker-compose.yml para administrar los dos servicios del proyecto.
2. Servicio PostgreSQL (db):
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
4. Aislamiento de Docker: configuración del nombre del proyecto estudiante02 para evitar conflictos con los contenedores, redes y volúmenes de otros estudiantes.
5. Persistencia de datos: utilización de volúmenes para conservar las tareas almacenadas en PostgreSQL.
6. Pruebas de funcionamiento: comprobación de la creación y consulta de tareas mediante solicitudes HTTP con curl.

comandos usados:
nano docker-compose.yml
docker compose config         
docker compose up -d --build
docker compose ps
docker compose ls           
docker volume ls | grep estudianteXX
curl http://localhost:80XX/health
curl -X POST http://localhost:80XX/tareas -H "Content-Type: application/json" -d '{"titulo":"Primera tarea"}'
curl http://localhost:80XX/tareas


