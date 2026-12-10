<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Collections" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.DecimalFormat" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resultados del Análisis Geométrico</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
<div class="contenedor">
    <h1>Resultado del Análisis</h1>

    <%
        // Formateador para mostrar resultados limpios a 2 decimales
        DecimalFormat df = new DecimalFormat("#,##0.00");

        // Captura de los 4 parámetros enviados desde index.jsp
        String[] entradas = {
                request.getParameter("valor1"),
                request.getParameter("valor2"),
                request.getParameter("valor3"),
                request.getParameter("valor4")
        };

        List<Double> valores = new ArrayList<>();
        String mensajeError = null;

        // 1. Validación y filtrado de datos ingresados
        try {
            for (String entrada : entradas) {
                if (entrada != null && !entrada.trim().isEmpty()) {
                    // Reemplazar coma por punto en caso de configuración regional distinta
                    double num = Double.parseDouble(entrada.trim().replace(",", "."));

                    if (num <= 0) {
                        mensajeError = "Error: Todos los valores ingresados deben ser mayores que cero (positivos).";
                        break;
                    }
                    valores.add(num);
                }
            }
        } catch (NumberFormatException e) {
            mensajeError = "Error: Uno o más campos contienen caracteres no numéricos inválidos.";
        }

        // Verificar si no se ingresó ningún dato
        if (mensajeError == null && valores.isEmpty()) {
            mensajeError = "Error: Debe ingresar al menos un valor numérico para analizar.";
        }

        // 2. Procesamiento según la cantidad de valores válidos
        if (mensajeError != null) {
    %>
    <div class="alerta-error">
        <p><%= mensajeError %></p>
    </div>
    <%
    } else {
        // Ordenamos la lista de menor a mayor. Esto permite que el usuario ingrese
        // los datos en cualquier orden (ej. 4, 8, 4, 8 -> 4, 4, 8, 8)
        Collections.sort(valores);
        int cantidad = valores.size();

        String figuraDetectada = "";
        String detalleCalculos = "";
        boolean figuraValida = true;

        // CASO 1: CÍRCULO (1 valor)
        if (cantidad == 1) {
            figuraDetectada = "Círculo";
            double radio = valores.get(0);
            double diametro = 2 * radio;
            double circunferencia = 2 * Math.PI * radio;
            double area = Math.PI * Math.pow(radio, 2);

            detalleCalculos = "<ul>" +
                    "<li><strong>Radio:</strong> " + df.format(radio) + "</li>" +
                    "<li><strong>Diámetro:</strong> " + df.format(diametro) + "</li>" +
                    "<li><strong>Circunferencia (Perímetro):</strong> " + df.format(circunferencia) + "</li>" +
                    "<li><strong>Área:</strong> " + df.format(area) + "</li>" +
                    "</ul>";

            // CASO 2: DOS VALORES (No corresponde a ninguna figura solicitada)
        } else if (cantidad == 2) {
            figuraValida = false;
            mensajeError = "Con exactamente 2 valores no es posible identificar un Círculo (1), Triángulo (3) ni Cuadrilátero (4).";

            // CASO 3: TRIÁNGULO (3 valores)
        } else if (cantidad == 3) {
            double a = valores.get(0);
            double b = valores.get(1);
            double c = valores.get(2);

            // Validación matemática: Teorema de la desigualdad triangular
            // La suma de los dos lados menores debe ser estrictamente mayor al lado mayor
            if ((a + b) <= c) {
                figuraValida = false;
                mensajeError = "Los valores ingresados (" + df.format(a) + ", " + df.format(b) + ", " + df.format(c) +
                        ") no pueden formar un triángulo válido (la suma de dos lados debe ser mayor al tercero).";
            } else {
                // Clasificación por sus lados
                String tipoTriangulo = "";
                if (a == b && b == c) {
                    tipoTriangulo = "Equilátero";
                } else if (a == b || b == c || a == c) {
                    tipoTriangulo = "Isósceles";
                } else {
                    tipoTriangulo = "Escaleno";
                }

                figuraDetectada = "Triángulo " + tipoTriangulo;

                // Fórmula de Herón para el área
                double s = (a + b + c) / 2.0; // Semiperímetro
                double area = Math.sqrt(s * (s - a) * (s - b) * (s - c));

                detalleCalculos = "<ul>" +
                        "<li><strong>Tipo de Triángulo:</strong> " + tipoTriangulo + "</li>" +
                        "<li><strong>Lados ingresados:</strong> " + df.format(a) + ", " + df.format(b) + ", " + df.format(c) + "</li>" +
                        "<li><strong>Semiperímetro (s):</strong> " + df.format(s) + "</li>" +
                        "<li><strong>Área (Fórmula de Herón):</strong> " + df.format(area) + "</li>" +
                        "</ul>";
            }

            // CASO 4: CUADRADO O RECTÁNGULO (4 valores)
        } else if (cantidad == 4) {
            // Al estar ordenada la lista: v0 <= v1 <= v2 <= v3
            double v0 = valores.get(0);
            double v1 = valores.get(1);
            double v2 = valores.get(2);
            double v3 = valores.get(3);

            // Si el menor y el mayor son iguales, los 4 son iguales -> Cuadrado
            if (v0 == v3) {
                figuraDetectada = "Cuadrado";
                double perimetro = v0 * 4;
                double area = Math.pow(v0, 2);

                detalleCalculos = "<ul>" +
                        "<li><strong>Lado:</strong> " + df.format(v0) + "</li>" +
                        "<li><strong>Perímetro:</strong> " + df.format(perimetro) + "</li>" +
                        "<li><strong>Área:</strong> " + df.format(area) + "</li>" +
                        "</ul>";

                // Si hay dos pares iguales (v0 == v1 y v2 == v3) -> Rectángulo
            } else if (v0 == v1 && v2 == v3) {
                figuraDetectada = "Rectángulo";
                double base = v2;   // Lado mayor
                double altura = v0; // Lado menor
                double perimetro = 2 * (base + altura);
                double area = base * altura;

                detalleCalculos = "<ul>" +
                        "<li><strong>Base / Lado Mayor:</strong> " + df.format(base) + "</li>" +
                        "<li><strong>Altura / Lado Menor:</strong> " + df.format(altura) + "</li>" +
                        "<li><strong>Perímetro:</strong> " + df.format(perimetro) + "</li>" +
                        "<li><strong>Área:</strong> " + df.format(area) + "</li>" +
                        "</ul>";

            } else {
                figuraValida = false;
                mensajeError = "Los 4 valores ingresados no forman ni un cuadrado (4 lados iguales) ni un rectángulo (2 pares de lados iguales).";
            }
        }

        // Renderizar salida final
        if (!figuraValida) {
    %>
    <div class="alerta-error">
        <p><%= mensajeError %></p>
    </div>
    <%
    } else {
    %>
    <div class="tarjeta-resultado">
        <h2>Figura Identificada: <span class="destacado"><%= figuraDetectada %></span></h2>
        <div class="datos-calculados">
            <%= detalleCalculos %>
        </div>
    </div>
    <%
            }
        }
    %>

    <div class="acciones-pie">
        <a href="index.jsp" class="btn-volver">← Realizar otro cálculo</a>
    </div>
</div>
</body>
</html>