# RAZIEL 0.19.0 · ayuda integrada / built-in help

19 de diciembre de 2026 · build 36 · macOS arm64 · preversión / prerelease.

## Español

RAZIEL incorpora una ventana de ayuda nativa, con búsqueda y disponible sin Internet. Ábrela desde **Ayuda → Ayuda de RAZIEL** o desde los botones de ayuda de la barra, el pie de la barra lateral, los controles de audio y Ajustes. Terreno y la consulta de satélites tienen accesos directos a sus instrucciones. El menú Ayuda también permite abrir el glosario y los problemas frecuentes.

Hay **95 artículos por idioma**, con 55 fichas de glosario, tareas, diagnóstico y referencias de formatos, permisos y datos locales. La primera guía recorre la muestra Morse/CW incluida y enlaza el guardado del audio y sus ajustes. **Ajustes → General e idioma → Idioma** cambia entre español e inglés sin reiniciar. Los artículos comparten identificadores en los dos idiomas. La ventana conserva el artículo y el historial de Atrás y Adelante al cambiar de idioma, y sigue el tema y la paleta de la app.

Los catálogos `Resources/Help/es.json` y `Resources/Help/en.json` son la fuente de las guías. El script `script/export_help.py` genera las [guías de GitHub en español](HELP.es.md) y [en inglés](HELP.en.md). La ayuda usa los rótulos de las traducciones de la interfaz. En la versión inglesa se citan también los controles que conservan su etiqueta original, tal como aparecen en pantalla.

La aplicación sigue siendo experimental. La preversión arm64 requiere macOS 14 o posterior y se distribuye con firma ad hoc. Los motores automático y neuronal de CWKit requieren macOS 15 o posterior y el DSD-neo oficial requiere macOS 26 o posterior. El canal Sparkle conserva la versión 0.17.0. Las guías cubren audio, archivos, consultas, biblioteca y planificación.

**Validación.** Suite Release: 326 funciones aprobadas, diez omitidas y cero fallos; además, siete pruebas de ayuda aprobadas por separado, incluida la recepción CW de demostración, guardado, reapertura y cambio de idioma renderizado. El registro distingue pruebas automatizadas y comprobaciones de interfaz. Resultados en [`docs/validation/release-0.19.0.json`](validation/release-0.19.0.json).

## English

RAZIEL now has a native, searchable help window that works offline. Open it from **Help → RAZIEL Help** or from the help buttons in the toolbar, sidebar footer, audio controls, and Settings. Terrain and satellite lookup have shortcuts to their own instructions. The Help menu also opens the glossary and troubleshooting articles.

There are **95 articles per language**, including 55 glossary entries, along with tasks, troubleshooting, and reference material on formats, permissions, and local data. The first guide walks through the bundled Morse/CW sample and links to the steps for saving its audio and settings. **Settings → General and language → Language** switches between Spanish and English without restarting. Articles share stable identifiers across languages. The window preserves the article and Back and Forward history when the language changes, and follows the app’s theme and palette.

The `Resources/Help/es.json` and `Resources/Help/en.json` catalogs are the source for both guides. The `script/export_help.py` script generates the [Spanish](HELP.es.md) and [English](HELP.en.md) GitHub guides. Help uses the same control labels as the app. Controls that retain their original label are quoted exactly as they appear in the interface.

RAZIEL remains experimental. The arm64 prerelease requires macOS 14 or later and is distributed with an ad hoc signature. CWKit’s automatic and neural engines require macOS 15 or later, and official DSD-neo requires macOS 26 or later. The Sparkle channel remains on 0.17.0. The guides cover audio, recordings, lookups, the library and planning.

**Validation.** Release suite: 326 functions passed, ten skipped, zero failures; seven help tests also passed separately, including the CW demo, saving, reopening and a rendered language change. The record distinguishes automated tests from observed interface checks. Results are in [`docs/validation/release-0.19.0.json`](validation/release-0.19.0.json).

---

Creado por Sebastián Pastén F. · [GitHub](https://github.com/AD0441/RAZIEL) · [Ko-fi](https://ko-fi.com/C0C51WQ1T0).

Gracias a **G4ZJH** por su aporte y por la idea de ofrecer español e inglés. Thank you to **G4ZJH** for the contribution and the idea of offering Spanish and English.
