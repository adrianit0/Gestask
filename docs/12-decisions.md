# Decisiones técnicas

## SQL añadido
- `supabase/sql/script-001.sql`: tablas, constraints, RLS, triggers de actualización y sincronización con parte diario.
- `supabase/sql/script-002.sql`: modelo de configuración.
- `supabase/sql/script-003.sql`: columnas `limit_date`, `ticket_type` y `comments` en `tasks`, con defaults, constraints básicos, reglas PR específicas para `ticket_type = Task`, índices de filtro/ordenación y parámetros base `scoring_*`.
- `supabase/sql/script-004.sql`: columnas opcionales `pr_link`, `test_cases` e `imputed_date`, más índices de consulta para soportar `Completar tareas`.
- `supabase/sql/script-005.sql`: migración de estado PR `Need to Impute`, sustitución de `PR Hecho` y ajuste de `Task` para requerir confirmación de imputación.
- `supabase/sql/script-009.sql`: parámetro `PE_diario_extra` (`number`, defecto `3`) para las horas extra del horario diario.
- `supabase/sql/script-010.sql`: parámetros `project-external-page`, `project-ticket-model` y `project-ticket-order` para desacoplar la aplicación de Jira.
- `supabase/sql/script-011.sql`: tipo de tarea `Diaria` (catálogo, constraint `tasks_daily_rules_check`, normalización y sincronización con el parte de hoy), columna `daily_report_tasks.completed_at`, política RLS de actualización e índice parcial de pendientes.
- `supabase/sql/script-012.sql`: tipo de tarea `Call` (catálogo, constraint de estados PR y normalización compartidos con `Task`) y parámetros `project-call-ticket` y `scoring_tipo_call`.

## Edge Functions creadas o modificadas
- `tasks-list`, `tasks-create`, `tasks-update`.
- `daily-report-create`, `daily-report-get`.
- `calendar-month-get`, `calendar-day-status-update`.
- `configuration-list`, `configuration-profile-update`, `configuration-create`.
- `tasks-create` actualizado para `ticket_type`, `limit_date` y `comments`.
- `tasks-update` actualizado para `ticket_type`, `limit_date`, comentarios y reglas PR por tipo.
- `tasks-list` y `daily-report-get` actualizados para devolver `scoring` calculado y aceptar `sort_by`/`sort_direction`.
- `tasks-completion-list`: lista tareas `Done` pendientes de cierre.
- `tasks-completion-resolve`: avanza transiciones de cierre `Need PR`, `Need to Impute` e `Imputed`.
- `tasks-order-list`, `tasks-order-update`: listado y actualización batch para `Ordenar tareas`.
- `supabase/functions/_shared/configuration.ts`: validación de configuración y cálculo de scoring.
- `supabase/functions/_shared/taskSorting.ts`: validación y ordenación estable de tareas.
- `tasks-create`, `tasks-update`, `tasks-list`, `tasks-completion-list`, `calendar-month-get`, `daily-report-create` y `daily-report-get` adaptados al tipo `Diaria`.
- `daily-tasks-pending`, `daily-tasks-complete`: listado de diarias sin realizar y marcado por parte diario.

## Frontend añadido
- `src/pages/TimeManagerPage.js`: alta, edición, borrado e historial de registros horarios.
- `src/pages/PerformancePage.js`: métricas de tareas y visualizaciones básicas de rendimiento.
- `src/pages/ConfigurationPage.js`: edición y creación de parámetros de configuración. Los parámetros `project-*` admiten valor vacío para desactivarlos.
- `src/utils/projectSettings.js`: enlace externo del ticket y numeración automática a partir de los parámetros `project-*`.
- `src/pages/CompletionTasksPage.js`, `src/services/taskCompletionService.js`: navegación, listado y popups de `Completar tareas`.
- `src/pages/OrderTasksPage.js`, `src/services/taskOrderService.js`: pestaña `Ordenar tareas` con acciones subir, bajar y `Ordenar automaticamente`.
- `src/components/TaskTable.js`: formulario y detalle compacto (3 columnas), selector PR por tipo, comentarios persistidos.
- `src/services/timeEntryService.js`: persistencia local de registros horarios en `localStorage`.
- `src/pages/DailySchedulePage.js`, `src/utils/dailySchedule.js`: horario diario con botón para incluir/ocultar horas extra basado en `PE_diario_extra`.
- `src/pages/DailyRoutinePage.js`, `src/components/DailyTasks.js`: pestaña `Diarias`, bloque de diarias del `Horario diario` e indicador de cabecera de diarias pendientes.
- `src/components/AppLayout.js`, `src/services/layoutPreferencesService.js`: menú lateral izquierdo plegable con secciones, contador de `Completar tareas` y email de sesión; la preferencia de plegado se guarda en `localStorage`.
- `src/styles/global.css`: hoja reescrita sobre variables CSS (tokens) con tema claro y oscuro.
- `src/components/PageHeader.js`: cabecera común de página (sección, título, descripción y acciones).
- `src/components/PeriodControls.js`: selectores de mes (`Calendario`, `Rendimiento`) y de día (`Tareas diarias`) con navegación anterior/siguiente.
- `src/components/StateMessages.js`: avisos flotantes (`Toasts`) e indicadores de carga y vacío.

