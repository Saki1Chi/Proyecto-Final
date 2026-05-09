"""
Sistema Experto de Dieta Personalizada
Interfaz Python para la base de conocimientos Prolog (dieta.pl)
"""

import os
import sys
import subprocess

# Fix encoding UTF-8 en Windows (evita caracteres corruptos)
if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
if hasattr(sys.stderr, "reconfigure"):
    sys.stderr.reconfigure(encoding="utf-8", errors="replace")

PROLOG_FILE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "dieta.pl")

# ─────────────────────────────────────────────────────────────
#  OPCIONES
# ─────────────────────────────────────────────────────────────

OBJETIVOS = {
    "1": ("perder_grasa",          "Perder grasa  (déficit -400 kcal, proteína alta para conservar músculo)"),
    "2": ("perder_grasa_moderado", "Perder grasa moderado  (déficit -200 kcal, ritmo sostenible)"),
    "3": ("mantener",              "Mantener composición corporal"),
    "4": ("ganar_musculo",         "Ganar músculo  (+300 kcal)"),
    "5": ("ganar_musculo_rapido",  "Ganar músculo rápido  (+500 kcal)"),
}

ACTIVIDADES = {
    "1": ("sedentario",  "Sedentario (escritorio, sin ejercicio)"),
    "2": ("ligero",      "Ligero (ejercicio 1-3 días/semana)"),
    "3": ("moderado",    "Moderado (ejercicio 3-5 días/semana)"),
    "4": ("activo",      "Activo (ejercicio fuerte 6-7 días/semana)"),
    "5": ("muy_activo",  "Muy activo (atleta o trabajo físico intenso)"),
}

RESTRICCIONES = {
    "1": ("vegetariano",        "Vegetariano (sin carne ni pescado)"),
    "2": ("vegano",             "Vegano (sin ningún producto animal)"),
    "3": ("intolerante_lactosa","Intolerante a la lactosa"),
    "4": ("diabetico",          "Diabético"),
    "5": ("hipertenso",         "Hipertenso"),
    "6": ("alergico_gluten",    "Alérgico al gluten / celíaco"),
    "7": ("alergico_mariscos",  "Alérgico a mariscos (crustáceos: camarón)"),
    "8": ("alergico_pescado",   "Alérgico a pescado (salmón, atún, sardina)"),
}

NOMBRES_ALIMENTOS = {
    "pollo_pecho":        "Pechuga de pollo",
    "atun_lata":          "Atún en lata",
    "salmon":             "Salmón",
    "huevo":              "Huevo",
    "carne_res_magra":    "Carne de res magra",
    "camaron":            "Camarón",
    "pavo_pecho":         "Pechuga de pavo",
    "sardina":            "Sardina",
    "tofu":               "Tofu",
    "lentejas":           "Lentejas",
    "garbanzo":           "Garbanzo",
    "frijol_negro":       "Frijol negro",
    "edamame":            "Edamame",
    "tempeh":             "Tempeh",
    "soja_texturizada":   "Soja texturizada",
    "haba":               "Habas",
    "alubias":            "Alubias",
    "leche_entera":       "Leche entera",
    "leche_descremada":   "Leche descremada",
    "yogur_griego":       "Yogur griego",
    "queso_cottage":      "Queso cottage",
    "queso_oaxaca":       "Queso Oaxaca",
    "arroz_blanco":       "Arroz blanco",
    "arroz_integral":     "Arroz integral",
    "avena":              "Avena",
    "camote":             "Camote",
    "papa":               "Papa",
    "pasta_integral":     "Pasta integral",
    "quinoa":             "Quinoa",
    "pan_integral":       "Pan integral",
    "tortilla_maiz":      "Tortilla de maíz",
    "brocoli":            "Brócoli",
    "espinaca":           "Espinaca",
    "zanahoria":          "Zanahoria",
    "jitomate":           "Jitomate",
    "pepino":             "Pepino",
    "calabaza":           "Calabaza",
    "lechuga":            "Lechuga",
    "champinon":          "Champiñón",
    "chayote":            "Chayote",
    "nopal":              "Nopal",
    "chile_morron":       "Chile morrón",
    "manzana":            "Manzana",
    "platano":            "Plátano",
    "naranja":            "Naranja",
    "fresa":              "Fresa",
    "mango":              "Mango",
    "sandia":             "Sandía",
    "papaya":             "Papaya",
    "kiwi":               "Kiwi",
    "aguacate":           "Aguacate",
    "aceite_oliva":       "Aceite de oliva",
    "almendra":           "Almendras",
    "nuez":               "Nuez",
    "chia":               "Chía",
    "linaza":             "Linaza",
    "ajonjoli":           "Ajonjolí",
    "pepita_calabaza":    "Pepitas de calabaza",
}

