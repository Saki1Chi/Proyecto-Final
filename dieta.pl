% ============================================================
%  SISTEMA EXPERTO DE DIETA PERSONALIZADA
%  Base de Conocimientos - dieta.pl
% ============================================================

% ────────────────────────────────────────────────────────────
%  ALIMENTOS
%  alimento(Nombre, Grupo, Calorias_por_100g, Proteina_g,
%           Carbos_g, Grasa_g).
% ────────────────────────────────────────────────────────────

% Proteínas animales
alimento(pollo_pecho,      proteina_animal,  165, 31, 0,  3.6).
alimento(atun_lata,        proteina_animal,  116, 26, 0,  1.0).
alimento(salmon,           proteina_animal,  208, 20, 0,  13.0).
alimento(huevo,            proteina_animal,  155, 13, 1,  11.0).
alimento(carne_res_magra,  proteina_animal,  218, 26, 0,  12.0).
alimento(camaron,          proteina_animal,  99,  24, 0,  0.3).
alimento(pavo_pecho,       proteina_animal,  135, 30, 0,  1.0).
alimento(sardina,          proteina_animal,  208, 25, 0,  11.0).

% Proteínas vegetales
alimento(tofu,             proteina_vegetal, 76,  8,  2,  4.0).
alimento(lentejas,         proteina_vegetal, 116, 9,  20, 0.4).
alimento(garbanzo,         proteina_vegetal, 164, 9,  27, 2.6).
alimento(frijol_negro,     proteina_vegetal, 132, 9,  24, 0.5).
alimento(edamame,          proteina_vegetal, 122, 11, 10, 5.0).
alimento(tempeh,           proteina_vegetal, 193, 19, 9,  11.0).
alimento(soja_texturizada, proteina_vegetal, 340, 52, 30, 1.0).
alimento(haba,             proteina_vegetal, 110, 8,  20, 0.5).
alimento(alubias,          proteina_vegetal, 127, 8,  23, 0.5).

% Lácteos
alimento(leche_entera,     lacteo, 61,  3,  5,  3.3).
alimento(leche_descremada, lacteo, 35,  3,  5,  0.1).
alimento(yogur_griego,     lacteo, 97,  9,  4,  5.0).
alimento(queso_cottage,    lacteo, 98,  11, 3,  4.3).
alimento(queso_oaxaca,     lacteo, 300, 22, 2,  23.0).

% Carbohidratos complejos
alimento(arroz_blanco,    carbohidrato, 130, 3,  28, 0.3).
alimento(arroz_integral,  carbohidrato, 123, 3,  26, 1.0).
alimento(avena,           carbohidrato, 389, 17, 66, 7.0).
alimento(camote,          carbohidrato, 86,  2,  20, 0.1).
alimento(papa,            carbohidrato, 77,  2,  17, 0.1).
alimento(pasta_integral,  carbohidrato, 131, 5,  25, 1.1).
alimento(quinoa,          carbohidrato, 120, 4,  21, 2.0).
alimento(pan_integral,    carbohidrato, 247, 9,  41, 3.4).
alimento(tortilla_maiz,   carbohidrato, 218, 6,  46, 2.5).

% Verduras
alimento(brocoli,         verdura, 34,  3,  7,  0.4).
alimento(espinaca,        verdura, 23,  3,  4,  0.4).
alimento(zanahoria,       verdura, 41,  1,  10, 0.2).
alimento(jitomate,        verdura, 18,  1,  4,  0.2).
alimento(pepino,          verdura, 15,  1,  4,  0.1).
alimento(calabaza,        verdura, 17,  1,  4,  0.1).
alimento(lechuga,         verdura, 15,  1,  3,  0.2).
alimento(champinon,       verdura, 22,  3,  3,  0.3).
alimento(chayote,         verdura, 19,  1,  4,  0.1).
alimento(nopal,           verdura, 16,  1,  3,  0.1).
alimento(chile_morron,    verdura, 31,  1,  6,  0.3).

% Frutas
alimento(manzana,         fruta, 52,  0,  14, 0.2).
alimento(platano,         fruta, 89,  1,  23, 0.3).
alimento(naranja,         fruta, 47,  1,  12, 0.1).
alimento(fresa,           fruta, 32,  1,  8,  0.3).
alimento(mango,           fruta, 60,  1,  15, 0.4).
alimento(sandia,          fruta, 30,  1,  8,  0.2).
alimento(papaya,          fruta, 43,  0,  11, 0.3).
alimento(kiwi,            fruta, 61,  1,  15, 0.5).

