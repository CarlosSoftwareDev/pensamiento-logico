Algoritmo conversor_de_monedas
	
	monto_usuario <- 0
	moneda_seleccionada <- 0
	
	Dimensionar MONEDAS(3,2)
	Dimensionar VALORES(3)
	
	// Columna 0: Nombre de la moneda
	MONEDAS[0,0] <- "Dolar"
	MONEDAS[1,0] <- "Euro"
	MONEDAS[2,0] <- "Peso Argentino"
	
	// Columna 1: País donde se usa
	MONEDAS[0,1] <- "Se usa en Estados Unidos"
	MONEDAS[1,1] <- "Se usa en la Union Europea"
	MONEDAS[2,1] <- "Se usa en Argentina"
	
	// Valores de conversion a COP
	VALORES[0] <- 4258
	VALORES[1] <- 4300
	VALORES[2] <- 3.6
	
	Escribir "Ingrese 0 para Dolar, 1 para Euro o 2 para Peso Argentino"
	Leer moneda_seleccionada
	
	Escribir "Usted eligio: ", MONEDAS[moneda_seleccionada,0]
	Escribir "Descripcion: ", MONEDAS[moneda_seleccionada,1]
	
	Escribir "Ingrese el monto a convertir a COP"
	Leer monto_usuario
	
	Escribir "El monto ingresado equivale a: ", monto_usuario * VALORES[moneda_seleccionada]
	
FinAlgoritmo
