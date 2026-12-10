<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Identificador de Figuras Geométricas</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
<div class="contenedor">
    <h1>Identificador y Calculadora Geométrica</h1>
    <p class="instrucciones">
        Ingrese entre <strong>1 y 4 valores numéricos positivos</strong> en cualquiera de los campos disponibles.
        El sistema detectará automáticamente la figura correspondiente.
    </p>

    <ul class="guia-rapida">
        <li><strong>1 valor:</strong> Círculo (Radio)</li>
        <li><strong>3 valores:</strong> Triángulo (Lados a, b, c)</li>
        <li><strong>4 valores:</strong> Cuadrado (4 iguales) o Rectángulo (2 pares iguales)</li>
    </ul>

    <!-- Formulario que envía los datos por POST a procesarFigura.jsp -->
    <form action="procesarFigura.jsp" method="POST" class="formulario">
        <div class="grupo-campos">
            <div class="campo">
                <label for="valor1">Valor 1:</label>
                <input type="number" step="any" id="valor1" name="valor1" placeholder="Ej: 5.5">
            </div>
            <div class="campo">
                <label for="valor2">Valor 2:</label>
                <input type="number" step="any" id="valor2" name="valor2" placeholder="Opcional">
            </div>
            <div class="campo">
                <label for="valor3">Valor 3:</label>
                <input type="number" step="any" id="valor3" name="valor3" placeholder="Opcional">
            </div>
            <div class="campo">
                <label for="valor4">Valor 4:</label>
                <input type="number" step="any" id="valor4" name="valor4" placeholder="Opcional">
            </div>
        </div>

        <div class="botones">
            <button type="submit" class="btn-calcular">Analizar y Calcular</button>
            <button type="reset" class="btn-limpiar">Limpiar Campos</button>
        </div>
    </form>
</div>
</body>
</html>