% Grasas saludables y semillas
alimento(aguacate,        grasa_saludable, 160, 2,  9,  15.0).
alimento(aceite_oliva,    grasa_saludable, 884, 0,  0,  100.0).
alimento(almendra,        grasa_saludable, 579, 21, 22, 50.0).
alimento(nuez,            grasa_saludable, 654, 15, 14, 65.0).
alimento(chia,            grasa_saludable, 486, 17, 42, 31.0).
alimento(linaza,          grasa_saludable, 534, 18, 29, 42.0).
alimento(ajonjoli,        grasa_saludable, 573, 18, 23, 50.0).
alimento(pepita_calabaza, grasa_saludable, 559, 30, 10, 49.0).

% ────────────────────────────────────────────────────────────
%  RESTRICCIONES
%  restriccion(Condicion, Alimento).
%  El alimento está PROHIBIDO para esa condición.
%  Nota: alergico_mariscos = solo crustáceos (camarón).
%        alergico_pescado   = solo peces (salmón, atún, sardina).
% ────────────────────────────────────────────────────────────

restriccion(vegetariano, pollo_pecho).
restriccion(vegetariano, atun_lata).
restriccion(vegetariano, salmon).
restriccion(vegetariano, carne_res_magra).
restriccion(vegetariano, camaron).
restriccion(vegetariano, pavo_pecho).
restriccion(vegetariano, sardina).

restriccion(vegano, pollo_pecho).
restriccion(vegano, atun_lata).
restriccion(vegano, salmon).
restriccion(vegano, huevo).
restriccion(vegano, carne_res_magra).
restriccion(vegano, camaron).
restriccion(vegano, pavo_pecho).
restriccion(vegano, sardina).
restriccion(vegano, leche_entera).
restriccion(vegano, leche_descremada).
restriccion(vegano, yogur_griego).
restriccion(vegano, queso_cottage).
restriccion(vegano, queso_oaxaca).

restriccion(intolerante_lactosa, leche_entera).
restriccion(intolerante_lactosa, leche_descremada).
restriccion(intolerante_lactosa, yogur_griego).
restriccion(intolerante_lactosa, queso_cottage).
restriccion(intolerante_lactosa, queso_oaxaca).

restriccion(diabetico, arroz_blanco).
restriccion(diabetico, papa).
restriccion(diabetico, platano).
restriccion(diabetico, mango).
restriccion(diabetico, tortilla_maiz).
restriccion(diabetico, pan_integral).

restriccion(hipertenso, queso_oaxaca).
restriccion(hipertenso, atun_lata).
restriccion(hipertenso, sardina).
restriccion(hipertenso, carne_res_magra).

restriccion(alergico_gluten, avena).
restriccion(alergico_gluten, pasta_integral).
restriccion(alergico_gluten, pan_integral).

% Solo crustáceos
restriccion(alergico_mariscos, camaron).

% Solo pescados
restriccion(alergico_pescado, salmon).
restriccion(alergico_pescado, atun_lata).
restriccion(alergico_pescado, sardina).

% ────────────────────────────────────────────────────────────
%  PORCIONES ESTÁNDAR
%  porcion(Alimento, Descripcion).
% ────────────────────────────────────────────────────────────

