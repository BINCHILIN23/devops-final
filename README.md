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


