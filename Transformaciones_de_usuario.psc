Algoritmo Transformaciones_de_usuario
	// Declaramos las variables
	nombre_usuario=""
	nombre_mayus=""
	icono_perfil=""
	tamaño_cadena=0
	nombre_nimus=""
	
	// Pedimos el nombre de usuario
	Escribir "ingrese su nombre"
	Leer nombre_usuario

	// Transformamos el nombre a mayúsculas para estandarizar el diseño
	nombre_mayus=mayusculas(nombre_usuario)	
	Escribir "BIENVENIDO/A: ", nombre_mayus
	
	// Extraemos las dos primeras letras para usarlas como icono de perfil
	icono_perfil=subcadena(nombre_usuario,0,2)
	Escribir  icono_perfil
	
	// Calculamos la longitud total del nombre
	tamaño_cadena=Longitud(nombre_mayus)
	Escribir "Cantidad de letras: "  tamaño_cadena
	
	// transformamos el nombre a minuscula para estandarizar el diseño
	nombre_nimus=Minusculas(nombre_usuario)
	Escribir "BIENVENIDO/A: " nombre_nimus
	
FinAlgoritmo