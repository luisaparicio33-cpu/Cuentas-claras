# Antiva v4.7: instalación y publicación

## v6.3.0 — Tipo de cambio automático con historial
- Cotización USD automática (solo con pesos como moneda principal y USD como segunda): dólar oficial vendedor. Historial diario desde ArgentinaDatos (api.argentinadatos.com/v1/cotizaciones/dolares/oficial) y valor del día desde DolarApi (dolarapi.com/v1/dolares/oficial). Se actualiza al abrir, como mucho cada 6 horas; sin internet usa el último guardado. Verificado desde el navegador: ambas responden y permiten la consulta desde una web (CORS).
- Historial guardado en el respaldo (tcHist); correcciones manuales por día (tcMan) desde Ajustes → Corregir.
- Resultados en USD al promedio del mes (días hábiles). Lo expuesto en USD (cuentas, inversiones, deuda USD de tarjetas) al cierre del período.
- Diferencia de cambio: nueva línea del estado de resultados y del control "Desde la apertura" (posición neta en USD × variación del tipo de cambio). El control sigue cerrando en cero.
- Operaciones entre monedas (compra/venta de dólares, gasto en USD desde cuenta en pesos): guardan el tipo de cambio de la operación; el formulario lo pide y propone el oficial del día. Las existentes se fijaron con la cotización que tenías cargada, así los saldos no cambian.
- Ajustes → Preferencias: cotización actual, fecha, Actualizar, Corregir y tabla de promedio y cierre por mes.
- Lo ejecutado y el ahorro % no incluyen la diferencia de cambio (miden ingresos y gastos); el estado de resultados sí.
- sw.js: caché cc-v51.

## v6.2.1
- Títulos de las tarjetas internas (Agenda, Gastos, Análisis, Cuentas, Conciliar, Ajustes y formularios): el emoji inicial se reemplaza por el ícono de línea blanco sobre violeta, como en el Inicio. Es automático para cualquier título nuevo que empiece con uno de los emojis mapeados.
- sw.js: caché cc-v50.

## v6.2.0 — Apertura patrimonial (fecha de inicio)
- Ajustes → Inicio de registros: fecha desde la que la app registra tu economía. En datos existentes se toma automáticamente el primer movimiento de una cuenta (no tarjeta) y queda guardada.
- Todo lo fechado antes del inicio (cuotas anteriores, consumos de tarjeta previos, compras viejas cargadas como normales) cuenta para vencimientos, deuda, liquidez y patrimonio, pero no para resultados, Lo ejecutado, ahorro %, promedios, cashflow real ni recomendaciones. Es un filtro: no modifica ningún movimiento.
- Si el inicio no es día 1, ese mes es parcial: aparece en el estado de resultados y en la evolución, pero queda fuera de los indicadores. Los indicadores arrancan el primer mes completo.
- Situación patrimonial → Desde la apertura: patrimonio de apertura + resultado acumulado + revalúo de inversiones = patrimonio de hoy (caja + inversiones − tarjetas). Si no cierra, muestra la diferencia sin explicar.
- Las inversiones con valor cargado después del inicio se toman en la apertura con ese primer valor (antes figuraban en cero y distorsionaban la evolución).
- Cambiar la fecha de inicio pide PIN si hay resúmenes de tarjeta pagados con cierre posterior.
- Movimientos: aviso de cuántos movimientos del mes son anteriores al inicio.
- sw.js: caché cc-v49.

## v6.1.1
- "Elegir otro…": en cualquier gasto (propio o de la adicional) se puede elegir a mano a qué gasto agendado vincularlo, entre todos los pendientes cerca de la fecha (±70 días), con mes, vencimiento, tarjeta, plástico e importe estimado.
- Mejor detección por nombre: "Edet" ahora reconoce "EDETSA" (abreviaturas y prefijos).

