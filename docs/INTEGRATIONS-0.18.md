# RAZIEL 0.18.0 — nuevos motores / new engines

Entrega experimental con validación por motor. No es la versión estable 1.0.
Experimental release with per-engine validation. It is not the stable 1.0 release.

| Función / Feature | Implementación / Implementation | Estado de evidencia / Evidence |
|---|---|---|
| Olivia | Motor C++ arm64, WAV y entrada de audio existente; tonos/ancho/centro configurables | 8/500: texto sintético íntegro, silencio y ruido sin texto. Las otras variantes requieren corpus independiente; el generador upstream pierde caracteres en algunos extremos. |
| AIS | AIS-catcher compilado sin controladores SDR, I/Q explícito, posiciones al mapa | Vector sintético MSK/HDLC con MMSI y coordenadas conocidos recuperado. Sin prueba RF local. |
| Sensores / Sensors | rtl_433 sin USB/TLS/Soapy; I/Q, JSON original y procedencia | WH2 sintético: ID 42, 21.5 °C, 61 %RH y CRC. Sin ubicaciones inventadas. |
| Radiosondas / Radiosondes | RS41, M10, M10/M20 y DFM arm64, WAV de discriminador, canal e inversión | RS41: corpus upstream invertido, 60 y 120 mensajes. M10/M20/DFM pendientes de vector positivo. No se redistribuyen esas grabaciones. |
| Packet 300/9600 | Dire Wolf atest, reparación de bits desactivada; WAV y eventos AX.25/APRS | 300 y 9600: vectores gen_packets recuperados por la ruta de trabajo de la app, FCS válido sin reparación y posición APRS conocida. |
| FreeDV | Codec2 clásico 1600/700C/700D/700E, WAV a PCM, voz WAV sin reproducción automática | 1600/700C/700D/700E: loopback sintético por el ejecutor de la app produce WAV de voz a 8 kHz. Sin RADE/2020 ni ensayo RF. |
| VDL2/HFDL/ADS-B | xng 0.34.0 de archivos, sin features SDR/Opus, dos workers | Binario arm64 autónomo; ADS-B sintético recupera ICAO 40621D y posición CPR. Corpus oficiales de RF: VDL2 10 y HFDL 42 mensajes con CRC aceptado, también por el ejecutor de la app. |
| Relieve offline / Offline terrain | SRTM HGT 1/3 arcseg nativo, interpolación, nodata, teselas bajo demanda | Endian, orden de celdas, interpolación, nodata y huecos comprobados. Una cresta de 900 m introduce >20 dB de pérdida adicional ITM frente al trayecto despejado. |
| GeoTIFF / GDAL | Adaptador gdalwarp + gdal_translate a HGT, primera banda, confirmación de metros AMSL | GDAL no instalado; conversión real pendiente. No modifica el datum vertical por asumirlo. |
| THOR/MFSK/DominoEX | Enlace XML-RPC local con fldigi; selección de módem/centro y lectura de RX; deshabilita TX | Contratos verificados en fuente; recepción real con fldigi pendiente. No se presenta como motor autónomo de RAZIEL. |
| KiwiSDR | WebSocket PCM sin compresión, límites, autenticación, tasa, secuencia y cierre; otra antena / Internet | Handshake WS local, autenticación, PCM 12 kHz, secuencia, filtros y cierre comprobados. WS público sin contraseña; WSS obligatorio para contraseñas remotas. El audio se identifica como antena de Internet. |
| DRM HF | Dream/FAAD2 adaptados a una pasada; IF real y voz WAV; salida al altavoz silenciada | Grabación independiente «Voice Of Nigeria»: FAC/SDC, AAC clásico y 59,2 s de voz WAV. xHE-AAC/DRM+ no incluidos. Silencio, EOF parcial y cancelación comprobados por el ejecutor. |

## Fuentes / Sources

