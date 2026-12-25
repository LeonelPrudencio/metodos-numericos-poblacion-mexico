%[text] # Actividad 1: Población de México
%[text] **Métodos numéricos avanzados en ingeniería**
%[text] **Nombre y apellidos:** <u>Leonel Antonio Prudencio Castro</u>
%[text] **Fecha de entrega:** Domingo 15 de junio del 2025
%%
%[text] ## Objetivo
%[text] En esta actividad se busca poner en práctica aquellas cuestiones relacionadas con las técnicas de interpolación y diferenciación numérica usando diferencias finitas.
%%
%[text] ## Datos
%[text] **Descripción:** Datos de la población de México según el Instituto Nacional de Estadística y Geografía (INEGI) 
anios = [1930, 1940, 1950, 1960, 1970, 1980, 1990, 2000, 2010, 2020];
poblaciones = [16552722, 19653552, 25791017, 34923129, 48225238, ...
    66846833, 81249645, 97483412, 113580528, 126014024];

tabla = table(anios', poblaciones', 'VariableNames', {'Año', 'Población'}) %[output:6503f496]
%%
%[text] ## 1. Tasa de crecimiento
%[text] Cálculo de la derivada de la población respecto al tiempo.
%[text] 
%[text] ### **1.1 Técnicas y algoritmos utilizados:** Diferencias finitas:
%[text] 
%[text] - **Diferencia progresiva de orden 2:** Utilizada para estimar la derivada en el primer punto (1930): \
%[text] $f\\prime(x\_i) \\approx \\frac{-f(x\_{i+2}) + 4f(x\_{i+1}) - 3f(x\_i)}{2h} + \\mathcal{O}(h^2)$
%[text] - **Diferencia regresiva de orden 2:** Utilizada para estimar la derivada en el último punto (2020): \
%[text] $f\\prime(x\_i) \\approx \\frac{3f(x\_i) - 4f(x\_{i-1}) + f(x\_{i-2})}{2h} + \\mathcal{O}(h^2)$
%[text] - **Diferencia central de orden 2:** Utilizada para los puntos intermedios: \
%[text] $f\\prime(x\_i) \\approx \\frac{f(x\_{i+1}) - f(x\_{i-1})}{2h} + \\mathcal{O}(h^2)$
%[text] 
%[text] ### 1.2 Implementación:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 1. Tasa de crecimiento
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Para almacenar resultados
derivadas = zeros(1, length(anios));

% Recorrer la lista con un ciclo for y aplicar las diferencias
% respectivas a cada caso
for i = 1:length(anios)
    xi = anios(i);
    fi = poblaciones(i);
    
    if xi == 1930
        % Aplicar diferencia progresiva
        fi1 = poblaciones(i+1);
        fi2 = poblaciones(i+2);
        xii = anios(i+1);
        h = xii - xi; % Paso h
        derivadas(i) = (-fi2 + 4*fi1 - 3*fi)/(2*h);
        
    elseif xi == 2020
        % Aplicar diferencia regresiva
        fi1 = poblaciones(i-1);
        fi2 = poblaciones(i-2);
        xii = anios(i-1);
        h = xi - xii; % Paso h
        derivadas(i) = (3*fi - 4*fi1 + fi2)/(2*h);
        
    else
        % Aplicar diferencia central
        fi1 = poblaciones(i-1);
        fi11 = poblaciones(i+1);
        xii = anios(i-1);
        h = xi - xii; % Paso h
        derivadas(i) = (fi11 - fi1)/(2*h);

    end
end

% Para mostar resultados
% Formatear las derivadas con 2 decimales y evitar notación científica
derivadas_formateadas = compose('%.2f', derivadas);

% Crear la tabla con los valores formateados
tabla_derivadas = table(anios', poblaciones', derivadas_formateadas', ...  %[output:group:972d6a6e] %[output:4dce4d05]
    'VariableNames', {'Año', 'Población', 'Derivadas'}) %[output:group:972d6a6e] %[output:4dce4d05]