## v6.1 — Vincular gastos con lo agendado
- Un gasto cargado suelto (propio o de la adicional) se puede vincular a un gasto fijo agendado: deja de contarse dos veces (sale del proyectado y de la estimación del resumen).
- Agenda: bloque "¿Es un pago agendado?" con los gastos de los últimos 60 días que se parecen a un fijo pendiente (por nombre, concepto, tarjeta/plástico, importe y fecha) → Vincular / No es.
- En el formulario y en los gastos de la adicional: "¿Es el pago de un gasto agendado?" con las opciones más probables, y Desvincular.
- Al llegar gastos nuevos de la adicional, avisa si alguno parece un pago agendado.
- La sincronización conserva el vínculo hecho por el titular.

## v6.0.1 — Ayuda rediseñada y revisada
- Ayuda con el diseño de la marca: tarjetas violeta suave con íconos de línea blancos sobre violeta, agrupadas en Para empezar, Uso diario, Tarjetas y resúmenes, Tus números.
- Tutorial, recorridos, ventanas ⓘ, Atajos y Glosario con los mismos íconos de marca (sin emoji); la primera pantalla del tutorial muestra el logo.
- Contenidos revisados: se quitaron 15 textos de funciones que ya no existen; actualizados Por vencer, Preferencias, Vías de pago (archivar), recorridos de Inicio, Análisis y Ajustes; agregada ayuda de la pantalla Adicional; el tutorial suma "Movimientos cerrados" y "Registrar ajuste".
- Corregido: los botones ⓘ habían quedado con el estilo de los íconos nuevos; vuelven a su círculo original.

## v6.0 — Movimientos cerrados e integridad de datos
- Un movimiento queda **cerrado** cuando: alguna cuota cae en un resumen de tarjeta pagado; está conciliado con un resumen bancario; o entra en un arqueo de efectivo.
- Cerrado: se puede cambiar concepto, descripción, quién y hora. No se puede cambiar importe, moneda, fecha, cuotas, vía de pago, plástico ni borrarlo (también se respeta al guardar, en la conciliación y en las correcciones a la adicional).
- **Registrar ajuste**: con el importe correcto, la app registra la diferencia con fecha de hoy, vinculada al original.
- **Desbloquear** (excepcional): con PIN/huella; el movimiento queda marcado "editado después del cierre".
- Conceptos con historia: no se borran; se archivan o se fusionan.
- Cuentas/tarjetas/inversiones con historia: no se borran (se archivan con saldo cero); tipo y moneda bloqueados; saldo inicial bloqueado si hay resúmenes conciliados o pagados (desbloqueo con PIN).
- Tarjetas: al pagar un resumen se guardan sus fechas reales y quedan fijas; cambiar los días habituales rige desde el próximo.
- Gastos fijos y préstamos con pagos: no se borran, se finalizan.
- Lo proyectado: cada compromiso se abre tocándolo; texto "queda la cuota 6 de 6".

## v5.9.2
- Análisis → Lo proyectado → "Cuándo termina cada compromiso": lista todas las compras en cuotas (antes mostraba solo las 15 que terminaban primero), no cuenta cuotas de resúmenes ya pagados, muestra plástico (titular/adicional), cuotas que quedan, cuota, total que falta pagar y última cuota; "Ver todos" despliega el resto.
- Tableros de Análisis y Cuentas con el mismo diseño que el Inicio: fondo violeta suave, ícono de marca blanco sobre violeta y títulos grandes.

## v5.9.1 — Ayuda actualizada
- Tutorial: 15 pantallas (nuevas: El inicio de un vistazo, Tus estados; actualizadas: tarjetas y pago de resúmenes, efectivo, análisis, familia y correcciones, conciliación de tarjetas y bancos, datos y bloqueo, primeros pasos).
- Ayuda: accesos directos nuevos (Inicio, Tus estados, Conciliar resúmenes, Bloqueo y privacidad).
- Botones ⓘ y recorridos: Cuentas (4 sub-tarjetas), Inversiones, Bloqueo de la app; textos de Inicio, Cuentas, Análisis, Ajustes, Importar resumen y Respaldo.
- Glosario: 13 términos nuevos (disponible, descubierto, patrimonio neto, activo/pasivo corriente y no corriente, devengado, estado de resultados, situación financiera, liquidez a 30 días, meses de cobertura, financiado en cuotas, inversión, bloqueo).
- Atajos: huella o rostro.
- Todo en español e inglés.

