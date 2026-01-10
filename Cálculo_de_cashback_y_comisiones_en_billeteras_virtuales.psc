Algoritmo Cálculo_de_cashback_y_comisiones_en_billeteras_virtuales
	//Estás programando la lógica de fin de mes de una app de billetera digital.
	//Por cada transferencia completa, la app acumula un cashback de $2.000,
	//pero solo se acredita cada 5 transferencias realizadas.
	//Además, si el total mensual transferido supera los $200.000,
	//se cobra una comisión del 4 sobre el excedente
	//El usuario hizo 13 transferencias:
	//1/10 de $18.000
	//1/3 de $25.000
	//¿Cuanto cashback recibe y cuánta comision paga
	
	total_transferencias=18000*10 + 25000*3
	Escribir total_transferencias
	cashback =(10 +3) * 2000
	Escribir  "El total de cashback es: " cashback
	cashback_pendientes=(13%5)*2000
	Escribir "El cashback pendientes es:" cashback_pendientes
	cashback_recibido= cashback-cashback_pendientes
	Escribir "El cashback ya acreditado es de:" cashback_recibido
	comision=(total_transferencias-200000) * 0.04
	Escribir "El total de comisiones a pagar es de "  comision
	balance = cashback - comision
	Escribir "El usuario gano: " balance
	
	
	
	
	
	
	
	
	
	
	
FinAlgoritmo