## Decisiones técnicas
- SPA con Vite y JavaScript sin framework para mantener una primera versión simple.
- Servicios HTTP centralizados en `src/services`.
- Sesión guardada en `localStorage` porque las funciones de auth devuelven sesión Supabase y el cliente necesita enviar `Authorization: Bearer`.
- Reglas críticas de estado implementadas en SQL y reforzadas en Edge Functions.
- El scoring se documenta como campo calculado, no necesariamente persistido, para evitar desincronización con cambios de configuración.
- `limit_date` se define nullable para no bloquear el flujo actual de creación de tareas.
- `ticket_type = Task` se separa del flujo PR porque su estado final esperado es `Imputed`, no despliegue.
- `Ordenar tareas` se especifica como operación batch para evitar una actualización HTTP por tarea y mantener consistencia de orden manual.
- La inclusión de horas extra del `Horario diario` se modela como estado de UI no persistido: amplía la hora de fin efectiva en `PE_diario_extra * Minute_PE` minutos sin alterar la jornada configurada.
- Las gráficas de `Rendimiento` excluyen las tareas `Undone` y `Unfinished` mediante un filtro común aplicado antes de calcular cualquier serie basada en tareas, para que no contaminen tareas nuevas, creadas ni puntos de esfuerzo.
- Las gráficas de `Rendimiento` se agrupan en cuatro bloques diferenciados (`Rendimiento de puntos`, `Rendimiento de tareas`, `Rendimiento acumulado`, `Distribución y resumen`) seleccionables desde un menú lateral izquierdo; el grupo activo se modela como estado de UI no persistido (`performanceChartGroup`, por defecto `points`).
- Se corrige la inconsistencia de las gráficas acumuladas: `Ritmo acumulado creado del mes` acumula puntos nuevos/creados (antes acumulaba completados pese a la etiqueta) y se añade `Ritmo terminado acumulado del mes` para el acumulado de completados, dejando coherentes las tres series del grupo acumulado.
- `Estados de tarea` y `Prioridad` permanecen siempre visibles encima del menú de grupos (no se mueven a ningún grupo) y se mantienen como barras horizontales por ser distribuciones categóricas.
- Las gráficas de diferencia (`Diferencia entre nuevas y terminadas`, puntos y tareas) y las tres del grupo `Rendimiento acumulado` se representan como gráfica de línea SVG con línea base en 0; el resto de series diarias siguen como barras verticales.
- Convenio de signo en gráficas comparativas (diferencias diarias y grupo acumulado): completado/terminado = positivo, nuevo/creado = negativo. La diferencia diaria se calcula como `terminadas − nuevas` y el acumulado creado se dibuja en negativo. No aplica a las gráficas que solo muestran creados (`Puntos nuevos este mes`, `Tareas creadas por día`).

