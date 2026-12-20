<div align="center">
  <img src="docs/assets/brand/app-icon.png" width="112" alt="Icono de RAZIEL">
  <h1>RAZIEL</h1>
  <p><strong>Escucha. Decodifica. Explora.</strong></p>
  <p>Recibe señales, interpreta audio y explora la radio desde tu Mac.</p>
  <p>
    <img alt="macOS 14 o posterior" src="https://img.shields.io/badge/macOS-14%2B-183B4A?style=flat-square&amp;logo=apple&amp;logoColor=white">
    <img alt="Apple Silicon" src="https://img.shields.io/badge/Apple_Silicon-arm64-365D72?style=flat-square">
    <img alt="Versión 0.19.0" src="https://img.shields.io/badge/versi%C3%B3n-0.19.0-58616B?style=flat-square">
  </p>
  <p><a href="https://github.com/AD0441/RAZIEL/releases/tag/v0.19.0">Descargar 0.19.0</a> · <a href="#qué-nos-diferencia">Ventajas</a> · <a href="#funciones-y-límites">En uso</a> · <a href="#descargar">Empezar</a> · <a href="docs/VALIDACION.md">Alcance</a> · <a href="#es">Español</a> · <a href="#en">English</a> · <a href="https://ko-fi.com/C0C51WQ1T0">Apoyar</a></p>
</div>

![RAZIEL: aplicación en su entorno de trabajo, logo sobre el nombre y eslogan. Simplicidad con impacto.](docs/assets/promo/photographic-cover.png)

*Composición promocional generada con IA a partir de recursos reales de la app. [Procedencia y capturas originales](docs/assets/promo/photographic-cover.md).*

**Creado por Sebastián Pastén F.** RAZIEL es el nuevo nombre de RadioWorkbench. El repositorio ahora es **AD0441/RAZIEL**; la dirección anterior redirige al proyecto actual. El identificador interno se conserva para mantener datos y perfiles. / RAZIEL is the new name of RadioWorkbench. The repository is now **AD0441/RAZIEL**; the former address redirects to the current project. The internal identifier remains unchanged to preserve data and profiles.