porcion(avena,            '80 g  — 1 taza en seco').
porcion(arroz_blanco,     '80 g  — 1/2 taza en seco').
porcion(arroz_integral,   '80 g  — 1/2 taza en seco').
porcion(camote,           '150 g — 1 pieza mediana').
porcion(papa,             '150 g — 1 pieza mediana').
porcion(quinoa,           '80 g  — 1/2 taza en seco').
porcion(pan_integral,     '60 g  — 2 rebanadas').
porcion(tortilla_maiz,    '60 g  — 2 tortillas').
porcion(pasta_integral,   '80 g  — 1 taza cocida').
porcion(pollo_pecho,      '150 g — 1 filete mediano').
porcion(salmon,           '130 g — 1 filete').
porcion(atun_lata,        '100 g — 1/2 lata').
porcion(huevo,            '120 g — 2 piezas').
porcion(carne_res_magra,  '120 g — 1 porcion').
porcion(camaron,          '100 g — aprox. 10 camarones').
porcion(pavo_pecho,       '150 g — 1 filete').
porcion(sardina,          '100 g — 2-3 piezas').
porcion(tofu,             '100 g — 1 bloque pequeno').
porcion(lentejas,         '80 g  — 1/2 taza en seco').
porcion(garbanzo,         '90 g  — 1/2 taza cocido').
porcion(frijol_negro,     '90 g  — 1/2 taza cocido').
porcion(edamame,          '100 g — 1 taza').
porcion(tempeh,           '100 g — 1 bloque').
porcion(soja_texturizada, '30 g  — 2 cdas en seco').
porcion(haba,             '90 g  — 1/2 taza cocida').
porcion(alubias,          '90 g  — 1/2 taza cocida').
porcion(leche_entera,     '250 ml — 1 vaso').
porcion(leche_descremada, '250 ml — 1 vaso').
porcion(yogur_griego,     '150 g — 1 taza').
porcion(queso_cottage,    '100 g — 1/2 taza').
porcion(queso_oaxaca,     '30 g  — 1 porcion').
porcion(brocoli,          '150 g — 1 taza en floretes').
porcion(espinaca,         '100 g — 2 tazas crudas').
porcion(zanahoria,        '100 g — 1 pieza').
porcion(jitomate,         '120 g — 1 pieza mediana').
porcion(pepino,           '150 g — 1/2 pepino').
porcion(calabaza,         '150 g — 1 taza en trozos').
porcion(lechuga,          '80 g  — 2 tazas').
porcion(champinon,        '100 g — 1 taza').
porcion(chayote,          '150 g — 1/2 pieza').
porcion(nopal,            '100 g — 1 nopal mediano').
porcion(chile_morron,     '100 g — 1/2 pieza').
porcion(manzana,          '150 g — 1 pieza mediana').
porcion(platano,          '120 g — 1 platano mediano').
porcion(naranja,          '150 g — 1 pieza mediana').
porcion(fresa,            '150 g — 1 taza').
porcion(mango,            '150 g — 1 taza en trozos').
porcion(sandia,           '200 g — 1 rebanada').
porcion(papaya,           '150 g — 1 taza en trozos').
porcion(kiwi,             '120 g — 2 piezas').
porcion(aguacate,         '50 g  — 1/3 aguacate').
porcion(aceite_oliva,     '10 g  — 1 cucharada').
porcion(almendra,         '28 g  — 23 almendras').
porcion(nuez,             '28 g  — 7 mitades').
porcion(chia,             '15 g  — 1 cucharada').
porcion(linaza,           '15 g  — 1 cucharada').
porcion(ajonjoli,         '15 g  — 1 cucharada').
porcion(pepita_calabaza,  '28 g  — 2 cucharadas').

% ────────────────────────────────────────────────────────────
%  ALIMENTOS TÍPICOS POR TIEMPO DE COMIDA
%  Ordenados por idoneidad nutricional para ese momento del día.
%  primer_del_grupo/4 toma el primero permitido de cada grupo.
% ────────────────────────────────────────────────────────────

alimentos_tipicos_tiempo(desayuno, [
    avena, pan_integral, tortilla_maiz,            % carbohidrato
    huevo, pavo_pecho, atun_lata,                  % proteina animal
    tofu, lentejas, haba,                          % proteina vegetal
    yogur_griego, queso_cottage, leche_descremada, % lacteo
    platano, fresa, manzana, naranja, papaya        % fruta
]).

alimentos_tipicos_tiempo(almuerzo, [
    arroz_integral, quinoa, camote, papa, pasta_integral,   % carbohidrato
    pollo_pecho, salmon, carne_res_magra, camaron, pavo_pecho, % proteina animal
    lentejas, garbanzo, frijol_negro, edamame, tempeh, alubias, % proteina vegetal
    brocoli, espinaca, chile_morron, zanahoria, nopal,         % verdura
    aguacate, aceite_oliva, almendra, pepita_calabaza           % grasa_saludable
]).

alimentos_tipicos_tiempo(cena, [
    camote, arroz_integral, quinoa, tortilla_maiz,               % carbohidrato
    salmon, pavo_pecho, camaron, pollo_pecho, sardina,           % proteina animal
    tempeh, frijol_negro, lentejas, tofu, haba,                  % proteina vegetal
    espinaca, calabaza, champinon, jitomate, chayote, pepino, chile_morron % verdura
]).

alimentos_tipicos_tiempo(snack, [
    kiwi, naranja, manzana, sandia, papaya, fresa,  % fruta
    almendra, nuez, chia, ajonjoli, pepita_calabaza, % grasa_saludable
    yogur_griego, queso_cottage, leche_descremada,  % lacteo
    edamame                                          % proteina vegetal
]).

% ────────────────────────────────────────────────────────────
%  SELECCIÓN DE ALIMENTOS
% ────────────────────────────────────────────────────────────