- La realización de una tarea `Diaria` se guarda por parte en `daily_report_tasks.completed_at` y no en `task_status`, porque la tarea es recurrente: su estado solo indica si está activa (`To do`) o finalizada (`Done`), y `finished_date` marca el fin de la recurrencia.
- Una tarea no puede cambiar de tipo desde o hacia `Diaria` para no mezclar su historial por parte con el flujo PR ni con puntos de esfuerzo/orden.
- `tasks-list` excluye las diarias salvo que se pida `ticket_type=Diaria`, de modo que Backlog, Kanban, Gestor de tiempos y Rendimiento no necesitan filtros propios.
- Las diarias pendientes se calculan en servidor (`daily-tasks-pending`), que devuelve también su fecha de hoy; la UI clasifica como error las de partes anteriores y como aviso las de hoy.
- Se renumeran los documentos de seguimiento (`10-backlog` → `11-backlog`, `11-decisions` → `12-decisions`) para mantener las specs antes que el seguimiento con la nueva `10-daily-tasks.md`.
- `Hora Jira` usa `finished_date` y las horas sin revisar, y fija `08:00 AM` porque las tareas solo guardan fecha. Los meses se escriben en español con una tabla propia de tres letras en lugar de `Intl.DateTimeFormat`, que abrevia septiembre como `sept`.
- `Marcar todas como realizadas` en `Diarias` reutiliza `daily-tasks-complete` en un bucle secuencial, igual que las acciones masivas de `Completar tareas`, en lugar de crear un endpoint batch: no cambia contratos ni requiere despliegue y el volumen esperado es bajo. Incluye las pendientes atrasadas, por lo que la confirmación indica cuántas son de días anteriores.
- `Copiar para Jira` reutiliza `Hora Jira` (horas sin revisar y `finished_date`) pero sin la hora, a petición del usuario: la línea queda `TICKET 1h 03/nov/26`. La hora fija no aporta información porque las tareas solo guardan fecha; la extensión de Jira pasa a admitir la hora como opcional y usa `08:00 AM` por defecto, así que las líneas siguen siendo válidas para `Varias tareas`. El popup `Hora Jira` de una tarea mantiene la hora. Copia todas las pendientes de imputar, no solo las seleccionadas en la tabla. Omite las tareas sin ticket, fecha u horas, porque esas líneas no se pueden registrar, y lo avisa en el panel. Comparte manejador con el botón del popup, de modo que ambos se enlazan con `querySelectorAll` al poder coincidir en la página.
- La navegación pasa de barra superior a menú lateral izquierdo para que cada pestaña muestre su nombre además del icono. Las pestañas se agrupan en `Tareas`, `Día a día` y `Seguimiento`, lo que cambia su orden respecto a la barra anterior. Plegar el menú solo cambia clases y atributos del DOM, sin volver a renderizar la página, y la preferencia se guarda en `localStorage` como conveniencia por navegador (no se sincroniza entre dispositivos). En móvil (≤ 760 px) no hay modo plegado: el menú es un panel que se abre desde una barra superior y su estado abierto no se guarda, por lo que cualquier render lo cierra.

- El rediseño del frontal mantiene la SPA sin framework y los mismos contratos: solo cambian plantillas, estilos y comportamiento de UI. Los estilos pasan a variables CSS con tema claro/oscuro; el tema es una preferencia local (`gestask.theme`) que un script en `index.html` aplica antes del primer pintado, y cambiarlo solo actualiza el atributo `data-theme` y el botón, sin volver a renderizar.
- Los colores de estado de las tareas no cambian; se mezclan con la superficie mediante `color-mix()` y la variable `--task-tint` (80 % en claro, 24 % en oscuro). Requiere navegadores con soporte de `color-mix()` (Chrome 111, Firefox 113, Safari 16.2 o posteriores).
- Las tablas de tareas pasan de dos filas por tarea a una sola, con ticket, título y más info en la primera columna, porque el título es el dato principal. En móvil se convierten en tarjetas solo con CSS (`data-label` en cada celda), sin otra plantilla. Se elimina el modo `full` de `TaskTable`, que no usaba ninguna página.
- Los mensajes de éxito y error pasan de bloques dentro de cada página a avisos flotantes renderizados por el layout, de modo que no desplazan el contenido. El de éxito se descarta a los 5 s quitando su nodo del DOM sin volver a renderizar, para no perder lo escrito en formularios abiertos; el de error permanece hasta cerrarlo.
- Como cada render reemplaza el DOM, tras renderizar con un modal abierto el foco vuelve a su campo `[autofocus]` o al diálogo; `Escape` cierra el modal superior pulsando su botón de cerrar, para reutilizar los manejadores existentes.
- Las filas y tarjetas clicables comparten `onActivate` en `main.js` (clic fuera de controles internos, o `Enter`/`Espacio` con foco), en lugar de manejadores de clic sueltos.
- Los selectores de periodo cargan al cambiar, sin botón `Consultar`. El año solo se aplica si está entre 2000 y 2100, para no lanzar cargas con un año a medio escribir; el desplazamiento de día se calcula en UTC para no saltar ni repetir días con el cambio de hora.
- En `Calendario` los días futuros se muestran neutros en lugar de rojos (por debajo del objetivo), comparando con `todayIso()` como el resto de la aplicación.
- En `Completar tareas` el botón de cada fila muestra el nombre del paso (`Informar PR`, `Imputar`, `Cerrar`) en lugar de `Resolver`, y la tabla de imputación masiva muestra el título junto al ticket en vez de un icono con tooltip.
- Correcciones incluidas en el rediseño: textos con codificación rota en `Completar tareas` (`Sin título`, `resolución`), tildes en `Calendario` y `Rendimiento`, la expresión regular de `toIsoDate` (no escapaba `\d`, por lo que la imputación masiva sin fecha compartida usaba siempre la fecha de hoy) y el acento de la columna `To do` del Kanban, que recibía un objeto en lugar de un color.