NOMBRES_TIEMPOS = {
    "desayuno": "DESAYUNO",
    "almuerzo": "ALMUERZO",
    "cena":     "CENA",
    "snack":    "SNACK",
}

PROPORCIONES = {"desayuno": 25, "almuerzo": 35, "cena": 30, "snack": 10}

# ─────────────────────────────────────────────────────────────
#  MOTOR PROLOG
# ─────────────────────────────────────────────────────────────

def ejecutar_prolog(query: str) -> str:
    prolog_path = PROLOG_FILE.replace("\\", "/")
    goal = f"consult('{prolog_path}'), {query}, halt."
    cmd = ["swipl", "-g", goal, "-t", "halt"]
    try:
        res = subprocess.run(
            cmd, capture_output=True, text=True,
            encoding="utf-8", errors="replace", timeout=15
        )
        return res.stdout.strip()
    except FileNotFoundError:
        print("\n  ERROR: SWI-Prolog no está instalado o no está en el PATH.")
        print("  Descárgalo en: https://www.swi-prolog.org/Download.html")
        sys.exit(1)
    except subprocess.TimeoutExpired:
        return ""


def consultar_explicacion(sexo, peso, altura, edad, actividad, objetivo, restricciones, prot_g):
    lista_r = "[" + ", ".join(restricciones) + "]" if restricciones else "[]"
    query = (
        f"explicar({sexo}, {peso}, {altura}, {edad}, {actividad}, {objetivo}, "
        f"{lista_r}, {prot_g}, EC, EP, ER, ED, EA, ECena, ES), "
        f"format('ECAL:~w~n', [EC]), "
        f"format('EPROT:~w~n', [EP]), "
        f"format('EREST:~w~n', [ER]), "
        f"format('EDESAYUNO:~w~n', [ED]), "
        f"format('EALMUERZO:~w~n', [EA]), "
        f"format('ECENA:~w~n', [ECena]), "
        f"format('ESNACK:~w~n', [ES])"
    )
    salida = ejecutar_prolog(query)
    if not salida:
        return None
    exp = {"calorias": "", "proteina": "", "restricciones": "", "seleccion": {}}
    for linea in salida.splitlines():
        if linea.startswith("ECAL:"):
            exp["calorias"] = linea.split(":", 1)[1].strip()
        elif linea.startswith("EPROT:"):
            exp["proteina"] = linea.split(":", 1)[1].strip()
        elif linea.startswith("EREST:"):
            exp["restricciones"] = linea.split(":", 1)[1].strip()
        elif linea.startswith("EDESAYUNO:"):
            exp["seleccion"]["desayuno"] = linea.split(":", 1)[1].strip()
        elif linea.startswith("EALMUERZO:"):
            exp["seleccion"]["almuerzo"] = linea.split(":", 1)[1].strip()
        elif linea.startswith("ECENA:"):
            exp["seleccion"]["cena"] = linea.split(":", 1)[1].strip()
        elif linea.startswith("ESNACK:"):
            exp["seleccion"]["snack"] = linea.split(":", 1)[1].strip()
    return exp


