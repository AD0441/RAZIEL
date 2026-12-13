# RAZIEL 0.18.1 · calidad y rendimiento / quality and performance

13 de diciembre de 2026 · build 35 · macOS arm64 · preversión / prerelease.

## Español

Esta revisión reduce decisiones duplicadas en el inicio de recepción y la preparación de archivos. Conserva los modos de 0.18.0 y corrige problemas de cancelación, estado y publicación de resultados.

- **FT8/FT4:** Detener termina el helper propio incluso si espera audio; una sesión cancelada deja de publicar resultados. Su desplazamiento temporal se valida solo en estos modos.
- **Micrófono y KiwiSDR:** un inicio reemplazado no puede instalar su motor ni cerrar una sesión nueva. Dispositivo, TCP, archivo y Kiwi comienzan con un reinicio común del estado.
- **ACARS:** los mensajes pendientes aparecen aunque haya una pausa en el audio. Los eventos se validan, deduplican y ordenan por lotes, conservando como máximo los 5.000 más recientes.
- **Archivos:** un catálogo tipado concentra formatos y tasas de entrada. La limpieza se registra antes de preparar el audio y conserva el original incluso al fallar o cancelar.

En una medición sintética de 5.000 eventos en Apple M1/Debug, la mediana de validación, ingestión y orden pasó de **2.009,25 a 4,57 ms** (tres muestras). Excluye lectura JSON, renderizado, FPS y latencia RF.

**Verificación del código:** 329 funciones registradas: **320 aprobadas, nueve omitidas y cero fallos** en Release arm64; 21 controles C HF aprobados. La mutación de una guarda hizo fallar la prueba prevista y se restauró antes de la suite final. Dos plazos de pruebas Debug fallaron bajo carga y pasaron aislados y en Release; no se ampliaron para ocultarlos. [Revisión y alcance](CODE-QUALITY-2026-12.md) · [Registro de entrega](validation/release-0.18.1.json).

No se repitió recepción física ni se añadieron drivers SDR. Continúan las limitaciones de las [integraciones 0.18](INTEGRATIONS-0.18.md). Firma ad hoc, sin Developer ID ni notarización. El canal Sparkle conserva 0.17.0 mientras se amplía la validación; esta preversión se descarga manualmente.

## English

This revision removes duplicate decisions from reception startup and file preparation. It retains the 0.18.0 modes and fixes cancellation, session state and result delivery.

- **FT8/FT4:** Stop terminates the owned helper even while it waits for audio; cancelled sessions stop publishing results. Slot-offset validation applies only to these modes.
- **Microphone and KiwiSDR:** a superseded startup cannot install its engine or close a newer session. Device, TCP, file and Kiwi reception share one state reset.
- **ACARS:** pending messages arrive during audio pauses. Events are validated, deduplicated and ordered in batches, retaining at most the newest 5,000.
- **Files:** one typed catalog defines input formats and sample rates. Cleanup is registered before audio preparation and preserves the original on failure or cancellation.

A synthetic 5,000-event benchmark on Apple M1/Debug reduced median validation, ingestion and ordering time from **2,009.25 to 4.57 ms** (three samples). It excludes JSON reading, rendering, FPS and RF latency.

**Code verification:** 329 registered functions: **320 passed, nine skipped and zero failures** in Release arm64; 21 HF C checks passed. A guard mutation failed the intended test and was restored before the final suite. Two Debug deadlines failed under load, then passed in isolation and Release; their deadlines were not relaxed. [Review and scope](CODE-QUALITY-2026-12.md) · [Delivery record](validation/release-0.18.1.json).

No new physical reception test or SDR drivers. The [0.18 integration limits](INTEGRATIONS-0.18.md) still apply. Ad hoc signature, without Developer ID signing or notarization. The Sparkle channel remains on 0.17.0 while validation expands; download this prerelease manually.

---

Creado por Sebastián Pastén F. · [GitHub](https://github.com/AD0441/RAZIEL) · [Ko-fi](https://ko-fi.com/C0C51WQ1T0).

Gracias a **G4ZJH** por su aporte e idea de ofrecer español e inglés. Thank you to **G4ZJH** for the contribution and the idea of offering Spanish and English.