- La sesión caducada se detecta en el frontal sin cambiar contratos: cada 5 minutos y al volver a la pestaña (con más de 1 minuto desde la última comprobación) se consulta `GET /auth/v1/user` de Supabase Auth, más ligero que una Edge Function y sin pasar por el indicador de cargas. Solo `401`/`403` cierra la sesión; un fallo de red la mantiene para no obligar a entrar de nuevo tras un corte breve. La comprobación al volver a la pestaña cubre la suspensión del equipo y la limitación de temporizadores en pestañas ocultas.
- Un `401` de cualquier Edge Function también cierra la sesión (`apiClient`), para que una acción hecha antes de la comprobación periódica lleve al login en vez de dejar un error y un token inválido. `expireSession(token)` solo actúa si el token rechazado sigue siendo el de la sesión actual: las cargas en paralelo avisan una sola vez y una respuesta tardía no cierra una sesión iniciada después. Los errores repetidos de `loadAllData` se deduplican.
- Se vuelve a pasar `error`/`success` a `AuthPage`, que el rediseño había dejado de mostrar (los errores de login no se veían), y el título del navegador vuelve a `Gestask` en la pantalla de acceso. No se refresca el token con `refresh_token`: al caducar se pide volver a entrar.

- El tipo `Call` reutiliza el workflow de `Task` (sin PR: `Need to Impute` → `Imputed`), porque una llamada no genera código que desplegar. Frontal y Edge Functions comparten la lista `Task`/`Call` (`usesTaskWorkflow` / `noPrTicketTypes`) en lugar de comparar con `Task`.
- El ticket fijo de llamadas (`project-call-ticket`) se aplica solo en el formulario al elegir `Call`, no en base de datos: el ticket se guarda en cada tarea, de modo que cambiar el ajuste no altera las llamadas pasadas, y el usuario puede escribir otro. Al salir de `Call` se restaura el ticket anterior solo si el de llamada sigue sin tocar. No incrementa `project-ticket-order`, porque el ticket enviado no coincide con el generado.
- Las tareas `Call` se crean ya en `Done` / `Need to Impute` porque se registran después de la llamada. Lo fuerza `tasks-create` (no el trigger), para que el frontal no pueda crearlas en otro estado pero sí puedan editarse después como una `Task`. `finished_date` toma la fecha indicada o la de asignación, que es la fecha de la llamada y la que usa `Hora Jira`; los puntos de orden se omiten porque solo ordenan tareas pendientes. No requiere cambios SQL.

## Pendiente
- Conectar y desplegar contra un proyecto Supabase real.
- Añadir tests automatizados.
- Mejorar accesibilidad avanzada de tablas grandes.
- Validar Edge Functions con `supabase functions serve` o despliegue real cuando Supabase CLI esté configurado.
- Ejecutar QA-002 y QA-004 en navegador contra Supabase real (ver `docs/11-backlog.md`).
- Aplicar `script-011.sql`, desplegar `daily-tasks-pending`, `daily-tasks-complete` y las funciones modificadas, y ejecutar QA-005.
- Ejecutar QA-006 (rediseño del frontal) en navegador contra Supabase real.
- Ejecutar QA-007 (sesión caducada) contra Supabase real.
- Aplicar `script-012.sql`, desplegar `tasks-create`, `tasks-update`, `tasks-completion-list`, `tasks-completion-resolve` y las que calculan scoring con `_shared/configuration.ts`, y ejecutar QA-008.
