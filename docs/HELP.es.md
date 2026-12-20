<!-- Generated from bundled Help/es.json; edit that source, then run script/export_help.py. -->
# Ayuda de RAZIEL

[Español](HELP.es.md) · [English](HELP.en.md)

## Primeros pasos

- [Primera recepción con Morse / CW](#start)
- [Requisitos, ayuda local y alcance experimental](#requirements)

<a id="start"></a>
### Primera recepción con Morse / CW

Decodifica una muestra incluida y comprueba el resultado sin conectar un receptor.

**Punto de partida:** Barra lateral de RAZIEL.

**Necesitas**

- RAZIEL abierto. La muestra forma parte de la app.

**Pasos**

1. Selecciona **Morse / CW**. Si la recepción está activa, pulsa **Detener**.
2. En **Motor CW**, elige **Manual**. Escribe 700 en **Audio (Hz)** y 20 en **Velocidad (WPM)**. Si ya usaste RAZIEL, comprueba los tres valores.
3. Pulsa **Ejemplo** y espera el resultado.

La muestra se procesa como archivo. Este recorrido no requiere permisos de micrófono, acceso a la red ni reproducir la grabación.

En `CQ TEST 123`, CQ es una llamada general; TEST y 123 son el contenido sintético de la prueba. No es una emisora ni un contacto recibido del aire.

**Resultado esperado:** El área de texto muestra `CQ TEST 123`.

**Dónde queda guardado:** Panel del receptor. **Exportar…** guarda el texto donde elijas.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Elegir el modo de decodificación](#modes)
- [Guardar audio, ajustes y escuchas anotadas](#library)
- [Encontrar la causa de un problema](#problems)
- [WPM y CW](#term-wpm)
- [Hz, kHz y MHz](#term-units)
- [RF, audio e IF](#term-rf)

<a id="requirements"></a>
### Requisitos, ayuda local y alcance experimental

Comprueba qué permite tu versión de macOS y qué funciones requieren componentes aparte.

**Punto de partida:** Menú Ayuda/Help → **Ayuda de RAZIEL** o botón «?» de la app.

**Necesitas**

- RAZIEL para Apple Silicon (arm64), con macOS 14 o posterior para la app.

La ayuda se incluye con RAZIEL. Puedes buscar por tarea, término o síntoma, y abrir desde un artículo los relacionados. Los botones de ayuda contextual abren una sección relevante a la vista actual.

Puedes usar la ayuda, las muestras incluidas y grabaciones compatibles sin Internet. CWKit automático/neuronal necesita macOS 15 o posterior. El DSD-neo oficial necesita macOS 26 o posterior y una descarga inicial solicitada.

SatDump y fldigi externos se configuran por separado. HGT local funciona sin Internet. GeoTIFF requiere GDAL externo. Las consultas remotas, los mapas base en línea, KiwiSDR y la actualización de datos necesitan acceso a sus servicios correspondientes.

RAZIEL es experimental; consulta la versión instalada en **Ajustes** → **General e idioma** → **Instalada**. Cada tarea describe los formatos cubiertos y el grado de comprobación disponible. Una muestra o un corpus positivo indican evidencia para esos archivos. La recepción en tu equipo depende de la señal y de su ruta de entrada.

**Ver también**

- [Primera recepción con Morse / CW](#start)
- [Configurar idioma, apariencia, datos y respaldo](#settings)
- [Procesar grabaciones con motores de archivo](#files)
- [Decodificar voz digital con DSD-neo](#voice)
- [Encontrar la causa de un problema](#problems)
- [Glosario de radio y de RAZIEL](#glossary)
- [Archivos locales, retención y copias](#data)

## Cómo se usa

- [Escuchar audio y volver a decodificar](#audio)
- [Elegir el modo de decodificación](#modes)
- [Recibir desde un SDR o dispositivo de audio](#sdr-audio)
- [Conectar audio PCM TCP local](#tcp)
- [Escuchar por KiwiSDR](#kiwi)
- [Procesar grabaciones con motores de archivo](#files)
- [Recibir SSTV, fax, APT y Hellschreiber](#images)
- [Decodificar voz digital con DSD-neo](#voice)
- [Guardar audio, ajustes y escuchas anotadas](#library)
- [Consultar una emisora y registrar la escucha](#stations)
- [Planificar una escucha o enlace HF](#hf)
- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [Consultar bandas, repetidoras, licencias y APRS](#consultations)
- [Encontrar pases de radio en la próxima hora](#satellites)
- [Leer el mapa y el historial de escuchas](#map)
- [Comprobar y enviar sintonía por Rigctl](#rigctl)
- [Comparar señales en el Taller](#workshop)
- [Procesar LRPT con SatDump offline](#satdump)
- [Importar y exportar eventos externos](#events)
- [Configurar idioma, apariencia, datos y respaldo](#settings)
- [Importar y exportar una grabación I/Q SigMF](#sigmf)

<a id="audio"></a>
### Escuchar audio y volver a decodificar

Selecciona el modo, comprueba la entrada y ajusta el canal y los tonos de audio.

**Punto de partida:** Selecciona un decodificador de la barra lateral.

**Necesitas**

- Un archivo de audio demodulado o una fuente de audio configurada para ese modo.

**Pasos**

1. Configura en el SDR la frecuencia RF, la demodulación y el ancho que indique el perfil. Si ya tienes audio grabado, pulsa **Abrir audio** y elige el archivo.
2. Para una señal en vivo, elige **Fuente de entrada**, revisa el dispositivo o la conexión y pulsa **Escuchar**. Busca actividad en el medidor y el espectro, y luego pulsa **Detener** cuando acabes.
3. Con un archivo abierto, elige **Canal de audio** y ajusta **Audio (Hz)** cuando aparezca. Si la señal solo está en un canal estéreo, elige ese canal. Pulsa **Volver a decodificar** cuando esté disponible para aplicar los cambios al mismo archivo.
4. Exporta el resultado desde su panel. Usa **Exportar…** para texto, **Guardar JSON…** en los modos que lo ofrezcan y **Guardar PNG…** para imágenes. Algunos decodificadores muestran un botón JSON con el nombre de su formato.

El eje del espectro del receptor usa Hz de audio. Por ejemplo, un pico CW a 700 Hz describe el tono tras la demodulación. Introduce la frecuencia RF de la señal en el SDR.

**Resultado esperado:** El receptor muestra la fuente activa y un resultado si la señal es compatible y se adquiere. Los botones de exportación se habilitan cuando hay resultados para guardar.

**Dónde queda guardado:** Los diálogos de guardado permiten elegir la carpeta. La biblioteca se guarda mediante un paso aparte.

**Ver también**

- [Recibir desde un SDR o dispositivo de audio](#sdr-audio)
- [Conectar audio PCM TCP local](#tcp)
- [Escuchar por KiwiSDR](#kiwi)
- [Procesar grabaciones con motores de archivo](#files)
- [Guardar audio, ajustes y escuchas anotadas](#library)
- [No aparece entrada, nivel ni muestras](#no-input)
- [Hay nivel o espectro, pero no salen datos](#no-data)
- [RF, audio e IF](#term-rf)

<a id="modes"></a>
### Elegir el modo de decodificación

Identifica primero el protocolo y el tipo de entrada que espera el decodificador.

**Punto de partida:** Barra lateral, bajo las familias de decodificadores.

**Necesitas**

- El protocolo probable y el tipo de señal que entrega tu SDR, grabación o fuente de prueba.

**Pasos**

1. Selecciona el modo y lee el perfil de entrada. Configura el SDR manualmente si hace falta. Para probar el flujo con una muestra incluida, pulsa **Ejemplo** cuando esté disponible.
2. Elige la variante antes de procesar. Revisa codificación y polaridad para RTTY, ancho y tonos para Olivia, el centro en PSK31, o la tasa del protocolo cuando el panel lo pida.
3. Compara los resultados con lo que esperas de la señal. Si observas tonos o sincronía sin texto válido, revisa canal, ancho, inversión o ventana de captura antes de cambiar de protocolo.

CW manual usa tono y WPM. Los motores automático y neuronal de CWKit estiman ambos y requieren macOS 15 o posterior. El neuronal puede tardar varios segundos. Comprueba los indicativos de señales difíciles.

RTTY admite ITA2 de 5 bits y ASCII de 7 u 8 bits sin paridad. PSK31 recibe BPSK31 con Varicode ASCII. En Olivia, 8/500 cuenta con una muestra sintética comprobada. Las otras variantes tienen evidencia más limitada.

FT8 y FT4 usan audio USB y ventanas de 15 y 7,5 s, respectivamente. Los archivos usan el desplazamiento de la primera ventana, y en vivo conviene sincronizar el reloj del Mac.

Packet/APRS del receptor es AFSK 1200. POCSAG admite 512, 1200 y 2400 bit/s y muestra capcode, función y texto, con BCH. FLEX admite 1600, 3200 y 6400 bit/s en los formatos descritos por el panel. ReFLEX queda fuera.

DSC MF/HF y VHF recupera símbolos con comprobaciones y una interpretación parcial. SITOR-A observa bloques y respuestas ARQ de forma pasiva. NAVTEX usa SITOR-B con FEC. DGPS interpreta RTCM 2 con paridad encadenada y muestra posición ECEF cuando el mensaje la incluye.

DTMF, CTCSS, cinco tonos, ALE 2G y MT63 tienen perfiles propios. El análisis FSK explora tonos y transiciones. LORAN-C y Globe Wireless aparecen como modos pendientes de un flujo funcional.

**Resultado esperado:** El tipo de salida coincide con el modo elegido, como texto, tramas, imagen o voz.

**Ver también**

- [Primera recepción con Morse / CW](#start)
- [Escuchar audio y volver a decodificar](#audio)
- [Recibir SSTV, fax, APT y Hellschreiber](#images)
- [Decodificar voz digital con DSD-neo](#voice)
- [Procesar grabaciones con motores de archivo](#files)
- [FT8 o FT4 no muestra mensajes](#ft8-problem)
- [Baudio, bit/s y shift](#term-baud)
- [CRC y FCS](#term-integrity)

<a id="sdr-audio"></a>
### Recibir desde un SDR o dispositivo de audio

Demodula en el SDR y lleva ese audio a RAZIEL con un dispositivo USB o un cable virtual.

**Punto de partida:** Panel de un decodificador de audio.

**Necesitas**

- SDR con su propia aplicación y controladores, y un dispositivo de audio visible en macOS. VB-Cable es una opción externa para encaminar audio.

**Pasos**

1. En SDR++, usa su salida de audio, elige VB-Cable si lo instalaste y prueba con 48 kHz. Ajusta allí frecuencia, demodulación y filtro RF según el perfil del modo.
2. En RAZIEL elige **Dispositivo de audio** como **Fuente de entrada**. Selecciona el dispositivo en **Entrada de audio**, o pulsa **Actualizar** si lo acabas de conectar. Revisa **Canal de audio**.
3. Pulsa **Escuchar**. Si macOS solicita permiso de micrófono para la entrada elegida, actívalo si quieres usarla. Comprueba la tasa efectiva, el nivel y las muestras, y pulsa **Detener** al finalizar.

El **Asistente de conexión…** ayuda a revisar la ruta. RAZIEL recibe audio desde macOS. La configuración del SDR y los controladores del hardware se hacen en la aplicación del SDR.

**Resultado esperado:** La aplicación muestra el dispositivo, sus canales y actividad en la entrada.

**Ver también**

- [Conectar audio PCM TCP local](#tcp)
- [Escuchar por KiwiSDR](#kiwi)
- [No aparece entrada, nivel ni muestras](#no-input)
- [Hay nivel o espectro, pero no salen datos](#no-data)
- [Canal de audio y canal RF](#term-channel)
- [dBFS](#term-dbfs)

<a id="tcp"></a>
### Conectar audio PCM TCP local

Configura ambos extremos con el mismo formato explícito de audio.

**Punto de partida:** Receptor de audio, menú **Fuente de entrada**.

**Necesitas**

- Un productor local de PCM sin cabecera. SDR++Brown puede usar su módulo Network Sink.

**Pasos**

1. En SDR++Brown, cambia la salida Network a TCP y activa el servidor en el puerto 7355. Configura 48.000 muestras/s, un canal y PCM firmado de 16 bits little-endian.
2. En RAZIEL elige **Audio TCP local**. Usa `127.0.0.1` o `::1` y declara el mismo puerto, tasa, canales y formato. Usa Float32 little-endian únicamente si tu productor lo entrega.
3. Pulsa **Escuchar**. Verifica que suban los contadores de bytes y cuadros PCM y que se vea la señal. Si se corta el flujo, comprueba el servidor y vuelve a iniciar manualmente.

El transporte acepta canales intercalados y tasa declarada de 4.000 a 384.000 muestras/s por canal. Los flujos WAV completos, UDP, I/Q y `rtl_tcp` usan contratos diferentes.

**Resultado esperado:** Aparecen cuadros de PCM y actividad del canal seleccionado. El contador de descartes corresponde al búfer local.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Recibir desde un SDR o dispositivo de audio](#sdr-audio)
- [Hay nivel o espectro, pero no salen datos](#no-data)
- [Satura, pierde muestras o el waterfall va lento](#clipping)
- [PCM y endianidad](#term-pcm)
- [I/Q y señal compleja](#term-iq)

<a id="kiwi"></a>
### Escuchar por KiwiSDR

Usa el audio demodulado de una antena KiwiSDR por Internet.

**Punto de partida:** Receptor de audio, menú **Fuente de entrada**.

**Necesitas**

- Un KiwiSDR accesible, su URL y una frecuencia en kHz. Para una contraseña remota, usa HTTPS/WSS.

**Pasos**

1. Selecciona **KiwiSDR remoto** e introduce la URL, frecuencia, demodulación y límites del filtro que conserven los tonos del protocolo.
2. Pulsa **Escuchar** y revisa conexión, tasa de audio y origen. Una URL HTTP usa WebSocket sin cifrar para audio de un receptor público sin contraseña. HTTPS usa WebSocket seguro.
3. Pulsa **Detener** al terminar. Si registras la escucha, documenta la antena remota como origen.

La señal describe lo recibido en la antena remota. Sus filtros, ancho y disponibilidad pueden limitar el modo. Se comprobó el transporte con un servidor local de prueba. Una conexión y recepción RF remotas requieren comprobación independiente.

**Resultado esperado:** La app identifica la escucha por Internet y muestra entrada de audio si el servidor entrega PCM compatible.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Guardar audio, ajustes y escuchas anotadas](#library)
- [Leer el mapa y el historial de escuchas](#map)
- [Sin Internet o con un componente ausente](#offline)
- [RF, audio e IF](#term-rf)

<a id="files"></a>
### Procesar grabaciones con motores de archivo

Elige el motor, el tipo de grabación y los parámetros que le corresponden.

**Punto de partida:** **Motores y grabaciones** en la barra lateral.

**Necesitas**

- Un motor disponible para Apple Silicon y un archivo compatible. El contrato se muestra al seleccionar el motor.

**Pasos**

1. Selecciona **Motor**. Si falta, comprueba **Código fuente e instalación** o usa **Elegir ejecutable…** para indicar un ejecutable compatible que ya tengas.
2. En los motores de I/Q, usa **Abrir I/Q o SigMF…** y revisa **Formato I/Q**, **Tasa I/Q (S/s)** y **Centro RF (Hz)**. En VDL2, HFDL y ADS-B revisa también **Canal RF (Hz)**. En los motores de audio, usa **Abrir WAV…** y selecciona **Canal WAV**.
3. Aplica inversión si la requiere el contrato. Pulsa **Iniciar trabajo**. Consulta el estado y el **Registro del motor**. Abre **Ver productos** cuando esté disponible.

AIS y sensores rtl_433 usan I/Q. VDL2, HFDL y ADS-B también requieren I/Q. Una grabación WAV de audio AM o NFM de voz no cumple esos contratos. Solo los mensajes que contienen posiciones válidas aportan puntos al mapa.

Las radiosondas RS41, M10, M20 y DFM esperan WAV de discriminador. Revisa canal e inversión. RS41 cuenta con resultados positivos en grabaciones externas. M10, M20 y DFM aún tienen pendiente la comprobación con vectores positivos.

Packet 300 y 9600 guardan tramas AX.25 de WAV. Packet 9600 requiere la respuesta del discriminador que indique el perfil. FreeDV 1600, 700C, 700D y 700E produce WAV de voz a partir del archivo, con evidencia de loopback sintético. La salida de los trabajos queda guardada sin reproducción automática.

Para DRM HF, Dream espera IF real centrada en 12 kHz en WAV de 48 kHz. Usa **Invertir espectro IF** si la orientación lo requiere. Se ha decodificado AAC clásico en una grabación independiente. xHE-AAC y DRM+ quedan fuera del alcance.

El enlace fldigi de esta pantalla requiere fldigi abierto, audio configurado allí y XML-RPC local. Lee el texto en RX para THOR, MFSK o DominoEX. La recepción con esa integración sigue pendiente de un ensayo real.

**Resultado esperado:** El trabajo registra sus ajustes y salida. Si obtiene resultados válidos, muestra sus eventos, productos o WAV de voz según el motor.

**Dónde queda guardado:** Carpeta del trabajo, accesible con **Ver productos**. **Ver mapa** lleva al mapa de recepciones.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Hay nivel o espectro, pero no salen datos](#no-data)
- [Importar y exportar eventos externos](#events)
- [Procesar LRPT con SatDump offline](#satdump)
- [Sin Internet o con un componente ausente](#offline)
- [I/Q y señal compleja](#term-iq)
- [DRM](#term-drm)

<a id="images"></a>
### Recibir SSTV, fax, APT y Hellschreiber

Elige el formato o la sincronización adecuados y guarda el resultado como PNG.

**Punto de partida:** Selecciona **SSTV**, **Fax meteorológico**, **Satélite / APT** o **Hellschreiber** en la barra lateral.

**Necesitas**

- Una captura de audio demodulada que conserve la anchura y los tonos del protocolo.

**Pasos**

1. En SSTV, empieza con **Auto VIS** si la captura incluye una cabecera limpia. En **Formato SSTV** puedes escoger un formato conocido y abrir **Catálogo completo…** para ver los 41 formatos, incluidos clásicos, familias MP/MR/ML y Narrow MP-N/MC-N.
2. Si falta la cabecera, selecciona el formato conocido y revisa **Sincronización y reloj automáticos**, **Inicio** y **ppm** según corresponda. Para una fuente Robot 36C con paridad VIS atípica, prueba la opción específica de compatibilidad.
3. En radiofax, introduce **IOC** y **LPM** de la emisión y ajusta el comienzo manualmente cuando haga falta. En APT, usa audio FM del archivo con la subportadora de 2.400 Hz. En Hell, selecciona la variante y lee el raster visual.
4. Procesa con **Ejemplo** o **Abrir audio**. Ajusta si hace falta, usa **Volver a decodificar** con el archivo abierto y guarda la salida con **Guardar PNG…**.

La detección automática de SSTV depende de una cabecera o sincronía útil. La selección manual reduce la ambigüedad, pero un archivo parcial puede carecer de información suficiente.

El flujo APT sirve para muestras y archivos históricos de NOAA. El ejemplo no representa un servicio activo. Hellschreiber dibuja caracteres como píxeles, sin OCR.

**Resultado esperado:** El panel muestra líneas de la imagen o un raster legible. Basta un inicio incorrecto para que una imagen válida salga desplazada.

**Dónde queda guardado:** Selecciona el destino en el diálogo de PNG.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [SSTV sin detección VIS o imagen inclinada](#sstv-problem)
- [Procesar LRPT con SatDump offline](#satdump)
- [VIS](#term-vis)
- [IOC y LPM](#term-ioc)
- [ppm y reloj de imagen](#term-ppm)

<a id="voice"></a>
### Decodificar voz digital con DSD-neo

Instala el motor cuando sea compatible y alimenta el discriminador correcto.

**Punto de partida:** **Voz digital / DSD** en la barra lateral.

**Necesitas**

- Apple Silicon con macOS 26 o posterior para el motor oficial DSD-neo, Internet para descargarlo y audio plano de discriminador NFM para DMR.

**Pasos**

1. Pulsa **Descargar DSD-neo oficial arm64 (9 MB)** y comprueba que la vista confirme la instalación. Selecciona **Protocolo** y la ranura que quieres observar, o ambas.
2. Ajusta manualmente SDR++/Brown siguiendo **Guía de sintonía**. Para DMR entrega audio NFM plano, sin de-emphasis, squelch, pasa-altos, reducción de ruido ni filtros de voz. Elige el canal que realmente lleva el discriminador.
3. Pulsa **Abrir audio…** o **Escuchar**. Revisa sincronía, ranuras y actividad. Si deseas oír la salida, actívala explícitamente según los controles disponibles.
4. Si se creó voz WAV, pulsa **Guardar voz WAV…** y elige el destino. Usa **Exportar registro…** para conservar el registro de actividad cuando esté disponible.

**Ejemplo M17 de datos…** pide confirmar un cambio a M17 y abre un paquete sintético a 48 kHz. Después vuelve al protocolo que necesitas. Ese ejemplo comprueba la ruta de datos M17.

El motor escucha el canal elegido. Esta integración no sigue trunking, gestiona claves ni descifra voz cifrada. Un WAV de voz ya demodulada y un archivo I/Q no son audio de discriminador.

**Resultado esperado:** Puede haber sincronía o datos de llamada sin voz inteligible. El motor recibe PCM mono a 48 kHz y la salida WAV puede contener silencio.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Conectar audio PCM TCP local](#tcp)
- [DMR sin datos, motor o voz](#dmr-problem)
- [Requisitos, ayuda local y alcance experimental](#requirements)
- [Discriminador FM](#term-discriminator)
- [DMR, CC, TS y TG](#term-dmr)

<a id="library"></a>
### Guardar audio, ajustes y escuchas anotadas

Guarda una copia de la muestra CW con sus ajustes o registra una escucha sin audio.

**Punto de partida:** Termina **Ejemplo** en **Morse / CW** o abre **Biblioteca de recepciones**.

**Necesitas**

- Un archivo de audio de hasta 1 GB para guardar una grabación, o tus propios datos de observación para anotar una escucha.

**Pasos**

1. Tras decodificar la muestra, pulsa **Guardar recepción**. Se abre la biblioteca. Escribe un nombre si quieres y pulsa **Guardar archivo actual** en **Guardar audio y configuración**.
2. Para añadir un archivo propio, prepara el modo y los ajustes y usa **Importar audio…**. Añade la frecuencia RF y marca **Conozco la fecha de captura** solo si conoces esos datos.
3. Selecciona la entrada guardada y pulsa **Abrir y volver a decodificar**. Comprueba el modo y, para la muestra CW, que aparezca `CQ TEST 123`.
4. Si solo quieres anotar una escucha, usa **Anotar escucha sin audio…**. Registra hora de observación, resultado, origen, antena y sitio TX cuando lo conozcas. Pulsa **Guardar escucha**.

Las entradas en vivo no se graban automáticamente. Para conservar su audio, guarda primero un archivo con tu herramienta de grabación y luego impórtalo.

**Mover a papelera** conserva el audio y los ajustes. En la papelera interna, selecciona el elemento y usa **Restaurar recepción** o **Restaurar escucha**, según el tipo.

**Resultado esperado:** La grabación guardada reaparece con su modo y ajustes. Una nota sin archivo aparece como escucha anotada. Una captura de fecha desconocida conserva únicamente la fecha de importación.

**Dónde queda guardado:** Carpeta local de la biblioteca. En **Ajustes**, **Mostrar carpeta** abre su ubicación.

**Ver también**

- [Primera recepción con Morse / CW](#start)
- [Guardé una recepción y la biblioteca sigue vacía](#empty-library)
- [Configurar idioma, apariencia, datos y respaldo](#settings)
- [Leer el mapa y el historial de escuchas](#map)
- [Importar y exportar eventos externos](#events)
- [Importar y exportar una grabación I/Q SigMF](#sigmf)

<a id="stations"></a>
### Consultar una emisora y registrar la escucha

Usa los horarios de EiBi y los datos de HFCC para preparar una escucha y anotar lo que observaste.

**Punto de partida:** **Guía de radios** en la barra lateral.

**Necesitas**

- Una copia válida de la guía. Para planificar un trayecto, guarda la ubicación de recepción.

**Pasos**

1. Pulsa **Actualizar** cuando necesites datos recientes. Busca una emisora o frecuencia en kHz, ajusta la banda y usa **Previstas ahora** si quieres filtrar por horario.
2. Selecciona una fila. Revisa franja UTC, sitio probable y fuente de los datos. Usa **Copiar kHz** o **Copiar MHz** según el campo de destino.
3. Pulsa **Planificar escucha** para abrir el planificador HF. Si observaste la señal, usa **Registrar escucha en biblioteca…** y completa hora, origen, antena y resultado.

EiBi proporciona horarios. HFCC puede aportar modo, potencia declarada y rumbo por coincidencia de horario/frecuencia. La correspondencia puede ser ambigua. Una emisión prevista y una notificación se refieren al horario publicado.

**Resultado esperado:** La ficha conserva horario y procedencia. La observación queda guardada en la biblioteca cuando confirmas el formulario.

**Ver también**

- [Planificar una escucha o enlace HF](#hf)
- [La guía no transfiere el sitio TX al planificador](#guide-problem)
- [Guardar audio, ajustes y escuchas anotadas](#library)
- [Leer el mapa y el historial de escuchas](#map)
- [Configurar idioma, apariencia, datos y respaldo](#settings)
- [UTC y hora local](#term-utc)

<a id="hf"></a>
### Planificar una escucha o enlace HF

Define el trayecto, la hora UTC y los supuestos técnicos antes de interpretar el modelo.

**Punto de partida:** **Condiciones y propagación**, en **Planificador HF**, o **Planificar escucha** desde la guía.

**Necesitas**

- Para la ficha de escucha basta con una emisora o frecuencia conocida. Los datos desconocidos pueden quedar sin completar.
- Para calcular con P.533 necesitas las coordenadas de ambos extremos, una frecuencia entre 1,6 y 30 MHz y los supuestos técnicos, incluida la potencia TX.

**Pasos**

1. En **Uso**, elige **Escucha de emisoras · RX** para usar el transmisor remoto como TX y tu ubicación como RX. Para **Enlace entre estaciones · TX/RX**, completa ambos extremos y sus parámetros.
2. En escucha, elige el **Sitio TX** si aparecen candidatos y pulsa **Usar sitio**. Si no puedes localizarlo, conserva el registro sin inventar el sitio. La potencia declarada por HFCC es un supuesto que puedes aplicar explícitamente.
3. Fija **Fecha y hora UTC** y revisa potencia en W, ancho en Hz, SNR requerido, ganancias en dBi, ruido RX y R12 del mes elegido. En escucha, activa **Estimar recepción con ITU-R P.533 · requiere supuestos técnicos** cuando dispongas de esos datos.
4. Pulsa **Estimar recepción P.533** o **Calcular A → B y B → A**, según el flujo. Lee unidades, dirección del trayecto y supuestos junto a los resultados.

P.533 modela trayectos ionosféricos y P.372 aporta estadísticas de ruido. BCR expresa el cumplimiento modelado del umbral SNR en el ancho indicado. Interferencias, obstáculos locales, antenas y equipos reales pueden cambiar el resultado.

Los indicadores NOAA, HamQSL, ionosondas y reportes de personas tienen fuentes, horarios y coberturas diferentes. Consulta las fechas visibles antes de interpretarlos.

**Resultado esperado:** La estimación presenta el enlace RX o las dos direcciones, con resultados de modelo cuando hay datos suficientes. Puedes registrar la escucha desde el planificador al margen de la estimación técnica.

**Ver también**

- [Consultar una emisora y registrar la escucha](#stations)
- [La guía no transfiere el sitio TX al planificador](#guide-problem)
- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [P.533, P.372 y BCR](#term-p533)
- [R12](#term-r12)
- [MUF, LUF y foF2](#term-muf)
- [Kp, SFI y F10.7](#term-kp)
- [D-RAP](#term-drap)

<a id="terrain"></a>
### Calcular relieve y cobertura VHF/UHF

Modela el trayecto entre dos puntos o calcula una malla de celdas con elevación.

**Punto de partida:** **Condiciones y propagación**, panel **VHF/UHF · enlace punto a punto con relieve**.

**Necesitas**

- Origen y destino, frecuencia, alturas de antena AGL y datos DEM válidos para la zona. La malla requiere los parámetros y umbral de cobertura indicados en el panel.

**Pasos**

1. En **Origen · transmisor TX** y **Destino · receptor RX**, completa **Latitud · °**, **Longitud · °** y **Altura antena · m AGL**. También puedes elegir **Origen · TX** o **Destino · RX** en **Al pulsar el mapa, cambiar** y hacer clic en el mapa. Introduce después la altura AGL: no es la elevación del terreno.
2. Revisa **Frecuencia · MHz**, **Potencia TX · W**, **Ganancia TX · dBi**, **Ganancia RX · dBi**, **Umbral RX · dBm**, clima y polarización ITM. **Radio de análisis · km** limita el área calculada.
3. Para cálculo local, elige **Usar DEM local HGT…** y selecciona una carpeta con teselas SRTM HGT. Si partes de GeoTIFF, confirma alturas en metros AMSL e importa mediante **Importar GeoTIFF…** con GDAL disponible.
4. Pulsa **Calcular relieve y enlace** para ver el perfil y las pérdidas. Usa **Calcular malla con terreno** para estimar celdas a partir del umbral configurado.

Apple Maps da contexto geográfico. El cálculo de elevación usa el DEM seleccionado. El horizonte de Tierra lisa es una referencia geométrica. Las montañas y vacíos se interpretan en el perfil y en la malla ITM.

HGT de 1 o 3 segundos de arco se lee en local. GeoTIFF requiere `gdalwarp` y `gdal_translate` externos. La importación requiere confirmar el datum vertical y no lo transforma. La conversión real con GDAL sigue pendiente de comprobación en la entrega documentada.

**Resultado esperado:** Ves el perfil AMSL más AGL, pérdidas, potencia estimada y margen. La malla identifica celdas con terreno faltante como desconocidas.

**Ver también**

- [Cobertura circular o celdas sin terreno](#terrain-problem)
- [Consultar bandas, repetidoras, licencias y APRS](#consultations)
- [Planificar una escucha o enlace HF](#hf)
- [AGL, AMSL y altura de antena](#term-agl)
- [DEM y teselas HGT](#term-dem)
- [ITM o Longley–Rice](#term-itm)

<a id="consultations"></a>
### Consultar bandas, repetidoras, licencias y APRS

Identifica lo que publica cada fuente y usa el resultado para preparar una escucha.

**Punto de partida:** **Consultas de radio** en la barra lateral.

**Necesitas**

- Internet para actualizar fuentes. APRS-IS también requiere tu indicativo y una ubicación guardada para limitar la consulta.

**Pasos**

1. En **Buscar por frecuencia**, escribe los MHz. Revisa las asignaciones chilenas publicadas y el perfil del decodificador. Pulsa **Preparar recepción** si quieres llevar los ajustes sugeridos al receptor.
2. Busca repetidoras por indicativo, región o comuna, o busca un indicativo en licencias. Cuando un repetidor tenga coordenadas, **Usar como destino ITM** prepara un perfil desde tu ubicación. Usa coordenadas manuales solo si las conoces.
3. En APRS, revisa indicativo y radio. Pulsa **Conectar solo recepción** para abrir la consulta y **Detener** al terminar. La consulta comparte el indicativo y una ubicación aproximada para aplicar el filtro.

La tabla de bandas cubre las asignaciones que publica la fuente consultada. Una ausencia no determina si una frecuencia está libre. Una licencia o ficha de repetidor tampoco confirma actividad actual.

APRS-IS recoge paquetes que llegaron por gateways. El perfil ITM es una estimación y las posiciones APRS-IS son datos de Internet. Guarda una escucha local en la biblioteca cuando dispongas de una observación propia.

**Resultado esperado:** Ves asignaciones o fichas publicadas y, si hay paquetes compatibles, posiciones APRS de Internet con su procedencia.

**Ver también**

- [Encontrar pases de radio en la próxima hora](#satellites)
- [Comprobar y enviar sintonía por Rigctl](#rigctl)
- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [Leer el mapa y el historial de escuchas](#map)
- [APRS y APRS-IS](#term-aprs)
- [TX y RX](#term-rx)

<a id="satellites"></a>
### Encontrar pases de radio en la próxima hora

Actualiza los datos, define el observador y revisa la bajada y el Doppler del pase.

**Punto de partida:** **Consultas de radio** → **Consulta** → **Satélites**. Guarda primero tu ubicación en **Condiciones y propagación**.

**Necesitas**

- Ubicación de observación y elementos orbitales válidos. Internet para refrescar órbitas, frecuencias y reportes.

**Pasos**

1. Pulsa **Actualizar datos**. Revisa la época orbital y las fechas y fuentes de consulta de frecuencias y órbitas. Una copia válida previa puede seguir disponible si falla alguna fuente.
2. Ajusta el filtro de elevación y bajada si lo necesitas. Pulsa **Buscar pases en la próxima hora**, o usa **Pases del seleccionado · 48 h** para un satélite elegido.
3. Pulsa **Ver pase y bajada** para ver el trayecto y la ficha. Selecciona **Transmisor / baliza** cuando haya una frecuencia numérica publicada. Revisa AOS, máximo, LOS, elevación y Doppler antes de ajustar tu SDR.

El índice sobre 100 combina elevación (hasta 50), minutos útiles (hasta 30) y actualidad orbital (hasta 20). Es una puntuación orientativa. La recepción depende de transmisor, receptor, antena y obstáculos. El índice no es un porcentaje de probabilidad ni una garantía de recepción.

SGP4/SDP4 calcula geometría de pase RF con horizonte ideal. La visibilidad óptica requiere iluminación y oscuridad, fuera de este cálculo. La trayectoria del mapa indica la posición terrestre bajo el satélite. Los reportes de estado son aportes de usuarios.

**Resultado esperado:** Aparecen pases de radio compatibles con los filtros y el observador elegido, o un estado que explica la falta de resultados.

**Ver también**

- [La actualización falla o los pases parecen antiguos](#satellite-problem)
- [SGP4 y SDP4](#term-sgp4)
- [TLE, GP y época orbital](#term-tle)
- [Doppler](#term-doppler)
- [AOS, LOS y línea de vista](#term-los)
- [Procesar LRPT con SatDump offline](#satdump)

<a id="map"></a>
### Leer el mapa y el historial de escuchas

Filtra por hora, antena y origen, y consulta qué evidencia representa cada punto o trayecto.

**Punto de partida:** **Mapa de recepciones** en la barra lateral.

**Necesitas**

- Escuchas anotadas, eventos con posiciones o una capa con sus datos disponibles.

**Pasos**

1. Elige **Capa del mapa**. En escuchas, filtra por fecha, **Hora local**, **Origen**, **Antena**, banda, modo o evidencia. Activa **Solo pendientes de localizar** para revisar anotaciones incompletas.
2. Selecciona la escucha o posición. Comprueba TX, RX, fuente, observación y hora de importación si existe. Usa **Editar / completar posición** solo cuando puedas aportar coordenadas con procedencia.
3. Abre **Historial por hora y rumbo** para revisar tus registros filtrados. Para eventos importados, conserva separados hora del productor, captura e importación.

Una línea de escucha une el transmisor documentado y el receptor anotado. Si usaste KiwiSDR u otra antena remota, el punto RX describe ese receptor. Eventos de archivo y APRS-IS conservan sus orígenes respectivos.

**Resultado esperado:** El mapa y el historial reflejan los filtros. Un registro sin coordenadas puede permanecer en la lista aunque no dibuje un trayecto.

**Ver también**

- [Guardar audio, ajustes y escuchas anotadas](#library)
- [Importar y exportar eventos externos](#events)
- [Consultar bandas, repetidoras, licencias y APRS](#consultations)
- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [Rumbo y azimut](#term-bearing)
- [UTC y hora local](#term-utc)

<a id="rigctl"></a>
### Comprobar y enviar sintonía por Rigctl

Comprueba el estado del VFO antes de aplicar una propuesta local de sintonía.

**Punto de partida:** **Sintonía optativa · Rigctl** en la barra lateral o **Preparar sintonía optativa en SDR++…** donde se ofrezca.

**Necesitas**

- Un servidor Rigctl en el mismo Mac, con el puerto correcto y el VFO que quieres ajustar seleccionado en el SDR.

**Pasos**

1. Activa el servidor del SDR y habilita **Habilitar esta conexión local** en RAZIEL. Comprueba el puerto y pulsa **Comprobar conexión** para leer sin ajustar.
2. Revisa la propuesta en **Frecuencia de dial · MHz**, **Modo** y **Ancho RF · Hz**. Aplica manualmente cualquier desplazamiento de dial que tu modo requiera.
3. Pulsa **Enviar frecuencia, modo y ancho**. Compara la lectura posterior con los valores solicitados. Si difieren, verifica que el servidor permita sintonía y apunte al VFO correcto.

Cada acción abre una conexión a `127.0.0.1` y la cierra al terminar. Se inicia a petición, sin PTT, grabación, barrido ni seguimiento Doppler.

**Resultado esperado:** La última lectura confirma la frecuencia, modo y ancho aplicados, o la app indica que difieren.

**Ver también**

- [Consultar bandas, repetidoras, licencias y APRS](#consultations)
- [Escuchar audio y volver a decodificar](#audio)
- [RF, audio e IF](#term-rf)
- [Hz, kHz y MHz](#term-units)

<a id="workshop"></a>
### Comparar señales en el Taller

Compara una referencia conocida con una grabación y comprueba los ajustes en un decodificador.

**Punto de partida:** **Taller de señales** en la barra lateral.

**Necesitas**

- Una muestra incluida o una referencia propia, y un archivo de audio para comparar.

**Pasos**

1. Elige una ficha de señal y revisa **Muestra y ajustes**. Usa la referencia incluida o elige **Referencia propia…** si ya tienes una.
2. Pulsa **Elegir mi audio…**, selecciona el canal de cada archivo y pulsa **Comparar**. Contrasta tonos, ancho de audio y estructura temporal en el espectro o waterfall.
3. Si el perfil es apropiado, usa **Probar ajustes con mi grabación** y verifica el resultado real de la decodificación. La reproducción de cada audio se inicia desde su botón.

Las muestras sintéticas representan un caso de laboratorio. Dos espectros parecidos pueden pertenecer a protocolos diferentes. La atribución requiere sincronía, una salida interpretable y la comprobación de integridad que corresponda.

**Resultado esperado:** El Taller muestra la comparación de los archivos y conserva qué referencia y canales usaste.

**Ver también**

- [Primera recepción con Morse / CW](#start)
- [Escuchar audio y volver a decodificar](#audio)
- [Satura, pierde muestras o el waterfall va lento](#clipping)
- [FFT y espectro](#term-fft)
- [Waterfall o cascada](#term-waterfall)
- [CRC y FCS](#term-integrity)

<a id="satdump"></a>
### Procesar LRPT con SatDump offline

Procesa una captura I/Q local y revisa los productos creados por SatDump.

**Punto de partida:** **LRPT · SatDump offline** en la barra lateral.

**Necesitas**

- SatDump.app externo compatible y un archivo I/Q con formato, tasa y centro RF conocidos.
- Fecha y hora UTC reales de la captura: este trabajo no admite una fecha desconocida.

**Pasos**

1. Pulsa **Elegir SatDump.app…** e indica la aplicación instalada. Pulsa **Elegir I/Q…** para seleccionar la captura.
2. Comprueba **Señal**, **Formato I/Q**, **Tasa** y la frecuencia en MHz. Activa **Conozco la fecha de captura** e introduce **Captura · UTC**. Si desconoces la fecha, no puedes iniciar este trabajo.
3. Pulsa **Procesar I/Q offline**. Al terminar, usa **Ver productos en Finder** y comprueba que los archivos se correspondan con la captura y el proceso.

LRPT usa I/Q y ejecuta SatDump externamente sobre el archivo. APT usa audio demodulado y tiene un flujo separado. El trabajo offline no inicia recepción RF.

**Resultado esperado:** Una entrada compatible y suficiente genera productos de SatDump. Un registro vacío o cero productos no acredita una recepción.

**Dónde queda guardado:** Carpeta del trabajo que abre **Ver productos en Finder**.

**Ver también**

- [Procesar grabaciones con motores de archivo](#files)
- [Recibir SSTV, fax, APT y Hellschreiber](#images)
- [Encontrar pases de radio en la próxima hora](#satellites)
- [Sin Internet o con un componente ausente](#offline)
- [I/Q y señal compleja](#term-iq)
- [SigMF](#term-sigmf)

<a id="events"></a>
### Importar y exportar eventos externos

Comparte un documento JSON de eventos con origen, hora y estado de integridad verificables en la vista.

**Punto de partida:** **Eventos externos** en la barra lateral.

**Necesitas**

- JSON UTF-8 con `schemaVersion: 1` y un array `events`, hasta 5.000 eventos y 10.000.000 bytes por documento.

**Pasos**

1. Incluye `id` único, `source`, `sourceKind`, `protocolName`, `entityID`, `receivedAt`, `message` e `integrity`. Para un archivo de prueba, usa `sourceKind: imported` y describe su origen explícitamente.
2. Usa fechas ISO 8601 en UTC, por ejemplo `2026-12-19T12:00:00Z`. Añade `observedAt` solo si conoces la captura original y proporciona ambas coordenadas válidas, o ninguna.
3. Pulsa **Importar eventos…**. Revisa un evento en la tabla y, si tiene posición, en el mapa. Para guardar el subconjunto del filtro actual, pulsa **Exportar visibles…**.

El texto de integridad describe lo que comprobó su productor. La importación valida el documento y trata los mensajes como texto. No vuelve a verificar el CRC del protocolo ni ejecuta el contenido.

**Resultado esperado:** Un lote válido aparece como importado, con fuente declarada y fecha de importación propias. Un registro inválido rechaza el lote completo.

**Ver también**

- [Leer el mapa y el historial de escuchas](#map)
- [Procesar grabaciones con motores de archivo](#files)
- [JSON y CSV](#term-json)
- [UTC y hora local](#term-utc)
- [CRC y FCS](#term-integrity)

<a id="settings"></a>
### Configurar idioma, apariencia, datos y respaldo

Ajusta RAZIEL y la ayuda, controla los datos y conserva una copia de tu biblioteca.

**Punto de partida:** **Ajustes** de RAZIEL.

**Pasos**

1. En **General e idioma**, cambia **Idioma** a Español o English. La ayuda y los textos de la app actualizan su idioma sin reiniciar. El menú Ayuda/Help de macOS y algunos diálogos del sistema pueden seguir el idioma de macOS.
2. En **Audio**, elige fuente, dispositivo, canal, perfiles y avisos. En **Apariencia y rendimiento**, ajusta tema, tamaño de texto, una de las cuatro paletas de acento y los colores del waterfall. **Perfil de menor consumo** limita la vista a 5 FPS y reduce el historial, con procesamiento de audio independiente.
3. En **Biblioteca**, usa **Mostrar carpeta** para ver su ruta o **Cambiar carpeta de biblioteca…** para preparar un traslado. Usa **Crear copia de seguridad ZIP…** y elige una ubicación accesible.
4. En **Datos y avisos**, elige actualizaciones manuales o automáticas para guías, satélites y condiciones. Para avisos de emisoras favoritas, actívalos y concede el permiso de notificaciones de macOS cuando lo solicite. Las actualizaciones de la app están en **General e idioma**.
5. En **Conexiones y diagnóstico**, revisa perfiles TCP/Rigctl y el inventario de motores. **Exportar diagnóstico local…** guarda versión, motores y contadores. Aplicar un perfil prepara los parámetros y conectar requiere una acción aparte.

Las cuatro paletas de acento son **Grafito**, **Petróleo**, **Bosque** y **Ámbar**. El diagnóstico local excluye audio, mensajes recibidos, indicativos, ubicaciones y rutas personales.

Para recuperar un ZIP, extráelo en una carpeta local y conserva archivos e índices juntos. Usa la copia conservada para recuperar datos manualmente. Los motores descargados se gestionan por separado. El apoyo por Ko-fi es voluntario.

**Resultado esperado:** Los ajustes aparecen en las vistas correspondientes. El ZIP queda en la ruta elegida y el diagnóstico solo se genera cuando se solicita.

**Ver también**

- [Requisitos, ayuda local y alcance experimental](#requirements)
- [La ayuda aparece en otro idioma o tiene un rótulo inesperado](#help-language)
- [Guardar audio, ajustes y escuchas anotadas](#library)
- [Sin Internet o con un componente ausente](#offline)
- [Satura, pierde muestras o el waterfall va lento](#clipping)
- [Comprobar y enviar sintonía por Rigctl](#rigctl)

<a id="sigmf"></a>
### Importar y exportar una grabación I/Q SigMF

Conserva las muestras complejas junto a los metadatos necesarios para interpretarlas.

**Punto de partida:** **Biblioteca de recepciones** → **I/Q · SigMF**.

**Necesitas**

- Un par `.sigmf-meta` y `.sigmf-data` compatible, con ambos archivos juntos y los metadatos de formato y tasa correctos.

**Pasos**

1. Pulsa **Importar SigMF…** y selecciona el descriptor `.sigmf-meta`. Revisa la tasa, el formato, la frecuencia y la fecha que aparecen en la entrada importada.
2. Selecciona la grabación y usa **Exportar par SigMF…** para guardar una pareja de archivos en la carpeta elegida. Conserva juntos ambos archivos.
3. Para una captura LRPT compatible, pulsa **Preparar LRPT en SatDump**. Comprueba todos los parámetros y la fecha de captura en SatDump offline antes de iniciar el trabajo.

Una suma de comprobación permite detectar diferencias de archivos; no acredita la identidad de una emisora ni la corrección de los metadatos. No confundas I/Q complejo con audio de altavoz.

**Resultado esperado:** La biblioteca muestra la grabación I/Q con sus metadatos. Preparar LRPT rellena campos; no inicia la decodificación ni una recepción de radio.

**Dónde queda guardado:** Subcarpeta SigMF de la raíz de biblioteca. La exportación va a la carpeta que elijas.

**Ver también**

- [Guardar audio, ajustes y escuchas anotadas](#library)
- [Formatos de entrada y salida](#data-formats)
- [SigMF](#term-sigmf)
- [I/Q y señal compleja](#term-iq)
- [Procesar LRPT con SatDump offline](#satdump)

## Glosario

- [Glosario de radio y de RAZIEL](#glossary)
- [RF, audio e IF](#term-rf)
- [I/Q y señal compleja](#term-iq)
- [AM](#term-am)
- [NFM y WFM](#term-nfm)
- [USB y LSB](#term-ssb)
- [Hz, kHz y MHz](#term-units)
- [S/s y kS/s](#term-samplerate)
- [PCM y endianidad](#term-pcm)
- [Canal de audio y canal RF](#term-channel)
- [Discriminador FM](#term-discriminator)
- [De-emphasis o desénfasis](#term-deemphasis)
- [Squelch o silenciador](#term-squelch)
- [dBFS](#term-dbfs)
- [dBm](#term-dbm)
- [dB, dBi y SNR](#term-db)
- [FFT y espectro](#term-fft)
- [Waterfall o cascada](#term-waterfall)
- [Baudio, bit/s y shift](#term-baud)
- [WPM y CW](#term-wpm)
- [ppm y reloj de imagen](#term-ppm)
- [VIS](#term-vis)
- [IOC y LPM](#term-ioc)
- [AGL, AMSL y altura de antena](#term-agl)
- [DEM y teselas HGT](#term-dem)
- [ITM o Longley–Rice](#term-itm)
- [P.533, P.372 y BCR](#term-p533)
- [R12](#term-r12)
- [MUF, LUF y foF2](#term-muf)
- [Kp, SFI y F10.7](#term-kp)
- [D-RAP](#term-drap)
- [UTC y hora local](#term-utc)
- [TX y RX](#term-rx)
- [Rumbo y azimut](#term-bearing)
- [Cuadrícula Maidenhead](#term-maidenhead)
- [SGP4 y SDP4](#term-sgp4)
- [TLE, GP y época orbital](#term-tle)
- [Doppler](#term-doppler)
- [AOS, LOS y línea de vista](#term-los)
- [CPR](#term-cpr)
- [CRC y FCS](#term-integrity)
- [BCH, ECC y FEC](#term-bch)
- [LDPC](#term-ldpc)
- [ARQ y código 4 de 7](#term-arq)
- [Capcode](#term-capcode)
- [DMR, CC, TS y TG](#term-dmr)
- [SigMF](#term-sigmf)
- [SHA-256 y SHA-512](#term-sha)
- [JSON y CSV](#term-json)
- [PNG](#term-png)
- [APRS y APRS-IS](#term-aprs)
- [ADS-B](#term-adsb)
- [AIS](#term-ais)
- [ACARS](#term-acars)
- [DRM](#term-drm)
- [FreeDV y Codec2](#term-freedv)

<a id="glossary"></a>
### Glosario de radio y de RAZIEL

Busca términos, abre fichas relacionadas y contrasta sus unidades con el panel que estés usando.

Empieza por la familia de términos que necesites. En el receptor, comprueba si una cifra pertenece a RF, audio o una muestra compleja. En la planificación, comprueba unidades, fecha, origen y naturaleza de la estimación.

**Ver también**

- [RF, audio e IF](#term-rf)
- [I/Q y señal compleja](#term-iq)
- [AM](#term-am)
- [NFM y WFM](#term-nfm)
- [USB y LSB](#term-ssb)
- [Hz, kHz y MHz](#term-units)
- [S/s y kS/s](#term-samplerate)
- [PCM y endianidad](#term-pcm)
- [Canal de audio y canal RF](#term-channel)
- [Discriminador FM](#term-discriminator)
- [De-emphasis o desénfasis](#term-deemphasis)
- [Squelch o silenciador](#term-squelch)
- [dBFS](#term-dbfs)
- [dBm](#term-dbm)
- [dB, dBi y SNR](#term-db)
- [FFT y espectro](#term-fft)
- [Waterfall o cascada](#term-waterfall)
- [Baudio, bit/s y shift](#term-baud)
- [WPM y CW](#term-wpm)
- [ppm y reloj de imagen](#term-ppm)
- [VIS](#term-vis)
- [IOC y LPM](#term-ioc)
- [AGL, AMSL y altura de antena](#term-agl)
- [DEM y teselas HGT](#term-dem)
- [ITM o Longley–Rice](#term-itm)
- [P.533, P.372 y BCR](#term-p533)
- [R12](#term-r12)
- [MUF, LUF y foF2](#term-muf)
- [Kp, SFI y F10.7](#term-kp)
- [D-RAP](#term-drap)
- [UTC y hora local](#term-utc)
- [TX y RX](#term-rx)
- [Rumbo y azimut](#term-bearing)
- [Cuadrícula Maidenhead](#term-maidenhead)
- [SGP4 y SDP4](#term-sgp4)
- [TLE, GP y época orbital](#term-tle)
- [Doppler](#term-doppler)
- [AOS, LOS y línea de vista](#term-los)
- [CPR](#term-cpr)
- [CRC y FCS](#term-integrity)
- [BCH, ECC y FEC](#term-bch)
- [LDPC](#term-ldpc)
- [ARQ y código 4 de 7](#term-arq)
- [Capcode](#term-capcode)
- [DMR, CC, TS y TG](#term-dmr)
- [SigMF](#term-sigmf)
- [SHA-256 y SHA-512](#term-sha)
- [JSON y CSV](#term-json)
- [PNG](#term-png)
- [APRS y APRS-IS](#term-aprs)
- [ADS-B](#term-adsb)
- [AIS](#term-ais)
- [ACARS](#term-acars)
- [DRM](#term-drm)
- [FreeDV y Codec2](#term-freedv)

<a id="term-rf"></a>
### RF, audio e IF

RF es la radiofrecuencia captada por la antena, audio son los tonos demodulados e IF es una frecuencia intermedia. En RAZIEL puedes sintonizar 7,040 MHz en el SDR y ver un tono de audio de 700 Hz. Dream pide IF real en su entrada, una señal intermedia aún modulada.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Procesar grabaciones con motores de archivo](#files)
- [I/Q y señal compleja](#term-iq)

<a id="term-iq"></a>
### I/Q y señal compleja

I es la componente en fase y Q la de cuadratura. Cada par representa una muestra compleja con amplitud y fase, útil para demodular y distinguir ambos lados del centro RF. Los motores y SatDump piden formato, centro y tasa. Dos canales WAV de audio corriente no se convierten en I/Q solo por ser estéreo.

**Ver también**

- [Procesar grabaciones con motores de archivo](#files)
- [Procesar LRPT con SatDump offline](#satdump)
- [RF, audio e IF](#term-rf)

<a id="term-am"></a>
### AM

La modulación de amplitud (amplitude modulation) codifica la señal en variaciones de amplitud. En el perfil ACARS, AM es el modo del SDR que entrega los tonos al decodificador. El ancho de filtro se expresa en Hz y debe conservar la señal completa.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [ACARS](#term-acars)

<a id="term-nfm"></a>
### NFM y WFM

La FM codifica en variaciones de frecuencia. NFM es FM estrecha y WFM es FM ancha. Son modos y anchos diferentes en el SDR. DMR necesita audio NFM plano del discriminador. Una salida WFM de radiodifusión con filtros de voz cumple otro propósito.

**Ver también**

- [Decodificar voz digital con DSD-neo](#voice)
- [Discriminador FM](#term-discriminator)

<a id="term-ssb"></a>
### USB y LSB

USB y LSB indican banda lateral superior e inferior (upper/lower sideband). Los perfiles de HF suelen indicar cuál seleccionar. Una señal cuyo audio queda a +1.500 Hz respecto al dial en USB puede quedar fuera del filtro si cambias a LSB. USB aquí identifica el modo RF.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Planificar una escucha o enlace HF](#hf)
- [RF, audio e IF](#term-rf)

<a id="term-units"></a>
### Hz, kHz y MHz

Un Hz es un ciclo por segundo. 1 kHz son 1.000 Hz y 1 MHz son 1.000 kHz. La guía usa kHz y Rigctl pide MHz. Por ejemplo, 9.655 kHz en notación de miles española son 9,655 MHz o 9655000 Hz. Comprueba la unidad del campo.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Consultar una emisora y registrar la escucha](#stations)
- [Comprobar y enviar sintonía por Rigctl](#rigctl)

<a id="term-samplerate"></a>
### S/s y kS/s

La tasa indica muestras por segundo. 48 kS/s son 48.000 muestras/s por canal de audio, o 48.000 pares I/Q por segundo en una captura compleja. La tasa aparece en audio, motores y SatDump. Ancho RF en Hz y tasa de muestreo miden cosas diferentes.

**Ver también**

- [Conectar audio PCM TCP local](#tcp)
- [Procesar grabaciones con motores de archivo](#files)
- [I/Q y señal compleja](#term-iq)

<a id="term-pcm"></a>
### PCM y endianidad

PCM o modulación por impulsos codificados representa muestras como valores numéricos. En TCP, s16le son enteros con signo de 16 bits con el byte menos significativo primero. Float32le usa flotantes de 32 bits con ese orden. El flujo crudo no lleva cabecera con tasa o canales.

**Ver también**

- [Conectar audio PCM TCP local](#tcp)
- [S/s y kS/s](#term-samplerate)
- [Canal de audio y canal RF](#term-channel)

<a id="term-channel"></a>
### Canal de audio y canal RF

Un canal de audio es una pista como izquierda o derecha. La mezcla promedia pistas. Si el tono solo está a la izquierda, seleccionar esa pista conserva sus muestras. En motores de archivo, canal RF es la frecuencia de la señal dentro de la captura, expresada en Hz.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Procesar grabaciones con motores de archivo](#files)
- [RF, audio e IF](#term-rf)

<a id="term-discriminator"></a>
### Discriminador FM

Es la salida de demodulación que sigue la desviación instantánea de frecuencia. Los perfiles DMR, POCSAG y radiosondas piden audio de discriminador FM, a menudo plano y sin etapas de procesado de voz. Puede viajar en WAV o PCM TCP si conserva esas características.

**Ver también**

- [Decodificar voz digital con DSD-neo](#voice)
- [Procesar grabaciones con motores de archivo](#files)
- [NFM y WFM](#term-nfm)

<a id="term-deemphasis"></a>
### De-emphasis o desénfasis

Es un filtro que atenúa frecuencias altas para compensar el preénfasis de ciertas transmisiones FM. Aparece en los perfiles de discriminador. Desactívalo para DMR cuando se pida audio plano, porque altera los tonos o transiciones que analiza el motor.

**Ver también**

- [Decodificar voz digital con DSD-neo](#voice)
- [Discriminador FM](#term-discriminator)

<a id="term-squelch"></a>
### Squelch o silenciador

Cierra la salida del receptor bajo cierto nivel o sin señal aceptada. Puede cortar el comienzo de una ráfaga corta. En las rutas de datos por discriminador, desactívalo si el perfil pide entrada continua.

**Ver también**

- [Decodificar voz digital con DSD-neo](#voice)
- [Hay nivel o espectro, pero no salen datos](#no-data)

<a id="term-dbfs"></a>
### dBFS

Decibelios respecto al máximo digital (full scale). En el medidor y espectro de audio, 0 dBFS es el límite de escala y −20 dBFS es un nivel inferior. Picos repetidos en el límite pueden indicar recorte. Una lectura dBFS no da potencia RF calibrada.

**Ver también**

- [Satura, pierde muestras o el waterfall va lento](#clipping)
- [dB, dBi y SNR](#term-db)
- [dBm](#term-dbm)

<a id="term-dbm"></a>
### dBm

Potencia relativa a 1 mW. 0 dBm equivale a 1 mW y −30 dBm a 1 µW. En HF o terreno puede ser potencia estimada a la entrada del receptor. Comprueba la procedencia antes de tratarla como medición.

**Ver también**

- [Planificar una escucha o enlace HF](#hf)
- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [dBFS](#term-dbfs)

<a id="term-db"></a>
### dB, dBi y SNR

El dB expresa una relación logarítmica. +10 dB son diez veces la potencia. dBi expresa ganancia de antena respecto a una isotrópica. SNR es relación señal/ruido, normalmente en dB y ligada al ancho considerado. En el planificador, +10 dB de SNR representa diez veces la potencia del ruido como potencia de señal.

**Ver también**

- [Planificar una escucha o enlace HF](#hf)
- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [dBm](#term-dbm)

<a id="term-fft"></a>
### FFT y espectro

FFT es la transformada rápida de Fourier. Divide un bloque de muestras en intervalos de frecuencia para dibujar el espectro. Un pico a 700 Hz en el receptor señala energía en ese tono de audio. La resolución depende del tamaño de ventana y la tasa.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Comparar señales en el Taller](#workshop)
- [Waterfall o cascada](#term-waterfall)

<a id="term-waterfall"></a>
### Waterfall o cascada

Es un historial de espectros. Un eje muestra frecuencia, el otro tiempo, y el color representa nivel. Una raya persistente marca energía repetida en la misma frecuencia. Los FPS controlan el dibujo, y el DSP procesa el audio siguiendo su propia tasa.

**Ver también**

- [Comparar señales en el Taller](#workshop)
- [Satura, pierde muestras o el waterfall va lento](#clipping)
- [FFT y espectro](#term-fft)

<a id="term-baud"></a>
### Baudio, bit/s y shift

Baudio es símbolo/s y bit/s indica bits por segundo. Pueden coincidir en una señal binaria. El shift FSK es la separación en Hz entre tonos, como 170 Hz en RTTY o NAVTEX. Ajustar el centro no cambia esa separación.

**Ver también**

- [Elegir el modo de decodificación](#modes)
- [Escuchar audio y volver a decodificar](#audio)
- [Hz, kHz y MHz](#term-units)

<a id="term-wpm"></a>
### WPM y CW

WPM son palabras por minuto, una medida normalizada de velocidad Morse. CW significa onda continua (continuous wave), manipulada para formar puntos y rayas. La muestra del receptor se configura a 20 WPM y un tono de audio de 700 Hz.

**Ver también**

- [Primera recepción con Morse / CW](#start)
- [Elegir el modo de decodificación](#modes)

<a id="term-ppm"></a>
### ppm y reloj de imagen

Partes por millón expresan un error relativo. Un ajuste de 100 ppm equivale a 0,01 % de cambio. En imágenes puede compensar la deriva que inclina las líneas. El signo y magnitud se verifican repitiendo la misma grabación.

**Ver también**

- [Recibir SSTV, fax, APT y Hellschreiber](#images)
- [SSTV sin detección VIS o imagen inclinada](#sstv-problem)

<a id="term-vis"></a>
### VIS

La señalización de intervalo vertical (Vertical Interval Signaling) identifica el formato SSTV en tonos de cabecera. **Auto VIS** usa códigos clásicos, extendidos o Narrow cuando los reconoce. Un archivo que empiece después de la cabecera puede requerir un formato manual.

**Ver también**

- [Recibir SSTV, fax, APT y Hellschreiber](#images)
- [SSTV sin detección VIS o imagen inclinada](#sstv-problem)

<a id="term-ioc"></a>
### IOC y LPM

IOC es el índice de cooperación (index of cooperation), una convención de geometría del radiofax. LPM mide líneas por minuto y fija el ritmo de barrido. Una emisión IOC 576 a 120 LPM envía dos líneas por segundo. En radiofax manual configuras ambos.

**Ver también**

- [Recibir SSTV, fax, APT y Hellschreiber](#images)
- [ppm y reloj de imagen](#term-ppm)

<a id="term-agl"></a>
### AGL, AMSL y altura de antena

AGL es altura sobre el terreno local (above ground level). AMSL es altura sobre el nivel medio del mar (above mean sea level). En terreno, 900 m AMSL de suelo y 10 m AGL de antena sitúan su centro a 910 m AMSL.

**Ver también**

- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [DEM y teselas HGT](#term-dem)
- [ITM o Longley–Rice](#term-itm)

<a id="term-dem"></a>
### DEM y teselas HGT

DEM es un modelo digital de elevación, una cuadrícula de alturas. HGT es el formato de teselas SRTM que lee RAZIEL. Su paso puede ser de 1 o 3 segundos de arco. Una celda sin dato se conserva como desconocida, incluso al dibujar el mapa.

**Ver también**

- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [Cobertura circular o celdas sin terreno](#terrain-problem)
- [AGL, AMSL y altura de antena](#term-agl)

<a id="term-itm"></a>
### ITM o Longley–Rice

El Irregular Terrain Model estima pérdidas de propagación, en dB, a partir del relieve y otros parámetros. RAZIEL lo aplica a trayectos y a celdas de una malla. Una cresta puede aumentar la pérdida aunque origen y destino queden dentro del horizonte de Tierra lisa.

**Ver también**

- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [DEM y teselas HGT](#term-dem)
- [dB, dBi y SNR](#term-db)

<a id="term-p533"></a>
### P.533, P.372 y BCR

ITU-R P.533 modela enlaces ionosféricos HF y P.372 caracteriza el ruido radioeléctrico. El planificador muestra BCR (basic circuit reliability, fiabilidad básica del circuito) como porcentaje modelado de cumplimiento del umbral SNR. Un 75 % depende de los supuestos y no mide lecturas reales de tu receptor.

**Ver también**

- [Planificar una escucha o enlace HF](#hf)
- [dB, dBi y SNR](#term-db)
- [R12](#term-r12)

<a id="term-r12"></a>
### R12

Es el número de manchas solares suavizado a 12 meses que usa P.533 para el mes UTC elegido. No tiene unidades. Por ejemplo, R12 igual a cero puede representar un valor válido. Un dato mensual de ITU puede estar pronosticado y un valor manual se usa como supuesto.

**Ver también**

- [Planificar una escucha o enlace HF](#hf)
- [Kp, SFI y F10.7](#term-kp)

<a id="term-muf"></a>
### MUF, LUF y foF2

MUF es la frecuencia máxima utilizable para un trayecto y LUF la mínima utilizable dadas las condiciones de ruido y señal. foF2 es la frecuencia crítica de la capa F2 para incidencia vertical, medida por una ionosonda. Se expresan habitualmente en MHz. Una foF2 de 6 MHz no fija la MUF de una ruta oblicua concreta.

**Ver también**

- [Planificar una escucha o enlace HF](#hf)
- [P.533, P.372 y BCR](#term-p533)

<a id="term-kp"></a>
### Kp, SFI y F10.7

Kp es un índice planetario de actividad geomagnética de 0 a 9, sin unidades. SFI es el índice de flujo solar, habitualmente F10.7 a una longitud de onda de 10,7 cm, en unidades de flujo solar (sfu). Aparecen en condiciones de propagación. Kp alto puede acompañar perturbaciones, con efectos distintos por ruta y hora.

**Ver también**

- [Planificar una escucha o enlace HF](#hf)
- [R12](#term-r12)
- [D-RAP](#term-drap)

<a id="term-drap"></a>
### D-RAP

D-Region Absorption Prediction es el modelo de absorción de la región D basado en datos de NOAA. En condiciones de propagación se muestra la celda y su hora. La absorción se mide en dB. Una referencia de 1 dB de absorción vertical no es una estimación de alcance para un enlace concreto.

**Ver también**

- [Planificar una escucha o enlace HF](#hf)
- [Kp, SFI y F10.7](#term-kp)

<a id="term-utc"></a>
### UTC y hora local

UTC es el Tiempo Universal Coordinado. En un archivo, la Z final de `2026-12-19T12:00:00Z` indica UTC. Guías y FT8/FT4 usan una referencia UTC, mientras el mapa puede filtrar por hora local. Los horarios de observación y descarga se registran por separado.

**Ver también**

- [Consultar una emisora y registrar la escucha](#stations)
- [FT8 o FT4 no muestra mensajes](#ft8-problem)
- [Importar y exportar eventos externos](#events)

<a id="term-rx"></a>
### TX y RX

TX significa transmisor o transmisión. RX significa receptor o recepción. En la escucha HF, la emisora es TX y la antena desde donde escuchas es RX, aunque se encuentre en Internet. En un enlace bilateral, TX y RX se intercambian al calcular el sentido inverso.

**Ver también**

- [Planificar una escucha o enlace HF](#hf)
- [Guardar audio, ajustes y escuchas anotadas](#library)
- [Escuchar por KiwiSDR](#kiwi)

<a id="term-bearing"></a>
### Rumbo y azimut

Rumbo o azimut es el ángulo horizontal desde el norte, en grados y normalmente en sentido horario. 90° corresponde al este. El sentido TX → RX se lee desde el transmisor, y el índice de azimut del satélite se lee desde el observador.

**Ver también**

- [Leer el mapa y el historial de escuchas](#map)
- [Planificar una escucha o enlace HF](#hf)
- [Encontrar pases de radio en la próxima hora](#satellites)

<a id="term-maidenhead"></a>
### Cuadrícula Maidenhead

Es una referencia alfanumérica usada en radioafición. Cuatro caracteres, por ejemplo `FF46`, identifican un rectángulo de 2° de longitud por 1° de latitud, no un punto. Aparece en consultas de actividad como PSK Reporter. La anchura en km cambia con la latitud.

**Ver también**

- [Planificar una escucha o enlace HF](#hf)
- [Consultar bandas, repetidoras, licencias y APRS](#consultations)

<a id="term-sgp4"></a>
### SGP4 y SDP4

Son modelos de propagación orbital para predecir posición y velocidad a partir de elementos generales. RAZIEL usa la solución para calcular pases, elevación y Doppler respecto al observador. Una época antigua y las obstrucciones locales limitan su utilidad práctica.

**Ver también**

- [Encontrar pases de radio en la próxima hora](#satellites)
- [TLE, GP y época orbital](#term-tle)
- [Doppler](#term-doppler)

<a id="term-tle"></a>
### TLE, GP y época orbital

TLE (two-line element set) es el formato tradicional de dos líneas para elementos orbitales. GP identifica datos de perturbaciones generales (General Perturbations), disponibles también en formatos estructurados. La época en UTC es la fecha de referencia de la órbita. Una descarga reciente puede contener una época anterior.

**Ver también**

- [Encontrar pases de radio en la próxima hora](#satellites)
- [La actualización falla o los pases parecen antiguos](#satellite-problem)
- [SGP4 y SDP4](#term-sgp4)

<a id="term-doppler"></a>
### Doppler

Es el cambio aparente de frecuencia por movimiento relativo, medido en Hz o kHz. Una bajada suele recibirse más alta al acercarse el satélite y más baja al alejarse. La vista calcula el desplazamiento para la frecuencia seleccionada. Un transpondedor con rango puede usar su centro como referencia.

**Ver también**

- [Encontrar pases de radio en la próxima hora](#satellites)
- [AOS, LOS y línea de vista](#term-los)
- [Hz, kHz y MHz](#term-units)

<a id="term-los"></a>
### AOS, LOS y línea de vista

En satélites, AOS es adquisición de señal y LOS pérdida de señal según los cruces del horizonte del modelo. LOS también se usa para line of sight, línea de vista, en terreno. Un AOS a las 12:00 no contempla edificios, montañas o la actividad del transmisor.

**Ver también**

- [Encontrar pases de radio en la próxima hora](#satellites)
- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [SGP4 y SDP4](#term-sgp4)

<a id="term-cpr"></a>
### CPR

Compact Position Reporting es una codificación compacta de posición ADS-B. Usa tramas pares e impares para obtener posición global, o una referencia adecuada para resolver una posición local según el decodificador. Un identificador de aeronave por sí solo no aporta latitud y longitud.

**Ver también**

- [Procesar grabaciones con motores de archivo](#files)
- [Importar y exportar eventos externos](#events)
- [ADS-B](#term-adsb)

<a id="term-integrity"></a>
### CRC y FCS

CRC es comprobación de redundancia cíclica. FCS (frame check sequence) es el campo de integridad al final de una trama, por ejemplo en AX.25, y puede contener un CRC. Una trama con FCS válido pasó esa comprobación. El resultado no autentica su autor.

**Ver también**

- [Elegir el modo de decodificación](#modes)
- [Importar y exportar eventos externos](#events)
- [BCH, ECC y FEC](#term-bch)

<a id="term-bch"></a>
### BCH, ECC y FEC

BCH es la familia de códigos Bose–Chaudhuri–Hocquenghem usada, por ejemplo, en POCSAG. ECC significa código de corrección de errores y en el panel DSC también puede designar el carácter de comprobación de errores del mensaje. FEC, corrección de errores hacia delante, añade redundancia para recuperar datos sin retransmisión. Una corrección tiene un límite definido por el código y el receptor.

**Ver también**

- [Elegir el modo de decodificación](#modes)
- [CRC y FCS](#term-integrity)
- [ARQ y código 4 de 7](#term-arq)

<a id="term-ldpc"></a>
### LDPC

Es un código de comprobación de paridad de baja densidad (low-density parity-check). Se usa con CRC en FT8 y FT4 para recuperar y comprobar bloques. Un mensaje aparece cuando el motor adquiere una ventana compatible y satisface sus comprobaciones.

**Ver también**

- [Elegir el modo de decodificación](#modes)
- [FT8 o FT4 no muestra mensajes](#ft8-problem)
- [CRC y FCS](#term-integrity)

<a id="term-arq"></a>
### ARQ y código 4 de 7

ARQ (automatic repeat request) es el mecanismo de solicitar repetición. SITOR-A se observa en RX sin responder. El código CCIR 476 4 de 7 exige cuatro unos en cada símbolo de siete bits. Superar esa prueba de símbolo no comprueba todo el mensaje como un CRC.

**Ver también**

- [Elegir el modo de decodificación](#modes)
- [BCH, ECC y FEC](#term-bch)
- [CRC y FCS](#term-integrity)

<a id="term-capcode"></a>
### Capcode

Es la dirección de destinatario de un buscapersonas, visible en POCSAG o FLEX. Un capcode puede venir acompañado de un número, texto o aviso vacío. Por ejemplo, el mismo número puede aparecer en avisos sucesivos dirigidos al mismo destinatario lógico.

**Ver también**

- [Elegir el modo de decodificación](#modes)
- [BCH, ECC y FEC](#term-bch)

<a id="term-dmr"></a>
### DMR, CC, TS y TG

DMR significa Digital Mobile Radio. CC es color code, el identificador de acceso al canal. TS es time slot, una de las dos ranuras de tiempo. TG es talkgroup, el grupo lógico de conversación. Por ejemplo, CC 1, TS 2 y TG 91 describen una llamada o trama. Esos valores no garantizan voz decodificada.

**Ver también**

- [Decodificar voz digital con DSD-neo](#voice)
- [DMR sin datos, motor o voz](#dmr-problem)
- [Discriminador FM](#term-discriminator)

<a id="term-sigmf"></a>
### SigMF

Signal Metadata Format acompaña una grabación I/Q con metadatos de formato, tasa, centro y, si se conoce, fecha. Un par de archivos `.sigmf-data` y `.sigmf-meta` debe mantenerse junto. Comprueba siempre que los metadatos describen la captura elegida.

**Ver también**

- [Procesar grabaciones con motores de archivo](#files)
- [Procesar LRPT con SatDump offline](#satdump)
- [I/Q y señal compleja](#term-iq)

<a id="term-sha"></a>
### SHA-256 y SHA-512

Son funciones que calculan huellas de 256 o 512 bits para identificar el contenido de un archivo. En hex ocupan 64 o 128 caracteres respectivamente. El motor oficial DSD-neo usa una comprobación SHA-256 de descarga. Una huella por sí sola no indica el origen del archivo.

**Ver también**

- [Decodificar voz digital con DSD-neo](#voice)
- [Configurar idioma, apariencia, datos y respaldo](#settings)

<a id="term-json"></a>
### JSON y CSV

JSON representa datos estructurados, útiles para eventos y registros de motores. CSV representa filas delimitadas y se usa, por ejemplo, al importar tablas en la guía. En el importador de eventos se exige JSON con `schemaVersion: 1`. Cambiar una extensión no convierte los datos.

**Ver también**

- [Importar y exportar eventos externos](#events)
- [Consultar una emisora y registrar la escucha](#stations)

<a id="term-png"></a>
### PNG

Portable Network Graphics es un formato de imagen de compresión sin pérdida. En RAZIEL guarda los píxeles de SSTV, fax, APT o Hell. Por ejemplo, puedes revisar después un raster Hell como imagen. Para volver a decodificar, conserva también el audio original.

**Ver también**

- [Recibir SSTV, fax, APT y Hellschreiber](#images)
- [Guardar audio, ajustes y escuchas anotadas](#library)

<a id="term-aprs"></a>
### APRS y APRS-IS

Automatic Packet Reporting System lleva posiciones, mensajes u otros datos en paquetes de radio. APRS-IS agrega paquetes por Internet. En el mapa, la procedencia distingue una trama que decodificaste de un dato recibido de Internet. Una posición no confirma cobertura local.

**Ver también**

- [Consultar bandas, repetidoras, licencias y APRS](#consultations)
- [Leer el mapa y el historial de escuchas](#map)
- [Elegir el modo de decodificación](#modes)

<a id="term-adsb"></a>
### ADS-B

Automatic Dependent Surveillance–Broadcast es la radiodifusión de vigilancia dependiente automática, que puede incluir identidad y posición de aeronaves. El motor de archivos acepta I/Q según su perfil. Una posición CPR representa un mensaje de la captura, con su fecha y origen.

**Ver también**

- [Procesar grabaciones con motores de archivo](#files)
- [CPR](#term-cpr)
- [Importar y exportar eventos externos](#events)

<a id="term-ais"></a>
### AIS

Automatic Identification System es un sistema marítimo que transmite identidad y otros datos de navegación, a veces coordenadas. RAZIEL procesa AIS con AIS-catcher a partir de I/Q. Una identidad MMSI sin coordenadas no dibuja una posición.

**Ver también**

- [Procesar grabaciones con motores de archivo](#files)
- [Leer el mapa y el historial de escuchas](#map)
- [I/Q y señal compleja](#term-iq)

<a id="term-acars"></a>
### ACARS

Aircraft Communications Addressing and Reporting System intercambia mensajes aeronáuticos. El receptor de RAZIEL trabaja con audio AM VHF y puede mostrar vuelo, matrícula y etiqueta. Algunas aplicaciones ADS-C aportan posición. Una trama ACARS no implica que contenga coordenadas.

**Ver también**

- [Elegir el modo de decodificación](#modes)
- [Leer el mapa y el historial de escuchas](#map)
- [AM](#term-am)

<a id="term-drm"></a>
### DRM

Digital Radio Mondiale es radiodifusión digital. Dream en RAZIEL trabaja con DRM HF e IF real a 12 kHz en un WAV de 48 kHz. La información de servicio y la voz son resultados distintos. El soporte de AAC clásico no implica compatibilidad con xHE-AAC o DRM+.

**Ver también**

- [Procesar grabaciones con motores de archivo](#files)
- [RF, audio e IF](#term-rf)

<a id="term-freedv"></a>
### FreeDV y Codec2

FreeDV agrupa modos de voz digital para radioafición. Los modos clásicos incluidos usan Codec2 y generan voz WAV de 8 kHz cuando recuperan audio. El selector ofrece 1600, 700C, 700D y 700E. RADE y 2020 tienen otros requisitos y quedan fuera de este flujo.

**Ver también**

- [Procesar grabaciones con motores de archivo](#files)
- [Decodificar voz digital con DSD-neo](#voice)

## Problemas frecuentes

- [Encontrar la causa de un problema](#problems)
- [No aparece entrada, nivel ni muestras](#no-input)
- [Hay nivel o espectro, pero no salen datos](#no-data)
- [Satura, pierde muestras o el waterfall va lento](#clipping)
- [Guardé una recepción y la biblioteca sigue vacía](#empty-library)
- [SSTV sin detección VIS o imagen inclinada](#sstv-problem)
- [FT8 o FT4 no muestra mensajes](#ft8-problem)
- [DMR sin datos, motor o voz](#dmr-problem)
- [La guía no transfiere el sitio TX al planificador](#guide-problem)
- [Cobertura circular o celdas sin terreno](#terrain-problem)
- [La actualización falla o los pases parecen antiguos](#satellite-problem)
- [Sin Internet o con un componente ausente](#offline)
- [La ayuda aparece en otro idioma o tiene un rótulo inesperado](#help-language)

<a id="problems"></a>
### Encontrar la causa de un problema

Empieza por la fuente y el contrato del modo. Luego abre el artículo correspondiente al síntoma.

**Punto de partida:** Menú **Ayuda de RAZIEL** o botón de ayuda del panel afectado.

**Pasos**

1. Si el problema es de recepción, detén la sesión antes de cambiar la fuente. Decodifica la muestra CW para comprobar la ruta básica de archivos.
2. Compara lo que falla con lo que sí funciona. Anota versión, fuente, formato, canal, tasa, modo y estado del motor. Guarda un diagnóstico desde **Conexiones y diagnóstico** si lo necesitas.
3. Cambia un ajuste a la vez y comprueba el nivel, el estado de adquisición y la salida esperada. En consultas externas, anota el proveedor, la fecha del dato y el estado de la copia local.

**Resultado esperado:** Puedes identificar si el fallo está en entrada, interpretación, guardado, cálculo o datos externos y repetir una comprobación concreta.

**Ver también**

- [No aparece entrada, nivel ni muestras](#no-input)
- [Hay nivel o espectro, pero no salen datos](#no-data)
- [Satura, pierde muestras o el waterfall va lento](#clipping)
- [Guardé una recepción y la biblioteca sigue vacía](#empty-library)
- [SSTV sin detección VIS o imagen inclinada](#sstv-problem)
- [FT8 o FT4 no muestra mensajes](#ft8-problem)
- [DMR sin datos, motor o voz](#dmr-problem)
- [La guía no transfiere el sitio TX al planificador](#guide-problem)
- [Cobertura circular o celdas sin terreno](#terrain-problem)
- [La actualización falla o los pases parecen antiguos](#satellite-problem)
- [Sin Internet o con un componente ausente](#offline)
- [La ayuda aparece en otro idioma o tiene un rótulo inesperado](#help-language)

<a id="no-input"></a>
### No aparece entrada, nivel ni muestras

Revisa fuente, dispositivo, permiso y canal en ese orden.

**Punto de partida:** Receptor del modo afectado.

**Pasos**

1. Pulsa **Detener** si está activo. Revisa **Fuente de entrada** y el dispositivo o servidor; usa **Actualizar** si conectaste o instalaste un dispositivo recientemente.
2. Para micrófono o entrada de audio en macOS, revisa permiso de micrófono en la configuración de Privacidad y seguridad. Comprueba que el SDR reproduce hacia esa misma entrada virtual cuando uses VB-Cable.
3. Revisa **Canal de audio**. Prueba el canal que lleva la señal. Inicia **Escuchar** y comprueba tasa, nivel y muestras. Para TCP o KiwiSDR, revisa conexión y que el productor esté suministrando PCM.

**Resultado esperado:** El nivel y el contador cambian con la señal. Si el archivo de ejemplo funciona pero la entrada sigue a cero, concentra la revisión en la ruta en vivo.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Recibir desde un SDR o dispositivo de audio](#sdr-audio)
- [Conectar audio PCM TCP local](#tcp)
- [Escuchar por KiwiSDR](#kiwi)
- [Hay nivel o espectro, pero no salen datos](#no-data)

<a id="no-data"></a>
### Hay nivel o espectro, pero no salen datos

Identifica si llega audio plano, discriminador, IF real o I/Q y verifica lo que necesita el modo.

**Punto de partida:** Receptor o **Motores y grabaciones**.

**Pasos**

1. Compara el contrato del modo con lo que grabaste. No uses audio WAV corriente como I/Q. Para DMR o radiosondas comprueba audio de discriminador. Para DRM HF comprueba IF real.
2. Revisa modo de SDR, ancho y canal. Si el modo usa tonos, centra la señal en **Audio (Hz)** y comprueba variante e inversión. Para I/Q confirma tasa, formato y centro, y canal RF si se solicita.
3. Repite con una muestra conocida del mismo modo o una captura cuya procedencia conozcas. Comprueba sincronía y al menos un resultado verificable.

**Resultado esperado:** Una señal compatible aporta texto, trama, imagen o voz según el modo. Un nivel distinto de cero únicamente confirma que llegan muestras.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Procesar grabaciones con motores de archivo](#files)
- [Decodificar voz digital con DSD-neo](#voice)
- [I/Q y señal compleja](#term-iq)
- [Discriminador FM](#term-discriminator)
- [FT8 o FT4 no muestra mensajes](#ft8-problem)

<a id="clipping"></a>
### Satura, pierde muestras o el waterfall va lento

Distingue la saturación del audio, los descartes del búfer y la velocidad de dibujo.

**Punto de partida:** Receptor, medidores de entrada y **Apariencia y rendimiento** en **Ajustes**.

**Pasos**

1. Si el pico se acerca a 0 dBFS y sube la saturación, reduce el nivel o ganancia en el origen. Repite con la misma señal.
2. Si aumentan los descartes, reduce la carga simultánea y vuelve a capturar. Revisa el contador de audio independientemente de la actividad de la pantalla.
3. Si solo va lento el waterfall, comprueba **Velocidad máxima** y **Perfil de menor consumo**. El modo de 5 FPS puede verse más lento con audio continuo.

**Resultado esperado:** El contador de saturación o descartes deja de crecer para una señal comparable. La velocidad de dibujo responde al ajuste sin cambiar la tasa de audio.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Configurar idioma, apariencia, datos y respaldo](#settings)
- [dBFS](#term-dbfs)
- [Waterfall o cascada](#term-waterfall)

<a id="empty-library"></a>
### Guardé una recepción y la biblioteca sigue vacía

Completa el segundo paso de guardado y comprueba filtros y papelera.

**Punto de partida:** **Biblioteca de recepciones**.

**Pasos**

1. Si solo pulsaste **Guardar recepción**, en la biblioteca pulsa también **Guardar archivo actual**. Si la escucha era en vivo, guarda primero un archivo con tu grabador o crea una nota con **Anotar escucha sin audio…**.
2. Borra filtros de búsqueda o tipo. Revisa la papelera interna y restaura la entrada si estaba allí. Actualiza la vista.
3. Si la carpeta fue cambiada, usa **Mostrar carpeta** desde **Ajustes** y revisa la ubicación activa. Para importar de nuevo, comprueba acceso al archivo y el límite de 1 GB.

**Resultado esperado:** La grabación o anotación aparece en la biblioteca activa con el origen esperado.

**Ver también**

- [Primera recepción con Morse / CW](#start)
- [Guardar audio, ajustes y escuchas anotadas](#library)
- [Configurar idioma, apariencia, datos y respaldo](#settings)

<a id="sstv-problem"></a>
### SSTV sin detección VIS o imagen inclinada

Comprueba cabecera, formato, momento de inicio y deriva de reloj.

**Punto de partida:** **SSTV**, con la grabación abierta.

**Pasos**

1. Si falta detección, confirma que la captura contiene el inicio y que el filtro pasa la cabecera. Prueba **Auto VIS** con una muestra conocida. Si tu archivo empieza tarde, elige el formato conocido en **Formato SSTV**.
2. Si es Robot 36C y sospechas una cabecera con paridad no estándar, habilita **Robot 36C: admitir paridad VIS no estándar** para probar el archivo.
3. Si la imagen se inclina, revisa la sincronización automática y la corrección de reloj. Prueba **Inicio** y **ppm** en ajustes manuales cuando proceda, y pulsa **Volver a decodificar**.

**Resultado esperado:** Las líneas se alinean o puedes documentar que un archivo parcial no contiene suficiente inicio o sincronía.

**Ver también**

- [Recibir SSTV, fax, APT y Hellschreiber](#images)
- [Satura, pierde muestras o el waterfall va lento](#clipping)
- [VIS](#term-vis)
- [ppm y reloj de imagen](#term-ppm)

<a id="ft8-problem"></a>
### FT8 o FT4 no muestra mensajes

Revisa que el modo, la señal USB y el alineamiento de la primera ventana coincidan.

**Punto de partida:** **FT8** o **FT4** en el receptor.

**Pasos**

1. Confirma que elegiste FT8 o FT4 según la señal y que el audio USB conserva el ancho necesario.
2. En vivo, sincroniza la hora del Mac y deja pasar varias ventanas completas de 15 s (FT8) o 7,5 s (FT4).
3. Para un archivo, verifica **Inicio de primera ventana WAV (s)** en relación con el comienzo de la grabación. Prueba **Ejemplo** para restablecer ese desplazamiento a cero y comprobar una captura conocida.

**Resultado esperado:** Aparecen mensajes validados al completar una ventana con señal compatible, o la muestra permite aislar el problema al archivo o entrada propios.

**Ver también**

- [Elegir el modo de decodificación](#modes)
- [Hay nivel o espectro, pero no salen datos](#no-data)
- [UTC y hora local](#term-utc)
- [LDPC](#term-ldpc)

<a id="dmr-problem"></a>
### DMR sin datos, motor o voz

Verifica primero el motor, luego la entrada NFM y finalmente el protocolo y sus ranuras.

**Punto de partida:** **Voz digital / DSD**.

**Pasos**

1. Confirma macOS 26 o posterior y que la vista muestre el motor instalado. Si falta, inicia su descarga desde la misma vista y revisa el estado.
2. Selecciona DMR y el canal del discriminador. Revisa NFM plana, sin de-emphasis ni squelch. Vuelve a procesar la captura y observa actividad, sincronía, CC y ranuras.
3. Si hay datos y no voz, revisa ranura y tipo de llamada. Comprueba un archivo DMR conocido con voz clara. El ejemplo sintético M17 prueba paquetes de datos y requiere volver a DMR después.

**Resultado esperado:** El motor interpreta tramas válidas o el estado identifica la etapa que falta. Una sesión con datos de llamada puede producir un WAV silencioso.

**Ver también**

- [Decodificar voz digital con DSD-neo](#voice)
- [Hay nivel o espectro, pero no salen datos](#no-data)
- [Requisitos, ayuda local y alcance experimental](#requirements)
- [DMR, CC, TS y TG](#term-dmr)
- [Discriminador FM](#term-discriminator)

<a id="guide-problem"></a>
### La guía no transfiere el sitio TX al planificador

Resuelve el sitio publicado antes de calcular y conserva los datos desconocidos como tales.

**Punto de partida:** **Guía de radios** y **Planificador HF**.

**Pasos**

1. Revisa la fila, hora UTC, frecuencia y fuente. Usa **Planificar escucha** en esa ficha.
2. En **Sitio TX**, selecciona el candidato correcto si hay varios. Si el sitio sigue sin resolver, busca coordenadas documentadas o anota la escucha sin completar TX.
3. Para estimar P.533, revisa también potencia y R12. Aplica los valores publicados solo como supuestos y confirma a qué sitio, horario y mes corresponden.

**Resultado esperado:** El planificador muestra un sitio explícito para el trayecto, o conserva la escucha sin una ubicación inventada.

**Ver también**

- [Consultar una emisora y registrar la escucha](#stations)
- [Planificar una escucha o enlace HF](#hf)
- [Guardar audio, ajustes y escuchas anotadas](#library)
- [R12](#term-r12)

<a id="terrain-problem"></a>
### Cobertura circular o celdas sin terreno

Comprueba si estás viendo el horizonte de referencia o una malla con celdas DEM válidas.

**Punto de partida:** **Condiciones y propagación**, panel VHF/UHF.

**Pasos**

1. Comprueba que ejecutaste **Calcular malla con terreno**. Si ves un círculo de horizonte, léelo como geometría de Tierra lisa.
2. Verifica el origen del DEM y la cobertura de teselas HGT para toda la zona. Si el DEM está en línea, comprueba que carga; si está local, prueba con la carpeta correcta. Mantén como desconocidas las celdas sin elevación.
3. Comprueba alturas AGL y umbral. Calcula un enlace que atraviese una cresta visible para contrastar el perfil con la malla.

**Resultado esperado:** La malla y el perfil muestran efecto del relieve donde hay datos y huecos donde faltan.

**Ver también**

- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [Sin Internet o con un componente ausente](#offline)
- [DEM y teselas HGT](#term-dem)
- [ITM o Longley–Rice](#term-itm)
- [AGL, AMSL y altura de antena](#term-agl)

<a id="satellite-problem"></a>
### La actualización falla o los pases parecen antiguos

Distingue fecha de descarga, época orbital, frecuencias y reporte de estado.

**Punto de partida:** Satélites en **Consultas de radio**.

**Pasos**

1. Pulsa **Actualizar datos**. Revisa qué grupo falló y si se conserva una copia. Una órbita de más de siete días merece actualización antes de usar tiempos de pase.
2. Comprueba la ubicación guardada y vuelve a buscar pases. Reduce el mínimo de elevación o amplía a 48 h para comprobar si un filtro oculta un pase.
3. Si hay órbita pero falta frecuencia de bajada, conserva la predicción geométrica y revisa el catálogo antes de estimar Doppler para ese transmisor.

**Resultado esperado:** Puedes identificar una órbita válida y una ubicación actual, o el dato puntual que falta para un cálculo útil.

**Ver también**

- [Encontrar pases de radio en la próxima hora](#satellites)
- [Sin Internet o con un componente ausente](#offline)
- [TLE, GP y época orbital](#term-tle)
- [SGP4 y SDP4](#term-sgp4)

<a id="offline"></a>
### Sin Internet o con un componente ausente

Identifica qué parte depende de datos remotos o de un motor externo y comprueba la salida local disponible.

**Punto de partida:** Vista que muestra la ausencia o el error de actualización.

**Pasos**

1. Para guías, satélites y condiciones, comprueba fuente, fecha del dato y estado de caché. Guarda el trabajo local y vuelve a actualizar cuando puedas conectarte.
2. Para motores de archivo, comprueba **Motor** y su ejecutable, versión de macOS y formato. En SatDump o fldigi, comprueba allí la instalación y el componente requerido. Para terreno local, verifica la carpeta HGT.
3. Prueba la muestra CW para verificar que el flujo local básico sigue disponible. Cuando vuelva la conexión o el componente correcto, repite solo la acción afectada.

**Resultado esperado:** La ayuda y las tareas locales disponibles funcionan, y puedes identificar el servicio, ejecutable o dato que impide la tarea afectada.

**Ver también**

- [Requisitos, ayuda local y alcance experimental](#requirements)
- [Procesar grabaciones con motores de archivo](#files)
- [Configurar idioma, apariencia, datos y respaldo](#settings)
- [Procesar LRPT con SatDump offline](#satdump)
- [Calcular relieve y cobertura VHF/UHF](#terrain)

<a id="help-language"></a>
### La ayuda aparece en otro idioma o tiene un rótulo inesperado

Comprueba el idioma de la app y distingue entre sus textos y los menús de macOS.

**Punto de partida:** **Ajustes** → **General e idioma**.

**Pasos**

1. Selecciona Español o English en **Idioma**. Vuelve a la ayuda desde el botón ? o el menú **Ayuda de RAZIEL**.
2. Busca la primera recepción CW y comprueba título y pasos. Algunos nombres de protocolos, mensajes recibidos y nombres de dispositivos conservan su forma original.

**Resultado esperado:** Los textos de la ayuda muestran el idioma seleccionado sin reiniciar RAZIEL. El encabezado del menú del sistema puede seguir en el idioma de macOS.

**Ver también**

- [Configurar idioma, apariencia, datos y respaldo](#settings)
- [Requisitos, ayuda local y alcance experimental](#requirements)
- [Primera recepción con Morse / CW](#start)
- [Glosario de radio y de RAZIEL](#glossary)

## Datos y requisitos

- [Archivos locales, retención y copias](#data)
- [Formatos de entrada y salida](#data-formats)
- [Permisos, Internet y procedencia](#data-privacy)

<a id="data"></a>
### Archivos locales, retención y copias

Consulta dónde se guardan grabaciones, trabajos y preferencias, y cómo conservar una copia local verificable.

La raíz predeterminada es `~/Library/Application Support/RadioWorkbench`. Conserva el nombre histórico RadioWorkbench por compatibilidad. La biblioteca utiliza las carpetas `Recepciones` (audio y anotaciones, índice `library.json`) y `SigMF` (grabaciones I/Q, índice `index.json`). En **Ajustes** → **Biblioteca**, usa **Mostrar carpeta** para ver la raíz activa, que puede ser distinta si la cambiaste.

Los perfiles de entrada se guardan en `~/Library/Application Support/RadioWorkbench/InputProfiles.json`. Las preferencias de la app usan el dominio `cl.sebastian.RadioWorkbench`. Los resultados de trabajos de archivo y LRPT tienen sus propias carpetas bajo `RadioWorkbench/DecoderJobs` y `RadioWorkbench/SatDumpJobs`; ábrelas desde **Ver productos** o **Ver productos en Finder**.

La biblioteca conserva una copia de cada audio importado de hasta 1 GiB (1.073.741.824 bytes), con modo y ajustes. Conserva por separado la hora de importación y, si se conoce, la captura original. La papelera interna permite restaurar entradas y conserva sus archivos. No elimina recepciones automáticamente.

La lista de eventos externos mantiene en memoria los 5.000 más recientes y la tabla muestra hasta 200 filas del filtro. Un motor de archivo muestra los últimos 500 eventos del trabajo. Esos límites de visualización no sustituyen la copia de la biblioteca ni la exportación de los resultados que quieras conservar.

En **Ajustes** → **Biblioteca**, pulsa **Crear copia de seguridad ZIP…** y guarda la copia en una ruta diferente de la biblioteca activa. El ZIP incluye las dos bibliotecas, índices, `preferences.json` y `InputProfiles.json` si existe. Los trabajos, cachés y motores quedan fuera de esta copia.

Para recuperar, extrae el ZIP en una carpeta local aparte y comprueba que `Recepciones` y `SigMF` conservan sus respectivos índices y archivos. Conserva el ZIP y la biblioteca anterior mientras validas la copia. La recuperación es manual. **Cambiar carpeta de biblioteca…** es un traslado verificado de la biblioteca activa a un destino vacío, no un restaurador ZIP.

**Ver también**

- [Guardar audio, ajustes y escuchas anotadas](#library)
- [Configurar idioma, apariencia, datos y respaldo](#settings)
- [Importar y exportar eventos externos](#events)
- [Formatos de entrada y salida](#data-formats)
- [Permisos, Internet y procedencia](#data-privacy)

<a id="data-formats"></a>
### Formatos de entrada y salida

Comprueba qué admite cada ruta y qué metadatos necesitas conservar.

**Abrir audio** usa el lector de AVFoundation de macOS. Empieza con WAV PCM que contenga audio demodulado. Otros contenedores dependen del códec que AVFoundation pueda abrir y del contrato del modo. Comprueba la tasa y el canal. Un archivo vacío, canales inexistentes o muestras no finitas no son entradas válidas.

En **Motores y grabaciones**, revisa el contrato de cada motor. Las rutas de WAV pueden exigir discriminador FM, audio de banda lateral o IF real. Para TCP local declara PCM firmado de 16 bits little-endian o Float32 little-endian, canales intercalados y tasa, sin cabecera WAV.

I/Q crudo intercalado admite `cf32` (flotantes de 32 bits), `cs16` (enteros de 16 bits con signo), `cs8` (enteros de 8 bits con signo) y `cu8` (enteros de 8 bits sin signo), dos componentes por muestra compleja. Verifica las restricciones de tu motor: por ejemplo, rtl_433 no admite `cs8` en este flujo, AIS pide al menos 96 kS/s con centro 162 MHz y ADS-B al menos 2,4 MS/s. El perfil de cada motor indica sus tasas y sintonía.

Para SigMF, conserva juntos `archivo.sigmf-meta` y `archivo.sigmf-data`. Los formatos de conversión directa para los motores son `cf32_le`, `ci16_le`, `ci8` y `cu8`, con el número de canales y metadatos que admita la herramienta. Revisa frecuencia, tasa, formato y fecha de captura que declara el descriptor. Para LRPT se requiere fecha de captura conocida.

Para terreno local, usa teselas HGT como `S34W071.hgt`, cuyo nombre identifica la esquina suroeste. La matriz es de 1201 × 1201 o 3601 × 3601 valores Int16 big-endian, en metros AMSL. El importador GeoTIFF usa la primera banda y requiere `gdalwarp` y `gdal_translate`; confirma metros AMSL en el datum vertical de origen. El modelo añade metros AGL de antena al terreno.

Los eventos externos usan JSON UTF-8 de RadioWorkbench Events v1 (`schemaVersion: 1`, máximo 10.000.000 bytes y 5.000 eventos). El artículo de importación describe campos y fechas. Las salidas pueden incluir texto UTF-8, JSON, PNG o voz WAV, según el panel. Un CSV de guía y un JSON de eventos siguen esquemas distintos.

**Ver también**

- [Escuchar audio y volver a decodificar](#audio)
- [Procesar grabaciones con motores de archivo](#files)
- [Importar y exportar eventos externos](#events)
- [Procesar LRPT con SatDump offline](#satdump)
- [Calcular relieve y cobertura VHF/UHF](#terrain)
- [Archivos locales, retención y copias](#data)
- [PCM y endianidad](#term-pcm)
- [SigMF](#term-sigmf)

<a id="data-privacy"></a>
### Permisos, Internet y procedencia

Identifica cuándo se solicita acceso, qué funciona sin red y qué representa cada origen.

La app solicita permiso de micrófono cuando pulsas **Escuchar** con una entrada de audio de macOS. Esto puede incluir dispositivos USB o un cable virtual. Puedes revisar el permiso de RAZIEL en Privacidad y seguridad de macOS. Las muestras y los archivos locales se procesan por otra ruta.

Audio PCM TCP y Rigctl de RAZIEL se limitan a conexiones de bucle local. Las conexiones optativas a KiwiSDR o APRS-IS se abren cuando las solicitas. Si macOS muestra un permiso de red local para tu SDR o receptor en la LAN, concédelo solo para esa configuración si deseas usarla. Las notificaciones de favoritas requieren activar los avisos y el permiso de notificaciones de macOS.

Sin Internet quedan disponibles la ayuda, las muestras incluidas, los archivos con sus motores ya instalados y el relieve HGT local. Los mapas base y las consultas en línea pueden no estar disponibles. Si se conserva una copia de un proveedor, revisa la fecha del dato, la fecha de consulta y el error que muestre el panel antes de interpretarla.

Los horarios de EiBi/HFCC son datos publicados de programación. KiwiSDR recibe desde otra antena, y APRS-IS agrega paquetes de Internet. Una grabación o un evento importado conserva su origen. Distingue la recepción según la fuente, la hora de observación y la importación local.

**Exportar diagnóstico local…** genera el archivo únicamente al solicitarlo. Incluye versión, idioma, modo, tipo de entrada, motores y contadores; excluye audio, texto recibido, indicativos, coordenadas y rutas personales. Un ZIP de biblioteca sí puede incluir audio, posiciones, perfiles y notas tuyas.

**Ver también**

- [Requisitos, ayuda local y alcance experimental](#requirements)
- [Configurar idioma, apariencia, datos y respaldo](#settings)
- [Guardar audio, ajustes y escuchas anotadas](#library)
- [Importar y exportar eventos externos](#events)
- [Sin Internet o con un componente ausente](#offline)
- [Archivos locales, retención y copias](#data)
- [Escuchar por KiwiSDR](#kiwi)
- [Consultar bandas, repetidoras, licencias y APRS](#consultations)
