def caesar_cipher(texto, desplazamiento)
  resultado = ""

  texto.each_char do |char|
    # Si es una letra minúscula (a-z)
    if char.match?(/[a-z]/)
      base = 'a'.ord
      # Formula para rotar dentro del abecedario (26 letras)
      nuevo_char = (((char.ord - base) + desplazamiento) % 26) + base
      resultado += nuevo_char.chr
    # Si es una letra mayúscula (A-Z)
    elsif char.match?(/[A-Z]/)
      base = 'A'.ord
      nuevo_char = (((char.ord - base) + desplazamiento) % 26) + base
      resultado += nuevo_char.chr
    else
      # Si es un espacio, número o signo, se queda igual
      resultado += char
    end
  end

  resultado
end

# --- PRUEBA DEL EJERCICIO ---
puts "Mensaje cifrado:"
puts caesar_cipher("What a string!", 5)
# Debería devolver: "Bmfy f xywnsl!"