%[text] ### **1.3 Resultados**
%[text] 
%[text] **Tasas de crecimiento de la población de Mexico**
%[text:table]{"columnWidths":[-1,-1,140],"ignoreHeader":true}
%[text] | <p align="right">Año</p> | <p align="right">Población</p> | <p align="right">Tasa de crecimiento</p> |
%[text] | --- | --- | --- |
%[text] | <p align="right">1930</p> | <p align="right">16552722</p> | <p align="right">158251\.25</p> |
%[text] | <p align="right">1940</p> | <p align="right">19653552</p> | <p align="right">461914\.75</p> |
%[text] | <p align="right">1950</p> | <p align="right">25791017</p> | <p align="right">763478\.85</p> |
%[text] | <p align="right">1960</p> | <p align="right">34923129</p> | <p align="right">1121711\.05</p> |
%[text] | <p align="right">1970</p> | <p align="right">48225238</p> | <p align="right">1596185\.20</p> |
%[text] | <p align="right">1980</p> | <p align="right">66846833</p> | <p align="right">1651220\.35</p> |
%[text] | <p align="right">1990</p> | <p align="right">81249645</p> | <p align="right">1531828\.95</p> |
%[text] | <p align="right">2000</p> | <p align="right">97483412</p> | <p align="right">1616544\.15</p> |
%[text] | <p align="right">2010</p> | <p align="right">113580528</p> | <p align="right">1426530\.60</p> |
%[text] | <p align="right">2020</p> | <p align="right">126014024</p> | <p align="right">1060168\.60</p> |
%[text:table]
%[text]{"align":"center"} **\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_**
%%
%[text] ## 2. Interpolación (datos 1930 y 2020)
%[text] Estimación de la población en 2018
%[text] 
%[text] ### **2.1 Técnicas y algoritmos utilizados: Polinomio de Lagrange con dos puntos (interpolaci**ó**n lineal)**:
%[text] 
%[text] $P(x) = y\_0 \\cdot \\frac{x - x\_1}{x\_0 - x\_1} + y\_1 \\cdot \\frac{x - x\_0}{x\_1 - x\_0}$
%[text] 
%[text] ### 2.2 Implementación:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 2. Polinomio de Lagrange con dos puntos
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Datos
x0 = anios(1); % 1930
y0 = poblaciones(1);

x1 = anios(10); % 2020
y1 = poblaciones(10);

% Año a estimar
x = 2018;

% Polinomio de Lagrange de grado 1
L0 = (x - x1) / (x0 - x1);
L1 = (x - x0) / (x1 - x0);

poblacion_x = y0 * L0 + y1 * L1;

fprintf('Población estimada en 2018 (2 puntos): %.2f\n', poblacion_x); %[output:67fa35e1]
%[text] ### **2.3 Resultados**
%[text] 
%[text] Se estima que la población en 2018 fué de `123581551` habitantes (aplicando interpolación con dos puntos)
%[text] 
%[text]{"align":"center"} **\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_**
%%
%[text] ## 3. Interpolación (todos los datos)
%[text] Estimación de la población en 2018 usando interpolación con todos los puntos.
%[text] 
%[text] ### **3.1 Técnicas y algoritmos utilizados: Polinomio de Lagrange con todos los puntos**:
%[text] 
%[text] $P(x) = \\sum\_{j=1}^{n} y\_j \\left( \\prod\_{i=1, i \\neq j}^{n} \\frac{x - x\_i}{x\_j - x\_i} \\right)$
%[text] 
%[text] ### 3.2 Implementación:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 3. Polinomio de Lagrange con todos los datos
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Año a estimar
x = 2018;
% Estimacion
poblacion_xp = 0;

% Preparar los datos para el polinomio de Lagrange con todos los puntos
n = length(anios);
L = zeros(n, 1); % Inicializar el vector para los productorios

% Calcular los coeficientes del polinomio de Lagrange
for j = 1:n
    yj = poblaciones(j);
    L(j) = 1; % Inicializar L(j)
    for i = 1:n
        if i ~= j
            xi = anios(i);
            xj = anios(j);
            L(j) = L(j) * ((x - xi)/(xj - xi)); % Multiplicando
        end
    end
    poblacion_xp = poblacion_xp + yj*L(j);
end

% Resultado
fprintf('Población estimada en 2018 (todos los puntos): %.2f', poblacion_xp); %[output:29a5e268]
%[text] ### **3.3 Resultados**
%[text] 
%[text] Se estima que la población en 2018 fué de `115770460` habitantes (aplicando interpolación con todos los puntos)
%[text] 
%[text]{"align":"center"} **\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_**
%%
%[text] ## 4. Comparación
%[text] Comparación las estimaciones anteriores con el dato real: 123982528 (año 2018) y respuesta a las preguntas: ¿Cuál se ajusta más? ¿Por qué?
%[text] 
%[text] ### **4.1 Técnicas y algoritmos utilizados: Error absoluto**:
%[text] 
%[text] $E\_{\\text{abs}} = |x - \\hat{x}|$
%[text] 
%[text] ### 4.2 Implementación:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 4. Comparando estimaciones
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Valor real
poblacion_real = 123982528;

% Comparar las estimaciones de población
fprintf('Diferencia entre estimación con dos puntos y real: %.2f\n', abs(poblacion_real -poblacion_x)); %[output:9835ef68]

