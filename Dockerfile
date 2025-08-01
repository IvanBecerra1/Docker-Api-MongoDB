#SIEMPRE SE NECESITA UNA IMAGEN DONDE SE BASARA NUESTRO CONTENEDOR
FROM node:18

#Ruta dentro del mismo contenedor (en linux)
#Codigo fuente que va correr docker
RUN mkdir -p /home/app 

#De donde sacara el codigo fuente
# COPY <ruta proyecto> <ruta donde se copiara(DEBE COINCIDIR CON "RUN")>
COPY . /home/app 

#EXPONER UN PUERTO PARA QUE OTRO CONTENEDORES SE CONECTEN
EXPOSE 3000

#COMANDO PARA QUE SE EJECUTE
#CMD <COMANDO> <ARGUMENTO>
CMD ["node", "/home/app/index.js"]