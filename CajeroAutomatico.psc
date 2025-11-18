Algoritmo CajeroAutomatico
	saldo = 0
	Definir opcionmenu Como Real
	
	menuPrincipal()
FinAlgoritmo

funcion menuPrincipal
	Repetir
		clean()
		Imprimir "======= Cajero Automatico ======="
		Imprimir "1. Consultar Saldo"
		Imprimir "2. Depositar Dinero"
		Imprimir "3. Retirar Dinero"
		Imprimir "4. Salir"
		leer opcionmenu	
		
	Segun opcionmenu hacer
		1:
			consultarsaldo(saldo)
		2:
			depositardinero(saldo)
		3:
			retirardinero(saldo)
	FinSegun
	
	Hasta Que opcionmenu == 4 
FinFuncion

funcion consultarsaldo(saldo Por Referencia)
	Repetir
		clean()
		Imprimir "======= Cajero Automatico ======="
		Imprimir "------- Consultar Saldo -------"
		Imprimir "      SU SALDO ACTUAL ES" 
		Imprimir "          $",saldo
		imprimir ""
		Imprimir "1. Volver al Menu Principal"
		leer opcionconsulta
	Hasta Que opcionconsulta == 1
FinFuncion

funcion depositardinero(saldo Por Referencia)
	Repetir
		clean()
		Imprimir "======= Cajero Automatico ======="
		Imprimir "Ingrese la cantidad a depositar: "
		leer cantidaddeposito
		
		Si cantidaddeposito > 0 Entonces
			saldo = saldo + cantidaddeposito
			clean()
			Imprimir "======= Cajero Automatico ======="
			Imprimir "$",cantidaddeposito," ha sido depositado" 
		SiNo
			Imprimir "No puedes depositar $0 o saldo negativo..."
		FinSi
		
		Imprimir "1. Depositar mas dinero"
		Imprimir "2. Volver al Menu"
		leer opciondeposito
	
	Hasta Que opciondeposito == 2 
	
FinFuncion

funcion retirardinero(saldo Por Referencia)
	Repetir
		clean()
		Imprimir "======= Cajero Automatico ======="
		Imprimir "Ingrese la cantidad a retirar: "
		leer cantidadretiro
		
		si cantidadretiro > 0 y cantidadretiro <= saldo Entonces
			saldo = saldo - cantidadretiro
			clean()
			Imprimir "======= Cajero Automatico ======="
			Imprimir "$",cantidadretiro," han sido retirados exitosamente"
		SiNo
			Imprimir "No puedes retirar mas dinero del que posees ni cantidades negativas..."
		FinSi
		
		Imprimir "1. Retirar mas dinero"
		Imprimir "2. Volver al Menu Principal"
		leer opcionretiro
		
	Hasta Que opcionretiro == 2
	
FinFuncion

funcion clean
	Limpiar Pantalla
FinFuncion
	