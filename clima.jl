# Programa: Analizador de Temperaturas Semanales

# 1. Definimos nuestros datos usando Arreglos (Arrays)
# Temperaturas de la semana en grados Celsius
temperaturas = [22.5, 24.1, 19.8, 25.3, 26.0, 21.2, 18.5]

# Días de la semana correspondientes
dias = ["Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado", "Domingo"]

println("---- Reporte Meteorológico Semanal ----\n")
println("----------------------------------------\n")

# 2. Uso de funciones integradas de Julia para encontrar extremos
temp_max = maximum(temperaturas)
temp_min = minimum(temperaturas)

# 'argmax' es una función muy útil en Julia que te devuelve la "posición" (índice) del valor más alto
indice_max = argmax(temperaturas)
dia_mas_caluroso = dias[indice_max]

println("Temperatura más alta: ", temp_max, "°C (registrada el ", dia_mas_caluroso, ")")
println("Temperatura más baja: ", temp_min, "°C\n")

# 3. Calcular el promedio usando un bucle (For Loop)
suma_total = 0.0

for temp in temperaturas
    # Sumamos cada temperatura al total
    suma_total += temp 
end

# 'length' nos da la cantidad total de elementos en nuestro arreglo (7 días)
promedio = suma_total / length(temperaturas)

# Usamos la función 'round' para que el resultado no tenga demasiados decimales
println("La temperatura promedio de la semana fue: ", round(promedio, digits=2), "°C\n")

# 4. Condicionales (If-Else) para evaluar el clima general
if promedio >= 24.0
    println("Conclusión: Fue una semana bastante calurosa. ")
elseif promedio <= 20.0
    println("Conclusión: Fue una semana fresca. ")
else
    println("Conclusión: El clima general de esta semana estuvo templado.")
end