- [Olivia standalone](https://github.com/jfrancis42/olivia-modem), `cb5abbad79c714dc31dcc158f9cd72919a3ac51d`; GPL-3.0-or-later. Cambios locales de centro RX y acceso al periodo FEC.
- [AIS-catcher](https://github.com/jvde-github/AIS-catcher); revisión en `Vendor/AISCatcher/README.RAZIEL.md`.
- [RS](https://github.com/rs1729/RS); revisión en `Vendor/Radiosondes/README.RAZIEL.md`.
- [rtl_433](https://github.com/merbanan/rtl_433), 25.12; [Dire Wolf](https://github.com/wb2osz/direwolf); revisiones vendorizadas.
- [Codec2](https://github.com/drowe67/codec2); modos FreeDV clásicos, sin LPCNet/RADE.
- [xng](https://github.com/airframesio/xng/releases/tag/v0.34.0), MIT/Apache-2.0. El binario publicado pide AirspyHF/SoapySDR incompatibles con este Mac; se compila sin esas features.
- [fldigi](https://github.com/w1hkj/fldigi): `src/network/xmlrpc.cxx`, `src/globals/globals.cxx`. Los nombres XML-RPC DominoEX son DOMEX4/5/8 y DOMX11/16/22.
- [Kiwi client](https://github.com/jks-prv/kiwiclient/blob/master/kiwi/client.py): cabecera SND, PCM Int16 big-endian, autenticación y mensajes de control.
- [GDAL HGT](https://gdal.org/en/stable/drivers/raster/srtmhgt.html), [warp](https://gdal.org/en/stable/programs/gdalwarp.html), [translate](https://gdal.org/en/stable/programs/gdal_translate.html).
- [Dream](https://github.com/Drm-tools/dream), [FAAD2](https://github.com/knik0/faad2), [FFTW](https://fftw.org).

## Corpus temporal / Temporary corpus

Solo para investigación, fuera del proyecto. Se eliminará junto con las descargas al finalizar.
Research only, outside the project. Downloads and temporary recordings will be removed on completion.

- RS41 `rs41pre_20150802.wav`, SHA256 `151e485aed9ca90ebfd84856490219c8e407fefc32e66827b07b7744e95f530a`, 48 kHz/mono/8-bit, 60 s; `--json -i`, 60 registros.
- RS41 `20140717_402MHz.wav`, SHA256 `7ee80d9a08e74a5e27025f9c4c70ed4e4021c81e83644c9767d1fae906cfb685`, 48 kHz/mono/8-bit, 119.678125 s; `--json -i`, 120 registros.
- Ambos proceden de `rs1729/RS/rs41/wav`. Sus fechas se declaran GPS, por lo que no se asigna UTC sin conversión.
- DRM `R_Nigeria_Mode_C_10kHz_flipped_spectrum.flac`, SHA256 `03d0b3b4fe1ee15326adf5e18a1f336cbb6ea0981574add932bec99b8ee8f0da`, [corpus oficial de Dream](https://sourceforge.net/projects/drm/files/samples/DRM%20sample%20recordings/), mono 48 kHz, 63,608 s. Con inversión IF recupera FAC/SDC y 59,2 s de voz estéreo; polaridad incorrecta no recupera servicio. No se redistribuye la emisión ni su audio decodificado.
- xng `hfdl_48k.cs16`: SHA256 `5169b04b0f858ca022017889c932b7f4a139c48a76129c96944059cd6ff63b00`, 48 kS/s, 21,931 MHz; 42 mensajes. `vdl2_opflasher_105k.cs16`: SHA256 `cb264918fc4571d0166212d5f06d5dbab23ae3185910955635fea668b2451b66`, 105 kS/s, 136,800 MHz; 10 mensajes. [Corpus oficial](https://github.com/airframesio/xng/releases/tag/bench-fixtures-v1). Hashes contrastados con el manifiesto upstream; no se redistribuyen las grabaciones.
- DFM `rs1729/RS/iq/dfmIQ.wav`: SHA256 `98aa8e59c8cdd6ef891f1f0db121a98148bf4b461e3d02efccf1b87b140a5e8d`, 20 s, I/Q de 100 kS/s. Una demodulación FM de laboratorio no recuperó mensajes en ninguna polaridad; no se considera vector positivo.
- Los vectores AIS/ADS-B/WH2 se generan con `script/generate_decoder_fixtures.py`, sin radio ni altavoz. Son sintéticos, no grabaciones independientes de RF.

## Uso / Usage

En **Decodificadores de archivos**, selecciona motor y grabación. I/Q requiere formato, tasa, centro RF y, en xng, canal; las herramientas de audio piden canal e inversión cuando corresponde. Cada motor muestra demodulación y anchos iniciales. Los trabajos conservan ajustes, log, JSON y productos en una carpeta propia; **Ver en mapa** incorpora únicamente posiciones reconocidas con su procedencia. WAV de voz se guarda sin reproducirlo. No se abren dispositivos USB ni se envían datos a feeds externos.

In **File decoders**, select an engine and recording. I/Q requires format, sample rate, RF center and, for xng, channel; audio engines expose channel/polarity where applicable. Each engine documents its input and initial filter widths. Jobs retain settings, logs, JSON and products in their own folder. **Show on map** imports only recognized positions with source information. Voice WAV is saved without automatic playback. These tools do not open USB devices or publish to external feeds.

**Olivia** está en el receptor normal, con Ejemplo, archivo y entradas de audio. KiwiSDR se elige en Entrada de audio y solo conecta al pulsar Escuchar. THOR/MFSK/DominoEX requieren fldigi abierto, su audio configurado allí y XML-RPC local activado; el enlace cambia fldigi a RX y recoge su texto, no recibe el audio de RAZIEL.

**Olivia** is part of the normal receiver with an example, file and audio inputs. KiwiSDR is selected under audio input and connects only when Listen is pressed. THOR/MFSK/DominoEX require a running fldigi with its own audio configured and local XML-RPC enabled; the link sets receive-only operation and collects text, rather than forwarding RAZIEL audio.

En Propagación, selecciona una carpeta HGT para cálculos sin red. Antena AGL se suma al terreno AMSL; montañas y huecos mantienen su significado. GeoTIFF necesita GDAL externo (`gdalwarp` y `gdal_translate`, normalmente `brew install gdal`) y confirmar unidades/datum: el importador no deduce ni corrige el datum vertical.

In Propagation, select an HGT folder for offline calculations. Antenna height AGL is added to terrain AMSL; mountains and missing data remain distinct. GeoTIFF conversion requires external GDAL (`gdalwarp` and `gdal_translate`, typically `brew install gdal`) and confirmation of units/datum. The importer does not infer or transform a vertical datum.

## Compilación / Building

Además de Swift/CLT, se requieren CMake, Rust/Cargo estable, Protobuf (`protoc`), Qt (`qmake`, solo para generar el Makefile de Dream), Python 3 y herramientas C/C++. Ejemplo Homebrew: `brew install cmake rust protobuf qt`. `RAZIEL_CARGO`, `RAZIEL_QMAKE` y `PROTOC` permiten rutas explícitas. Los binarios de archivo se compilan sin controladores de hardware; Dream no enlaza Qt en ejecución. FFTW y FAAD2 se compilan estáticamente desde fuentes incluidas. SwiftPM descarga Sparkle y Cargo las dependencias fijadas por `Cargo.lock`.

In addition to Swift/CLT, builds require CMake, stable Rust/Cargo, Protobuf (`protoc`), Qt (`qmake`, only to generate Dream's Makefile), Python 3 and C/C++ tools. Example: `brew install cmake rust protobuf qt`. Use `RAZIEL_CARGO`, `RAZIEL_QMAKE` and `PROTOC` for explicit tool paths. File engines are built without hardware drivers; Dream has no runtime Qt dependency. FFTW and FAAD2 are statically built from included sources. SwiftPM fetches Sparkle and Cargo fetches dependencies pinned by `Cargo.lock`.

## Límites / Limits

M10/M20/DFM y variantes Olivia distintas de 8/500 necesitan corpus positivo independiente. La conexión a un Kiwi remoto, recepción real con fldigi y conversión GeoTIFF con GDAL quedan pendientes de ensayo. No se ha repetido una prueba física de RF/micrófono. Los resultados de laboratorio no garantizan recepción con cualquier señal. Continúa siendo una entrega experimental previa a 1.0.

M10/M20/DFM and Olivia variants other than 8/500 still require independent positive recordings. A remote Kiwi connection, actual fldigi reception and GDAL GeoTIFF conversion remain untested. No physical RF/microphone trial was repeated. Laboratory results do not guarantee reception of arbitrary signals. This remains an experimental release before 1.0.

## Verificación / Verification

Suite Release arm64: **318 funciones registradas, 310 aprobadas, ocho opcionales omitidas y cero fallos**, 12,383 s tras compilar; además, **21 controles C HF**. Se habilitaron cuatro casos de corpus independiente (RS41, VDL2, HFDL y DRM) por el ejecutor normal. Las ocho omisiones corresponden al corpus DMR externo no configurado, integraciones DSD, servicios de red real y benchmark visual opcional. La recepción Olivia se comprobó por WAV y ring abierto, publicando texto antes de EOF. Kiwi se comprobó contra un servidor WS local sin ocupar un receptor externo.

Release arm64 suite: **318 registered functions, 310 passed, eight optional skips and zero failures**, 12.383 s after compilation, plus **21 C HF checks**. Four independent corpus cases (RS41, VDL2, HFDL and DRM) exercised the normal file-job runner. Eight skips cover unconfigured DMR recordings/DSD integrations, live network services and the optional visual benchmark. Olivia passed WAV and open-ring reception with text published before EOF. Kiwi used a local WS test server rather than an external receiver.

Los avisos de los 357 paquetes resueltos por Cargo se incluyen en `XNG-DEPENDENCY-LICENSES.txt`, junto a las licencias y fuentes de cada motor. El inventario puede incluir dependencias opcionales no enlazadas. / Notices for all 357 resolved Cargo packages are included in `XNG-DEPENDENCY-LICENSES.txt` alongside engine sources/licenses; the inventory may include optional dependencies that are not linked.
