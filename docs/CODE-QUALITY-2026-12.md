# Revisión de calidad de RAZIEL · 13 de diciembre de 2026

Base `2a2027d9e6133478210b09a6347b2d5be3731403` · Código verificado `d858ae4e39affc57ac9d8046e45808024079083b`.

Revisión con `code-review-and-quality`, implementación en el modelo principal y segunda revisión de corrección/arquitectura con `gpt-6.2-sol`.

- **Corrección — requeridos de la base, corregidos.** Detener FT8/FT4 podía dejar activo el helper y publicar un terminal tras cancelar. El desplazamiento FT8/FT4 invalidaba otros modos. Kiwi heredaba estado anterior y permitía arranques obsoletos. Las pausas de audio ocultaban ACARS. Una preparación fallida dejaba PCM temporal.
- **Corrección — regresión del refactor, corregida antes de integrar.** La segunda revisión detectó que un inicio local obsoleto podía instalar el motor después de detenerlo. La generación se comprueba tras el permiso y antes de publicar el motor; su defer desmonta únicamente su propio tap. Las pruebas usan permiso simulado, sin activar micrófono.
- **Legibilidad y arquitectura.** Un inicio común sustituye cuatro reinicios divergentes. Un catálogo tipado concentra formatos, mínimos y staging de audio; el trabajo registra su limpieza antes de leer. Se eliminan listas y decisiones duplicadas, sin cambiar las tasas de los protocolos.
- **Seguridad.** Se conservan aislamiento de procesos, límites y procedencia del original. La ingestión valida y deduplica antes de conservar eventos. Dependencias y lockfile sin cambios.
- **Rendimiento.** En Apple M1/Debug, tres mediciones de validación, ingestión y orden de 5.000 eventos dan medianas **2.009,25 → 4,57 ms**. Esta medida excluye lectura JSON, renderizado y latencia de radio.

## Verificación

- **Release arm64 / Swift 6.4.2:** 329 funciones registradas, **320 aprobadas**, nueve omisiones opcionales, cero fallos; 18,769 s tras compilar. Las omisiones son DMR/DSD y corpus externos, dos servicios de red y benchmark visual opcional. Se reutilizaron los helpers 0.18 firmados ya instalados; generadores de fixtures y wrapper Swift se construyeron desde estas fuentes. Se emplearon los flags de Swift Testing del script del proyecto, con caché temporal.
- **HF C:** 21 controles aprobados.
- **Mutación:** invertir la guarda de validación hizo fallar `qualityEventBatchValidatesDeduplicatesAndKeepsNewestRecords`; se restauraron exactamente los bytes originales antes de la suite final.
- **Debug completa:** dos fallos de temporización bajo carga en POCSAG/TCP. Ambos pasan aislados en 0,838 s y en Release; no se ampliaron sus plazos para ocultarlos.
- **FTX:** ocho casos de archivo/ring y helper bloqueado pasan; `Task.cancel()` responde por debajo del límite de 0,35 s. La señal de escalado termina únicamente el hijo propio.

Veredicto de esta revisión: cambios locales verificados, sin bloqueos pendientes de los hallazgos anteriores. No se repitió recepción física, revisión visual ni auditoría exhaustiva de dependencias. La etapa de revisión no generó publicación ni sustituyó la app instalada. La entrega posterior 0.18.1, su instalación y comprobación pública constan en el [registro de entrega](validation/release-0.18.1.json).