% Grupo 'proteina' unifica proteina_animal y proteina_vegetal
es_del_grupo(A, proteina) :-
    (alimento(A, proteina_animal, _, _, _, _) ;
     alimento(A, proteina_vegetal, _, _, _, _)), !.
es_del_grupo(A, G) :-
    alimento(A, G, _, _, _, _).

% Identifica si un alimento es fuente de proteína
es_proteina_alimento(A) :-
    alimento(A, proteina_animal, _, _, _, _).
es_proteina_alimento(A) :-
    alimento(A, proteina_vegetal, _, _, _, _).

alimento_permitido(A, Restricciones) :-
    alimento(A, _, _, _, _, _),
    \+ (member(R, Restricciones), restriccion(R, A)).

primer_del_grupo([A|_], Grupo, Restricciones, A) :-
    es_del_grupo(A, Grupo),
    alimento_permitido(A, Restricciones), !.
primer_del_grupo([_|Resto], Grupo, Restricciones, A) :-
    primer_del_grupo(Resto, Grupo, Restricciones, A).

alimento_grupo_tipico(Tiempo, Grupo, Restricciones, Alimento) :-
    alimentos_tipicos_tiempo(Tiempo, Tipicos),
    primer_del_grupo(Tipicos, Grupo, Restricciones, Alimento).

% ────────────────────────────────────────────────────────────
%  GRUPOS POR TIEMPO DE COMIDA
% ────────────────────────────────────────────────────────────

grupos_comida(desayuno, [carbohidrato, proteina, lacteo, fruta]).
grupos_comida(almuerzo, [carbohidrato, proteina, verdura, grasa_saludable]).
grupos_comida(cena,     [carbohidrato, proteina, verdura]).
grupos_comida(snack,    [fruta, grasa_saludable, lacteo]).

generar_comida(Tiempo, Restricciones, Alimentos) :-
    grupos_comida(Tiempo, Grupos),
    findall(
        A,
        (member(G, Grupos),
         alimento_grupo_tipico(Tiempo, G, Restricciones, A)),
        Alimentos0
    ),
    list_to_set(Alimentos0, Alimentos).

plan_diario(Restricciones, Plan) :-
    findall(
        Tiempo-Alimentos,
        (member(Tiempo, [desayuno, almuerzo, cena, snack]),
         generar_comida(Tiempo, Restricciones, Alimentos)),
        Plan
    ).

% ────────────────────────────────────────────────────────────
%  CÁLCULO DE CALORÍAS (Fórmula Mifflin-St Jeor)
% ────────────────────────────────────────────────────────────

factor_actividad(sedentario,  1.2).
factor_actividad(ligero,      1.375).
factor_actividad(moderado,    1.55).
factor_actividad(activo,      1.725).
factor_actividad(muy_activo,  1.9).

tmb(hombre, Peso, Altura, Edad, TMB) :-
    TMB is (10 * Peso) + (6.25 * Altura) - (5 * Edad) + 5.
tmb(mujer, Peso, Altura, Edad, TMB) :-
    TMB is (10 * Peso) + (6.25 * Altura) - (5 * Edad) - 161.

calorias_mantenimiento(Sexo, Peso, Altura, Edad, Actividad, Calorias) :-
    tmb(Sexo, Peso, Altura, Edad, TMB),
    factor_actividad(Actividad, Factor),
    Calorias is round(TMB * Factor).

ajuste_calorias(perder_grasa,          -400).
ajuste_calorias(perder_grasa_moderado, -200).
ajuste_calorias(mantener,              0).
ajuste_calorias(ganar_musculo,         300).
ajuste_calorias(ganar_musculo_rapido,  500).

calorias_objetivo(Sexo, Peso, Altura, Edad, Actividad, Objetivo, Calorias) :-
    calorias_mantenimiento(Sexo, Peso, Altura, Edad, Actividad, CalMant),
    ajuste_calorias(Objetivo, Ajuste),
    Calorias is CalMant + Ajuste.

% ────────────────────────────────────────────────────────────
%  MACRONUTRIENTES (proteína en g/kg de peso corporal)
% ────────────────────────────────────────────────────────────

proteina_por_kg(perder_grasa,          2.0).
proteina_por_kg(perder_grasa_moderado, 1.8).
proteina_por_kg(mantener,              1.5).
proteina_por_kg(ganar_musculo,         2.0).
proteina_por_kg(ganar_musculo_rapido,  2.2).

