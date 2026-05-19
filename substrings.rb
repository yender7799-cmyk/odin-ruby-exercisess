def substrings(texto, diccionario)
  texto_minuscula = texto.downcase
  resultado = Hash.new(0)

  diccionario.each do |subcadena|
    subcadena_minuscula = subcadena.downcase
    apariciones = texto_minuscula.scan(subcadena_minuscula).length
    
    if apariciones > 0
      resultado[subcadena_minuscula] = apariciones
    end
  end

  resultado
end

# --- PRUEBAS DEL CURSO ---
dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

puts "Prueba 1 (below):"
puts substrings("below", dictionary)

puts "\nPrueba 2 (Frase completa):"
puts substrings("Howdy partner, sit down! How's it going?", dictionary)