% Comparar las estimaciones de población
fprintf('Diferencia entre estimación con todos los puntos y real: %.2f\n', abs(poblacion_real - poblacion_xp)); %[output:520d0c19]
%[text] ### **4.3 Resultados**
%[text] 
%[text] Error absoluto de estimacion con dos puntos: `400977.38`
%[text] Error absoluto de estimacion con todos los puntos: `8212068.40`
%[text] 
%[text] ### **4.4 Respuesta a preguntas planteadas**
%[text] 
%[text] - **¿Cuál se ajusta más?:** Notamos que la estimación que mejor se ajusta es la que utilizó dos puntos con `400977.28` de diferencia respecto del valor real, mientras que la que utilizó todos los puntos tiene una diferencia mayor de `8212068.40` respecto del valor real.
%[text] - **¿Por qué?:** Ocurre que al considerar mas nodos, el polinomio tiende a separarce de valores reales del nodo alrededor de estos, esto ocurre porque el polinomio debe pasar por todos los nodos y al mismo tiempo conservar su continuidad lo que genera un comportamiento poco realista alrededor de los nodos y también en los nodos extremos \
%[text]{"align":"center"} **\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_**
%%
%[text] ## 5. Estimación para 2026
%[text] Uso del polinomio del punto 3 para estimar la población en 2026 y respuesta a la pregunta: ¿Crees que se asemejará a la realidad?
%[text] 
%[text] ### **5.1 Técnicas y algoritmos utilizados: Polinomio de Lagrange con todos los puntos (el utilizado en el punto 3)**:
%[text] 
%[text] $P(x) = \\sum\_{j=1}^{n} y\_j \\left( \\prod\_{i=1, i \\neq j}^{n} \\frac{x - x\_i}{x\_j - x\_i} \\right)$
%[text] 
%[text] ### 5.2 Implementación:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 5. Estimación para 2026
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Año a estimar
x = 2026;
% Estimacion
poblacion_xpp = 0;

% Preparar los datos para el polinomio de Lagrange con todos los puntos
n = length(anios);
L = zeros(n, 1); % Inicializar el vector para los productorios

% Calcular los coeficientes del polinomio de Lagrange
for j = 1:n
    yj = poblaciones(j);
    L(j) = 1; % Inicializar L(j)
    for i = 1:n
        if i ~= j
            xi = anios(i);
            xj = anios(j);
            L(j) = L(j) * ((x - xi)/(xj - xi)); % Multiplicando
        end
    end
    poblacion_xpp = poblacion_xpp + yj*L(j);
end

% Resultado
fprintf('Población estimada en 2026 (todos los puntos): %.2f\n', poblacion_xpp); %[output:06a66834]
%[text] ### **5.3 Resultados**
%[text] 
%[text] Se estima que la población en 2026 fué de `296338228` habitantes (aplicando interpolación con todos los puntos del punto 3)
%[text] 
%[text] ### **5.4 Respuesta a pregunta planteada**
%[text] 
%[text] - **¿Crees que se asemejará a la realidad?:** El dato obtenido puede no ser cercano a la realidad dado que está algo alejado de los datos conocidos, el último registro que se tiene es de 2020 y esta estimación es de 2026, la proyección es a 6 años y ocurre que el polinomio al pasar por todos los nodos y conservar continuidad pierde capacidad de predicción para valores cercanos al nodo y en particular para los nodos extremos las estimaciones alejadas de los datos conocidos no son confiables. \
%[text] 

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
%[output:6503f496]
%   data: {"dataType":"tabular","outputData":{"columnNames":["Año","Población"],"columns":2,"dataTypes":["double","double"],"header":"10×2 table","name":"tabla","rows":10,"type":"table","value":[["1930","16552722"],["1940","19653552"],["1950","25791017"],["1960","34923129"],["1970","48225238"],["1980","66846833"],["1990","81249645"],["2000","97483412"],["2010","113580528"],["2020","126014024"]]}}
%---
%[output:4dce4d05]
%   data: {"dataType":"tabular","outputData":{"columnNames":["Año","Población","Derivadas"],"columns":3,"dataTypes":["double","double","cellstr"],"header":"10×3 table","name":"tabla_derivadas","rows":10,"type":"table","value":[["1930","16552722","'158251.25'"],["1940","19653552","'461914.75'"],["1950","25791017","'763478.85'"],["1960","34923129","'1121711.05'"],["1970","48225238","'1596185.20'"],["1980","66846833","'1651220.35'"],["1990","81249645","'1531828.95'"],["2000","97483412","'1616544.15'"],["2010","113580528","'1426530.60'"],["2020","126014024","'1060168.60'"]]}}
%---
%[output:67fa35e1]
%   data: {"dataType":"text","outputData":{"text":"Población estimada en 2018 (2 puntos): 123581550.62\n","truncated":false}}
%---
%[output:29a5e268]
%   data: {"dataType":"text","outputData":{"text":"Población estimada en 2018 (todos los puntos): 115770459.60","truncated":false}}
%---
%[output:9835ef68]
%   data: {"dataType":"text","outputData":{"text":"Diferencia entre estimación con dos puntos y real: 400977.38\n","truncated":false}}
%---
%[output:520d0c19]
%   data: {"dataType":"text","outputData":{"text":"Diferencia entre estimación con todos los puntos y real: 8212068.40\n","truncated":false}}
%---
%[output:06a66834]
%   data: {"dataType":"text","outputData":{"text":"Población estimada en 2026 (todos los puntos): 296338227.56\n","truncated":false}}
%---