distribucion_resto(perder_grasa,          45, 55).
distribucion_resto(perder_grasa_moderado, 50, 50).
distribucion_resto(mantener,              60, 40).
distribucion_resto(ganar_musculo,         65, 35).
distribucion_resto(ganar_musculo_rapido,  65, 35).

calcular_macros(Objetivo, Calorias, Peso, ProtG, CarbosG, GrasaG) :-
    proteina_por_kg(Objetivo, MultP),
    ProtG is round(Peso * MultP),
    CalProt is ProtG * 4,
    CalResto is max(0, Calorias - CalProt),
    distribucion_resto(Objetivo, PctC, PctF),
    CarbosG is round((CalResto * PctC / 100) / 4),
    GrasaG  is round((CalResto * PctF / 100) / 9).

% ────────────────────────────────────────────────────────────
%  PLATOS SUGERIDOS
%  plato_sugerido(Tiempo, Proteina, Nombre, Instrucciones).
% ────────────────────────────────────────────────────────────

% — Desayuno —
plato_sugerido(desayuno, huevo,
    'Bowl de huevo revuelto con vegetales',
    'Bate 2 huevos con sal y pimienta. Saltea espinaca y chile morron 2 min con aceite. Agrega el huevo y cocina 3 min a fuego medio. Sirve sobre avena o tostadas integrales.').

plato_sugerido(desayuno, tofu,
    'Scramble de tofu con especias',
    'Desmenuza 100 g de tofu con tenedor. Saltea con aceite, curcuma, ajo en polvo y sal 5 min. Agrega espinaca o chile morron picado. Acompana con fruta fresca.').

plato_sugerido(desayuno, pavo_pecho,
    'Tostadas de pavo con aguacate y jitomate',
    'Tuesta 2 rebanadas de pan integral. Coloca laminas de pavo, rodajas de aguacate y jitomate. Sazona con sal, pimienta y jugo de limon.').

plato_sugerido(desayuno, atun_lata,
    'Tostadas de atun con jitomate y limon',
    'Mezcla 100 g de atun escurrido con cilantro picado y jugo de limon. Unta sobre pan integral tostado con jitomate en rodajas y aguacate.').

plato_sugerido(desayuno, lentejas,
    'Bowl energetico de lentejas con avena y fruta',
    'Cuece 80 g de lentejas 20 min. Mezcla con avena preparada, platano en rodajas y una cucharada de chia. Sazona con canela y un poco de miel (opcional).').

plato_sugerido(desayuno, haba,
    'Tostadas de habas con jitomate y epazote',
    'Calienta 90 g de habas cocidas con ajo, sal y epazote. Acompana con tostadas o tortillas y jitomate fresco. Agrega limon al gusto.').

% — Almuerzo —
plato_sugerido(almuerzo, pollo_pecho,
    'Pechuga a la plancha con arroz integral y brocoli',
    'Marina 150 g de pechuga con limon, ajo, oregano y sal por 20 min. Cocina a la plancha 6-7 min por lado. Sirve con 80 g de arroz integral cocido y brocoli al vapor. Agrega aguacate.').

plato_sugerido(almuerzo, salmon,
    'Salmon al horno con quinoa y espinaca salteada',
    'Sazona 130 g de salmon con ajo, eneldo, sal y limon. Hornea a 200 grados C por 15 min. Sirve sobre quinoa cocida con espinaca salteada en aceite de oliva.').

plato_sugerido(almuerzo, carne_res_magra,
    'Bistec magro a la plancha con arroz y verduras',
    'Sazona 120 g de bistec con sal, pimienta y comino. Sella 4 min por lado a fuego alto. Sirve con arroz integral, zanahoria cocida y brocoli al vapor.').

plato_sugerido(almuerzo, camaron,
    'Camarones al ajillo con arroz y brocoli',
    'Saltea 100 g de camarones con ajo, jugo de limon, aceite y sal por 4 min. Sirve sobre arroz integral con brocoli al vapor. Decora con cilantro fresco.').

plato_sugerido(almuerzo, pavo_pecho,
    'Filete de pavo a la plancha con quinoa y garbanzo',
    'Cocina 150 g de pavo con hierbas 6 min por lado. Acompana con quinoa cocida, espinaca salteada y media taza de garbanzo. Agrega aguacate.').

plato_sugerido(almuerzo, lentejas,
    'Sopa de lentejas con verduras y limon',
    'Sofrie cebolla, ajo y jitomate. Agrega 80 g de lentejas y 2 tazas de caldo de verduras. Cuece 25 min. Sazona con comino, sal y jugo de limon. Sirve con tortilla de maiz.').

