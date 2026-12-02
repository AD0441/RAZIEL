# RAZIEL — Requisitos, estado y ruta hacia 1.0

**Revisión documental:** 1 · **Fecha:** 2 de noviembre de 2026.  
**Línea base de producto:** RAZIEL 0.17.0, build 33.  
**Código consultado:** `29d3e88c67ec71abbd1fc7a698961916f905e70b`.  
**Autor:** Sebastián Pastén F. · **Repositorio:** [AD0441/RAZIEL](https://github.com/AD0441/RAZIEL).  
**Estado:** consolidación para revisión y seguimiento; no constituye certificación 1.0 ni inicia implementación de todos los pendientes.

> **Seguimiento 0.18 (2 de diciembre de 2026):** se conserva esta línea base 0.17 para trazabilidad. FUT-01/FUT-02/FUT-04 avanzaron a integraciones experimentales; DRM HF y RS41 tienen corpus independiente, AIS/ADS-B pruebas sintéticas y VDL2/HFDL tienen corpus I/Q independiente y M10/M20/DFM aún requieren vector positivo. Nuevos alcances y límites en [INTEGRATIONS-0.18.md](INTEGRATIONS-0.18.md). No se declara 1.0.

## 1. Propósito y forma de leer esta lista

Consolidar lo pedido, lo construido, las correcciones realizadas y la validación que falta para una aplicación fiable de recepción y análisis de radio en Mac. Se adapta el formato de la lista de NABERIUS: decisiones, códigos estables, prioridades, aceptación y fases. Las reglas específicas del editor NABERIUS no se trasladan a RAZIEL; aquel proyecto se consultó como referencia documental.

- **P0:** conservar o completar para el alcance estable propuesto de 1.0.
- **P1:** mejora posterior o dependiente de recursos; no se convierte automáticamente en condición de 1.0.
- **P2:** ampliación futura o investigación.
- **I:** implementado con evidencia histórica consultada. No significa revalidado hoy ni certificado en todas las entradas o equipos.
- **P:** parcial; falta comportamiento, integración completa o validación independiente/física.
- **N:** pendiente.
- **C:** candidato; falta elegir y validar una integración.

El origen de cada fila figura en el [CSV de revisión](REQUIREMENTS_REVIEW.csv): **Acordado**, **Mejora realizada**, **Propuesta 1.0** o **Candidato**. Las metas nuevas de ocho horas, veinte ciclos, CI y prueba con más usuarios son propuestas de aceptación, no mediciones ya obtenidas. La prioridad y el alcance estable se revisan con el autor antes de fijar la candidata.

La revisión presente es documental y estática. Se consultaron código, pruebas, notas de entrega y evidencias; no se ejecutó la suite, no se inició audio ni se usaron dispositivos en esta tarea. La evidencia 0.17.0 registra **297 funciones, 289 aprobadas, ocho omitidas, cero fallos**, **21 controles C HF** y **dos regresiones finales de idioma**. Las omisiones cubren corpus DMR, DSD externo, red real y benchmark visual. Los recuentos de filas no son un porcentaje de estabilidad.

## 2. Decisiones confirmadas

| Código | Decisión |
|---|---|
| D-01 | RAZIEL es el nombre visible; repositorio canónico AD0441/RAZIEL. |
| D-02 | Dirección nativa macOS/Apple Silicon; SwiftUI/AppKit y procesamiento local. |
| D-03 | Audio/WAV y CW, RTTY y PSK31 fueron la prioridad inicial; SSTV, WEFAX, APT y las otras familias permanecen en el alcance documentado. |
| D-04 | Elegir dispositivo/canal y mostrar demodulación y anchos apropiados para usar SDR++/Brown. |
| D-05 | Separar escucha RX de planificación bilateral TX/RX y observación de predicción. |
| D-06 | Cobertura VHF con DEM, AMSL + AGL y barreras; el mapa visual no reemplaza los cálculos. |
| D-07 | Conservar las nueve ampliaciones acordadas y su evolución, con límites por motor/entrada. |
| D-08 | Español/English, icono monocromo, cuatro paletas y pie coherente con METATRON. |
| D-09 | Crédito Creado por Sebastián Pastén F., apoyo Ko-fi voluntario y agradecimiento a G4ZJH. |
| D-10 | Preservar biblioteca, preferencias, claves y la versión anterior; mantener documentación honesta y evitar archivos temporales innecesarios. |

## 3. Correcciones y evolución que ya debemos preservar

| Área | Mejora documentada | Validación todavía necesaria |
|---|---|---|
| Micrófono y CW | Captura corregida y recepción CW observada; Robot36C acústico completado. | Permisos, cambios de dispositivo, suspensión y sesiones prolongadas. |
| SSTV | Catálogo de 41 formatos, cabeceras ampliadas, calibración y tolerancias. | Casos independientes por familia; Robot36C y Martin M4 en la matriz de cabeceras. |
| POCSAG | Sincronismo periódico y publicación inmediata de avisos sin texto. | Mantener regresiones de silencio posterior, readquisición y salida antes de EOF. |
| Voz/waterfall | Separación de actualización gráfica y trabajo de audio, cola de voz acotada. | Medidas completas de recepción en vivo, inteligibilidad y uso prolongado. |
| HF | Transferencia Guía→HF, unidades/hemisferio/R12 y separación RX/bilateral. | Flujo integral y contraste independiente de escenarios de cálculo. |
| VHF/terreno | Malla ITM, perfiles DEM y alturas de terreno más antena. | Referencias con barreras, vacíos DEM y resolución/umbrales documentados. |
| Biblioteca/mapa | Registro explícito de escuchas, instantáneas de antena/RX, filtros y trayectos. | Recorrido completo, recuperación y compatibilidad de migraciones. |
| Modos | SITOR-A, DGPS, FLEX y los motores ya integrados se conservan. | Capturas independientes pendientes y requisitos particulares de cada motor. |
| Ajustes/identidad | Seis apartados, ES/EN, paletas, pie, icono, enlaces y catálogos. | Recorrido de todas las pantallas, teclado/VoiceOver y sistemas anunciados. |
| Distribución | ZIP/firma, instalación y descargas/canal comprobados; repositorio renombrado. | Instalación completa mediante Sparkle, CI y decisión sobre Developer ID. |

Las notas antiguas describen su versión: por ejemplo, I/Q y clasificación aparecen juntas como futuras en la lista inicial de nueve mejoras, pero SigMF y A/B ya llegaron en 0.15. Esta matriz toma el estado más reciente documentado y conserva las limitaciones que siguen vigentes.

## 4. Requisitos por área

### 4.1. Producto, plataforma e identidad persistente

**Evidencia consultada:** [Package.swift](../Package.swift) · [BRAND.md](BRAND.md) · [release-0.17.0.json](validation/release-0.17.0.json).

- **PRO-01 [P0 · I]** Mantener RAZIEL como aplicación nativa para macOS y Apple Silicon, orientada a recepción, decodificación y estudio de señales. **Aceptación:** El paquete publicado contiene ejecutables arm64; la plataforma y las funciones disponibles coinciden con el README.

- **PRO-02 [P0 · P]** Declarar un mínimo de macOS comprobable y requisitos particulares de cada motor. **Aceptación:** Probar las versiones de macOS anunciadas o reducir la matriz; CWKit y DSD muestran sus mínimos propios y una alternativa comprensible si faltan.

- **PRO-03 [P0 · I]** Conservar identidad de datos y preferencias durante el cambio RadioWorkbench → RAZIEL. **Aceptación:** Mantener bundle ID, índices, perfiles y biblioteca; verificar migraciones con copias de prueba y conservar el original.

- **PRO-04 [P0 · I]** Permitir decodificación local y acceso a bibliotecas sin cuenta ni conexión obligatoria cuando los motores ya están disponibles. **Aceptación:** Sin red, abrir un WAV y la biblioteca; las consultas que requieren red muestran su estado sin bloquear esas tareas.

- **PRO-05 [P0 · I]** Usar AD0441/RAZIEL como repositorio canónico y conservar continuidad de descargas y actualizaciones. **Aceptación:** Comprobar enlaces canónicos y anteriores, identidad del repositorio y bytes del canal firmado; no alterar las claves ni el ZIP publicado.

- **PRO-06 [P0 · P]** Identificar por función el alcance estable, experimental, dependiente de un motor externo y todavía no disponible. **Aceptación:** Inventario coherente entre selector, fichas y README; ninguna función figura estable únicamente porque compila o tiene un ejemplo sintético.

### 4.2. Entrada de audio, conexiones y diagnóstico

**Evidencia consultada:** [NUEVE-MEJORAS.md](NUEVE-MEJORAS.md) · [SDR-AUDIO-PRESETS.md](SDR-AUDIO-PRESETS.md) · [MICROFONO.md](MICROFONO.md) · [LiveAudioBufferTests.swift](../Tests/RadioCoreTests/LiveAudioBufferTests.swift) · [NetworkPCMTests.swift](../Tests/RadioCoreTests/NetworkPCMTests.swift).

- **AUD-01 [P0 · I]** Elegir explícitamente dispositivo de entrada por identidad y canal individual o mezcla. **Aceptación:** La app muestra fuente y canal efectivos; no modifica la entrada predeterminada de macOS; nombres y UID del dispositivo se conservan literalmente.

- **AUD-02 [P0 · P]** Capturar micrófono, USB y cable virtual con gestión segura del permiso de micrófono. **Aceptación:** Conceder, denegar y revocar permiso, dispositivo ausente y micrófono del Mac a su tasa real producen estados recuperables sin cierre.

- **AUD-03 [P0 · I]** Abrir audio WAV y formatos que realmente admita AudioFileReader, preservando el original. **Aceptación:** Rechazar archivos dañados o no admitidos con explicación; el mismo archivo y canal producen resultados repetibles.

- **AUD-04 [P0 · I]** Distinguir audio demodulado, discriminador FM plano, MPX/IF e I/Q en las fichas de entrada. **Aceptación:** Cada modo especifica su contrato; cambiar extensión o elegir un perfil no convierte PCM de voz en I/Q o discriminador válido.

- **AUD-05 [P0 · P]** Verificar SDR++/Brown → cable virtual → entrada seleccionada. **Aceptación:** Prueba física identificada con parámetros, tasa y canal documentados; sin asumir realizada la prueba aplazada por el usuario.

- **AUD-06 [P0 · P]** Ofrecer PCM TCP local para Brown con tipo de muestra, endian, tasa, canales y puerto explícitos. **Aceptación:** Verificar s16le y float32le, fragmentación, EOF, saturación y cancelación; contrastar además con Brown real.

- **AUD-07 [P0 · I]** Mostrar RMS dBFS, pico, DC, saturación, valores no finitos y descartes con acciones comprensibles. **Aceptación:** Separar bloque reciente y acumulado de sesión; no convertir dBFS en SNR RF o potencia recibida; cada aviso corresponde a una medida.

- **AUD-08 [P0 · I]** Conservar muestras para el decodificador aunque se reduzca la frecuencia de actualización gráfica. **Aceptación:** Cambiar límite del waterfall o perfil de consumo no cambia el audio suministrado al motor ni su resultado sobre el mismo vector.

- **AUD-09 [P0 · N]** Validar el ciclo completo de desconexión, reconexión, cambio de tasa y suspensión/reanudación. **Aceptación:** Veinte ciclos por ruta de entrada disponible, con estados registrados, sin cierre, motor huérfano ni captura iniciada por sorpresa.

- **AUD-10 [P0 · N]** Ejecutar recepción prolongada con memoria y almacenamiento acotados. **Aceptación:** Ocho horas por ruta declarada estable; registrar CPU, memoria, descartes y escritura; sin crecimiento sostenido tras calentamiento ni pérdidas no informadas.

- **AUD-11 [P1 · P]** Ofrecer prueba guiada de conexión y perfiles reproducibles. **Aceptación:** El asistente comprueba la fuente elegida, explica nivel/saturación/canal y guarda parámetros; nunca inicia captura o reproducción sin acción explícita.

### 4.3. Contrato común de los decodificadores

**Evidencia consultada:** [SDR-AUDIO-PRESETS.md](SDR-AUDIO-PRESETS.md) · [DECODIFICADORES-EXTRA.md](DECODIFICADORES-EXTRA.md) · [RadioMode.swift](../Sources/RadioCore/RadioMode.swift) · [ReceptionIntegrity.swift](../Sources/RadioCore/ReceptionIntegrity.swift).

- **DEC-01 [P0 · I]** Mostrar demodulación SDR, filtro RF inicial, tonos o centro, baud, shift, canal y ancho de audio cuando correspondan. **Aceptación:** Fichas por variante explican AM/NFM/USB/LSB/CW y requisitos efectivos; ancho RF y ancho de audio aparecen como magnitudes distintas.

- **DEC-02 [P0 · I]** Conservar resultados originales y permitir exportación apropiada de texto, JSON, imagen o audio. **Aceptación:** Exportar sin traducir el mensaje recibido, alterar identificadores ni atribuir a un archivo el modo seleccionado posteriormente.

- **DEC-03 [P0 · P]** Mantener un corpus independiente identificado para cada familia que se declare estable. **Aceptación:** Registrar procedencia, licencia, parámetros y resultado esperado; distinguir vectores independientes de TX/RX del mismo motor.

- **DEC-04 [P0 · P]** Rechazar silencio, ruido, sincronía perdida, tramas truncadas y controles de integridad inválidos. **Aceptación:** Casos negativos por protocolo, incluidos silencio tras transmisión válida y readquisición; no publicar mensajes inventados.

- **DEC-05 [P0 · P]** Asegurar resultados durante recepción abierta, cancelación y fin de archivo. **Aceptación:** Comprobar entrega antes de EOF, drenado de la última salida y cierre de stdout/procesos; métricas CRC/BCH/paridad/ECC conservan su significado propio.

### 4.4. Texto, tonos y señales débiles

**Evidencia consultada:** [INTEGRATIONS-0.10.md](INTEGRATIONS-0.10.md) · [RELEASE-0.14.0.md](RELEASE-0.14.0.md) · [SDR-AUDIO-PRESETS.md](SDR-AUDIO-PRESETS.md) · [AdditionalDecoderTests.swift](../Tests/RadioCoreTests/AdditionalDecoderTests.swift).

- **TXT-01 [P0 · I]** Mantener CW manual y CWKit con parámetros, texto y límites de disponibilidad. **Aceptación:** Preservar la recepción CW observada por el usuario y las regresiones; las dos rutas identifican motor, velocidad y requisitos.

- **TXT-02 [P0 · I]** Recibir RTTY ITA2 y ASCII de 7/8 bits con velocidad, shift, centro e inversión. **Aceptación:** Vectores identificados por variante, cambio letras/cifras y selección de canal; no prometer alfabetos nacionales no implementados.

- **TXT-03 [P0 · I]** Recibir BPSK31 con frecuencia de audio y parámetros guardables. **Aceptación:** Contrastar texto conocido y archivo independiente; ruido y centro incorrecto no se presentan como recepción válida.

- **TXT-04 [P0 · I]** Mantener FT8 y FT4 con ventanas temporales y UTC explícitos. **Aceptación:** Vector independiente, marcas UTC conservadas y decodificación repetible; informar desajuste de captura/reloj sin inventar contactos.

- **TXT-05 [P0 · P]** Mantener MT63 de 500/1000/2000 Hz con entrelazado corto y largo. **Aceptación:** Preservar seis variantes, pruebas de ruido y sanitizadores; añadir grabación independiente antes de declarar validación RF de la familia.

- **TXT-06 [P0 · I]** Mantener ALE 2G con sondeos y mensajes admitidos. **Aceptación:** Identificar tonos y controles de integridad; ruido y secuencias dañadas se rechazan; ALE 3G figura separado.

- **TXT-07 [P0 · I]** Mantener DTMF, 51 CTCSS y ocho familias Selcall con ajustes explícitos. **Aceptación:** Vectores de duración, frecuencia y secuencia; no atribuir un tono aislado a una identidad que exige una secuencia completa.

- **TXT-08 [P0 · I]** Mantener las cinco variantes Hell por pulsos y su representación visual. **Aceptación:** Resultado visual y ancho por variante; informar que no hay OCR, FSK Hell ni Hell 80.

### 4.5. Imágenes: SSTV, WEFAX y APT

**Evidencia consultada:** [SSTV-MODOS.md](SSTV-MODOS.md) · [MICROFONO.md](MICROFONO.md) · [RELEASE-0.13.0.md](RELEASE-0.13.0.md) · [SSTVCompatibilityTests.swift](../Tests/RadioCoreTests/SSTVCompatibilityTests.swift) · [ImageTests.swift](../Tests/RadioCoreTests/ImageTests.swift).

- **IMG-01 [P0 · P]** Conservar los 41 formatos SSTV del catálogo, sin reducirlos a Robot o Martin. **Aceptación:** Matriz por variante: Martin M1–M4, Scottie S1–S4/DX, PD, Robot, Pasokon, Wraase y extensiones MP/MR/ML/N; enlazar cada variante con su vector y evidencia disponible.

- **IMG-02 [P0 · P]** Detectar cabeceras VIS clásicas, de 16 bits y N-VIS, con inicio manual cuando falte cabecera. **Aceptación:** Revalidar Robot36C y Martin M4 con cabecera independiente, ruido, inicio tardío y dos transmisiones seguidas; el modo detectado y la decisión manual quedan visibles.

- **IMG-03 [P0 · I]** Conservar calibración de centro/reloj, ppm, sincronismo, filtro de ruido y rango de color. **Aceptación:** Comparar la misma imagen con parámetros conocidos; no sustituir la imagen original al ajustar visualización o exportación.

- **IMG-04 [P0 · P]** Mantener WEFAX HF con parámetros de imagen y sincronización documentados. **Aceptación:** Archivo independiente con dimensiones y ritmo conocidos; inicio manual identificado y exportación consistente; automatismos pendientes se indican.

- **IMG-05 [P0 · I]** Mantener APT para archivos históricos con requisitos de audio explícitos. **Aceptación:** Decodificar muestra conocida y exportar imagen; identificar límites radiométricos/geográficos y no anunciar NOAA 15/18/19 como servicio operativo actual.

- **IMG-06 [P0 · I]** Mostrar progreso de imagen y permitir cancelación y exportación sin bloquear la recepción. **Aceptación:** Detener, abrir otra imagen y exportar preservan las dimensiones, el formato usado y el estado de la sesión.

- **IMG-07 [P0 · P]** Validar cada familia de imagen con positivos y negativos independientes. **Aceptación:** Separar 41 pruebas matemáticas de validación física; cubrir cabecera dañada, interrupción, ruido y repetición con sus resultados registrados.

### 4.6. Mensajes, datos y servicios marítimos/aeronáuticos

**Evidencia consultada:** [NUEVE-MEJORAS.md](NUEVE-MEJORAS.md) · [RELEASE-0.14.0.md](RELEASE-0.14.0.md) · [ACARS.md](ACARS.md) · [NAVTEX.md](NAVTEX.md) · [PACKET.md](PACKET.md) · [POCSAGRegressionTests.swift](../Tests/RadioCoreTests/POCSAGRegressionTests.swift).

- **MSG-01 [P0 · I]** Mantener NAVTEX/SITOR-B con texto y estado de recepción. **Aceptación:** Comprobar cabeceras, repetición y alfabetos admitidos; conservar identificadores, hora disponible y texto original.

- **MSG-02 [P0 · P]** Mantener SITOR-A como recepción pasiva con retorno y retransmisiones. **Aceptación:** Conservar pruebas de cadencia y negativos; añadir grabación independiente e informar que no se participa en el enlace ARQ.

- **MSG-03 [P0 · P]** Mantener DGPS MSK/RTCM 2 con paridad y campos decodificados. **Aceptación:** Preservar el vector independiente GPSD, polaridades y ruido; validar una captura real antes de anunciar recepción de baliza; no calcular una solución de navegación inexistente.

- **MSG-04 [P0 · I]** Mantener AX.25/APRS AFSK1200 con CRC y posiciones válidas. **Aceptación:** Vector independiente y rechazo de CRC incorrecto; posición y procedencia pasan al mapa sin confundir importación con escucha local.

- **MSG-05 [P0 · I]** Mantener ACARS VHF por AM, ADS-C y CPDLC cuando existan campos interpretables. **Aceptación:** Conservar grabación independiente, transporte PCM fragmentado y publicación en vivo; no extender el contrato AM a VDL2/HFDL.

- **MSG-06 [P0 · I]** Mantener POCSAG 512/1200/2400 y sincronismo periódico obligatorio. **Aceptación:** Transmisión válida seguida de silencio no añade capcodes; silencio aislado tampoco; pérdida de sincronismo y readquisición tienen regresiones.

- **MSG-07 [P0 · I]** Publicar los avisos POCSAG sin texto durante la recepción abierta. **Aceptación:** Un aviso es visible sin cerrar stdin; la rama vacía stdout y el cierre normal o cancelación no retiene eventos ya emitidos.

- **MSG-08 [P0 · I]** Mantener FLEX en las variantes 1600/3200/6400 implementadas. **Aceptación:** Contrastar fases, polaridad, corrección/rechazo y JSON antes de EOF; no anunciar ReFLEX ni todas las variantes posibles.

- **MSG-09 [P0 · I]** Mantener DSC MF/HF y VHF con diversidad, controles de símbolos y ECC. **Aceptación:** Preservar audios independientes y rechazos; publicar únicamente tramas completas aceptadas, indicando contrato de audio y límites de interpretación.

- **MSG-10 [P1 · P]** Ampliar interpretación DSC, identidades marítimas, filtros y contexto geográfico. **Aceptación:** Campos nuevos contrastados con mensajes identificados; no generar coordenadas ausentes, autenticar llamadas ni presentar la app como servicio de rescate.

### 4.7. Voz digital y motores opcionales

**Evidencia consultada:** [DMR-0.12.md](DMR-0.12.md) · [DMR-BROWN-0.10.md](DMR-BROWN-0.10.md) · [RELEASE-0.12.1.md](RELEASE-0.12.1.md) · [RELEASE-0.13.0.md](RELEASE-0.13.0.md) · [DMRTests.swift](../Tests/RadioCoreTests/DMRTests.swift).

- **VOZ-01 [P0 · I]** Mantener una pantalla de voz digital con protocolo, fuente/canal, preparación SDR, actividad, salida y registro comprensibles. **Aceptación:** Controles coherentes con el protocolo; el inspector no muestra tonos centrales que ese motor no utiliza; conservar el protocolo de cada WAV.

- **VOZ-02 [P0 · P]** Recibir y escuchar DMR durante la entrada, con TS1/TS2/ambos y cola acotada. **Aceptación:** Contrastar corpus independiente, publicación antes de EOF, inteligibilidad y dos llamadas/intervalos identificados; sincronía no equivale a audio inteligible.

- **VOZ-03 [P0 · P]** Mantener P25 I/II, NXDN, D-STAR, YSF, M17 y dPMR según el runtime disponible. **Aceptación:** Inventario por protocolo con ejemplo, contrato de entrada y evidencia; no presentar el ejemplo M17 de datos como voz o conversación DMR.

- **VOZ-04 [P0 · I]** Detectar disponibilidad y versión del motor DSD y comunicar sus requisitos. **Aceptación:** Un motor ausente o incompatible deja disponibles los otros modos; instalación/descarga explícita, errores útiles y requisitos de macOS visibles.

- **VOZ-05 [P0 · P]** Separar audio de voz, registro y waterfall para conservar respuesta durante recepción. **Aceptación:** Medir latencia de publicación y cola, CPU/memoria y fluidez sobre el mismo audio; comparar antes/después sin convertir un microbenchmark en FPS o inteligibilidad.

- **VOZ-06 [P0 · P]** Ejecutar las pruebas externas de DMR/DSD en las versiones que lo anuncien como estable. **Aceptación:** Configurar runtime y corpus identificados, drenar voz al cerrar/cancelar y comprobar WAV reproducible; toda omisión queda explícita y bloquea esa declaración estable.

### 4.8. Biblioteca de recepciones, I/Q y recuperación

**Evidencia consultada:** [RELEASE-0.13.0.md](RELEASE-0.13.0.md) · [RELEASE-0.15.0.md](RELEASE-0.15.0.md) · [RELEASE-0.16.0.md](RELEASE-0.16.0.md) · [ReceptionLibraryTests.swift](../Tests/RadioCoreTests/ReceptionLibraryTests.swift) · [ListeningObservationTests.swift](../Tests/RadioCoreTests/ListeningObservationTests.swift).

- **LIB-01 [P0 · I]** Guardar juntos audio original, modo, ajustes, fecha y fuente, con integridad verificable. **Aceptación:** Copia SHA-256 coincide con el original; reabrir restaura ajustes y permite repetir la decodificación sin alterar la captura.

- **LIB-02 [P0 · I]** Registrar escuchas sin exigir grabación, con resultado, antena, RX y TX disponibles. **Aceptación:** Guardar escuchada/no escuchada/dudosa, hora real UTC, notas y audio opcional; el horario previsto permanece separado de la observación.

- **LIB-03 [P0 · I]** Mostrar Registrar escucha en biblioteca desde la Guía y permitir anotación manual. **Aceptación:** La ficha precarga lo conocido, permite completar ubicación y conserva receptor/antena como instantánea histórica.

- **LIB-04 [P0 · I]** Conservar índices versionados, originales y papelera recuperable ante migración o corrupción. **Aceptación:** Pruebas de índice antiguo/corrupto, copia previa única, archivo ausente y escritura interrumpida; restaurar no pierde IDs ni sobrescribe datos ajenos.

- **LIB-05 [P0 · I]** Guardar I/Q SigMF con metadatos y subconjunto de formatos explícitamente admitidos. **Aceptación:** Importar/exportar y volver a abrir conservan muestras, anotaciones e integridad; rechazar tar/colecciones o formatos no admitidos sin modificar el original.

- **LIB-06 [P0 · I]** Comparar decodificaciones A/B del mismo audio con parámetros o motores compatibles. **Aceptación:** Fuente y canal idénticos, ajustes y resultados identificados por lado, cancelación y exclusiones claras; comparación no equivale a recepción RF nueva.

- **LIB-07 [P0 · I]** Configurar carpeta, nombres y espacio de biblioteca, con copia verificada y reversión al fallar. **Aceptación:** Rechazar destino existente/anidado o enlaces; cambiar de biblioteca solo tras comprobar cada copia; conservar origen.

- **LIB-08 [P0 · I]** Crear respaldo manual de bibliotecas, índices, ajustes y perfiles sin incluir secretos ni motores descargados. **Aceptación:** Inspeccionar ZIP y comparar contenido; informar tamaño/espacio requerido y límites, sin eliminación automática de grabaciones.

- **LIB-09 [P0 · P]** Probar recuperación completa de biblioteca y ajustes desde el respaldo. **Aceptación:** Ensayo en carpeta y perfil de usuario de prueba, conservando IDs, archivos y preferencias; documentar que 0.17 requiere reposición manual y no importa automáticamente preferences.json.

- **LIB-10 [P1 · N]** Ofrecer asistente de restauración con vista previa y copia del destino. **Aceptación:** Mostrar qué se incorporará o sustituirá, validar el respaldo y permitir cancelar antes de escribir; ante fallo conservar la biblioteca anterior íntegra.

### 4.9. Guía de radios, datos y consultas

**Evidencia consultada:** [RADIO-BUNKER-REA.md](RADIO-BUNKER-REA.md) · [CONSULTAS.md](CONSULTAS.md) · [RELEASE-0.11.0.md](RELEASE-0.11.0.md) · [RELEASE-0.13.0.md](RELEASE-0.13.0.md) · [BroadcastServiceTests.swift](../Tests/RadioCoreTests/BroadcastServiceTests.swift).

- **GUI-01 [P0 · I]** Mantener guía EiBi con consulta local y enriquecimiento HFCC explícito. **Aceptación:** Actualización con fecha, origen y caché; frecuencias, calendario, idioma y horarios conservan sus reglas originales.

- **GUI-02 [P0 · I]** Presentar sitios y potencias de HFCC como datos programados y candidatos, no como medición en vivo. **Aceptación:** Una coincidencia o país no determina un TX único; elegir entre sitios y dejar visible lo desconocido.

- **GUI-03 [P0 · P]** Transferir selección de emisora al Planificador HF por una acción clara. **Aceptación:** Confirmar nombre, frecuencia/unidad, dirección Escucha, sitio elegido y campos ausentes; conservar el caso BBC 9,410 MHz observado sin sustituir la prueba integral.

- **GUI-04 [P0 · I]** Separar copiar datos, planificar escucha y registrar una recepción. **Aceptación:** Cada botón explica su destino; copiar conserva unidades/procedencia y registrar permite revisar hora, antena y resultado antes de guardar.

- **GUI-05 [P0 · I]** Mantener favoritas, filtros de horario/banda/idioma y avisos configurables. **Aceptación:** Filtrar en UTC sin alterar calendario de cada fuente; desactivar avisos retira únicamente notificaciones programadas por la app.

- **GUI-06 [P0 · P]** Actualizar guías por conexión disponible conservando una copia utilizable sin red. **Aceptación:** Probar HTTPS, timeout, datos vacíos/corruptos, ZIP HFCC, respuesta parcial y caché antigua; conservar la última copia válida e informar la falla.

- **CON-01 [P0 · I]** Mantener consultas de servicios, frecuencias y registros locales con procedencia. **Aceptación:** Identificar SUBTEL u otra fuente, fecha, vigencia y límites; permiso o registro no demuestra actividad actual.

- **CON-02 [P0 · I]** Mostrar repetidores próximos en listado y mapa con posición y datos disponibles. **Aceptación:** Usar ubicación elegida por el usuario, unidades y antigüedad; no inventar coordenadas ni disponibilidad operativa.

- **CON-03 [P0 · P]** Llevar una consulta a escucha, mapa, biblioteca o sintonía opcional de forma coherente. **Aceptación:** Frecuencia y modo conservan unidades y procedencia; seleccionar un resultado no inicia captura ni control del SDR; las consultas de datos respetan las preferencias de red.

### 4.10. Condiciones y Planificador HF

**Evidencia consultada:** [PROPAGACION.md](PROPAGACION.md) · [ACTIVIDAD-Y-TERRENO.md](ACTIVIDAD-Y-TERRENO.md) · [RELEASE-0.13.0.md](RELEASE-0.13.0.md) · [PropagationTests.swift](../Tests/RadioCoreTests/PropagationTests.swift) · [StabilityTests.swift](../Tests/RadioCoreTests/StabilityTests.swift).

- **HF-01 [P0 · I]** Separar Escucha de emisoras RX del cálculo bilateral TX/RX. **Aceptación:** RX ofrece sintonía y geometría sin exigir potencia propia; bilateral conserva supuestos independientes A→B y B→A.

- **HF-02 [P0 · I]** Usar ubicación elegida o introducida, frecuencia, fecha UTC y configuración de antena explícitas. **Aceptación:** Sin ubicación válida no calcular distancias; pedir permiso solo al usar localización del sistema y permitir siempre entrada manual.

- **HF-03 [P0 · I]** Exigir potencia remota conocida o un supuesto explícito para estimación P.533 desde una emisora. **Aceptación:** Importar guía sin potencia permite consultar/registrar; no fabrica potencia, coordenadas o predicción de disponibilidad.

- **HF-04 [P0 · P]** Calcular P.533/P.372 con ruido, ancho, ganancias, SNR, R12 y sentido del enlace documentados. **Aceptación:** Preservar controles C, R12=0, hemisferio sur y unidades; contrastar escenarios de referencia y no multiplicar disponibilidades como probabilidades independientes de contacto.

- **HF-05 [P0 · I]** Mostrar condiciones por banda, alertas tipo Band Info y contexto local/lejano según supuestos. **Aceptación:** Exponer fuente, hora, banda y explicación de la clasificación; no anunciar alcance fijo o un contacto garantizado.

- **HF-06 [P0 · I]** Integrar NOAA, D-RAP e ionosondas con antigüedad, origen y datos desconocidos visibles. **Aceptación:** Fechas UTC según idioma, probabilidades válidas, Kp incompleto desconocido y estaciones ionosféricas con confianza explicada.

- **HF-07 [P0 · I]** Distinguir observaciones PSK Reporter/RBN de las predicciones y de recepciones propias. **Aceptación:** Fuente, ubicación remota y fecha visibles; sus spots no cuentan como recepción del Mac ni confirman el equipo local.

- **HF-08 [P0 · P]** Invalidar resultados anteriores al cambiar parámetros y conservar el contexto al copiar/registrar. **Aceptación:** Etiquetar resultado desactualizado, recalcular de forma cancelable y guardar una instantánea vigente con parámetros y procedencia.

### 4.11. VHF/UHF: mapa, terreno y estimación de área

**Evidencia consultada:** [TERRAIN-COVERAGE.md](TERRAIN-COVERAGE.md) · [TerrainCoverageTests.swift](../Tests/RadioCoreTests/TerrainCoverageTests.swift) · [TerrainCoverage.swift](../Sources/RadioCore/TerrainCoverage.swift) · [TerrainDEM.swift](../Sources/RadioCore/TerrainDEM.swift).

- **TER-01 [P0 · I]** Elegir origen y destino en mapa y completar sus coordenadas y alturas de antena. **Aceptación:** Mostrar por separado altitud topográfica AMSL, antena AGL y altura total; seleccionar un punto actualiza los campos coherentemente.

- **TER-02 [P0 · I]** Usar Apple Maps como contexto topográfico y DEM identificado para las elevaciones del cálculo. **Aceptación:** Diferenciar mapa visual y modelo de terreno; mostrar fuente, resolución y vacíos de datos, sin atribuir elevaciones de Mapzen a Apple Maps.

- **TER-03 [P0 · I]** Calcular altura efectiva de ambos extremos como terreno AMSL + antena AGL. **Aceptación:** Vectores con terreno desigual y cambios de altura confirman unidades y suma; cero AGL no elimina la altitud del terreno.

- **TER-04 [P0 · I]** Estimar pérdida y potencia recibida con NTIA ITM y perfil completo TX→cada celda. **Aceptación:** Conservar mallas 65×65/129×129 y perfil DEM; no sustituir la superficie calculada por un círculo de radio uniforme.

- **TER-05 [P0 · P]** Reproducir sombras de montañas y crestas entre origen y destino. **Aceptación:** Comparar un caso llano y otro con barrera, alturas de antena variadas y referencia independiente; registrar DEM y parámetros exactos.

- **TER-06 [P0 · P]** Mostrar umbral, frecuencia, potencia, ganancias y pérdidas como supuestos de cobertura. **Aceptación:** Conservar presupuesto y unidades; distinguir área calculada, línea de vista y recepción observada; declarar terreno, clutter y condiciones no modelados.

- **TER-07 [P0 · P]** Gestionar resolución, bordes, vacíos DEM y límites geográficos sin dibujar cobertura falsa. **Aceptación:** Ensayar costa, antimeridiano y datos incompletos; celda sin datos permanece desconocida y el resultado advierte el alcance del modelo.

- **TER-08 [P0 · P]** Calcular perfiles y superficies con progreso, cancelación y caché fuera de la interfaz principal. **Aceptación:** Al cambiar parámetros cancelar o marcar desactualizado; no mezclar celdas de trabajos distintos ni perder el trabajo previo válido.

### 4.12. Mapa común e historial de alcance observado

**Evidencia consultada:** [RELEASE-0.13.0.md](RELEASE-0.13.0.md) · [NUEVE-MEJORAS.md](NUEVE-MEJORAS.md) · [ListeningObservationTests.swift](../Tests/RadioCoreTests/ListeningObservationTests.swift).

- **MAP-01 [P0 · I]** Mostrar recepciones propias y trayectos TX→RX desde la biblioteca. **Aceptación:** Distancia, rumbo, sitio y receptor históricos; sin coordenadas, ofrecer completar la ficha y no colocar un punto por país.

- **MAP-02 [P0 · I]** Filtrar por fechas, horas UTC/local, banda, modo, antena y origen de la recepción. **Aceptación:** Biblioteca, mapa y resumen usan el mismo filtro; distinguir escuchada, no escuchada y dudosa.

- **MAP-03 [P0 · I]** Mostrar alcance por hora/rumbo como resumen de observaciones. **Aceptación:** Contar solo éxitos locales para la mayor distancia; no rellenar un círculo ni inferir patrón de antena a partir de pocos puntos.

- **MAP-04 [P0 · I]** Mantener capas APRS/ACARS/APRS-IS y externas con fuente, antigüedad y trazas acotadas. **Aceptación:** No unir fuentes distintas, datos demasiado separados o trayectos a través del antimeridiano; apertura del mapa no comparte ubicación.

- **MAP-05 [P0 · P]** Validar el recorrido Guía→biblioteca→mapa→filtros de antena/hora. **Aceptación:** Caso completo con éxitos, intentos fallidos y sitios desconocidos; las mismas fichas y distancias reaparecen tras reiniciar.

### 4.13. Satélites y SatDump

**Evidencia consultada:** [CONSULTAS.md](CONSULTAS.md) · [RELEASE-0.13.0.md](RELEASE-0.13.0.md) · [NUEVE-MEJORAS.md](NUEVE-MEJORAS.md) · [SatDumpOfflineTests.swift](../Tests/RadioCoreTests/SatDumpOfflineTests.swift).

- **SAT-01 [P0 · I]** Descargar datos orbitales con alternativas, fecha y caché validada. **Aceptación:** CelesTrak/AMSAT y catálogo de frecuencias muestran procedencia; descarga fallida conserva el último dato válido con advertencia de edad.

- **SAT-02 [P0 · I]** Buscar pases RF de la próxima hora desde la ubicación del observador. **Aceptación:** Incluir pases en curso, AOS/LOS, elevación, rumbo, duración y frecuencia publicada; cálculo acotado y cancelable.

- **SAT-03 [P0 · I]** Mostrar favorabilidad explicada sin presentarla como porcentaje medido de éxito. **Aceptación:** Separar geometría/edad orbital de actividad del transmisor, antena, terreno y visibilidad óptica; valores desconocidos se mantienen.

- **SAT-04 [P0 · P]** Mostrar mapa de paso y Doppler calculado para la bajada elegida. **Aceptación:** Contrastar SGP4/SDP4 y observador WGS84 con referencia, tiempos y unidades; no usar una frecuencia fija para todos los satélites.

- **SAT-05 [P0 · P]** Ejecutar SatDump offline sobre I/Q identificado, con progreso e importación de productos. **Aceptación:** Formato, tasa, frecuencia, UTC y pipeline explícitos; trabajo aislado, cancelación y productos reconocidos sin prometer georreferenciación.

- **SAT-06 [P0 · N]** Validar el recorrido LRPT con una captura independiente y productos esperados. **Aceptación:** Captura identificada y legalmente utilizable produce las imágenes previstas; entrada I/Q cero continúa siendo un negativo, no una recepción.

- **SAT-07 [P1 · N]** Preparar pasadas, fuentes I/Q de red y seguimiento Doppler opcional. **Aceptación:** Diseñar contratos separados, verificar hardware y requerir activación antes de cualquier orden de sintonía; no incorporar PTT.

### 4.14. Interoperabilidad y taller de señales

**Evidencia consultada:** [NUEVE-MEJORAS.md](NUEVE-MEJORAS.md) · [DMR-BROWN-0.10.md](DMR-BROWN-0.10.md) · [RELEASE-0.15.0.md](RELEASE-0.15.0.md) · [RigctlTests.swift](../Tests/RadioCoreTests/RigctlTests.swift) · [ReceptionEvents.swift](../Sources/RadioCore/ReceptionEvents.swift).

- **INT-01 [P0 · I]** Usar Rigctl local de forma optativa para frecuencia, modo y ancho. **Aceptación:** Comprobar conexión solo lee; Enviar requiere acción y vuelve a leer para confirmar; RPRT 0 sin cambio real no se considera éxito.

- **INT-02 [P0 · P]** Validar Rigctl y PCM TCP con aplicaciones reales además de servidores simulados. **Aceptación:** Registrar versiones de Brown/SDR++, configuración y valores leídos; no activar ni sintonizar el receptor del usuario por ejecutar pruebas.

- **INT-03 [P0 · I]** Importar eventos externos JSON v1 con validación y procedencia. **Aceptación:** Rechazar lote inválido, fechas/coordenadas/tamaños incorrectos y órdenes/URLs activas; integridad declarada por otro motor no se presenta como comprobada aquí.

- **INT-04 [P1 · N]** Ampliar adaptadores por protocolo y UDP con contadores de pérdidas. **Aceptación:** Contrato de mensajes o datagramas, límites, origen y métricas verificables antes de exponer la opción.

- **TAL-01 [P0 · I]** Mantener las 77 referencias de señales y sus parámetros/resultados esperados. **Aceptación:** Muestras identificadas como sintéticas o independientes, generación reproducible y ficha por variante; reproducción solo a petición.

- **TAL-02 [P0 · I]** Comparar un WAV propio con referencia mediante espectro/waterfall de audio y ficha SDR común. **Aceptación:** Canal elegido, ejes de audio y dBFS, límites de duración/resolución y cancelación; no presentarlo como espectro RF.

- **TAL-03 [P0 · I]** Usar Artemis y las otras apps estudiadas como referencias funcionales con atribución y recursos permitidos. **Aceptación:** No redistribuir imágenes/sonidos comerciales o sin permiso; una ficha sin referencia disponible lo indica y no inventa una captura.

- **TAL-04 [P1 · N]** Añadir ejercicios CW y clasificación asistida de señales con incertidumbre. **Aceptación:** Evaluación con corpus separado, resultado desconocido y posibles alternativas; no elegir un protocolo solo por similitud visual.

### 4.15. Ajustes, idioma y diseño de la familia

**Evidencia consultada:** [RELEASE-0.16.0.md](RELEASE-0.16.0.md) · [RELEASE-0.17.0.md](RELEASE-0.17.0.md) · [BRAND.md](BRAND.md) · [PreferencesTests.swift](../Tests/RadioCoreTests/PreferencesTests.swift).

- **OPT-01 [P0 · I]** Mantener seis apartados de Ajustes y restauración optativa de sección/sesión. **Aceptación:** Recordar valores sin iniciar captura, reproducción, TCP o Rigctl; ajustes antiguos siguen siendo válidos.

- **OPT-02 [P0 · I]** Elegir Español/English para controles, ayudas y estados propios. **Aceptación:** Cambiar idioma conserva la sesión y no traduce nombres, indicativos ni mensajes recibidos; requisitos de menús del sistema se explican.

- **OPT-03 [P0 · P]** Revisar todas las pantallas, errores, formatos y tamaños en ambos idiomas. **Aceptación:** Recorrido de aceptación ES/EN completo, fechas UTC/local coherentes, sin claves visibles, texto cortado o cambios del idioma global del Mac.

- **OPT-04 [P0 · I]** Guardar entrada/canal predeterminados, perfiles y avisos medidos de audio. **Aceptación:** Dispositivo ausente o canal inválido se resuelve con aviso y selección explícita; mantener separación de valores restaurados y predeterminados.

- **OPT-05 [P0 · I]** Mantener tema sistema/claro/oscuro y tamaño del texto. **Aceptación:** Persistencia, legibilidad y controles utilizables al cambiar apariencia; respetar colores semánticos del sistema.

- **OPT-06 [P0 · I]** Ofrecer Grafito, Petróleo, Bosque y Ámbar como paletas de acento. **Aceptación:** Preferencia compatible con 0.16 y respaldo; icono monocromo, variantes claras/oscuras y colores de alerta independientes.

- **OPT-07 [P0 · I]** Mantener paletas, velocidad del waterfall y perfil de menor consumo independientes del DSP. **Aceptación:** Verificar los límites gráficos disponibles y cambios con recepción detenida; 5 FPS e historial reducido no recortan muestras del decodificador.

- **OPT-08 [P0 · I]** Configurar actualización manual/automática, intervalos y notificaciones de datos. **Aceptación:** Respetar cadencias de proveedor, retirar avisos propios al desactivarlos y distinguir resultado parcial, caché y actualización completa.

- **OPT-09 [P0 · I]** Guardar perfiles TCP/Rigctl, inventario de motores y exportación local de diagnóstico. **Aceptación:** Aplicar un perfil prepara valores sin conectar; diagnóstico solicitado excluye audio, mensajes, indicativos, ubicación y rutas personales.

- **VIS-01 [P0 · I]** Mantener icono blanco/negro e identidad coherente con METATRON y PAIMON. **Aceptación:** ICNS/PNG y procedimiento de generación conservados; legibilidad y marca propias sin copiar recursos comerciales.

- **VIS-02 [P0 · I]** Mantener símbolo/nombre, datos locales, Ajustes y crédito en el pie izquierdo. **Aceptación:** Acceso nativo a Ajustes y texto exacto Creado por Sebastián Pastén F.; sin pie duplicado.

- **VIS-03 [P0 · I]** Mantener apoyo Ko-fi voluntario y agradecimiento a G4ZJH. **Aceptación:** URL C0C51WQ1T0 solo abre al pulsar; sin llamadas automáticas, insistencia ni bloqueo de funciones; crédito bilingüe en documentación.

- **VIS-04 [P0 · P]** Completar navegación por teclado, VoiceOver, foco, contraste y estados vacíos. **Aceptación:** Recorrer tareas principales con teclado/lector, claro/oscuro y ventanas pequeñas; símbolos y texto complementan el color.

### 4.16. Calidad, privacidad y operación

**Evidencia consultada:** [VALIDACION.md](VALIDACION.md) · [release-0.17.0.json](validation/release-0.17.0.json) · [StabilityTests.swift](../Tests/RadioCoreTests/StabilityTests.swift) · [QualityIntegrationTests.swift](../Tests/RadioCoreTests/QualityIntegrationTests.swift).

- **CAL-01 [P0 · I]** Rechazar muestras/metadatos no finitos y tasas fuera de rango antes de convertir o reservar memoria. **Aceptación:** Espectro vacío seguro para tasas inválidas; conservar regresiones de NaN, infinito, cero y límites sin alterar el resultado válido.

- **CAL-02 [P0 · P]** Mantener captura acotada y DSP, archivos, procesos y cálculos fuera de la interfaz principal. **Aceptación:** Perfilar en M1 las rutas modificadas; callback sin espera de UI/disco/helper, cancelación y recursos propios recuperados al cerrar.

- **CAL-03 [P0 · N]** Establecer mediciones reproducibles de rendimiento y resistencia sobre M1. **Aceptación:** Baseline por fuente/modo/tasa; CPU, memoria y descartes durante ocho horas y ciclos; FFT/raster no se confunden con FPS, energía o latencia RF.

- **CAL-04 [P0 · P]** Preservar privacidad del audio, mensajes, ubicación y archivos personales. **Aceptación:** Revisar cada flujo de red y exportación; muestras/fotos privadas fuera de GitHub; red que comparte indicativo/cuadrícula se activa y explica.

- **CAL-05 [P0 · I]** Conservar secretos de firma fuera del proyecto y del paquete. **Aceptación:** Inspección de ZIP y Git sin claves privadas; permisos y clave pública coherentes, sin registrar material secreto en diagnósticos.

- **CAL-06 [P0 · P]** Gestionar timeout, datos corruptos, fuentes caídas y caché antigua por servicio. **Aceptación:** La tarea afectada muestra origen/fecha/error, permite reintentar y conserva la última copia válida; no bloquea audio ni otras consultas.

- **CAL-07 [P0 · I]** Terminar únicamente procesos y trabajos creados por la sesión o el bundle solicitado. **Aceptación:** Cancelación/cierre no mata apps ajenas por nombre; helpers que ignoran SIGTERM tienen cierre acotado y archivos consistentes.

- **CAL-08 [P0 · N]** Preparar una matriz de versiones de macOS y modelos Apple Silicon realmente ensayados. **Aceptación:** Publicar combinaciones probadas, mínimos por motor y excepciones; no equiparar el mínimo del manifiesto con compatibilidad física comprobada.

### 4.17. Pruebas, empaquetado y publicación

**Evidencia consultada:** [VALIDACION.md](VALIDACION.md) · [README.md](updates/README.md) · [release-0.17.0.json](validation/release-0.17.0.json) · [test.sh](../script/test.sh) · [build_and_run.sh](../script/build_and_run.sh).

- **REL-01 [P0 · I]** Conservar build, pruebas y empaquetado reproducibles mediante los scripts del proyecto. **Aceptación:** Toolchain/dependencias fijados, paquete arm64 extraído y firmas/dependencias/ejemplos comprobados; caché temporal y salida de bundle explícitas.

- **REL-02 [P0 · N]** Añadir integración continua para compilación, pruebas y catálogos en cada cambio. **Aceptación:** Runner compatible con el SDK utilizado, informe de fallos y omisiones, recursos reproducibles; secretos reservados a publicación autorizada.

- **REL-03 [P0 · N]** Definir puertas de publicación por función estable y explicar cada prueba omitida. **Aceptación:** No publicar 1.0 con fallos críticos o pruebas críticas omitidas del alcance estable; red, hardware y motores opcionales tienen trabajos y motivos separados.

- **REL-04 [P0 · P]** Verificar canal Sparkle, firmas Ed25519 y ZIP público, además de instalar una actualización completa. **Aceptación:** Conservar verificaciones ya realizadas y ensayar 0.17→candidata/1.0 en copia de prueba sin perder datos; XML alterado debe rechazarse.

- **REL-05 [P1 · N]** Preparar distribución con Developer ID y notarización si el autor dispone de la cuenta y certificados. **Aceptación:** Recurso externo por confirmar; validar helpers, hardened runtime y Gatekeeper en otro Mac; no describir firma ad hoc como notarizada.

- **REL-06 [P0 · I]** Mantener README principal bilingüe, notas, imágenes, créditos y limitaciones coherentes con el paquete. **Aceptación:** Enlaces canónicos comprobados y versión/build correctos; imágenes de marca no se presentan como capturas de recepción.

- **REL-07 [P0 · P]** Revisar atribuciones, fuentes correspondientes y licencia del código propio antes de 1.0. **Aceptación:** Inventario de componentes y recursos distribuido con la entrega; decisión del autor sobre licencia propia sin inventar una licencia global.

- **REL-08 [P0 · I]** Conservar la versión actual y anterior y retirar archivos temporales regenerables. **Aceptación:** Distribución y registros finales concisos; sin borrar capturas personales, preferencias, bibliotecas o claves.

- **REL-09 [P0 · N]** Realizar una candidata 1.0 con usuarios y equipos adicionales. **Aceptación:** Registrar casos, versión, entorno y defectos; resolver cierres, bloqueos y pérdidas de datos reproducibles y volver a probar las rutas afectadas.

### 4.18. Ampliaciones identificadas y candidatas

**Evidencia consultada:** [DECODIFICADORES-EXTRA.md](DECODIFICADORES-EXTRA.md) · [GITHUB-MOTORES.md](GITHUB-MOTORES.md) · [REVISION-APPS-0.10.md](REVISION-APPS-0.10.md).

Estas filas conservan la investigación y solicitudes de expansión. No afirman soporte ni selección definitiva de motores; las dependencias y licencias deben revalidarse al elegir una integración.

- **FUT-01 [P2 · C]** Evaluar DRM/DRM+ con transporte IF/I/Q y codecs compatibles. **Aceptación:** Piloto de sincronía y servicios/audio con captura independiente y motor arm64; no anunciar compatibilidad a partir de un WAV USB mono o de compilar el motor.

- **FUT-02 [P2 · C]** Evaluar AIS y RS41 para ampliar posiciones/telemetría en el mapa. **Aceptación:** Entrada y control de integridad por protocolo, corpus independiente y procedencia; no confundir tráfico importado con recepción local.

- **FUT-03 [P2 · C]** Evaluar RDS, DAB y otros modos VHF/UHF según su contrato MPX/I/Q. **Aceptación:** Identificar ancho/tasa y transporte correctos, disponibilidad de motor y versión; no reutilizar sin validación el audio NFM de voz.

- **FUT-04 [P2 · C]** Evaluar VDL2 y HFDL como rutas aeronáuticas separadas de ACARS AM. **Aceptación:** Captura I/Q y adaptador documentados, campos contrastados y límites de licencia/distribución; motor seleccionado antes de exponer recepción.

- **FUT-05 [P2 · C]** Evaluar WSPR y otros modos WSJT-X posteriores a FT8/FT4. **Aceptación:** Modo, intervalos UTC, entrada y oráculo de contraste identificados; sin anunciar todos los protocolos de una dependencia por incluirla.

- **FUT-06 [P2 · N]** Completar la evaluación de DCS, CHU y otros modos pendientes de la referencia MultiMode. **Aceptación:** Ficha por modo con necesidad actual, contrato, motor y pruebas; los modos sin implementación siguen marcados como pendientes.

- **FUT-07 [P2 · C]** Mantener ALE 3G, LORAN-C, Globe Wireless, TETRA y rtl_433 como investigaciones separadas. **Aceptación:** Justificar utilidad, capturas disponibles, estado técnico y coste de integración antes de convertir una investigación en compromiso de producto.

## 5. Pruebas de aceptación transversales

Son escenarios de aceptación propuestos; no se presentan como pruebas ejecutadas hoy.

| Caso | Recorrido / estímulo | Evidencia exigida | Requisitos relacionados |
|---|---|---|---|
| AC-01 | Entrada micrófono/USB/virtual: permiso concedido y denegado, 44,1/48/96 kHz cuando el equipo lo soporte. | Estado recuperable, fuente/canal real y ausencia de cierre; datos personales excluidos de publicación. | AUD-01/02/04/09 |
| AC-02 | Veinte ciclos de iniciar/detener, desconectar/reconectar y suspensión por ruta disponible. | Sin captura sorpresa ni proceso huérfano; causa y recuperación registradas. | AUD-09, CAL-07 |
| AC-03 | Ocho horas con cada ruta que se declare estable y con modos representativos. | CPU/memoria/descartes/almacenamiento y finalización íntegra; controles de calentamiento y cargas comparables. | AUD-10, CAL-02/03 |
| AC-04 | SDR++/Brown con cable virtual y PCM TCP, cada contrato por separado. | Audio y ajustes identificados; señal independiente reconocida y cierre sin pérdida del último resultado. | AUD-05/06, INT-02 |
| AC-05 | SSTV Robot36C y Martin M4, con cabecera, ruido, inicio incompleto y dos envíos consecutivos. | Formato detectado o inicio manual explícito, imagen/exportación y fallos registrados; ampliar por familias hasta el alcance estable acordado. | IMG-01/02/07 |
| AC-06 | POCSAG válido seguido de silencio y aviso sin texto con stdin abierto. | Sin capcodes fantasma y evento visible antes de EOF; cancelación no retiene la salida emitida. | MSG-06/07 |
| AC-07 | DMR/DSD con corpus identificado y runtime instalado. | Voz durante entrada, slots/protocolo correctos, WAV final y cierre/cancelación; datos M17 y voz se distinguen. | VOZ-02/03/05/06 |
| AC-08 | Guía→HF RX→registro→biblioteca→mapa, con sitio único, múltiple y desconocido. | Nombre/frecuencia/unidades, selección de sitio y receptor/antena/hora conservados; ausencia de potencia no bloquea una escucha. | GUI-02/03/04, LIB-02/03, MAP-05 |
| AC-09 | HF RX y bilateral A→B/B→A, hemisferios distintos y R12=0. | Referencia, supuestos y unidades; invalidación al cambiar parámetros y ausencia de garantía de contacto. | HF-01/03/04/08 |
| AC-10 | VHF llano, montaña intermedia, alturas AGL distintas y un vacío DEM. | Perfil, AMSL+AGL, malla/umbral y comparación independiente; sombra conservada y celda desconocida sin relleno circular. | TER-01/03/04/05/06/07 |
| AC-11 | Satélites: pase en curso/próxima hora, descarga fallida y elementos antiguos. | AOS/LOS, frecuencia elegida, Doppler, mapas y caché; favorabilidad explicada sin porcentaje ficticio. | SAT-01/02/03/04 |
| AC-12 | LRPT con captura I/Q identificada y una entrada negativa. | Productos esperados en el positivo; cero/descriptor vacío no cuenta como recepción; cancelar no modifica el original. | SAT-05/06 |
| AC-13 | Biblioteca antigua/corrupta, fallo de escritura, traslado y recuperación desde respaldo. | Copia anterior preservada, hashes/IDs/ajustes y recuperación documentada sobre datos de prueba. | LIB-04/07/08/09 |
| AC-14 | Datos en línea: timeout, respuesta parcial, JSON/ZIP dañado y caché antigua. | Última copia válida, origen y fecha; falla de una fuente no detiene recepción u otras vistas. | GUI-06, HF-06, SAT-01, CAL-06 |
| AC-15 | Todas las secciones ES/EN, tema claro/oscuro, texto ampliado, teclado y VoiceOver. | Catálogo/formatos, foco y rótulos; mensajes recibidos siguen literales, sin claves visibles ni controles inaccesibles. | OPT-02/03/05/06, VIS-04 |
| AC-16 | Rigctl que confirma y uno que ignora la orden; JSON externo inválido. | Lectura posterior valida sintonía; importación no ejecuta órdenes, abre URLs ni atribuye CRC propio a datos externos. | INT-01/02/03 |
| AC-17 | Instalar paquete y actualizar mediante Sparkle desde 0.17 en entorno de prueba. | Datos/perfiles íntegros, firmas y archivo correctos; actualización alterada rechazada y fallo recuperable. | PRO-03/05, REL-01/04 |
| AC-18 | Revisar privacidad, motores ausentes y cierre durante tareas. | Sin audio/red/control iniciado por restaurar sesión; diagnóstico sin datos personales, sin secretos y sin procesos propios abandonados. | OPT-01/09, CAL-04/05/07, VOZ-04 |

## 6. Fases propuestas y condiciones de salida

| Fase | Objetivo | Condición de salida |
|---|---|---|
| Línea base actual | Revisar alcance, prioridades y qué familias se declararán estables. | Esta especificación y su CSV revisados; candidatas separadas de compromisos. |
| 0.18 · audio y regresiones | AUD-09/10, CAL-02/03/06/07, REL-02/03; diagnóstico y CI. | Rutas de entrada seguras, resultados medidos y regresiones automáticas; sin prometer que una prueba de dispositivo se ejecuta en un runner sin hardware. |
| 0.19 · señales y flujos | Corpus, imágenes/voz, Guía→HF→biblioteca→mapa, cálculo HF y terreno. | AC-04–14 y AC-16 con evidencias identificadas para el alcance estable. |
| 1.0 RC · compatibilidad y entrega | ES/EN, accesibilidad, macOS anunciados, recuperación, Sparkle y otros equipos. | AC-01–18 aplicables cubiertos; cada exclusión identifica una función experimental y su efecto. |
| 1.0 | Publicar el alcance validado y conservar las capacidades experimentales claramente etiquetadas. | Sin cierres, bloqueos, pérdida de datos o falsos mensajes reproducibles conocidos en ese alcance; puertas de REL-03 cumplidas. |
| Después de 1.0 | P1/P2 acordados, asistentes y nuevos motores. | Cada integración tiene contrato, corpus y decisión de distribución antes de anunciar soporte. |

Un fallo crítico de integridad o cierre bloquea la publicación. Una omisión opcional solo es aceptable si la función afectada permanece explícitamente experimental/no disponible y la omisión no cubre una ruta requerida por el alcance estable. Los escenarios críticos de un modo estable deben ejecutarse, no omitirse silenciosamente. Publicar 1.0 no exige que todas las candidatas de investigación estén incorporadas.

## 7. Decisiones abiertas que no deben resolverse por suposición

1. **Matriz estable:** qué familias, fuentes y macOS se anunciarán como estables tras obtener evidencia; el mínimo del bundle es 14 y los motores opcionales tienen otros mínimos.
2. **Hardware y tiempo:** disponibilidad para la prueba física SDR++/cable virtual aplazada y sesiones de ocho horas. No iniciar micrófono, sonido o sintonía por crear esta lista.
3. **Corpus:** capturas independientes y permisos para compartirlas; audio privado nunca se publica automáticamente.
4. **Distribución:** disponibilidad de Developer ID/notarización y decisión del autor sobre licencia propia. No solicitar ni copiar claves para redactar requisitos.
5. **Rendimiento:** fijar umbrales finales por modo a partir de mediciones M1 comparables; los benchmarks actuales no acreditan FPS, energía o latencia de extremo a extremo.
6. **Alcance de nuevos motores:** las fuentes anotadas en investigación se vuelven a comprobar cuando se seleccione una integración; esta lista no instala dependencias.

## 8. Mantenimiento y uso de la matriz

- Mantener los códigos; desglosar requisitos nuevos con códigos nuevos sin reescribir la evidencia histórica.
- Registrar versión, fecha, archivo/prueba y resultado al cambiar un estado. Separar implementación, muestra sintética, corpus independiente, observación física e inspección visual.
- Al corregir un defecto, conservar un caso que lo reproduzca y actualizar su aceptación; no dar por aceptada toda una familia a partir de un único positivo.
- El CSV es la vista filtrable del mismo inventario. Actualizar Markdown y CSV juntos, conservar acentos y revisar conteos/IDs.
- Esta tarea crea documentación y enlaza la lista desde el README. No cambia la app instalada, ejecuta recepción, instala motores ni publica una nueva versión.


**Inventario:** 145 requisitos: 131 P0, 7 P1, 7 P2.


**Estados documentales:** 83 I, 42 P, 14 N, 6 C. Las decisiones D y casos AC son referencias adicionales y no se suman al inventario.
