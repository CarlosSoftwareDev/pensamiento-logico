Funcion saldo <- Retiro_dinero ( Monto_a_retirar, saldo )
	Escribir "Ingrese el monto que desea retirar"
	Leer Monto_a_retirar
	
	Si saldo>=Monto_a_retirar Entonces
		Escribir "Usted retiro correctamente " Monto_a_retirar
		saldo =saldo-Monto_a_retirar
		Escribir "Su nuevo saldo es: " saldo
	SiNo
		Escribir "Fondos insuficientes"
	Fin Si
	
Fin Funcion

Funcion saldo <- Depositar_dinero ( Monto_a_depositar, saldo )
	Escribir "Ingrese el monto que desea depositar"
	Leer Monto_a_depositar
	
	Si Monto_a_depositar > 0 Entonces
		saldo = saldo + Monto_a_depositar
		Escribir "Depósito realizado correctamente"
		Escribir "Su nuevo saldo es: " saldo
	SiNo
		Escribir "El monto ingresado no es válido"
	Fin Si
Fin Funcion


Algoritmo Menu_Billetera
		//condicional simple/doble
		clave_correcta=1234
		clave_ingresada=0
		nombre=""
		menu=0
		auxiliar=0
		Monto_a_retirar=0
		saldo=10000
		
		Escribir "Ingrese su nombre de usuario (tarjeta)"
		Leer nombre
		Escribir "BIENVENIDO/A:" nombre " Ingrese su clave"
		Leer clave_ingresada
		//Condicional anidado
		Si clave_ingresada==clave_correcta Entonces
			Escribir "Bienvenido Desea cambiar su clave"
			Escribir "ingrese 1 para cambiar y 2 para continuar con la misma clae"
			Leer auxiliar
			Si auxiliar=1 
				Escribir "Ingrese su nueva clave"
				Leer clave_correcta
			Fin Si
		SiNo
			Escribir  "Clace incorrecta"
		Fin Si
		
		Repetir
			//condicional mültiple
			Escribir "Bienvenido a tu Billetera. Virtual"
			Escribir "1. Consultar saldo"
			Escribir "2. Depositar dinero"
			Escribir "3. Retirar dinero"
			Escribir "4. Salir"
			Escribir "Selecciona una opción:"
			Leer menu
			
			Según menu Hacer
		1:
			Escribir "Tu saldo actual es: $ " saldo
		2:
			saldo=Depositar_dinero(Monto_a_depositar, saldo)
		3:
			saldo=Retiro_dinero(Monto_a_retirar, saldo)
		4:
			Escribir "¡Gracias por usar la billetera!"
		De Otro Modo:
			Escribir "Opción no válida. Intentalo de nuevo."
			Fin Segun
		Hasta Que menu=4
		
		
FinAlgoritmo