plato_sugerido(almuerzo, garbanzo,
    'Bowl de garbanzo con quinoa y aguacate',
    'Mezcla 90 g de garbanzo cocido, quinoa, brocoli al vapor y aguacate en cubos. Sazona con limon, sal y comino. Sirve tibio o frio como ensalada.').

plato_sugerido(almuerzo, frijol_negro,
    'Tazon de frijol negro con arroz integral y espinaca',
    'Calienta 90 g de frijol negro con ajo, epazote y sal. Sirve sobre arroz integral con espinaca salteada y aguacate. Agrega salsa verde al gusto.').

plato_sugerido(almuerzo, edamame,
    'Bowl de edamame con quinoa y verduras asiaticas',
    'Cuece 100 g de edamame 5 min. Mezcla con quinoa, brocoli, zanahoria rallada y aguacate. Sazona con salsa de soya baja en sodio y aceite de ajonjoli.').

plato_sugerido(almuerzo, tempeh,
    'Tempeh marinado con arroz integral y brocoli',
    'Corta 100 g de tempeh en cubos. Marina 15 min en salsa de soya baja en sodio, jengibre rallado, ajo y limon. Saltea en sarten 5 min. Sirve con arroz integral y brocoli al vapor.').

plato_sugerido(almuerzo, alubias,
    'Estofado de alubias con arroz y zanahoria',
    'Sofrie ajo y cebolla 2 min. Agrega 90 g de alubias cocidas, zanahoria en cubos y caldo. Cuece 15 min. Sazona con tomillo, sal y pimienta. Sirve sobre arroz integral.').

% — Cena —
plato_sugerido(cena, salmon,
    'Salmon a la plancha con camote y espinaca',
    'Sazona 130 g de salmon con limon, sal y eneldo. Cocina a la plancha 5 min por lado. Sirve con camote rostizado al horno a 200 grados C por 25 min y espinaca salteada con ajo.').

plato_sugerido(cena, pavo_pecho,
    'Filete de pavo al vapor con verduras salteadas',
    'Cuece 150 g de pavo al vapor con hierbas por 20 min. Saltea calabaza y champinon en aceite de oliva 5 min. Sirve con camote cocido y jugo de limon.').

plato_sugerido(cena, camaron,
    'Camarones al ajillo con camote y calabaza',
    'Saltea 100 g de camarones con ajo, aceite y chile seco 4 min. Aparte, saltea calabaza y champinon. Sirve con camote cocido. Sazona todo con sal y limon.').

plato_sugerido(cena, pollo_pecho,
    'Pollo horneado con camote y champinon',
    'Hornea 150 g de pechuga con ajo, paprika y sal a 190 grados C por 25 min. Acompana con camote en cubos y champinones salteados en aceite de oliva.').

plato_sugerido(cena, sardina,
    'Sardinas a la plancha con camote y espinaca',
    'Asa o calienta 100 g de sardinas. Sirve con camote al vapor, espinaca salteada con ajo y jitomate en rodajas. Agrega limon y sal al gusto.').

plato_sugerido(cena, tempeh,
    'Tempeh a la sarten con camote y champinon',
    'Corta tempeh en cubos, marina con sal, ajo y paprika 10 min. Saltea 6 min con champinon y chile morron. Sirve con camote al vapor o rostizado.').

plato_sugerido(cena, frijol_negro,
    'Sopa de frijol negro con tortilla y espinaca',
    'Licua 90 g de frijoles cocidos con caldo de verduras, ajo y sal. Calienta y sirve con espinaca fresca, chile morron y tortillas calientes.').

plato_sugerido(cena, lentejas,
    'Estofado ligero de lentejas con camote y verduras',
    'Sofrie ajo y cebolla. Agrega lentejas cocidas, camote en cubos, zanahoria y caldo. Cuece 15 min. Sazona con comino, sal y pimienta negra.').

plato_sugerido(cena, tofu,
    'Tofu a la plancha con camote y espinaca',
    'Presiona el tofu para escurrir. Sazona con sal, pimienta y paprika. Dora en sarten 4 min por lado con aceite. Sirve con camote al vapor y espinaca salteada con ajo.').

plato_sugerido(cena, haba,
    'Habas guisadas con camote y chile morron',
    'Cuece 90 g de habas con epazote y sal. Saltea con chile morron, jitomate y ajo 5 min. Sirve con camote y tortillas de maiz.').

