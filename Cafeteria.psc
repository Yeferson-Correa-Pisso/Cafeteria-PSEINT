Algoritmo SistemaDeVentasUnificado

	Definir nombresClientes Como Caracter
	Definir identificacionesClientes Como Entero
	Definir nombresProductos Como Caracter
	Definir preciosProductos Como Real
	Definir cantidadesProductos Como Entero
	Definir clienteVenta Como Entero
	Definir totalVenta Como Real
	
	Dimension nombresClientes(10)
	Dimension identificacionesClientes(10)
	Dimension nombresProductos(10)
	Dimension preciosProductos(10)
	Dimension cantidadesProductos(10)
	Dimension clienteVenta(20)
	Dimension totalVenta(20)
	
	Definir contadorClientes, contadorProductos, contadorVentas Como Entero
	contadorClientes <- 0
	contadorProductos <- 0
	contadorVentas <- 0
	
	Definir usuario, clave, respuestaCompra, enterAux Como Caracter
	Definir intento, opcion, i, posCliente, posProducto, cantidadAComprar, posCl Como Entero
	Definir loginCorrecto Como Logico
	Definir totalVentaTemporal, subtotalVenta Como Real
	
	loginCorrecto <- Falso
	intento <- 1
	Mientras intento <= 3 Y loginCorrecto = Falso Hacer
		Escribir "=== CONTROL DE ACCESO ==="
		Escribir "Ingrese Usuario:"
		Leer usuario
		Escribir "Ingrese Contraseña:"
		Leer clave
		
		Si usuario = "admin" Y clave = "1234" Entonces
			loginCorrecto <- Verdadero
			Escribir "¡Acceso Exitoso al Sistema de Ventas!"
		Sino
			Escribir "Datos incorrectos. Intento ", intento, " de 3."
			intento <- intento + 1
		FinSi
	FinMientras
	Si loginCorrecto = Verdadero Entonces
		opc <- 0
		Mientras opcion <> 7 Hacer
			Escribir ""
			Escribir "========================================"
			Escribir "       MENU PRINCIPAL DE VENTAS"
			Escribir "========================================"
			Escribir "1. Registrar Cliente"
			Escribir "2. Listar Clientes"
			Escribir "3. Crear Producto"
			Escribir "4. Listar Productos"
			Escribir "5. Realizar Venta"
			Escribir "6. Historial de Facturacion"
			Escribir "7. Salir del Programa"
			Escribir "========================================"
			Escribir "Seleccione una opcion (1-7):"
			Leer opcion
			
			Segun opcion Hacer
				1:  
					Si contadorClientes < 10 Entonces
						contadorClientes <- contadorClientes + 1
						Escribir "=== REGISTRO DE CLIENTE ==="
						Escribir "Ingrese el nombre completo del cliente:"
						Leer nombresClientes(contadorClientes)
						Escribir "Ingrese la identificacion del cliente:"
						Leer identificacionesClientes(contadorClientes)
						Escribir "¡Cliente registrado con exito!"
					Sino
						Escribir "¡Error! Base de datos de clientes llena (Maximo 10)."
					FinSi
					
				2:
					Escribir "=== LISTADO GENERAL DE CLIENTES ==="
					Si contadorClientes = 0 Entonces
						Escribir "No hay clientes registrados en el sistema."
					Sino
						Escribir "Nro. | IDENTIFICACION       | NOMBRE"
						Escribir "---------------------------------------------"
						Para i <- 1 Hasta contadorClientes Hacer
							Escribir i, "    | ", identificacionesClientes(i), "         | ", nombresClientes(i)
						FinPara
					FinSi
					
				3:
					Si contadorProductos < 10 Entonces
						contadorProductos <- contadorProductos + 1
						Escribir "=== CREAR NUEVO PRODUCTO ==="
						Escribir "Ingrese el nombre del articulo:"
						Leer nombresProductos(contadorProductos)
						
						preciosProductos(contadorProductos) <- -1
						Mientras preciosProductos(contadorProductos) < 0 Hacer
							Escribir "Ingrese el precio del producto:"
							Leer preciosProductos(contadorProductos)
							Si preciosProductos(contadorProductos) < 0 Entonces
								Escribir "¡Error! El precio no puede ser negativo."
							FinSi
						FinMientras
						
						cantidadesProductos(contadorProductos) <- -1
						Mientras cantidadesProductos(contadorProductos) < 0 Hacer
							Escribir "Ingrese la cantidad inicial en inventario:"
							Leer cantidadesProductos(contadorProductos)
							Si cantidadesProductos(contadorProductos) < 0 Entonces
								Escribir "¡Error! El inventario no puede ser negativo."
							FinSi
						FinMientras
						Escribir "¡Producto añadido correctamente!"
					Sino
						Escribir "¡Error! Inventario de productos lleno (Maximo 10)."
					FinSi
					
				4:
					Escribir "=== CATALOGO DE PRODUCTOS EN ALMACEN ==="
					Si contadorProductos = 0 Entonces
						Escribir "El inventario se encuentra vacio."
					Sino
						Escribir "Nro. | PRODUCTO             | PRECIO UNITARIO | STOCK DISPONIBLE"
						Escribir "-----------------------------------------------------------------"
						Para i <- 1 Hasta contadorProductos Hacer
							Escribir i, "    | ", nombresProductos(i), "         | $", preciosProductos(i), "          | ", cantidadesProductos(i), " unidades"
						FinPara
					FinSi
					
				5:
					Escribir "=== PROCESO DE FACTURACION ==="
					Si contadorClientes = 0 Entonces
						Escribir "¡Error Operativo! No se permiten ventas si no hay clientes registrados."
					Sino
						Si contadorProductos = 0 Entonces
							Escribir "¡Error Operativo! No se permiten ventas si no hay productos registrados."
						Sino
							Si contadorVentas >= 20 Entonces
								Escribir "¡Error Operativo! Limite de ventas alcanzado (Maximo 20)."
							Sino
								Escribir "--- Listado de Compradores Disponibles ---"
								Para i <- 1 Hasta contadorClientes Hacer
									Escribir i, ". [ID: ", identificacionesClientes(i), "] - ", nombresClientes(i)
								FinPara
								
								posCliente <- 0
								Mientras posCliente < 1 O posCliente > contadorClientes Hacer
									Escribir "Seleccione el numero del cliente para la venta (1 a ", contadorClientes, "):"
									Leer posCliente
								FinMientras
								
								totalVentaTemporal <- 0
								respuestaCompra <- "SI"
								
								Mientras Mayusculas(respuestaCompra) = "SI" Hacer
									Escribir ""
									Escribir "--- Catalogo de Productos para la Venta ---"
									Para i <- 1 Hasta contadorProductos Hacer
										Escribir i, ". ", nombresProductos(i), " | Precio: $", preciosProductos(i), " | Stock: ", cantidadesProductos(i)
									FinPara
									
									posProducto <- 0
									Mientras posProducto < 1 O posProducto > contadorProductos Hacer
										Escribir "Seleccione el numero del producto a comprar (1 a ", contadorProductos, "):"
										Leer posProducto
									FinMientras
									
									cantidadAComprar <- 0
									Mientras cantidadAComprar <= 0 Hacer
										Escribir "Ingrese la cantidad que desea llevar (mayor a 0):"
										Leer cantidadAComprar
									FinMientras
									
									Si cantidadAComprar <= cantidadesProductos(posProducto) Entonces
										subtotalVenta <- preciosProductos(posProducto) * cantidadAComprar
										totalVentaTemporal <- totalVentaTemporal + subtotalVenta
										cantidadesProductos(posProducto) <- cantidadesProductos(posProducto) - cantidadAComprar
										Escribir "-> Añadido con exito al carrito de compras."
									Sino
										Escribir "¡Venta rechazada! Stock insuficiente (", cantidadesProductos(posProducto), " disponibles)."
									FinSi
									
									Escribir "¿Desea agregar otro producto a esta misma venta? (SI / NO):"
									Leer respuestaCompra
								FinMientras
								
								contadorVentas <- contadorVentas + 1
								clienteVenta(contadorVentas) <- posCliente
								totalVenta(contadorVentas) <- totalVentaTemporal
								
								Escribir ""
								Escribir "======= COMPROBANTE DE COMPRA ======="
								Escribir "Cliente: ", nombresClientes(posCliente)
								Escribir "Total Neto Pagado: $", totalVentaTemporal
								Escribir "===================================="
							FinSi
						FinSi
					FinSi
					
				6:
					Escribir "=== HISTORIAL DE COMPROBANTES EMITIDOS ==="
					Si contadorVentas = 0 Entonces
						Escribir "No se registran transacciones comerciales el dia de hoy."
					Sino
						Escribir "Factura Nro. | CLIENTE COMPRADOR     | VALOR DE VENTA"
						Escribir "--------------------------------------------------------"
						Para i <- 1 Hasta contadorVentas Hacer
							posCl <- clienteVenta(i)
							Escribir i, "            | ", nombresClientes(posCl), "         | $", totalVenta(i)
						FinPara
						Escribir "Cantidad total de operaciones comerciales: ", contadorVentas
					FinSi
					
				7:
					Escribir "Finalizando ejecucion del panel de control empresarial..."
					
				De Otro Modo:
					Escribir "Opcion invalida. Seleccione un numero del 1 al 7."
			FinSegun
			
			Si opcion <> 7 Entonces
				Escribir "Presione ENTER para regresar al menu..."
				Leer enterAux
			FinSi
		FinMientras
	Sino
		Escribir "Sistema bloqueado de manera permanente por seguridad."
	FinSi
FinAlgoritmo