def consultar_diagnostico(sexo, peso, altura, edad, actividad, objetivo, restricciones):
    lista_r = "[" + ", ".join(restricciones) + "]" if restricciones else "[]"

    query = (
        f"diagnostico({sexo}, {peso}, {altura}, {edad}, {actividad}, {objetivo}, "
        f"{lista_r}, resultado(calorias(C), macros(P, CB, G), plan(Plan), consejo(Cons), alertas(Alertas))), "
        f"format('CALORIAS:~w~n', [C]), "
        f"format('PROTEINA:~w~n', [P]), "
        f"format('CARBOS:~w~n', [CB]), "
        f"format('GRASA:~w~n', [G]), "
        f"forall(member(T-Als, Plan), ("
        f"  atomic_list_concat(Als, ',', AStr), "
        f"  format('COMIDA:~w:~w~n', [T, AStr]), "
        f"  forall(member(A, Als), "
        f"    (porcion(A, PDesc) -> format('PORCION:~w:~w~n', [A, PDesc]) ; true)), "
        f"  (member(Prot, Als), es_proteina_alimento(Prot), "
        f"   plato_sugerido(T, Prot, NP, IP) -> "
        f"   format('PLATO:~w:~w:~w~n', [T, NP, IP]) ; true), "
        f"  forall("
        f"    (aderezo_recomendado(T, ARecs), member(AId, ARecs), aderezo(AId, AN, AI)), "
        f"    format('ADEREZO:~w:~w:~w~n', [T, AN, AI])"
        f"  )"
        f")), "
        f"format('CONSEJO:~w~n', [Cons]), "
        f"forall(member(Alerta, Alertas), format('ALERTA:~w~n', [Alerta]))"
    )

    salida = ejecutar_prolog(query)
    if not salida:
        return None

    resultado = {
        "calorias": 0, "proteina": 0, "carbos": 0, "grasa": 0,
        "plan": {}, "consejo": "", "alertas": [],
        "porciones": {}, "platos": {}, "aderezos": {},
    }

    for linea in salida.splitlines():
        if linea.startswith("CALORIAS:"):
            resultado["calorias"] = int(linea.split(":", 1)[1].strip())
        elif linea.startswith("PROTEINA:"):
            resultado["proteina"] = int(linea.split(":", 1)[1].strip())
        elif linea.startswith("CARBOS:"):
            resultado["carbos"] = int(linea.split(":", 1)[1].strip())
        elif linea.startswith("GRASA:"):
            resultado["grasa"] = int(linea.split(":", 1)[1].strip())
        elif linea.startswith("COMIDA:"):
            partes = linea.split(":", 2)
            if len(partes) == 3:
                tiempo = partes[1].strip()
                alimentos = [a.strip() for a in partes[2].split(",") if a.strip()]
                resultado["plan"][tiempo] = alimentos
        elif linea.startswith("PORCION:"):
            partes = linea.split(":", 2)
            if len(partes) == 3:
                resultado["porciones"][partes[1].strip()] = partes[2].strip()
        elif linea.startswith("PLATO:"):
            partes = linea.split(":", 3)
            if len(partes) >= 3:
                tiempo = partes[1].strip()
                nombre = partes[2].strip()
                instruc = partes[3].strip() if len(partes) > 3 else ""
                resultado["platos"][tiempo] = {"nombre": nombre, "instrucciones": instruc}
        elif linea.startswith("ADEREZO:"):
            partes = linea.split(":", 3)
            if len(partes) >= 3:
                tiempo = partes[1].strip()
                nombre = partes[2].strip()
                instruc = partes[3].strip() if len(partes) > 3 else ""
                resultado["aderezos"].setdefault(tiempo, []).append(
                    {"nombre": nombre, "instrucciones": instruc}
                )
        elif linea.startswith("CONSEJO:"):
            resultado["consejo"] = linea.split(":", 1)[1].strip()
        elif linea.startswith("ALERTA:"):
            resultado["alertas"].append(linea.split(":", 1)[1].strip())

    return resultado


# ─────────────────────────────────────────────────────────────
#  HELPERS DE DISPLAY
# ─────────────────────────────────────────────────────────────

def limpiar():
    os.system("cls" if os.name == "nt" else "clear")


def banner():
    print("=" * 67)
    print("   SISTEMA EXPERTO DE DIETA PERSONALIZADA")
    print("   Motor de inferencia: SWI-Prolog")
    print("=" * 67)
    print("  Este sistema es educativo. Consulta a un nutriólogo")
    print("  certificado antes de iniciar cualquier plan alimenticio.")
    print("=" * 67)
    print()