% ────────────────────────────────────────────────────────────
%  ADEREZOS Y SALSAS
%  aderezo(Id, Nombre, Instrucciones).
%  aderezo_recomendado(Tiempo, [Lista de Ids]).
% ────────────────────────────────────────────────────────────

aderezo(limon_cilantro,
    'Aderezo limon-cilantro',
    'Mezcla jugo de 2 limones, 1 diente de ajo rallado, cilantro fresco picado y una pizca de sal. Ideal para pollo, verduras y ensaladas verdes.').

aderezo(vinagreta,
    'Vinagreta basica',
    'Bate 2 cdas de aceite de oliva, 1 cda de vinagre de manzana, 1 cdita de mostaza Dijon, sal y pimienta. Emulsionar bien antes de servir. Para ensaladas y salmon.').

aderezo(salsa_verde,
    'Salsa verde casera',
    'Asa 6 tomates verdes y 2 chiles serranos en comal o sarten seco 5 min. Licua con 1/4 de cebolla, cilantro y sal. Cuece en sarten 5 min mas. Rinde para 4 porciones.').

aderezo(pico_gallo,
    'Pico de gallo',
    'Pica finamente 2 jitomates, 1/4 de cebolla, 1 chile serrano y cilantro al gusto. Mezcla con jugo de limon y sal. Reposa 10 min antes de servir.').

aderezo(tahini,
    'Salsa tahini (pasta de ajonjoli)',
    'Licua 3 cdas de ajonjoli tostado con 1 cda de aceite de oliva, jugo de limon, sal y agua al gusto hasta obtener consistencia cremosa. Ideal para bowl de verduras.').

aderezo(mojo_ajo,
    'Mojo de ajo',
    'Pica finamente 4 dientes de ajo. Sofrie en 2 cdas de aceite de oliva a fuego bajo 2 min. Agrega jugo de medio limon, oregano y sal. Usa sobre pollo, camaron o verduras rostizadas.').

aderezo_recomendado(desayuno, []).
aderezo_recomendado(almuerzo, [limon_cilantro, salsa_verde, pico_gallo]).
aderezo_recomendado(cena,     [limon_cilantro, vinagreta, mojo_ajo]).
aderezo_recomendado(snack,    []).

% ────────────────────────────────────────────────────────────
%  CONSEJOS Y ALERTAS MÉDICAS
% ────────────────────────────────────────────────────────────

consejo(perder_grasa,
    'Alta proteina para preservar musculo mientras quemas grasa. Combina entrenamiento de fuerza con cardio moderado. Duerme 7-9 horas: el cortisol alto por falta de sueno bloquea la perdida de grasa. Bebe 2-3 litros de agua diarios.').

consejo(perder_grasa_moderado,
    'Deficit moderado para una perdida de grasa sostenible sin sacrificar musculo ni energia. Come cada 3-4 horas para mantener el metabolismo activo. Incluye 20-30 min de cardio 3 veces por semana.').

consejo(mantener,
    'Mantener consistencia en horarios de comida. Si el peso sube, reduce ligeramente los carbohidratos; si baja, aumentalos. El mantenimiento requiere ajustes finos, no cambios drasticos.').

consejo(ganar_musculo,
    'Entrena con pesas 3-4 veces por semana con progresion de cargas. Consume proteina dentro de los 60 min post-entrenamiento. La consistencia diaria en alimentacion y entrenamiento supera a cualquier suplemento.').

consejo(ganar_musculo_rapido,
    'Superavit moderado para minimizar ganancia de grasa. Prioriza ejercicios compuestos como sentadilla, peso muerto y press banca. Monitorea mensualmente tu composicion corporal y ajusta el plan.').

alerta_restriccion(diabetico,
    'Eres diabetico: consulta a tu medico antes de iniciar este plan. Monitorea tu glucosa constantemente y evita ayunos prolongados.').
alerta_restriccion(hipertenso,
    'Tienes hipertension: reduce el sodio al minimo. Valida este plan con tu cardiologo antes de iniciarlo.').

% ────────────────────────────────────────────────────────────
%  DIAGNÓSTICO PRINCIPAL
% ────────────────────────────────────────────────────────────

diagnostico(Sexo, Peso, Altura, Edad, Actividad, Objetivo, Restricciones, Resultado) :-
    calorias_objetivo(Sexo, Peso, Altura, Edad, Actividad, Objetivo, Calorias),
    calcular_macros(Objetivo, Calorias, Peso, ProtG, CarbosG, GrasaG),
    plan_diario(Restricciones, Plan),
    consejo(Objetivo, Consejo),
    findall(A, (member(R, Restricciones), alerta_restriccion(R, A)), Alertas),
    Resultado = resultado(
        calorias(Calorias),
        macros(ProtG, CarbosG, GrasaG),
        plan(Plan),
        consejo(Consejo),
        alertas(Alertas)
    ).