## v5.9 — Bloqueo de la app
- Ajustes → Bloqueo de la app: PIN de 4 o 6 dígitos (guardado como hash PBKDF2, nunca en texto) y huella/rostro del teléfono (WebAuthn, autenticador del dispositivo).
- Pide desbloqueo al abrir y al volver después del tiempo elegido (al instante, 1, 5 o 15 min). Al pasar a segundo plano oculta la pantalla (no se ve en "apps recientes").
- "Olvidé mi PIN": se verifica con huella/rostro y se elige uno nuevo.
- 5 intentos fallidos: espera de 30 s que se duplica.
- La configuración del bloqueo es por teléfono: no viaja en los respaldos ni en la sincronización.
- Los datos todavía no están cifrados (etapa 2).

## v5.8 — Estados: disponible, patrimonial, resultados y financiera
- Inicio: arriba "Disponible hoy" (efectivo + bancos + billeteras, USD convertidos) con lo que vence en 30 días, lo que queda y cuánto podés gastar por día. Sale la barra "Libre para gastar".
- Tarjeta Cuentas: muestra el patrimonio neto (activo y pasivo). Adentro, cuatro sub-tarjetas: Cuentas, Situación patrimonial, Estado de resultados y Situación financiera.
- Patrimonial: activo corriente / no corriente (inversiones), pasivo corriente (descubiertos, tarjetas a 30 días, vencidos) y no corriente (cuotas futuras, préstamos); evolución mensual.
- Resultados: criterio devengado (compras en cuotas completas en el mes de compra); mes actual, mes anterior y año calendario; ingresos, gastos fijos, variables y financieros/impuestos.
- Financiera: caja proyectada a 30/60/90 días, liquidez, meses de cobertura, financiado en cuotas.
- Nuevo tipo de cuenta "Inversión" con valor manual.
- Análisis: el primer mes con datos ya no toma las cuotas importadas de compras viejas.

## v5.7.2
- Tarjetas: un resumen ya pagado (ARS y USD) deja de ofrecerse para pagar en Cuentas y en el detalle de la tarjeta; se muestra "pagado" y se pasa al próximo.
- Misma regla de "pagado" en Por vencer, Cuentas, detalle y límites.

## v5.7.1
- Importar resumen: al tildar o destildar una partida la lista ya no vuelve al inicio.
- Inicio: dibujo de los íconos en blanco sobre el violeta.

## v5.7 — Resúmenes bancarios (cuenta corriente / caja de ahorro)
- Lector de extractos con columnas Crédito/Débito/Saldo: el importe de cada movimiento sale de la variación del saldo (negativo = débito, positivo = crédito); detecta orden ascendente o descendente.
- Agrega al detalle la primera línea descriptiva (beneficiario/ordenante).
- Control de saldos al importar: saldo inicial + movimientos = saldo final del banco.
- Conciliación: compara el saldo final del banco con el saldo de la cuenta en la app a esa fecha y desglosa la diferencia.
- Detecta movimientos que ya estaban dentro del saldo inicial cargado en la app ("Marcar como ya incluidos").
- "Registrar todos" los costos bancarios/impositivos (Impuestos o Comisiones/Intereses según el concepto).
- "Ajustar saldo inicial" cuando todo está cargado y queda diferencia.

## v5.6.1 — Inicio en una sola pantalla
- La pantalla de inicio se ajusta al alto exacto del teléfono (sin desplazamiento); si falta lugar oculta primero los detalles secundarios.
- Títulos de 16–22 px según pantalla; datos pegados al título; monto de Gastos debajo del título.

## v5.6 — Inicio más gráfico
- Tarjetas del inicio con fondo violeta suave e ícono propio de marca (reemplaza emoji).
- Títulos más grandes (≈17 px) y en negro.
- Color solo para el estado: Vencido con borde rojo si hay deuda; Por vencer con borde ámbar si algo vence en 3 días o menos.
- Sin flecha ›: toda la tarjeta es tocable.

