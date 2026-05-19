def bubble_sort(array)
  # Aquí irá la lógica de ordenamiento
end

# Prueba del ejercicio:
p bubble_sort([4, 3, 78, 2, 0, 2])
# Debería devolver: [0, 2, 2, 3, 4, 78]
def bubble_sort(array)
  n = array.length

  # Un bucle que se repite para asegurar que todos los números floten a su lugar
  loop do
    intercambiado = false

    # Recorremos el array comparando elementos adyacentes
    # Usamos (n - 1) para no salirnos del límite del array al comparar con el siguiente
    (n - 1).times do |i|
      if array[i] > array[i + 1]
        # Intercambiamos los valores usando una asignación paralela en Ruby
        array[i], array[i + 1] = array[i + 1], array[i]
        
        # Marcamos que sí hubo un cambio en esta vuelta
        intercambiado = true
      end
    end

    # Optimización: el último elemento ya está en su lugar correcto, achicamos el rango
    n -= 1

    # Rompemos el bucle infinito SOLÓ si en toda la vuelta no se hizo ningún intercambio
    break unless intercambiado
  end

  array
end

# --- PRUEBA DEL EJERCICIO ---
lista_desordenada = [4, 3, 78, 2, 0, 2]

puts "Lista ordenada de menor a mayor:"
p bubble_sort(lista_desordenada)
# Debería devolver: [0, 2, 2, 3, 4, 78]