[Español](#es) · [English](#en) · [Historial / Changelog](https://github.com/AD0441/RAZIEL/blob/main/docs/HISTORIAL.md) · [Validación / Validation](https://github.com/AD0441/RAZIEL/blob/main/docs/VALIDACION.md) · [Requisitos y ruta 1.0 / Requirements and 1.0 roadmap](docs/REQUIREMENTS.md)

[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/C0C51WQ1T0)

## Simplicidad con impacto

**Concéntrate en lo que vale la pena.** Creamos herramientas nativas para Mac que reúnen lo necesario en un flujo claro: menos pasos repetidos, decisiones visibles y control sobre tu trabajo. En RAZIEL, eso significa reunir recepción, decodificación y contexto para dedicar la atención a la señal.

Compartimos una filosofía y una [identidad visual](docs/FAMILY.md); cada aplicación conserva su propósito, su sello y sus límites.

## Qué nos diferencia

| Lo que necesitas | Nuestra ventaja práctica | Alcance que debes conocer |
| --- | --- | --- |
| Pasar del audio a su interpretación | Decodificadores, espectro, waterfall y exportación en un laboratorio nativo para Apple Silicon. | El audio de un receptor no equivale a muestras I/Q; cada modo tiene condiciones propias. |
| Dar contexto a la escucha | Guía de emisoras, propagación, terreno y pases de satélites en el mismo espacio. | Los modelos y listados no prueban recepción ni actividad; las consultas en línea contactan a sus proveedores. |
| Conservar y revisar tu exploración | Biblioteca local, perfiles, registros de escucha y controles de interfaz en español e inglés. | La app es experimental y algunos motores requieren descargas y versiones de macOS adicionales. |

RAZIEL toma **MultiMode Cocoa** como referencia funcional documentada y reúne decodificación, biblioteca y planificación en una aplicación arm64. [La revisión del binario 6.9.1b1](docs/REVISION-MULTIMODE.md) identificó solo x86_64 en esa copia concreta; no describe todas las versiones del producto ni demuestra una ventaja de rendimiento. No se incluyen su código ni sus recursos comerciales. Para demodular con SDR++, consulta [la ruta de audio](#audio-desde-sdr).

<a id="es"></a>
## Español

RAZIEL es un receptor y laboratorio de radio nativo para **macOS y Apple Silicon**. Decodifica audio de un receptor, del micrófono o de archivos; consulta emisoras, condiciones y satélites; y estudia enlaces HF y VHF/UHF con modelos de propagación y terreno.

Usa SwiftUI, CoreAudio/AVFoundation, Accelerate y MapKit. MultiMode Cocoa se utilizó como referencia funcional documentada: no se incorporan su ejecutable, código, NIB ni recursos comerciales. Las muestras y fotografías personales de pruebas permanecen fuera de GitHub.

### Plataforma y estado

- Aplicación experimental. Bundle mínimo **macOS 14**, ejecutable **arm64 para M1 y posteriores**, probado en un MacBook Pro M1 con macOS 27.2. No se ha verificado físicamente cada versión intermedia de macOS.
- CWKit requiere macOS 15; el runtime opcional DSD-neo requiere macOS 26 y descarga separada. La app no se distribuye para Intel, iOS, Windows o Linux. Sparkle conserva los componentes universales arm64/x86_64 de su distribución oficial.
- **0.19.0 · ayuda bilingüe (build 36):** versión experimental para macOS y Apple Silicon. La estabilidad depende del modo, el runtime y la señal; consulta las limitaciones indicadas abajo y en la documentación de cada función.
- Firma local **ad hoc**, sin Developer ID ni notarización. [Procedimiento de Apple para la primera apertura](https://support.apple.com/es-cl/102445).

### Descargar

[RAZIEL 0.19.0 experimental para macOS arm64](https://github.com/AD0441/RAZIEL/releases/download/v0.19.0/RAZIEL-0.19.0-macos-arm64.zip) · [SHA-256](https://github.com/AD0441/RAZIEL/releases/download/v0.19.0/SHA256SUMS) · [Versión anterior 0.18.1](https://github.com/AD0441/RAZIEL/releases/tag/v0.18.1).

Extrae el ZIP y mueve `RAZIEL.app` a Aplicaciones. La publicación 0.16.0 conserva el nombre anterior `RadioWorkbench.app`. macOS pide permiso de micrófono al iniciar la captura, incluso con un cable virtual. En RAZIEL, abre Ajustes desde el pie inferior izquierdo, donde también aparece el crédito del autor. Elige Español/English en **General** y configura allí las preferencias de audio, biblioteca y datos en sus apartados.

### Ayuda integrada · novedades 0.19.0

Abre **Ayuda → Ayuda de RAZIEL** o pulsa el botón **?** de la barra de herramientas. Los accesos de audio, Ajustes, terreno y satélites abren la ayuda correspondiente. El buscador funciona sin Internet y reúne 95 artículos en español, con una guía para la primera recepción Morse/CW, tareas, 55 fichas de glosario, problemas frecuentes y referencias de datos. Cambia el idioma en **Ajustes → General e idioma → Idioma**.

Validación 0.19.0: **326 funciones aprobadas, diez omitidas y cero fallos** en Release; las **siete pruebas específicas de ayuda** pasan por separado. [Resultados y límites](docs/validation/release-0.19.0.json).

Consulta las mismas guías en GitHub. [Ayuda en español](docs/HELP.es.md) · [Help in English](docs/HELP.en.md).


### Revisión de calidad 0.18.1

- Detener **FT8/FT4** cancela el helper tanto con WAV como en vivo. Micrófono y KiwiSDR descartan arranques obsoletos; todas las entradas reinician el mismo estado de recepción.
- **ACARS** muestra los mensajes pendientes durante pausas del audio.
- **Eventos por lotes:** mediana de **2.009,25 → 4,57 ms** para 5.000 eventos en M1/Debug. Mide validación, ingestión y orden en memoria; excluye lectura JSON, renderizado y recepción RF.
- **Preparación de audio simplificada:** aplica el formato de cada motor y retira temporales incluso si falla, conservando el original.

Validación de 0.18.1: **320 aprobadas, nueve omitidas, cero fallos**, más **21 controles C HF**. [Notas ES/EN](docs/RELEASE-0.18.1.md) · [Revisión técnica](docs/CODE-QUALITY-2026-12.md) · [Registro de entrega](docs/validation/release-0.18.1.json). Sigue siendo una preversión; Sparkle conserva 0.17.0.

### Integraciones de 0.18.0

- **Olivia** en el receptor de audio/WAV y **KiwiSDR** como entrada remota, identificada como otra antena.
- **Decodificadores de archivos:** AIS, sensores rtl_433, RS41/M10/M20/DFM, Packet 300/9600, FreeDV 1600/700C/700D/700E, VDL2/HFDL/ADS-B y DRM HF. Cada motor especifica audio, discriminador o I/Q; no son entradas intercambiables.
- **Relieve offline HGT** para perfiles y áreas ITM; importador GeoTIFF con GDAL externo. Conserva AGL + AMSL, montañas y datos faltantes.
- **Enlace local con fldigi** para THOR/MFSK/DominoEX; requiere fldigi y su propia entrada de audio. Guarda voz WAV sin reproducirla automáticamente.
- Correcciones de EOF/PCM/AAC en Dream, cierre de procesos, procedencia de eventos y ayudas ES/EN. VDL2/HFDL/RS41/DRM contrastados con grabaciones independientes; M10/M20/DFM siguen pendientes de vector positivo.

[Uso, fuentes y límites de 0.18 ES/EN](docs/INTEGRATIONS-0.18.md). El canal Sparkle continúa en 0.17.0 mientras se amplía la validación de estas integraciones.

### Identidad de 0.17.0

- **RAZIEL:** nombre, icono monocromo, portada y crédito «Creado por Sebastián Pastén F.». Se conservan identidad de datos, perfiles y clave de actualizaciones.
- **Cuatro paletas:** Grafito, Petróleo, Bosque y Ámbar; acentos adaptados a claro/oscuro y persistencia compatible con los ajustes anteriores. El icono permanece monocromo.
- **Apoyo en Ajustes:** botón Ko-fi y enlace al proyecto; no se contacta al servicio hasta abrir el enlace.
- **Acceso y crédito:** Ajustes y el crédito del autor se agrupan en el pie inferior izquierdo, siguiendo el formato de METATRON. El idioma Español/English se elige en General.
- **Estabilidad y lectura:** protección del espectro ante tasas inválidas; fechas NOAA según idioma, datos incompletos como desconocidos y traducciones corregidas en modos, condiciones e ionosondas.

[Notas 0.17.0 ES/EN](https://github.com/AD0441/RAZIEL/blob/main/docs/RELEASE-0.17.0.md) · [Identidad visual](https://github.com/AD0441/RAZIEL/blob/main/docs/BRAND.md).

### Ajustes y herramientas de 0.16

- **Español/English** en controles, ayudas y estados propios; recordar sección y restaurar parámetros sin iniciar audio ni conexiones.
- **Seis apartados de Ajustes:** general/idioma, audio, apariencia/rendimiento, biblioteca, datos/avisos y conexiones/diagnóstico.
- Entrada y canal predeterminados, perfiles y avisos de saturación/pérdidas; tema, texto, paletas y límite del waterfall. Menor consumo usa 5 cuadros/s e historial reducido sin recortar audio al decoder.
- Carpeta de biblioteca configurable con copia verificada, nombres para registros/exportaciones, espacio ocupado y respaldo ZIP manual; conserva los originales.
- Actualización manual/automática e intervalos de guías, satélites y condiciones, notificaciones, perfiles TCP/Rigctl e inventario de motores.
- Conserva biblioteca I/Q SigMF, asistente de conexión, contadores de integridad, comparación A/B y Sparkle 2.10.0 de 0.15. El canal firmado ofrece ahora el paquete público 0.17.0; la comprobación automática sigue siendo optativa.

[Uso, respaldo y límites / English release notes](https://github.com/AD0441/RAZIEL/blob/main/docs/RELEASE-0.16.0.md) · [Canal de actualizaciones](https://github.com/AD0441/RAZIEL/blob/main/docs/updates/README.md).

### Funciones y límites

| Área | Disponible | Límites principales |
|---|---|---|
| <img src="docs/assets/brand/signal.svg" width="22" alt=""> Texto | Morse/CW manual y CWKit, RTTY ITA2/ASCII 7/8, BPSK31, FT8/FT4, MT63 500/1000/2000 corto/largo | ASCII sin alfabetos nacionales; MT63 sin CRC global ni SNR calibrado |
| Tonos | DTMF, 51 CTCSS, ocho familias Selcall, análisis FSK | DCS y CHU pendientes |
| Mensajes | DSC MF/HF/VHF con ECC, ALE 2G, POCSAG 512/1200/2400, FLEX 1600/3200/6400, SITOR-A, DGPS MSK/RTCM 2, NAVTEX/SITOR-B, AX.25/APRS AFSK1200, ACARS/ADS-C/CPDLC por AM | Interpretación DSC parcial; sin ALE 3G ni ReFLEX; VDL2/HFDL están en motores I/Q de archivos; SITOR-A es RX pasivo y DGPS no calcula una solución de navegación |
| Voz digital | DSD-neo opcional: DMR con escucha durante recepción, TS1/TS2; P25 I/II, NXDN, D-STAR, YSF, M17 y dPMR | Un canal RF; disponibilidad sujeta al runtime y al sistema |
| <img src="docs/assets/brand/images.svg" width="22" alt=""> Imágenes | 41 SSTV, WEFAX HF, APT y cinco Hell por pulsos | WEFAX con inicio manual; APT sin calibración radiométrica/georreferenciación; Hell sin OCR/FSK Hell/Hell 80 |
| Entrada y biblioteca | Micrófono/USB/cable virtual, PCM TCP local, canal explícito, escuchas anotadas con audio opcional, SigMF y taller con 77 referencias | Audio no equivale a I/Q; SigMF admite un subconjunto de muestras crudas 1.0–1.2, no tar/colecciones |
| Consulta y mapas | EiBi/HFCC, favoritas/avisos, SUBTEL, repetidoras, APRS-IS, satélites, historial TX → RX con filtros de fecha/hora/antena | Fuentes y cachés con fechas; permiso o listado no demuestra actividad actual |
| <img src="docs/assets/brand/terrain.svg" width="22" alt=""> Condiciones y cálculo | NOAA, D-RAP, Band Info, ionosondas, ITU-R P.533/P.372 y NTIA ITM con DEM | Predicción/modelo y observación se presentan por separado; no garantizan un contacto |

SSTV incluye Martin M1–M4, Scottie S1–S4/DX, PD50–PD290, Robot 36/72, Pasokon P3/P5/P7, Wraase SC2-180 y extensiones MMSSTV MP/MR/ML/MP-N/MC-N; VIS clásico, 16 bits y N-VIS de 24 bits. Calibración centro/reloj, control de ruido, ppm y rango de color. Sin cabecera, elegir formato e inicio manual. Las 41 variantes tienen pruebas matemáticas; se completó una prueba acústica Robot36C con el micrófono del Mac, sin validar con ello todos los transmisores en RF. [Catálogo SSTV](https://github.com/AD0441/RAZIEL/blob/main/docs/SSTV-MODOS.md) · [Prueba acústica](https://github.com/AD0441/RAZIEL/blob/main/docs/MICROFONO.md).

APT sirve para archivos históricos: no se anuncian las emisiones NOAA 15/18/19 como un servicio actual. WSPR/otros WSJT-X, RDS, DAB, LORAN-C y Globe Wireless siguen como candidatos o no disponibles. AIS y DRM HF tienen motores experimentales de archivo en 0.18. [Estado de los modos](https://github.com/AD0441/RAZIEL/blob/main/docs/DECODIFICADORES-EXTRA.md) · [Motores](https://github.com/AD0441/RAZIEL/blob/main/docs/GITHUB-MOTORES.md) · [SITOR-A/DGPS/FLEX](https://github.com/AD0441/RAZIEL/blob/main/docs/RELEASE-0.14.0.md) · [MT63/ALE](https://github.com/AD0441/RAZIEL/blob/main/docs/INTEGRATIONS-0.10.md).

### Audio desde SDR++

1. Elige un decodificador y prueba **Ejemplo** con una señal sintética identificada.
2. Selecciona dispositivo y canal en **Entrada de audio**. Para VB-Cable, elige ese cable como salida Audio/New Audio de SDR++ y como entrada aquí, preferiblemente a 48 kHz. El cable se instala por separado. Mezclar señales de fases opuestas puede cancelarlas.
3. Configura demodulación, filtro RF y tonos según la ficha del modo. No todos los protocolos aceptan el audio de un altavoz o los filtros de voz. La app selecciona su propia entrada sin cambiar el dispositivo predeterminado de macOS.
4. Pulsa **Escuchar** o **Abrir audio**. Puedes exportar texto/JSON/PNG según el modo. El asistente no inicia el micrófono por sí solo. Rigctl permite enviar frecuencia/modo/ancho solo tras habilitarlo y pulsar Enviar, con lectura de confirmación.

| Señal | Demodulación / filtro RF inicial | Audio necesario |
|---|---|---|
| CW, RTTY, PSK31, NAVTEX, SITOR-A, DGPS | CW/USB; normalmente 2,4–3 kHz, según señal | Centro/velocidad/shift propios; DGPS es MSK en audio SSB, no discriminador FM |
| MT63 / ALE 2G | USB, 3 kHz inicial | MT63: bloque 500/1000/2000 Hz; ALE: ocho tonos 750–2500 Hz |
| DSC MF/HF / VHF | USB 2,4 kHz / NFM 16 kHz inicial | HF: 100 baud, shift 170 Hz; VHF: discriminador plano, 1300/2100 Hz, 1200 baud |
| AX.25 / CTCSS / Selcall | FM/NFM, 12–25 kHz según servicio | 1200/2200 Hz / subaudio 50–300 Hz / secuencia completa |
| POCSAG / FLEX / voz digital | FM/NFM, ancho según canal/protocolo | Discriminador plano; sin squelch, de-emphasis ni filtros que corten datos |
| ACARS VHF | AM, 10–12,5 kHz | Tonos 1200/2400 Hz |
| SSTV / WEFAX / Hell | USB HF; SSTV también FM según emisión | SSTV: cabecera/vídeo 1100–2300 Hz; fax: 1500–2300 Hz; Hell: ancho por variante |
| APT de archivo | FM, unos 50 kHz | Subportadora AM 2400 Hz y audio hasta unos 5 kHz; sin de-emphasis |

Son puntos de partida, no anchos universales. La ficha de la variante y el servicio concreto prevalecen. [Presets de audio](https://github.com/AD0441/RAZIEL/blob/main/docs/SDR-AUDIO-PRESETS.md) · [Packet](https://github.com/AD0441/RAZIEL/blob/main/docs/PACKET.md) · [ACARS](https://github.com/AD0441/RAZIEL/blob/main/docs/ACARS.md) · [NAVTEX](https://github.com/AD0441/RAZIEL/blob/main/docs/NAVTEX.md).

### Planificación, terreno y datos

La guía conserva EiBi sin conexión y cruza candidatos HFCC por frecuencia/horario/idioma. Sitio y potencia son datos **programados**, no mediciones en tiempo real ni prueba de identidad. **Planificar escucha** copia nombre/frecuencia aunque falten coordenadas; **Registrar escucha en biblioteca** anota fecha, antena, resultado y audio opcional.

El Planificador HF separa **escucha RX** de **enlace bilateral A → B/B → A**. P.533/P.372 utiliza mes UTC, R12 y presupuesto de enlace; no convierte spots o condiciones solares en garantía de recepción. NOAA/ionosondas conservan fecha y procedencia. PSK Reporter/RBN son observaciones remotas, no pruebas de recepción en el Mac.

La cobertura VHF/UHF calcula cada celda de una malla 65 × 65 o 129 × 129 con NTIA ITM y el perfil DEM completo TX→celda, combinando terreno **AMSL + antena AGL** y conservando sombras de montañas. Apple Maps aporta contexto visual; la elevación proviene de Mapzen Terrain Tiles. Se muestran resolución y avisos; el horizonte de Tierra lisa es una referencia opcional desactivada inicialmente. [Método y evidencia](https://github.com/AD0441/RAZIEL/blob/main/docs/TERRAIN-COVERAGE.md).

Satélites usa frecuencias AMSAT/SatNOGS, GP CelesTrak con alternativa AMSAT, SGP4/SDP4, observador WGS84, Doppler y próximos pases RF en 60 minutos. No equivale a visibilidad óptica ni a un porcentaje medido de éxito. [Consultas](https://github.com/AD0441/RAZIEL/blob/main/docs/CONSULTAS.md) · [Propagación](https://github.com/AD0441/RAZIEL/blob/main/docs/PROPAGACION.md) · [Actividad y terreno](https://github.com/AD0441/RAZIEL/blob/main/docs/ACTIVIDAD-Y-TERRENO.md).

El audio se procesa localmente. DSD guarda un WAV temporal hasta la siguiente sesión; la captura diagnóstica requiere acción explícita. Datos y perfiles residen en Application Support. Las consultas en línea contactan a sus proveedores. PSK Reporter comparte cuadrícula Maidenhead tras activarlo; APRS-IS envía indicativo/ubicación redondeada para filtrar. Las peticiones DEM permiten inferir la región consultada; Apple Maps realiza sus propias consultas. Sparkle consulta GitHub al pedir una comprobación o activar búsquedas automáticas. La clave privada de publicación no se incluye en la app ni en GitHub.

### Compilar y verificar

Toolchain probado: **Swift 6.4, SDK macOS 27.0, arm64**, CMake, Rust/Cargo, Protobuf (`protoc`), Qt (`qmake`, sin dependencia Qt en ejecución) y herramientas C/C++. [Requisitos de motores](docs/INTEGRATIONS-0.18.md#compilación--building). Las fuentes usan APIs del SDK 27 con rutas anteriores protegidas por disponibilidad; el mínimo del bundle no significa que un SDK 14 pueda compilar el proyecto.

```sh
git clone https://github.com/AD0441/RAZIEL.git
cd RAZIEL
bash script/test.sh -c release
bash script/build_and_run.sh --build-only
open dist/RAZIEL.app
```

SwiftPM descarga Sparkle 2.10.0, fijado en `Package.resolved`. `RADIO_BUILD_PATH` permite una caché temporal y `RADIO_OUTPUT_APP_BUNDLE` elige el bundle de salida. `dist/` está excluido de Git. Conservar solo los ZIP de la entrega actual y la anterior en `dist/`; las copias `.app` descomprimidas se pueden regenerar desde esos ZIP. La app instalada permanece en Aplicaciones. Retirar cachés y extracciones regenerables tras validar. El callback de audio copia al ring preasignado; DSP, archivos y helpers trabajan fuera de él. Texto y waterfall tienen límites; falta una comparación medida con MultiMode bajo Rosetta.

[Resultados y omisiones de las pruebas](https://github.com/AD0441/RAZIEL/blob/main/docs/VALIDACION.md) · [Evidencia 0.19.0](docs/validation/release-0.19.0.json). Las pruebas sintéticas y unitarias no garantizan recepción física con cualquier equipo o señal.

### Componentes y agradecimientos

SatelliteKit, ft8_lib, CWKit y libacars conservan sus avisos MIT; acarsdec y multimon-ng, GPL v2/v2+; MT63/fldigi y ALE/KiwiSDR, GPL v3+. Fuentes y modificaciones correspondientes se incluyen con los helpers. DSD-neo es un runtime opcional externo con sus propias licencias. Se conservan avisos de ITU-R HF, NTIA ITM y las atribuciones de Mapzen; los datos AMSAT/SatNOGS incluyen CC BY-SA 4.0. Sparkle 2.10.0 conserva su licencia en el paquete. [Integraciones](https://github.com/AD0441/RAZIEL/blob/main/docs/INTEGRATIONS-0.9.md) · [Cambios MT63/ALE](https://github.com/AD0441/RAZIEL/blob/main/docs/INTEGRATIONS-0.10.md) · [MultiMode](https://github.com/AD0441/RAZIEL/blob/main/docs/REVISION-MULTIMODE.md).

Los componentes externos mantienen sus condiciones. El repositorio no les asigna una licencia nueva ni declara una licencia global para el código propio.

**Gracias a G4ZJH por su aporte y por la idea de ofrecer RadioWorkbench en español e inglés.**

Puedes apoyar el desarrollo en [Ko-fi](https://ko-fi.com/C0C51WQ1T0).

<a id="en"></a>
## English

RAZIEL is a native **macOS and Apple Silicon** radio receiver and laboratory. It decodes receiver, microphone or file audio; provides station, propagation and satellite information; and studies HF and VHF/UHF links using propagation and terrain models.

It uses SwiftUI, CoreAudio/AVFoundation, Accelerate and MapKit. MultiMode Cocoa served as a documented functional reference: its executable, code, NIBs and commercial resources are not included. Personal test photographs and recordings remain outside GitHub.

### Simplicity with impact

**Focus on what matters.** RAZIEL brings audio decoding, a local library and radio planning into one native Apple Silicon workspace. Keep the signal in view, save the result and consult its context without splitting the workflow across separate tools.

| Practical benefit | Scope |
| --- | --- |
| Decode audio, inspect spectrum/waterfall and export results together. | Audio input is not I/Q, and each decoder has its own conditions. |
| Combine station, propagation, terrain and satellite information. | Models do not prove reception; online queries contact their providers. |
| Keep listening logs, profiles and a local library with Spanish/English controls. | This is experimental software; optional engines have additional requirements. |

MultiMode Cocoa is a documented functional reference. The [reviewed 6.9.1b1 binary](docs/REVISION-MULTIMODE.md) was x86_64 only; this is specific to that artifact and is not a performance comparison. RAZIEL provides an arm64 application without incorporating that product’s commercial code or resources. [Validation and limits](docs/VALIDACION.md).

### Platform and status

- Experimental application. The bundle requires **macOS 14 or later**, with an **arm64 executable for M1 and later**, tested on an M1 MacBook Pro running macOS 27.2. Every intermediate macOS version has not been physically tested.
- CWKit requires macOS 15; the optional DSD-neo runtime requires macOS 26 and a separate download. The app is not distributed for Intel Macs, iOS, Windows or Linux. Sparkle retains the universal arm64/x86_64 components of its official distribution.
- **0.19.0 · bilingual help (build 36):** experimental release for macOS and Apple Silicon. Stability depends on the mode, runtime and signal; see the limits below and the documentation for each feature.
- **Ad hoc local signature**, without Developer ID signing or notarization. [Apple's first-launch instructions](https://support.apple.com/102445).

### Download

[RAZIEL 0.19.0 experimental for macOS arm64](https://github.com/AD0441/RAZIEL/releases/download/v0.19.0/RAZIEL-0.19.0-macos-arm64.zip) · [SHA-256](https://github.com/AD0441/RAZIEL/releases/download/v0.19.0/SHA256SUMS) · [Previous 0.18.1 release](https://github.com/AD0441/RAZIEL/releases/tag/v0.18.1).

Extract the ZIP and move `RAZIEL.app` to Applications. Release 0.16.0 retains the former name `RadioWorkbench.app`. macOS requests microphone permission when capture starts, including with virtual audio devices. In RAZIEL, open Settings from the lower-left footer, where the creator credit also appears. Choose Español/English under **General**, then configure audio, library and data in their respective sections.

### Built-in help · new in 0.19.0

Open **Help → RAZIEL Help** or click the **?** button in the toolbar. The audio, Settings, terrain, and satellite shortcuts open the relevant help. Search works offline and covers 95 articles in English, including a first Morse/CW reception walkthrough, tasks, 55 glossary entries, troubleshooting, and data references. Switch languages under **Settings → General and language → Language**.

0.19.0 validation: **326 functions passed, ten skipped, zero failures** in Release; all **seven help tests** also passed separately. [Results and limits](docs/validation/release-0.19.0.json).

Read the same guides on GitHub. [Help in English](docs/HELP.en.md) · [Ayuda en español](docs/HELP.es.md).

### Quality review from 0.18.1

- Stopping **FT8/FT4** cancels the helper for both WAV and live input. Microphone and KiwiSDR discard superseded starts; all inputs reset the same reception state.
- **ACARS** displays pending messages while the audio sender is paused.
- **Batch events:** median **2,009.25 → 4.57 ms** for 5,000 events on M1/Debug. Covers in-memory validation, ingestion and sorting; excludes JSON reading, rendering and RF reception.
- **Simpler audio preparation:** applies each engine's input format and removes temporary files on failure, preserving the original.

0.18.1 validation: **320 passed, nine skipped, zero failures**, plus **21 HF C checks**. [ES/EN notes](docs/RELEASE-0.18.1.md) · [Technical review](docs/CODE-QUALITY-2026-12.md) · [Delivery record](docs/validation/release-0.18.1.json). This remains a prerelease; Sparkle stays on 0.17.0.

### Integrations from 0.18.0

- **Olivia** in the audio/WAV receiver and **KiwiSDR** as a remote audio input, identified as a separate antenna.
- **File decoders:** AIS, rtl_433 sensors, RS41/M10/M20/DFM, Packet 300/9600, FreeDV 1600/700C/700D/700E, VDL2/HFDL/ADS-B and HF DRM. Every engine specifies audio, discriminator or I/Q; these inputs are not interchangeable.
- **Offline HGT terrain** for ITM profiles and areas; GeoTIFF import through external GDAL. Preserves AGL + AMSL, mountain obstructions and missing data.
- **Local fldigi link** for THOR/MFSK/DominoEX, requiring fldigi and its own audio input. Voice WAV is saved without automatic playback.
- Dream EOF/PCM/AAC fixes, process cleanup, event provenance and ES/EN guidance. VDL2/HFDL/RS41/DRM were checked against independent recordings; M10/M20/DFM still need positive vectors.

[0.18 usage, sources and limitations ES/EN](docs/INTEGRATIONS-0.18.md). The Sparkle channel remains on 0.17.0 while validation of these integrations expands.

### Identity from 0.17.0

- **RAZIEL:** new name, monochrome icon, cover and creator credit. Existing data identity, profiles and update signing key are preserved.
- **Four palettes:** Graphite, Petroleum, Forest and Amber; light/dark control accents with persistence compatible with earlier settings. The icon stays monochrome.
- **Support in Settings:** Ko-fi button and project link; the service is contacted only when you open it.
- **Access and credit:** Settings and the creator credit are grouped in the lower-left footer, following the METATRON layout. Choose Español/English under General.
- **Stability and clarity:** spectrum guards for invalid rates, NOAA dates in the selected language, incomplete forecasts shown as unknown, and translations for modes, conditions and ionosondes.

[0.17.0 release notes ES/EN](https://github.com/AD0441/RAZIEL/blob/main/docs/RELEASE-0.17.0.md) · [Visual identity](https://github.com/AD0441/RAZIEL/blob/main/docs/BRAND.md).

### Settings and tools from 0.16

- **Español/English** app controls, help and status text; remember the section and restore parameters without starting audio or connections.
- **Six Settings sections:** general/language, audio, appearance/performance, library, data/alerts and connections/diagnostics.
- Default input/channel, profiles and clipping/drop warnings; theme, text, palettes and waterfall caps. Lower power uses 5 FPS and reduced history without discarding decoder audio.
- A configurable library folder with verified copies, naming for new logs/exports, storage usage and manual backup ZIPs; originals remain intact.
- Manual/automatic data refresh and intervals, notifications, TCP/Rigctl presets and engine availability.
- Retains the SigMF I/Q library, connection assistant, integrity counters, A/B comparison and Sparkle 2.10.0 from 0.15. The signed channel now offers the public 0.17.0 archive; automatic checking remains opt-in.

[Usage, backup and limits (ES/EN)](https://github.com/AD0441/RAZIEL/blob/main/docs/RELEASE-0.16.0.md) · [Update channel](https://github.com/AD0441/RAZIEL/blob/main/docs/updates/README.md). Other technical documents may be in Spanish.

### Features and limits

| Area | Available | Main limits |
|---|---|---|
| <img src="docs/assets/brand/signal.svg" width="22" alt=""> Text | Manual Morse/CW and CWKit, RTTY ITA2/7-bit and 8-bit ASCII, BPSK31, FT8/FT4, MT63 500/1000/2000 short/long | ASCII without national alphabets; MT63 has no message-wide CRC or calibrated SNR |
| Tones | DTMF, 51 CTCSS tones, eight Selcall families, FSK analysis | DCS and CHU pending |
| Messages | MF/HF/VHF DSC with ECC, ALE 2G, POCSAG 512/1200/2400, FLEX 1600/3200/6400, SITOR-A, MSK/RTCM 2 DGPS, NAVTEX/SITOR-B, AX.25/APRS AFSK1200, ACARS/ADS-C/CPDLC through AM audio | Partial DSC interpretation; no ALE 3G or ReFLEX; VDL2/HFDL use file I/Q engines; SITOR-A is passive RX and DGPS does not compute a navigation solution |
| Digital voice | Optional DSD-neo: live DMR voice monitoring, TS1/TS2; P25 I/II, NXDN, D-STAR, YSF, M17 and dPMR | One RF channel; runtime and OS requirements apply |
| <img src="docs/assets/brand/images.svg" width="22" alt=""> Images | 41 SSTV formats, HF WEFAX, APT and five pulsed Hell variants | Manual WEFAX start; no APT radiometric calibration/georeferencing; no OCR, FSK Hell or Hell 80 |
| Input and library | Microphone/USB/virtual cable, local TCP PCM, explicit channel, listening logs with optional audio, SigMF and 77 workshop references | Audio is not I/Q; SigMF supports a raw-sample subset of 1.0–1.2, without tar archives/collections |
| Queries and maps | EiBi/HFCC, favorites/alerts, SUBTEL, repeaters, APRS-IS, satellites, historical TX → RX paths with date/time/antenna filters | Timestamped sources/caches; a permit or listing does not prove current activity |
| <img src="docs/assets/brand/terrain.svg" width="22" alt=""> Conditions and models | NOAA, D-RAP, Band Info, ionosondes, ITU-R P.533/P.372 and NTIA ITM with DEM | Models and observations are presented separately; neither guarantees a contact |

SSTV includes Martin M1–M4, Scottie S1–S4/DX, PD50–PD290, Robot 36/72, Pasokon P3/P5/P7, Wraase SC2-180 and MMSSTV MP/MR/ML/MP-N/MC-N extensions; classic, 16-bit and 24-bit N-VIS headers. Center/clock calibration, noise controls, ppm and color-range adjustment are available. Without a header, choose the format and start position manually. All 41 variants have mathematical tests; a Robot36C acoustic reception was completed using the Mac microphone, which does not validate every transmitter over RF. [SSTV catalog](https://github.com/AD0441/RAZIEL/blob/main/docs/SSTV-MODOS.md) · [Acoustic test](https://github.com/AD0441/RAZIEL/blob/main/docs/MICROFONO.md).

APT is useful for historical recordings: NOAA 15/18/19 transmissions are not advertised as a current service. WSPR/other WSJT-X modes, RDS, DAB, LORAN-C and Globe Wireless remain candidates or unavailable. AIS and HF DRM have experimental file engines in 0.18. [Mode status](https://github.com/AD0441/RAZIEL/blob/main/docs/DECODIFICADORES-EXTRA.md) · [Engines](https://github.com/AD0441/RAZIEL/blob/main/docs/GITHUB-MOTORES.md) · [SITOR-A/DGPS/FLEX](https://github.com/AD0441/RAZIEL/blob/main/docs/RELEASE-0.14.0.md) · [MT63/ALE](https://github.com/AD0441/RAZIEL/blob/main/docs/INTEGRATIONS-0.10.md).

### Audio from SDR++

1. Select a decoder and try **Example** using an identified synthetic signal.
2. Select the device and channel under **Audio input**. For VB-Cable, select the cable as SDR++ Audio/New Audio output and as the app input, preferably at 48 kHz. Install the cable separately. Mixing opposite-phase signals can cancel them.
3. Configure demodulation, RF filter and tones using the mode's reception profile. Speaker audio and voice filters are unsuitable for some protocols. The app selects its own input without changing the macOS default device.
4. Click **Listen** or **Open audio**. Export text/JSON/PNG depending on the mode. The assistant does not start microphone capture automatically. Optional Rigctl sends frequency/mode/bandwidth only after enabling it and clicking Send, with readback confirmation.

| Signal | Demodulation / initial RF filter | Required audio |
|---|---|---|
| CW, RTTY, PSK31, NAVTEX, SITOR-A, DGPS | CW/USB; typically 2.4–3 kHz, depending on signal | Mode-specific center/rate/shift; DGPS uses MSK in SSB audio, not an FM discriminator |
| MT63 / ALE 2G | USB, initially 3 kHz | MT63: 500/1000/2000 Hz block; ALE: all eight tones, 750–2500 Hz |
| MF/HF / VHF DSC | USB 2.4 kHz / initially NFM 16 kHz | HF: 100 baud, 170 Hz shift; VHF: flat discriminator, 1300/2100 Hz, 1200 baud |
| AX.25 / CTCSS / Selcall | FM/NFM, 12–25 kHz depending on service | 1200/2200 Hz / 50–300 Hz subaudio / complete tone sequence |
| POCSAG / FLEX / digital voice | FM/NFM, channel/protocol-specific bandwidth | Flat discriminator; no squelch, de-emphasis or filters that remove data |
| VHF ACARS | AM, 10–12.5 kHz | 1200/2400 Hz tones |
| SSTV / WEFAX / Hell | HF USB; SSTV may also use FM | SSTV: header/video 1100–2300 Hz; fax: 1500–2300 Hz; Hell: variant-specific bandwidth |
| Archived APT | FM, about 50 kHz | 2400 Hz AM subcarrier and audio to about 5 kHz; no de-emphasis |

These are starting points, not universal service bandwidths. Follow the variant's profile and the actual service. [Audio presets](https://github.com/AD0441/RAZIEL/blob/main/docs/SDR-AUDIO-PRESETS.md) · [Packet](https://github.com/AD0441/RAZIEL/blob/main/docs/PACKET.md) · [ACARS](https://github.com/AD0441/RAZIEL/blob/main/docs/ACARS.md) · [NAVTEX](https://github.com/AD0441/RAZIEL/blob/main/docs/NAVTEX.md).

### Planning, terrain and data

The guide caches EiBi offline and matches HFCC candidates by frequency/time/language. Sites and power are **scheduled data**, not real-time measurements or identity proof. **Planificar escucha** copies name/frequency even without coordinates; **Registrar escucha en biblioteca** records time, antenna, outcome and optional audio.

The HF planner separates **RX listening** from **two-way A → B/B → A links**. P.533/P.372 uses UTC month, R12 and a link budget; it does not turn spots or solar conditions into guaranteed reception. NOAA/ionosonde data retain timestamps and provenance. PSK Reporter/RBN reports are remote observations, not proof of reception on this Mac.

VHF/UHF coverage evaluates each cell in a 65 × 65 or 129 × 129 grid using NTIA ITM and the full TX→cell DEM profile, combining **AMSL ground elevation + AGL antenna height** and retaining mountain shadows. Apple Maps provides visual context; Mapzen Terrain Tiles provide elevation. Resolution and warnings are shown; the smooth-Earth horizon is an optional reference, initially off. [Method and evidence](https://github.com/AD0441/RAZIEL/blob/main/docs/TERRAIN-COVERAGE.md).

Satellites uses AMSAT/SatNOGS frequencies, CelesTrak GP with an AMSAT fallback, SGP4/SDP4, a WGS84 observer, Doppler and RF passes in the next 60 minutes. These are not optical-visibility forecasts or measured success percentages. [Queries](https://github.com/AD0441/RAZIEL/blob/main/docs/CONSULTAS.md) · [Propagation](https://github.com/AD0441/RAZIEL/blob/main/docs/PROPAGACION.md) · [Activity and terrain](https://github.com/AD0441/RAZIEL/blob/main/docs/ACTIVIDAD-Y-TERRENO.md).

Audio is processed locally. DSD keeps a temporary WAV until the next session; diagnostic recording requires an explicit action. Data/profiles are stored in Application Support. Online queries contact their respective providers. PSK Reporter shares a Maidenhead square after activation; APRS-IS sends callsign/rounded location for filtering. DEM tile requests can reveal the queried region; Apple Maps makes its own requests. Sparkle contacts GitHub when you request a check or enable automatic checks. The private publishing key is not included in the app or GitHub.

### Build and verify

Verified toolchain: **Swift 6.4, macOS 27.0 SDK, arm64**, CMake, Rust/Cargo, Protobuf (`protoc`), Qt (`qmake`, no Qt runtime dependency) and C/C++ tools. [Engine build requirements](docs/INTEGRATIONS-0.18.md#compilación--building). Source uses SDK 27 APIs with availability-guarded older execution paths; the bundle minimum does not mean an SDK 14 toolchain can build it.

```sh
git clone https://github.com/AD0441/RAZIEL.git
cd RAZIEL
bash script/test.sh -c release
bash script/build_and_run.sh --build-only
open dist/RAZIEL.app
```

SwiftPM downloads Sparkle 2.10.0, pinned in `Package.resolved`. `RADIO_BUILD_PATH` selects a temporary cache and `RADIO_OUTPUT_APP_BUNDLE` chooses the output bundle. `dist/` is excluded from Git. Keep only the current and previous ZIP archives in `dist/`; unpacked `.app` copies can be restored from them. The installed app stays in Applications. Remove regenerable caches/extractions after validation. The audio callback copies into a preallocated ring; DSP, files and helpers run outside it. Text/waterfall histories are bounded; there is no measured comparison against MultiMode under Rosetta yet.

[Test results and skipped checks](https://github.com/AD0441/RAZIEL/blob/main/docs/VALIDACION.md) · [0.19.0 evidence](docs/validation/release-0.19.0.json). Synthetic/unit tests do not guarantee physical reception with arbitrary equipment or signals.

### Components and thanks

SatelliteKit, ft8_lib, CWKit and libacars retain MIT notices; acarsdec and multimon-ng use GPL v2/v2+; MT63/fldigi and ALE/KiwiSDR use GPL v3+. Corresponding sources/modifications ship with the helpers. DSD-neo is an optional external runtime with its own licenses. ITU-R HF and NTIA ITM notices and Mapzen attribution are retained; AMSAT/SatNOGS data include CC BY-SA 4.0 attribution. Sparkle 2.10.0 retains its license in the bundle. [Integrations](https://github.com/AD0441/RAZIEL/blob/main/docs/INTEGRATIONS-0.9.md) · [MT63/ALE changes](https://github.com/AD0441/RAZIEL/blob/main/docs/INTEGRATIONS-0.10.md) · [MultiMode](https://github.com/AD0441/RAZIEL/blob/main/docs/REVISION-MULTIMODE.md).

Third-party components retain their own terms. This repository neither relicenses them nor declares an overall license for its own code.

**Thank you to G4ZJH for the contribution and the idea of offering RadioWorkbench in Spanish and English.**

You can support development on [Ko-fi](https://ko-fi.com/C0C51WQ1T0).

<div align="center">
  <p><strong>Simplicidad con impacto.</strong><br>Concéntrate en lo que vale la pena.</p>
  <p><a href="https://github.com/AD0441/NABERIUS">NABERIUS</a> · <a href="https://github.com/AD0441/RAZIEL">RAZIEL</a> · <a href="https://github.com/AD0441/METATRON">METATRON</a> · <a href="https://github.com/AD0441/PAIMON">PAIMON</a> · <a href="https://github.com/AD0441/VAPULA">VAPULA</a></p>
  <p><strong>Creado por Sebastián Pastén F.</strong></p>
  <p><a href="https://www.sebastianpasten.com/desarrollos-aplicaciones-para-mac-software-sdr">Más aplicaciones para Mac</a> · <a href="https://ko-fi.com/C0C51WQ1T0">Apoyar en Ko-fi</a></p>
</div>