## v5.5 · El titular corrige los datos del adicional
- En un gasto de la adicional: botón "Corregir" (importe, cuotas, fecha, descripción) o borrar.
- Las correcciones hechas en la conciliación (cuotas, importe real, duplicados) también quedan marcadas.
- Aviso "Actualizar los datos de LILIANA" en el detalle de la tarjeta y en la conciliación: el titular decide cuándo enviar.
- En el teléfono del adicional, la corrección reemplaza su dato (o lo borra) y se avisa.
- Sin cambios en Supabase. Subir: index.html y sw.js (caché cc-v33). El teléfono del adicional también tiene que tener esta versión.

## v5.4.1 · Ajustes con el resumen real de Visa Galicia
- Detección de plástico corregida para el formato Galicia ("TARJETA 8925 Total Consumos de …").
- "SU PAGO EN PESOS/USD" se excluyen solos al importar.
- Mejor comparación de nombres (MERPAGO*, K, F…).
- La alerta de diferencia lista las compras que en la app caen en otro resumen.
- Subir: index.html y sw.js (caché cc-v32).

## v5.4 · Conciliación mejorada
- Plástico por línea: se detecta por los bloques del resumen ("Total consumos de …") y se puede corregir en la vista previa; se muestra en todas las partidas.
- Gastos fijos proyectados: ahora se concilian. "Débitos automáticos encontrados" (confirmar), "Estimados a corregir" (usar importe real) y "Proyectado y ya cargado" (unir) para no duplicar.
- "Cuotas distintas": misma compra cargada con otra cantidad de cuotas (corregir).
- "Posible duplicado" y botón borrar en "Cargados que no aparecen"; ⏭ omitir el mes para proyectados que no vinieron.
- Créditos del resumen (devoluciones) se cargan como reintegro a la tarjeta y bajan la deuda.
- Alerta de diferencia entre el total del resumen del banco y el de la app, con el desglose.
- Subir: index.html y sw.js (caché cc-v31).

## v5.3 · Detalle por rubro
- Gastos: tocando un rubro (lista "Todos los rubros" o leyenda del gráfico) se abre el detalle con sus gastos de mayor a menor; opciones Por fecha y Agrupado (por descripción). Total, cantidad, promedio y % de cada gasto.
- Incluye los gastos fijos estimados del período, marcados. Tocando un gasto se abre para ver o editar.
- Análisis → Lo ejecutado: la tabla de rubros también abre el detalle (meses cerrados, solo reales).
- Subir: index.html y sw.js (caché cc-v30).

## v5.2 · Fechas reales y cuotas importadas
- Corregido: las cuotas importadas se corrían un resumen cuando el cierre real era anterior al habitual con que se importaron (ahora se ubican por mes de cierre).
- Detalle de tarjeta: "Fechas de los resúmenes" (cerrado / en curso / próximo) con estado estimada o confirmada, y botón "Confirmar fechas".
- Aviso para confirmar el cierre desde 5 días antes, en Por vencer y en Cuentas. La Agenda marca "fecha estimada".
- Subir: index.html y sw.js (caché cc-v29).

## v5.1.1 · Límite único
- Ajustes → tarjeta: "¿Cómo es tu límite? Uno solo para todo / Dos separados".
- Límite único: las compras en 1 pago y en cuotas (por su total) ocupan el mismo cupo; usado = deuda total de la tarjeta.
- Tarjetas que ya tenían el mismo valor en los dos límites pasan solas a "uno solo".
- Subir: index.html y sw.js (caché cc-v28).

## v5.1 · Ayuda actualizada
- Tutorial nuevo (13 pantallas): slogan, tres formas de anotar, cargar sin escribir (compartir comprobante), límites de tarjeta, Análisis pasado/futuro, recomendaciones, familia y adicionales, primeros pasos.
- Menú de Ayuda: accesos directos a "Cargar gastos sin escribir", "Atajos", "Límites de tarjeta" y "Análisis".
- Recorridos: botón + (compartir y Por confirmar), Análisis (5 recuadros), formulario (disponible de la tarjeta).
- Glosario: 10 términos nuevos.
- Subir: index.html y sw.js (caché cc-v27).