% ────────────────────────────────────────────────────────────
%  SISTEMA DE EXPLICACIÓN DEL RAZONAMIENTO
%  El sistema puede justificar cada decisión que toma,
%  trazando el camino de inferencia paso a paso.
% ────────────────────────────────────────────────────────────

% Paso 1: Explica cómo se llegó al total calórico
razonamiento_calorico(Sexo, Peso, Altura, Edad, Actividad, Objetivo, Exp) :-
    tmb(Sexo, Peso, Altura, Edad, TMB),
    TMBr is round(TMB),
    factor_actividad(Actividad, Factor),
    CalMant is round(TMB * Factor),
    ajuste_calorias(Objetivo, Ajuste),
    CalFinal is CalMant + Ajuste,
    format(atom(Exp),
        'Formula Mifflin-St Jeor (~w, ~w kg, ~w cm, ~w anos) = ~w kcal base. Factor de actividad (~w) x~w -> mantenimiento ~w kcal. Ajuste por objetivo ~w = ~w kcal. Meta diaria = ~w kcal.',
        [Sexo, Peso, Altura, Edad, TMBr, Actividad, Factor, CalMant, Objetivo, Ajuste, CalFinal]).

% Paso 2: Explica por qué ese gramaje de proteína
razonamiento_proteina(Objetivo, Peso, ProtG, Exp) :-
    proteina_por_kg(Objetivo, MultP),
    format(atom(Exp),
        'Estandar deportivo para ~w = ~w g proteina/kg. ~w kg x ~w g/kg = ~w g/dia. Calculado sobre peso corporal, no sobre calorias, para no exceder ni escasear independiente del deficit o superavit.',
        [Objetivo, MultP, Peso, MultP, ProtG]).

% Paso 3: Explica qué se excluyó por cada restricción activa
razonamiento_restriccion([], 'Sin restricciones activas. Todos los alimentos de la base de conocimientos estan disponibles.') :- !.
razonamiento_restriccion(Restricciones, Exp) :-
    findall(
        Linea,
        (member(R, Restricciones),
         findall(A, restriccion(R, A), Excluidos),
         length(Excluidos, N),
         atomic_list_concat(Excluidos, ', ', ExclStr),
         format(atom(Linea), '[~w -> ~w alimentos excluidos: ~w]', [R, N, ExclStr])),
        Lineas
    ),
    atomic_list_concat(Lineas, ' ', Cuerpo),
    format(atom(Exp), 'Restricciones aplicadas: ~w', [Cuerpo]).

% Paso 4: Explica la selección de alimentos para cada tiempo de comida.
% Para cada grupo del tiempo, muestra cuál fue el primer alimento
% disponible en la lista de prioridad que pasó el filtro de restricciones.
razonamiento_seleccion(Tiempo, Restricciones, Exp) :-
    grupos_comida(Tiempo, Grupos),
    alimentos_tipicos_tiempo(Tiempo, Tipicos),
    findall(
        Frag,
        (member(G, Grupos),
         (primer_del_grupo(Tipicos, G, Restricciones, A) ->
             format(atom(Frag), '~w=~w', [G, A])
         ;
             format(atom(Frag), '~w=sin_opciones', [G])
         )),
        Frags
    ),
    atomic_list_concat(Frags, ', ', Detalle),
    format(atom(Exp),
        '~w: recorre lista de prioridad -> ~w.',
        [Tiempo, Detalle]).

% Punto de entrada del módulo de explicación
explicar(Sexo, Peso, Altura, Edad, Actividad, Objetivo, Restricciones, ProtG,
         ExpCal, ExpProt, ExpRest, ExpD, ExpA, ExpC, ExpS) :-
    razonamiento_calorico(Sexo, Peso, Altura, Edad, Actividad, Objetivo, ExpCal),
    razonamiento_proteina(Objetivo, Peso, ProtG, ExpProt),
    razonamiento_restriccion(Restricciones, ExpRest),
    razonamiento_seleccion(desayuno, Restricciones, ExpD),
    razonamiento_seleccion(almuerzo, Restricciones, ExpA),
    razonamiento_seleccion(cena,     Restricciones, ExpC),
    razonamiento_seleccion(snack,    Restricciones, ExpS).
