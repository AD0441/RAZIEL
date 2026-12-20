# Revisión de ayuda 0.19.0 / Help review

Código revisado / Reviewed code: `fe3f6da3c96a1456ce0f1aa1d6139a33bba14a5e`.

| Eje / Axis | Resultado / Result |
|---|---|
| Corrección / Correctness | Paridad ES/EN, etiquetas nativas, enlaces, búsqueda y recorrido CW → guardar → reabrir. 7 pruebas de ayuda aprobadas; suite completa 326 aprobadas/10 omitidas. / ES/EN parity, native labels, links, search and CW → save → reopen; 7 help checks pass, full suite 326 pass/10 skipped. |
| Claridad / Readability | Artículos por tarea, tokens de etiquetas resueltos desde el catálogo existente y exportador Markdown único. / Task articles, labels resolved through the existing catalog and one Markdown exporter. |
| Arquitectura / Architecture | Modelo de contenido, historial observable, vistas SwiftUI y un NSPanel reutilizable; integración con Commands y botones contextuales existentes. / Content model, observable history, SwiftUI views and one reusable NSPanel, connected through Commands and contextual buttons. |
| Seguridad / Security | Recursos locales incluidos, sin descarga de contenido ni ejecución de instrucciones de señales recibidas. Pruebas con datos aislados. / Bundled local resources; no content download or execution of received-signal instructions. Tests use isolated data. |
| Rendimiento / Performance | Dos libros locales en caché, búsqueda sobre 95 artículos e historial limitado a 64 entradas. Sin cambios en callback de audio o DSP; no se afirma una mejora de FPS. / Two cached local books, search over 95 articles and 64-entry bounded history. No audio callback or DSP changes; no FPS claim. |

La revisión independiente del código final no encontró bloqueos. El contrato de AppKit excluye los paneles al contar la última ventana normal; el delegado conserva su política de terminar al cerrar esa ventana. Esto se revisó contra la [documentación de AppKit](https://developer.apple.com/documentation/appkit/nsapplicationdelegate/applicationshouldterminateafterlastwindowclosed(_:)); la observación manual se distingue de esta revisión de código.

Independent review found no code blockers. AppKit excludes panels when determining that the last normal window closed; the delegate retains its termination policy. This was checked against the AppKit contract linked above; manual observation is recorded separately.

Se fijó una referencia Git limpia antes de la mutación controlada de búsqueda. La prueba falló por la causa prevista y el archivo original se restauró exactamente antes de la suite completa. / A clean Git reference preceded the controlled search mutation. The intended test failed and the original file was restored byte-for-byte before the full suite.

Resultados, omisiones, estado de la instalación y límites de revisión visual: [registro único / delivery record](validation/release-0.19.0.json). No se presenta la ayuda como validación física de todos los decodificadores. / Help coverage does not constitute physical validation of every decoder.
