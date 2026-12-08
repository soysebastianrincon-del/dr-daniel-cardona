# encoding: utf-8
#
# Contenido ampliado de cada cirugía (lo usa build.rb).
# Son textos médicos generales: el doctor debe validarlos (ver pendientes.md).
# Para editar un texto, cámbialo aquí y corre `ruby build.rb`.

SERVICE_CONTENT = {
  "lipoescultura-vaser" => {
    what_title: "¿Qué es la lipoescultura VASER?",
    faq_title: "Dudas sobre la lipoescultura",
    keyword: "lipoescultura VASER en Bogotá",
    what: [
      "La lipoescultura es una cirugía de contorno corporal que retira grasa localizada en zonas que no responden a la dieta ni al ejercicio. No es un tratamiento para bajar de peso: su objetivo es mejorar la proporción y la definición del cuerpo.",
      "Con tecnología VASER se aplica energía de ultrasonido que ayuda a emulsificar la grasa antes de aspirarla. Esto permite trabajar con más precisión en zonas difíciles y cuidar los tejidos que rodean la grasa.",
      "En la valoración el Dr. Cardona revisa la calidad de tu piel, la distribución de la grasa y tu salud general para definir qué zonas tratar y si conviene combinarla con otro procedimiento.",
    ],
    types_title: "Zonas que se pueden tratar",
    types: [
      ["Abdomen y cintura", "Define la cintura y reduce la grasa abdominal localizada."],
      ["Espalda y flancos", "Mejora la transición entre la espalda, la cintura y la cadera."],
      ["Brazos", "Reduce el volumen de la cara posterior del brazo."],
      ["Muslos y rodillas", "Corrige depósitos de grasa en la cara interna y externa de los muslos."],
    ],
    not_for: [
      "Si buscas bajar de peso: la lipoescultura no reemplaza la dieta ni el ejercicio",
      "Si hay flacidez importante de piel, que puede necesitar otra técnica",
      "Si tienes condiciones de salud que aumenten el riesgo quirúrgico; se revisan en la valoración",
    ],
    how: [
      ["Marcación", "Antes de la cirugía se marcan las zonas a tratar con el paciente de pie."],
      ["Anestesia", "El tipo de anestesia se define según las zonas y el plan quirúrgico."],
      ["Emulsificación con VASER", "El ultrasonido ayuda a separar la grasa a través de incisiones pequeñas."],
      ["Aspiración y modelado", "Se retira la grasa y se trabaja el contorno buscando un resultado armónico."],
    ],
    recovery: [
      ["Primeros días", "Reposo relativo, prenda de compresión y control del dolor con las indicaciones médicas."],
      ["Primeras semanas", "Drenajes linfáticos, uso continuo de la faja y regreso progresivo a la actividad diaria."],
      ["Resultado", "La inflamación baja de forma gradual; el contorno final se aprecia con el paso de los meses."],
    ],
    faq: [
      ["¿La lipoescultura sirve para bajar de peso?", "No. Retira grasa localizada para mejorar el contorno. Funciona mejor en personas con un peso estable."],
      ["¿Qué diferencia hay entre lipoescultura y liposucción?", "La liposucción retira grasa. La lipoescultura usa esa técnica con el objetivo de modelar la silueta y, en algunos casos, se combina con transferencia de grasa a otras zonas."],
      ["¿Cuánto tiempo se usa la faja?", "Depende de cada caso. El Dr. Cardona te indica el tiempo y el tipo de prenda en los controles."],
      ["¿Cuándo puedo volver a trabajar?", "Depende del tipo de trabajo y de las zonas tratadas. En la valoración se define un tiempo estimado para tu caso."],
    ],
  },

  "mamoplastia" => {
    what_title: "¿Qué es la mamoplastia?",
    faq_title: "Dudas sobre la mamoplastia",
    keyword: "mamoplastia en Bogotá",
    what: [
      "La mamoplastia es la cirugía que modifica el tamaño, la forma o la posición de las mamas. Incluye el aumento con implantes, el levantamiento o pexia, la reducción y combinaciones de estas técnicas.",
      "La elección depende de tu anatomía, la calidad de la piel, el volumen que tienes y el resultado que buscas. En la valoración se habla del tamaño, del tipo de implante cuando aplica, de la ubicación de las cicatrices y de tus expectativas.",
      "El objetivo es un resultado proporcionado con tu cuerpo, no un tamaño predefinido.",
    ],
    types_title: "Tipos de mamoplastia",
    types: [
      ["Aumento mamario", "Implantes para dar volumen y mejorar la simetría."],
      ["Pexia o levantamiento", "Reposiciona la mama y la areola cuando hay caída."],
      ["Reducción mamaria", "Disminuye el volumen cuando las mamas grandes causan molestias físicas."],
      ["Cambio o retiro de implantes", "Para implantes antiguos, rotos o que ya no van con lo que buscas."],
    ],
    not_for: [
      "Si estás en embarazo o lactancia",
      "Si planeas un embarazo pronto: conviene hablarlo en la valoración",
      "Si tienes condiciones de salud no controladas",
    ],
    how: [
      ["Planeación", "Se definen la técnica, el tamaño y la ubicación de las cicatrices según tu anatomía."],
      ["Anestesia", "La cirugía se realiza en quirófano con el tipo de anestesia que indique el plan."],
      ["Cirugía", "Se coloca, cambia o retira el implante, o se remodela el tejido mamario, según el caso."],
      ["Cierre y vendaje", "Se cierra por planos y se coloca un brasier postquirúrgico."],
    ],
    recovery: [
      ["Primeros días", "Reposo relativo, brasier postquirúrgico y analgésicos según la indicación médica."],
      ["Primeras semanas", "Evitar esfuerzos con los brazos y el ejercicio de impacto; controles programados."],
      ["Resultado", "Las mamas se acomodan con los meses y la cicatriz madura de forma progresiva."],
    ],
    faq: [
      ["¿Cómo se elige el tamaño del implante?", "Se define en la valoración según tus medidas, la calidad del tejido y lo que buscas. Lo importante es la armonía con tu cuerpo, no solo el tamaño."],
      ["¿Se puede hacer levantamiento y cambio de implantes al tiempo?", "En muchos casos sí. Se evalúa en la valoración según la calidad de la piel y la posición de la mama."],
      ["¿Qué pasa si mi implante se rompió?", "Se valora con examen físico e imágenes y se define si conviene cambiarlo o retirarlo."],
      ["¿Dónde quedan las cicatrices?", "Depende de la técnica: alrededor de la areola, en el surco bajo la mama o en forma de ancla en levantamientos y reducciones."],
    ],
  },

  "mommy-makeover" => {
    what_title: "¿Qué es el mommy makeover?",
    faq_title: "Dudas sobre el mommy makeover",
    keyword: "mommy makeover en Bogotá",
    what: [
      "El embarazo y la lactancia cambian el abdomen y las mamas: flacidez de la piel, separación de los músculos abdominales (diástasis) y mamas con menos volumen o caídas.",
      "El mommy makeover reúne en un plan los procedimientos que corrigen esos cambios, en general abdominoplastia, mamoplastia y lipoescultura, en una o varias cirugías según cada caso.",
      "El plan se define en la valoración teniendo en cuenta tu salud, el tiempo desde tu último embarazo y si planeas tener más hijos.",
    ],
    types_title: "Qué puede incluir",
    types: [
      ["Abdominoplastia", "Retira el exceso de piel del abdomen y repara la diástasis."],
      ["Mamoplastia", "Aumento, levantamiento o ambos, para recuperar forma y volumen."],
      ["Lipoescultura", "Define la cintura, la espalda y los flancos."],
    ],
    not_for: [
      "Si planeas otro embarazo pronto",
      "Si tu peso todavía no está estable",
      "Si todavía estás lactando",
    ],
    how: [
      ["Plan quirúrgico", "Se decide qué procedimientos se combinan y si se hacen en una o dos cirugías."],
      ["Anestesia", "Se define según la duración y los procedimientos del plan."],
      ["Cirugía", "Se realizan los procedimientos acordados, cuidando la seguridad y la armonía del resultado."],
      ["Recuperación acompañada", "Controles, terapias y cuidados en casa durante las primeras semanas."],
    ],
    recovery: [
      ["Primeros días", "Reposo, faja y brasier postquirúrgico. Al caminar se ajusta la postura por la cirugía de abdomen."],
      ["Primeras semanas", "Drenajes linfáticos, controles y regreso progresivo a la rutina. Se recomienda tener apoyo en casa con los niños."],
      ["Resultado", "El contorno se define con los meses, a medida que baja la inflamación."],
    ],
    faq: [
      ["¿Cuánto tiempo después del embarazo me puedo operar?", "Se recomienda haber terminado la lactancia y tener un peso estable. El tiempo exacto se define en la valoración."],
      ["¿Se hace todo en una sola cirugía?", "Depende de tu salud y del plan. A veces se hace en un tiempo quirúrgico y otras en dos."],
      ["¿Qué es la diástasis abdominal?", "Es la separación de los músculos rectos del abdomen. Es frecuente después del embarazo y se puede reparar durante la abdominoplastia."],
      ["¿Puedo tener hijos después?", "Sí, pero un nuevo embarazo puede cambiar los resultados. Por eso se recomienda operarse cuando ya no se planean más embarazos."],
    ],
  },

  "brazos" => {
    what_title: "¿Cómo se mejora el contorno de los brazos?",
    faq_title: "Dudas sobre la cirugía de brazos",
    keyword: "cirugía de brazos en Bogotá",
    what: [
      "El volumen en los brazos puede deberse a grasa localizada, a lipedema o a exceso de piel. Identificar la causa es el primer paso, porque de eso depende la técnica.",
      "Cuando el problema es grasa y la piel tiene buena elasticidad, la liposucción puede ser suficiente. Cuando hay exceso de piel, por ejemplo después de bajar mucho de peso, se considera la braquioplastia, que retira piel y deja una cicatriz en la cara interna del brazo.",
      "Si el volumen se debe a lipedema, el manejo sigue los mismos principios del protocolo LegSculpt360: cirugía cuando aplica, terapia conservadora y seguimiento.",
    ],
    types_title: "Opciones según la causa",
    types: [
      ["Liposucción de brazos", "Para grasa localizada con buena calidad de piel."],
      ["Braquioplastia", "Retira el exceso de piel cuando hay flacidez marcada."],
      ["Lipedema de brazos", "Manejo integral cuando el lipedema también afecta los brazos."],
    ],
    not_for: [
      "Si el volumen es de músculo y no de grasa",
      "Si tu peso todavía está cambiando",
      "Si tienes condiciones de salud no controladas",
    ],
    how: [
      ["Diagnóstico", "Se define si el volumen es grasa, lipedema o exceso de piel."],
      ["Marcación", "Se marcan las zonas a tratar y, en la braquioplastia, la ubicación de la cicatriz."],
      ["Cirugía", "Liposucción, retiro de piel o ambas, según el plan."],
      ["Compresión", "Se coloca una prenda de compresión para los brazos."],
    ],
    recovery: [
      ["Primeros días", "Prenda de compresión y evitar cargar peso con los brazos."],
      ["Primeras semanas", "Drenajes linfáticos y regreso progresivo a la actividad."],
      ["Resultado", "El contorno se define a medida que baja la inflamación; en la braquioplastia la cicatriz madura con los meses."],
    ],
    faq: [
      ["¿Liposucción o braquioplastia?", "Depende de la calidad de la piel y de cuánto exceso hay. Se define en la valoración."],
      ["¿Se nota la cicatriz?", "La liposucción deja incisiones pequeñas. La braquioplastia deja una cicatriz en la cara interna del brazo que mejora con el tiempo."],
      ["¿El lipedema afecta los brazos?", "Sí. En algunas pacientes el lipedema también aparece en los brazos y se maneja dentro del mismo plan."],
    ],
  },
}

