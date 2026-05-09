# Sistema Experto de Dieta Personalizada

Sistema experto desarrollado en **SWI-Prolog** con interfaz en **Python**, capaz de generar un plan alimenticio personalizado basado en los datos físicos del usuario, su nivel de actividad, objetivo y restricciones alimentarias. El sistema no solo genera el plan, sino que **explica el razonamiento detrás de cada decisión**.

---

## Arquitectura

```
dieta.pl  (SWI-Prolog)          sistema_dieta.py  (Python)
─────────────────────────        ──────────────────────────────
Base de hechos:                  Recoge datos del usuario
  - 60+ alimentos                Lanza consultas a swipl vía
  - 8 tipos de restricciones       subprocess
  - Porciones estándar           Parsea la salida
  - 28 platos sugeridos          Muestra el plan y la
  - 6 aderezos con receta          explicación del razonamiento

Motor de inferencia:
  - Fórmula Mifflin-St Jeor
  - Proteína en g/kg de peso
  - Filtrado por restricciones
  - Selección por lista de
    prioridad por tiempo de comida
  - Razonamiento explicable
    (4 pasos trazables)
```

---

## Requisitos

- [SWI-Prolog](https://www.swi-prolog.org/Download.html) — debe estar en el PATH (`swipl`)
- Python 3.7 o superior

---

## Instalación

```bash
# 1. Clonar el repositorio
git clone https://github.com/Saki1Chi/Proyecto-Final.git
cd Proyecto-Final

# 2. Verificar que SWI-Prolog esté instalado
swipl --version

# 3. No se requieren dependencias de Python adicionales
```

---

## Uso

```bash
python sistema_dieta.py
```

El sistema pedirá:
1. Sexo biológico
2. Peso (kg), altura (cm), edad (años)
3. Nivel de actividad física (5 opciones)
4. Objetivo (perder grasa / mantener / ganar músculo)
5. Restricciones alimentarias (opcionales, múltiples)

Después genera:
- Calorías diarias y macros (proteína, carbos, grasas)
- Plan de 4 comidas con porciones en gramos y medidas caseras
- Plato sugerido con instrucciones por cada comida
- Aderezos con receta para almuerzo y cena
- Consejo personalizado por objetivo
- **Explicación del razonamiento** (4 pasos del motor de inferencia)

---

## Objetivos disponibles

| Opción | Ajuste calórico | Proteína |
|--------|----------------|----------|
| Perder grasa          | −400 kcal | 2.0 g/kg |
| Perder grasa moderado | −200 kcal | 1.8 g/kg |
| Mantener              |    0 kcal | 1.5 g/kg |
| Ganar músculo         | +300 kcal | 2.0 g/kg |
| Ganar músculo rápido  | +500 kcal | 2.2 g/kg |

---

## Restricciones soportadas

- Vegetariano / Vegano
- Intolerante a la lactosa
- Diabético / Hipertenso
- Alérgico al gluten
- Alérgico a mariscos (crustáceos)
- Alérgico a pescado

Las restricciones se pueden combinar. El motor de inferencia aplica todas simultáneamente y reporta exactamente qué alimentos fueron excluidos y por qué.

---

## Estructura del proyecto

```
Proyecto-Final/
├── dieta.pl           # Base de conocimientos Prolog (motor principal)
├── sistema_dieta.py   # Interfaz de usuario en Python
├── requirements.txt   # Dependencias Python
└── README.md
```

---

## Explicación del razonamiento (sistema experto)

Una característica clave del sistema es su capacidad de **justificar cada decisión**. Al terminar el plan, muestra 4 pasos de razonamiento:

1. **Cálculo calórico** — Traza la fórmula Mifflin-St Jeor paso a paso: TMB → factor de actividad → mantenimiento → ajuste por objetivo.
2. **Proteína diaria** — Explica por qué se usó el estándar g/kg en vez de porcentaje de calorías.
3. **Restricciones aplicadas** — Lista exactamente qué alimentos fueron excluidos por cada condición activa.
4. **Selección por comida** — Para cada tiempo de comida muestra qué grupo nutricional eligió qué alimento, y por qué (primer disponible en lista de prioridad tras filtrar restricciones).

---

## Tecnologías

- **SWI-Prolog** — motor de inferencia, base de hechos y reglas
- **Python 3** — interfaz CLI, comunicación con Prolog vía subprocess