def wrap(texto, ancho=65, indent="  "):
    palabras = texto.split()
    linea = indent
    for p in palabras:
        if len(linea) + len(p) + 1 > ancho:
            print(linea)
            linea = indent + p + " "
        else:
            linea += p + " "
    if linea.strip():
        print(linea)


def pedir_numero(prompt, minimo, maximo):
    while True:
        try:
            n = float(input(prompt).strip())
            if minimo <= n <= maximo:
                return n
            print(f"  Valor fuera de rango ({minimo}–{maximo}).")
        except ValueError:
            print("  Ingresa un número válido.")


def pedir_entero(prompt, minimo, maximo):
    return int(pedir_numero(prompt, minimo, maximo))


def seleccionar_opcion(titulo, opciones):
    print(f"\n  {titulo}")
    for k, v in opciones.items():
        print(f"  {k}. {v[1]}")
    while True:
        op = input("\n  Selecciona una opción: ").strip()
        if op in opciones:
            return opciones[op][0]
        print("  Opción inválida.")


def seleccionar_restricciones():
    print("\n  Restricciones / condiciones especiales:")
    print("  (Varias separadas por comas. Vacío = ninguna.)\n")
    for k, v in RESTRICCIONES.items():
        print(f"  {k}. {v[1]}")
    print()
    while True:
        entrada = input("  Tus restricciones (ej: 1,3): ").strip()
        if entrada == "":
            return []
        partes = [p.strip() for p in entrada.split(",")]
        if all(p in RESTRICCIONES for p in partes):
            sel = [RESTRICCIONES[p][0] for p in partes]
            if "vegano" in sel and "vegetariano" in sel:
                sel.remove("vegetariano")
            return sel
        print("  Alguna opción no es válida.")


# ─────────────────────────────────────────────────────────────
#  DISPLAY DEL RESULTADO
# ─────────────────────────────────────────────────────────────

def mostrar_resultado(resultado, nombre_objetivo):
    limpiar()
    banner()

    # Alertas médicas
    if resultado["alertas"]:
        for a in resultado["alertas"]:
            print(f"  ⚠  {a}")
        print()

    # Calorías y macros
    print("─" * 67)
    print(f"  OBJETIVO: {nombre_objetivo.upper()}")
    print(f"  CALORÍAS DIARIAS: {resultado['calorias']} kcal")
    print("─" * 67)
    print()
    print("  MACROS DIARIOS:")
    print(f"    • Proteína:      {resultado['proteina']} g")
    print(f"    • Carbohidratos: {resultado['carbos']} g")
    print(f"    • Grasas:        {resultado['grasa']} g")

    # Plan por tiempo de comida
    print()
    print("─" * 67)
    print("  PLAN DE ALIMENTACIÓN")
    print("─" * 67)

    for tiempo in ["desayuno", "almuerzo", "cena", "snack"]:
        alimentos = resultado["plan"].get(tiempo, [])
        kcal_t = round(resultado["calorias"] * PROPORCIONES[tiempo] / 100)
        label = NOMBRES_TIEMPOS.get(tiempo, tiempo.upper())

        print(f"\n  {label}  (~{kcal_t} kcal)")

        # Alimentos con porción
        for a in alimentos:
            nombre = NOMBRES_ALIMENTOS.get(a, a.replace("_", " ").capitalize())
            porcion = resultado["porciones"].get(a, "")
            if porcion:
                print(f"    • {nombre:<26} {porcion}")
            else:
                print(f"    • {nombre}")

        # Plato sugerido
        plato = resultado["platos"].get(tiempo)
        if plato:
            print()
            print(f"    Plato sugerido: {plato['nombre']}")
            if plato["instrucciones"]:
                wrap(plato["instrucciones"], ancho=65, indent="    ")

        # Aderezos
        aderezos = resultado["aderezos"].get(tiempo, [])
        if aderezos:
            print()
            print("    Aderezos sugeridos:")
            for ad in aderezos:
                print(f"      ★ {ad['nombre']}")
                wrap(ad["instrucciones"], ancho=65, indent="        ")

    # Consejo general
    print()
    print("─" * 67)
    print("  CONSEJO PERSONALIZADO:")
    print()
    wrap(resultado["consejo"], ancho=65)
    print()
    print("─" * 67)
    print("  Recuerda: este plan es una guía general. Un nutriólogo")
    print("  puede ajustarlo a tu situación específica.")
    print("─" * 67)
    print()
    input("  Presiona Enter para ver el razonamiento del sistema...")