# Contenido extra para la página de lipedema
LIPEDEMA_STAGES = [
  ["Etapa 1", "Piel lisa, con nódulos pequeños que se sienten al tacto debajo de la piel."],
  ["Etapa 2", "Piel irregular, con nódulos más grandes y zonas que se hunden."],
  ["Etapa 3", "Lóbulos de grasa y tejido que cuelga, sobre todo en muslos y rodillas."],
]

LIPEDEMA_FAQ = [
  ["¿La cirugía de lipedema es una liposucción estética?", "No. Aunque usa técnicas de liposucción, su objetivo es retirar el tejido afectado para reducir el dolor y la pesadez y mejorar la movilidad, cuidando el sistema linfático."],
  ["¿El lipedema vuelve después de la cirugía?", "El lipedema es una condición crónica. Por eso el protocolo LegSculpt360 incluye terapia conservadora y seguimiento durante un año para mantener los resultados."],
  ["¿Tengo que usar compresión después de la cirugía?", "Sí. La compresión hace parte de la recuperación y del manejo a largo plazo. El tiempo y el tipo de prenda los define el doctor."],
  ["¿Cuál es la diferencia entre lipedema y celulitis?", "La celulitis es un cambio de la piel. El lipedema es una acumulación anormal de grasa, simétrica y dolorosa, que no responde a la dieta ni al ejercicio. El diagnóstico se hace en la valoración."],
]