## v5.0 · Análisis rediseñado
- Pantalla única sin scroll: Pasado (Lo ejecutado · Cashflow real), Futuro (Lo proyectado · Cashflow proyectado) y franja de Recomendaciones.
- Lo ejecutado: meses cerrados con datos (hasta 6), solo movimientos reales; ingresos vs gastos, % de ahorro contra la meta, rubros contra su promedio, vía de pago, persona, intereses y comisiones.
- Lo proyectado: 12 meses; compromisos por mes, resultado proyectado, % del ingreso comprometido y cuándo termina cada cuota o préstamo.
- Cashflow real: 3/6/12 meses (6 por defecto), reconstruido hacia atrás desde los saldos de hoy.
- Recomendaciones: qué pasó / qué hacer / impacto por mes y por año; meta de ahorro 10% editable.
- Subir: index.html y sw.js (caché cc-v26).

## v4.9 · Límites de tarjeta
- Ajustes → tarjeta: "Límite en 1 pago", "Límite en cuotas" y la opción "Las cuotas del mes también ocupan el límite en 1 pago" (activada).
- Uso calculado: en cuotas = todo lo que falta pagar de compras en cuotas; en 1 pago = deuda de la tarjeta menos las cuotas de resúmenes futuros. Se libera al registrar el pago del resumen.
- "Ajustar con el disponible del banco": corrige la diferencia con lo que muestra el home banking.
- Detalle de tarjeta: barras de uso y gráfico "Anticipá: cuándo se libera". Cuentas: % usado por tarjeta.
- Formulario de gasto: disponible de la tarjeta elegida y aviso si la compra lo supera. Aviso al cruzar 80% y 100%.
- Subir: index.html y sw.js (caché cc-v25).

