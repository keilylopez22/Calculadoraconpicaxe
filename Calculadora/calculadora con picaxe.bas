symbol opcion    = b0
symbol num1      = w1
symbol num2      = w2
symbol resultado = w3

menu:
sertxd(13,10,"--- CALCULADORA ---",13,10)
sertxd("1) Sumar",13,10)
sertxd("2) Restar",13,10)
sertxd("3) Multiplicar",13,10)
sertxd("4) Dividir",13,10)
sertxd("5) Salir",13,10)
sertxd("Seleccione opcion: ",13,10)

opcion = 0
serrxd opcion
pause 200

if opcion < 1 or opcion > 5 then
   sertxd("Opcion invalida",13,10)
   pause 1500
   goto menu
endif

if opcion = 1 then
   gosub suma
endif

if opcion = 2 then
   gosub resta
endif

if opcion = 3 then
   gosub multiplicacion
endif

if opcion = 4 then
   gosub division
endif

if opcion = 5 then
   sertxd("Saliendo...",13,10)
   end
endif

sertxd("Resultado: ", #resultado,13,10)
pause 2000
goto menu

'---------------- SUBRUTINAS ----------------

suma:
   gosub pedir_datos
   resultado = num1 + num2
return

resta:
   gosub pedir_datos
   resultado = num1 - num2
return

multiplicacion:
   gosub pedir_datos
   resultado = num1 * num2
return

division:
   gosub pedir_datos
   if num2 = 0 then
      sertxd("Error: Division por cero",13,10)
      resultado = 0
      return
   endif
   resultado = num1 / num2
return

' Subrutina reutilizable
pedir_datos:
   sertxd("Ingrese primer numero: ",13,10)
   serrxd num1
   sertxd("Ingrese segundo numero: ",13,10)
   serrxd num2
return