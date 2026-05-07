-- 1. Estructuración: Definir una constante global
gravedad :: Double
gravedad = 9.8

-- 2. Firma de tipo: Recibe una lista de tuplas y devuelve una lista de Double
calcularConstantes :: [(Double, Double)] -> [Double]

-- 3. Control de Flujo (Repeticiones): Se utiliza recursividad y pattern matching
calcularConstantes [] = []

-- Caso recursivo: Separamos el primer elemento (m, x) del 'resto' de la lista
calcularConstantes ((m, x):resto)
    | x == 0    = calcularConstantes resto  
    | otherwise = k : calcularConstantes resto -- Si es válido, agregar 'k' a la lista resultante1|
    where  -- 'where' permite definir variables locales de forma limpia
        fuerza = m * gravedad
        k = fuerza / x

-- 5. Función principal 
main :: IO ()
main = do
    -- Lista de mediciones de prueba: (Masa en kg, Desplazamiento en metros)
    let mediciones = [(0.5, 0.1), (1.0, 0.2), (1.5, 0.0), (2.0, 0.41)]
    
    putStrLn "Mediciones del laboratorio (Masa, Desplazamiento):"
    print mediciones
    
    -- Llamada a la función recursiva
    let constantesK = calcularConstantes mediciones
    
    putStrLn "\nConstantes elásticas calculadas (N/m):"
    print constantesK