def mostrar_explicacion(exp):
    limpiar()
    print("=" * 67)
    print("  ¿POR QUÉ ESTE PLAN? — RAZONAMIENTO DEL SISTEMA EXPERTO")
    print("=" * 67)
    print()

    print("  PASO 1 — Cálculo calórico")
    print("  ─" + "─" * 50)
    wrap(exp["calorias"], ancho=65)

    print()
    print("  PASO 2 — Proteína diaria")
    print("  ─" + "─" * 50)
    wrap(exp["proteina"], ancho=65)

    print()
    print("  PASO 3 — Restricciones aplicadas")
    print("  ─" + "─" * 50)
    wrap(exp["restricciones"], ancho=65)

    print()
    print("  PASO 4 — Selección de alimentos por comida")
    print("  ─" + "─" * 50)
    print("  Para cada grupo nutricional, el sistema recorre su lista")
    print("  de prioridad y elige el primer alimento disponible que")
    print("  no esté prohibido por ninguna restricción activa.\n")
    orden = ["desayuno", "almuerzo", "cena", "snack"]
    for t in orden:
        texto = exp["seleccion"].get(t, "")
        if texto:
            wrap(texto, ancho=65, indent="    ")

    print()
    print("=" * 67)
    print()
    input("  Presiona Enter para continuar...")


# ─────────────────────────────────────────────────────────────
#  FLUJO PRINCIPAL
# ─────────────────────────────────────────────────────────────

def flujo_diagnostico():
    limpiar()
    banner()
    print("  Vamos a calcular tu plan personalizado.\n")
    print("  ── Datos personales ──────────────────────────────────")

    sexo_op = seleccionar_opcion("Sexo biológico:", {
        "1": ("hombre", "Hombre"),
        "2": ("mujer",  "Mujer"),
    })

    peso   = pedir_numero("\n  Peso actual (kg, ej: 70.5): ", 30, 300)
    altura = pedir_entero("  Altura (cm, ej: 175): ", 100, 250)
    edad   = pedir_entero("  Edad (años): ", 10, 100)

    print()
    actividad = seleccionar_opcion("Nivel de actividad física:", ACTIVIDADES)
    print()
    objetivo_id = seleccionar_opcion("Objetivo:", OBJETIVOS)
    nombre_objetivo = next(v[1] for v in OBJETIVOS.values() if v[0] == objetivo_id)
    print()
    restricciones = seleccionar_restricciones()

    print("\n  Consultando base de conocimientos Prolog...")
    resultado = consultar_diagnostico(
        sexo_op, peso, altura, edad, actividad, objetivo_id, restricciones
    )

    if resultado is None or resultado["calorias"] == 0:
        print("\n  Error al obtener el diagnóstico. Verifica que SWI-Prolog esté instalado.")
        input("\n  Presiona Enter para continuar...")
        return

    mostrar_resultado(resultado, nombre_objetivo)

    explicacion = consultar_explicacion(
        sexo_op, peso, altura, edad, actividad, objetivo_id,
        restricciones, resultado["proteina"]
    )
    if explicacion:
        mostrar_explicacion(explicacion)


def menu_principal():
    while True:
        limpiar()
        banner()
        print("  1. Generar plan de dieta personalizado")
        print("  2. Salir")
        print()
        try:
            op = input("  Selecciona una opción: ").strip()
        except (EOFError, KeyboardInterrupt):
            break

        if op == "1":
            flujo_diagnostico()
        elif op == "2":
            print("\n  ¡Hasta luego!\n")
            break
        else:
            print("\n  Opción no válida.")
            input("  Presiona Enter para continuar...")


def main():
    if not os.path.isfile(PROLOG_FILE):
        print(f"\n  ERROR: No se encontró '{PROLOG_FILE}'.")
        sys.exit(1)
    menu_principal()


if __name__ == "__main__":
    main()
