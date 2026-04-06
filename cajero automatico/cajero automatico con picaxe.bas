symbol pinIngresado = b0
symbol pinCorrecto  = 123
symbol intentos     = b4
symbol opcion       = b5
symbol saldo        = w2
symbol monto        = w3

saldo = 1000       
intentos = 0

inicio:

sertxd("Ingrese PIN el digitos:",13,10)
serrxd pinIngresado

if pinIngresado = pinCorrecto then
   goto menu
else
   intentos = intentos + 1
   sertxd("PIN incorrecto",13,10)
endif

if intentos >= 3 then
   sertxd("Tarjeta bloqueada. Fin del programa.",13,10)
   end
else
   goto inicio
endif

menu:

do

   sertxd(13,10,"--- CAJERO AUTOMATICO ---",13,10)
   sertxd("1. Consultar saldo",13,10)
   sertxd("2. Depositar dinero",13,10)
   sertxd("3. Retirar dinero",13,10)
   sertxd("4. Salir",13,10)
   sertxd("Seleccione una opcion:",13,10)

   serrxd opcion

   if opcion = 1 then
      sertxd("Saldo actual: ",#saldo,13,10)

   elseif opcion = 2 then
      sertxd("Ingrese monto a depositar:",13,10)
      serrxd monto
      
      if monto > 0 then
         saldo = saldo + monto
         sertxd("Deposito exitoso.",13,10)
      else
         sertxd("Error: Monto invalido.",13,10)
      endif

   elseif opcion = 3 then
      sertxd("Ingrese monto a retirar:",13,10)
      serrxd monto
      
      if monto <= 0 then
         sertxd("Error: Monto invalido.",13,10)
      elseif monto > saldo then
         sertxd("Error: Fondos insuficientes.",13,10)
      else
         saldo = saldo - monto
         sertxd("Retiro exitoso.",13,10)
      endif

   elseif opcion = 4 then
      sertxd("Gracias por usar el sistema.",13,10)
      exit

   else
      sertxd("Error: Opcion no valida.",13,10)
   endif

loop

end