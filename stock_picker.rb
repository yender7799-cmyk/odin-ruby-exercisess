def stock_picker(precios)
  mejor_par = []
  max_ganancia = 0

  # Recorremos cada precio con su índice (este será el día de COMPRA)
  precios.each_with_index do |precio_compra, dia_compra|
    
    # Recorremos los precios desde el día de compra en adelante (día de VENTA)
    # Usamos (dia_compra + 1) para asegurar que no vendemos el mismo día ni en el pasado
    (dia_compra + 1...precios.length).each do |dia_venta|
      precio_venta = precios[dia_venta]
      
      # Calculamos la ganancia de esta combinación
      ganancia = precio_venta - precio_compra
      
      # Si esta ganancia supera nuestro récord anterior, guardamos los nuevos datos
      if ganancia > max_ganancia
        max_ganancia = ganancia
        mejor_par = [dia_compra, dia_venta]
      end
    end
  end

  mejor_par
end

# --- PRUEBA DEL EJERCICIO ---
# Día:      0   1  2  3   4  5  6  7   8
precios = [17,  3, 6, 9, 15, 8, 6, 1, 10]

puts "Los mejores días para comprar y vender son:"
p stock_picker(precios) 
# Debería imprimir: [1, 4] porque compras a $3 (día 1) y vendes a $15 (día 4)