## v4.8 · Nueva marca: Antiva
- Nombre de la app: **Antiva** · slogan "Anticipá tu futuro financiero." (EN: "Anticipate your financial future.").
- Logo nuevo en el encabezado de Inicio, en la bienvenida y en Ajustes. Íconos de la app rehechos con la marca (fondo #292B38, marca blanca y violeta).
- Paleta: botones y acentos en violeta #7439B8; encabezado en grafito #292B38; Gastos en violeta. Modo oscuro ajustado.
- Los datos no cambian: se guardan en el mismo lugar del teléfono y en el mismo Supabase.
- Subir: index.html, sw.js, manifest.webmanifest, icon-192.png, icon-512.png, icon-maskable-512.png (caché cc-v24).
- Opcional: servidor/notificar.ts ahora titula los avisos "🔔 Antiva" (volver a desplegar la función para que cambie).

## Novedades v4.7.2
- Imágenes: si en la primera lectura no aparece el importe (suele estar en letra muy grande), la app hace una segunda lectura más chica y una tercera solo con la parte de arriba del comprobante.
- La app recuerda a qué cuenta corresponde cada número de cuenta ("CA $ N° 4006579…") la primera vez que confirmás, y desde ahí la elige sola. Si tenés una sola caja de ahorro en pesos, la elige directamente.

## Novedades v4.7.1
- Lector ajustado con comprobantes reales de Galicia y Mercado Pago: fechas tipo "20/noviembre/2026", comercio debajo del importe, bloque "Origen y destino", cuenta de origen tomada del bloque "De:" y mejor lectura de imágenes (se limpian marcas de agua antes de leer).
- Botón 🔎 en la bandeja y en el formulario: muestra exactamente qué recibió y qué leyó la app.

## Novedades v4.7 · Carga automática (fase 1)
- Compartir con la app: desde la app del banco o billetera, "Compartir comprobante" → Antiva. Lee PDF, imágenes (con reconocimiento de texto) y texto, y arma el movimiento con importe, fecha, hora, medio de pago, destinatario y cuotas.
- Bandeja "Por confirmar": lo recibido queda ahí hasta que lo revisás y guardás. Avisa si parece repetido.
- Pegar texto de un aviso o mail, o elegir un comprobante desde el teléfono.
- La app aprende el concepto de cada comercio o persona: la próxima vez lo sugiere solo.
- Accesos directos al mantener apretado el ícono: "Nuevo gasto" y "Por confirmar".
- Importante: para que la app aparezca en el menú Compartir hay que desinstalarla y volver a instalarla desde Chrome una vez (los datos se borran: exportá un respaldo antes).


## Novedades v4.6 · Historial para el adicional
- El titular le envía automáticamente al adicional todos los consumos que tiene marcados con su plástico (importados de resúmenes o del Excel, con cuotas pendientes incluidas). Se sincroniza solo: lo nuevo, lo corregido y lo borrado. No envía los gastos propios del titular ni los que ya cargó el adicional (detecta duplicados por fecha ±3 días e importe).
- El adicional los ve marcados "📥 del resumen de (titular)", de solo lectura.
- Pantalla de la tarjeta adicional: "Próximos resúmenes · tu parte", con el próximo resumen detallado (consumos y cuotas) y los 5 siguientes. La franja del inicio muestra el próximo resumen y su vencimiento.
- Requiere ejecutar una vez servidor/v4-historial.sql en Supabase.


## Novedades v4.5
- Adicional: franja propia en el inicio "💳 Tarjeta de (titular)" con lo usado en el mes, el tope y lo que queda. Al tocarla abre una pantalla con: tope mensual, gráfico circular por rubro (con íconos), consumos de los últimos 6 meses, lista de consumos y el acceso a "¿Quién paga esta tarjeta?".
- En teléfonos chicos, "Libre para gastar" y la franja de la tarjeta se ubican lado a lado para que el inicio siga sin scroll.


## Novedades v4.4 · Tarjetas adicionales
- En el teléfono del adicional, los consumos con la tarjeta compartida quedan aparte: no suman en gastos, resultado, cashflow, "Libre para gastar" ni análisis. Se ven en el recuadro Gastos (línea 💳), en el detalle de Gastos ("Pagado por …") y en Cuentas.
- Opción por tarjeta, del lado del adicional (Cuentas → la tarjeta → ¿Quién paga esta tarjeta?): "La paga el titular" (por defecto) o "Yo le devuelvo la plata" (cuenta como gasto propio).
- Tope mensual: el titular lo fija en Ajustes → Vías de pago → la tarjeta → Compartir en línea → ✏️ Poner tope. Los dos ven lo usado en el mes; el adicional recibe aviso al 80% y al 100%; la notificación al titular dice cuánto lleva.
- Requiere ejecutar una vez servidor/v4-tope.sql en Supabase y volver a publicar servidor/notificar.ts (para que la notificación incluya el tope).


## Novedades v4.3
- Diagnóstico de notificaciones: el teléfono del adicional registra si cada aviso al titular se entregó o por qué falló (Ajustes → Tarjetas compartidas → Sincronización → "Último aviso al titular").


## Novedades v4.2
- Gastos (detalle): ícono de cada rubro sobre el gráfico circular; el gráfico y los 15 rubros entran en la pantalla sin scroll (el gráfico se adapta al alto del teléfono). Las barras quedan más abajo.


## Novedades v4.1
- Inicio → Por vencer muestra solo lo próximo: lo que vence en lo que queda del mes; si ya no queda nada, lo del mes siguiente, con los 3 primeros vencimientos. El total de 12 meses queda en el detalle.
- Gastos (detalle): gráfico circular grande con hasta 15 rubros e importes resumidos en miles ($445k) cuando son altos; en monedas como USD o NZD se muestran completos.
- Nueva moneda: dólar neozelandés (NZD), con formato de Nueva Zelanda en inglés.


## Novedades v4.0 · Nuevo diseño
- Inicio en una sola pantalla, sin scroll, con 6 recuadros: Resultado (mes, trimestre, semestre y año), Vencido, Por vencer, Gastos (7 rubros, con lo estimado en tono claro), Cuentas y "Libre para gastar" por día.
- Cada recuadro abre su pantalla de detalle: Resultado con cashflow, Vencido con pago o pago parcial, Por vencer mes a mes (12 meses), Gastos por rubro comparados con el período anterior, Cuentas con patrimonio neto (con y sin compromisos).
- Estilo billetera: encabezado de color, tarjetas blancas, barra inferior Inicio · Movimientos · + · Análisis · Ajustes. Agenda y Conciliar se abren desde Movimientos y desde las pantallas de detalle.
- Botón 👁 para ocultar todos los importes. Modo oscuro (Ajustes → Preferencias → Tema). Botón ‹ para volver, también con el botón atrás del teléfono.
- Los datos de ejemplo ahora traen los meses anteriores pagados (útil para mostrar la app).

Para actualizar: subí index.html y sw.js. No hace falta tocar Supabase.


## Novedades v3.0 · Inglés y monedas
- Idioma español o inglés (Ajustes → Preferencias → Idioma / Language). Incluye ayuda, tutorial, glosario, guías y notificaciones.
- Moneda principal y segunda moneda configurables (ARS, USD, EUR, BRL, MXN, CLP, COP, UYU, PEN, GBP), con tipo de cambio.
- Asistente inicial para usuarios nuevos: idioma → moneda principal → segunda moneda → tipo de cambio.
- Cuentas y conceptos iniciales genéricos ("Tarjeta de crédito", "Cuenta bancaria"), en el idioma elegido.
- Fechas MM/DD para resúmenes de bancos de EE. UU. (automático en inglés con USD; configurable).
- Tus datos actuales siguen en español, ARS y USD: no cambia nada si no lo tocás.

Para actualizar: subí index.html y sw.js. Para notificaciones en inglés: ejecutá servidor/v3-idioma.sql en Supabase y volvé a publicar la función notificar con el nuevo servidor/notificar.ts (opcional si usás la app en español).


## Novedades v2.0 · Tarjetas adicionales compartidas
- El adicional carga sus gastos con la tarjeta compartida y al titular le aparecen al instante, con notificación push.
- Vinculación con código de invitación (por WhatsApp). Funciona sin señal: lo pendiente se envía cuando vuelve la conexión.
- El titular ve los gastos del adicional en solo lectura; el resto de los datos de cada uno sigue privado en su teléfono.
- Requiere configurar un servidor gratuito (Supabase), una sola vez: ver **GUIA-SERVIDOR.md**.

Para actualizar SIN compartir todavía: subí index.html, sw.js y config.js (vacío). La app funciona igual que la v1.3.


## Novedades v1.3
- Integrantes de la familia: cambiar nombre (se actualiza en movimientos, tarjetas y gastos fijos), dar de baja (conserva historial, se puede reactivar) o eliminar pasando sus movimientos a otro integrante.
- Ayuda completa: botón ? arriba (tutorial de 10 pasos, recorrer la pantalla, glosario), botón i en cada sección, y guías automáticas la primera vez que se entra a cada pantalla y al formulario de carga.
- Ajustes ⚙️ pasa a un botón fijo arriba, visible desde cualquier pantalla.

Para actualizar: subí index.html y sw.js. Al pie de Ajustes debe decir v1.3.


## Novedades v1.2
- Ingresos proyectados (Agenda → Ingresos proyectados): sueldo, aguinaldo, honorarios, alquileres, cobros únicos. Mensual, bimestral, trimestral, semestral, anual o una sola vez.
- Cobros esperados del mes en la Agenda, con estado cobrado / pendiente / atrasado y registro de un toque.
- Cashflow proyectado a 6 o 12 meses (Inicio, Agenda o Análisis): liquidez hoy + cobros − tarjetas − préstamos − fijos − gasto corriente. Alerta si el saldo se vuelve negativo.
- Hoja "Ingresos" en la plantilla Excel. Frecuencia "Una sola vez" también para gastos fijos.

Para actualizar: igual que antes (subí index.html, sw.js y plantilla-importacion.xlsx). Al pie de Ajustes debe decir v1.2.


## Cómo actualizar desde la v1.0 (tus datos se conservan)
1. En tu repositorio de GitHub reemplazá `index.html` y `sw.js`, y agregá `plantilla-importacion.xlsx`.
2. **Antes**, exportá un respaldo desde la app (Ajustes → Exportar), por las dudas.
3. Esperá 1–2 minutos a que GitHub Pages publique, abrí la app y cerrala y abrila de nuevo. Al pie de Ajustes tiene que decir **v1.1**.
4. Los datos quedan en el teléfono (no en GitHub): la nueva versión los lee y los migra sola.

## Novedades v1.1
- Tarjetas con adicionales: cada consumo indica el plástico; el detalle de la tarjeta muestra titular, adicionales y consolidado.
- Pesos y dólares separados en tarjetas, resúmenes, deuda y conciliación.
- Agenda (nueva pestaña): vencimientos del mes, gastos fijos, débitos automáticos y préstamos de cuota fija.
- Importación desde Excel: cuotas pendientes, gastos fijos/débitos y préstamos (Agenda → Importar; plantilla incluida).
- La conciliación propone corregir los importes estimados (luz, gas) con el importe real del resumen.


## 1. Probarla ya (sin instalar nada)
Abrí el link del artefacto desde el celular. Sirve para probar. **No la uses para datos reales ahí**: el visor puede borrar el almacenamiento y no permite descargar respaldos de forma directa.

## 2. Usarla de verdad en tu celular y en el de tu familia (gratis, unos 15 minutos)
1. Creá una cuenta en github.com, después un repositorio público (por ejemplo `cuentas-claras`).
2. Subí todos los archivos de esta carpeta (index.html, manifest.webmanifest, sw.js y los íconos).
3. Entrá a Settings → Pages → Branch `main` / root → Save. Te queda una URL tipo `https://TUUSUARIO.github.io/cuentas-claras/`.
4. Abrila en Chrome Android → menú ⋮ → **Instalar app**. Queda con ícono propio, pantalla completa y funciona sin conexión.
5. Cada persona tiene sus datos en su propio teléfono (todavía no hay sincronización). Hacé respaldos desde Ajustes → Exportar.

## 3. Publicarla en Play Store
La app es una PWA. Se empaqueta para Play como **TWA (Trusted Web Activity)** sin reescribirla:
1. Con la app ya alojada (paso 2), entrá a https://www.pwabuilder.com → pegá la URL → *Package for stores* → **Android**. Te genera el `.aab` firmado, la llave de firma (guardala, sin ella no podés actualizar la app) y el archivo `assetlinks.json`.
2. Subí `assetlinks.json` a `/.well-known/assetlinks.json` en tu dominio. Sin eso, la app muestra la barra del navegador. GitHub Pages en `usuario.github.io/repo` **no** sirve para esto: necesitás un dominio propio o un repo `usuario.github.io` en la raíz.
3. Cuenta de Google Play Console: pago único de USD 25 y verificación de identidad.
4. **Cuenta personal nueva: prueba cerrada obligatoria con 12 testers durante 14 días seguidos** antes de pedir acceso a producción. Una cuenta de organización (requiere D-U-N-S) está exenta.
5. Requisitos de la ficha: política de privacidad (URL), formulario de Seguridad de los datos (hoy la app no envía datos a ningún servidor), capturas, ícono 512 px (incluido) y gráfico destacado 1024×500.

## Próximos pasos técnicos recomendados (antes de vender)
- Sincronización familiar y respaldo en la nube (Supabase o Firebase): hoy es el principal límite.
- Lectores específicos por banco (Galicia, ICBC, Mercado Pago) para que la importación de PDF salga sin corrección manual.
- Captura rápida: widget, carga leyendo la notificación de Mercado Pago, o foto del ticket.
- Presupuestos por categoría con alertas.
