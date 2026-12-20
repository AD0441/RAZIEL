# Mantener la ayuda / Maintaining help

La fuente de verdad son `Sources/RadioWorkbench/Resources/Help/es.json` y `en.json`. La app las lee sin conexión; los Markdown de GitHub se generan desde esos mismos archivos.

The source of truth is `Sources/RadioWorkbench/Resources/Help/es.json` and `en.json`. The app reads them offline; GitHub Markdown is generated from those same files.

1. Conserva los mismos IDs, secciones, enlaces, pasos y contenido equivalente en ambos idiomas. Cada tarea tiene punto de partida, requisitos, pasos y resultado; las ubicaciones de salida se indican cuando corresponde. Define cada término con significado, dónde aparece e interpretación.
2. Usa `{{etiqueta fuente exacta}}` para controles. La app y el exportador resuelven esa etiqueta con `Translations.json`. Comprueba también el literal de la vista y el catálogo nativo: una etiqueta aún sin traducir se cita como aparece, sin inventar su versión inglesa.
3. Para un acceso contextual nuevo, añade un ID de `HelpTopic` y relaciona la vista con él. Los enlaces de `related` deben apuntar a artículos existentes en los dos libros. El contenido y la búsqueda no hacen peticiones de red ni ejecutan mensajes recibidos.
4. Regenera y comprueba la documentación:

   ```sh
   python3 script/export_help.py
   python3 script/export_help.py --check
   ```

5. Ejecuta las comprobaciones de `HelpCenterTests` con el entorno de pruebas del proyecto. Verifican paridad, enlaces, nombres de controles, búsqueda y el recorrido CW → biblioteca → volver a decodificar. La prueba visual se habilita con `RAZIEL_HELP_VALIDATION_DIR` apuntando a una carpeta temporal: alterna el idioma de una vista nativa y comprueba el texto renderizado mediante Vision. Se ejecuta aparte para no interferir con pruebas de audio con plazos breves.
6. Recorre el menú Ayuda, los botones contextuales, búsqueda y Atrás/Adelante en el paquete final, en ambos idiomas. No sustituyas esa comprobación por el resultado de un proceso abierto. Usa muestras de laboratorio; no publiques audio, ubicaciones ni mensajes personales.

1. Keep the same IDs, sections, links, step counts and equivalent content in both languages. Each task needs a starting point, requirements, steps and expected result; give output locations where relevant. Explain what each term means, where it appears and how to interpret it.
2. Use `{{exact source label}}` for controls. The app and exporter resolve it through `Translations.json`. Also check the view literal and native catalog: quote an untranslated label as it appears instead of inventing an English equivalent.
3. For a new contextual shortcut, add a `HelpTopic` ID and connect its view. Every `related` link must exist in both books. Help content and search do not make network requests or execute received messages.
4. Regenerate and check Markdown with the commands above.
5. Run `HelpCenterTests` using the project's testing environment. It checks parity, links, control labels, search and CW → library → re-decode. Set `RAZIEL_HELP_VALIDATION_DIR` to a temporary folder to enable the separate native-view test: it switches language and uses Vision to check rendered text. Run it separately to avoid interference with short audio-test deadlines.
6. Check the Help menu, contextual buttons, search and Back/Forward in the final bundle in both languages. A running process is not evidence of those interactions. Use laboratory samples and keep personal audio, locations and received messages out of published examples.
