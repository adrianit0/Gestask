# Tareas

## Estado general

- **Hecho**: la documentación, archivo o funcionalidad principal existe en el proyecto.
- **Pendiente**: la tarea está definida, pero no existe todavía la implementación principal esperada.

## Lista de tareas

- **DOC-001**
  - **Estado**: Hecho
  - **Área**: Documentación
  - **Descripción**: Crear constitución SDD.
  - **Archivos**: `docs/00-constitution.md`
  - **Criterio de aceptación**: Principios y convenciones definidos.
  - **Dependencias**: Ninguna.

- **DOC-002**
  - **Estado**: Hecho
  - **Área**: Documentación
  - **Descripción**: Definir requisitos.
  - **Archivos**: `docs/01-requirements.md`
  - **Criterio de aceptación**: Reglas funcionales y de negocio cubiertas.
  - **Dependencias**: DOC-001.

- **DOC-003**
  - **Estado**: Hecho
  - **Área**: Documentación
  - **Descripción**: Registrar implementación.
  - **Archivos**: `docs/12-decisions.md`
  - **Criterio de aceptación**: Cambios y pendientes trazados.
  - **Dependencias**: Resto.

- **SQL-001**
  - **Estado**: Hecho
  - **Área**: SQL
  - **Descripción**: Crear modelo inicial, RLS y triggers.
  - **Archivos**: `supabase/sql/script-001.sql`
  - **Criterio de aceptación**: Tablas, constraints, políticas y triggers existen.
  - **Dependencias**: DOC-002.

- **API-001**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Listar, crear y actualizar tareas.
  - **Archivos**: `supabase/functions/tasks-*`
  - **Criterio de aceptación**: Endpoints validan método y usuario.
  - **Dependencias**: SQL-001.

- **API-002**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Crear y consultar partes diarios.
  - **Archivos**: `supabase/functions/daily-report-*`
  - **Criterio de aceptación**: Duplicados controlados y modo histórico indicado.
  - **Dependencias**: SQL-001.

- **API-003**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Consultar calendario y actualizar estados.
  - **Archivos**: `supabase/functions/calendar-*`
  - **Criterio de aceptación**: Mes devuelve días, puntos y tareas.
  - **Dependencias**: SQL-001.

- **FE-001**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Crear SPA y layout protegido.
  - **Archivos**: `src/main.js`, `src/components/*`
  - **Criterio de aceptación**: Login, registro, logout y navegación funcionan.
  - **Dependencias**: API auth existente.

- **FE-002**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Backlog funcional.
  - **Archivos**: `src/pages/BacklogPage.js`
  - **Criterio de aceptación**: Crear, editar y estados inline funcionan.
  - **Dependencias**: API-001.

- **FE-003**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Tareas diarias funcionales.
  - **Archivos**: `src/pages/DailyTasksPage.js`
  - **Criterio de aceptación**: Nuevo día y consulta por fecha funcionan.
  - **Dependencias**: API-002.

- **FE-004**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Calendario básico.
  - **Archivos**: `src/pages/CalendarPage.js`
  - **Criterio de aceptación**: Mes muestra puntos y permite cambiar estado.
  - **Dependencias**: API-003.

- **DOC-004**
  - **Estado**: Hecho
  - **Área**: Documentación
  - **Descripción**: Definir pestaña Configuración.
  - **Archivos**: `docs/06-configuration.md`
  - **Criterio de aceptación**: Comportamiento, modelo y reglas de configuración documentados.
  - **Dependencias**: DOC-002.

- **SQL-002**
  - **Estado**: Hecho
  - **Área**: SQL
  - **Descripción**: Crear modelo de configuración.
  - **Archivos**: `supabase/sql/script-002.sql`
  - **Criterio de aceptación**: `gestask_configuration` y `gestask_configuration_profile` existen con RLS y validaciones.
  - **Dependencias**: DOC-004.

- **API-004**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Consultar y guardar configuración.
  - **Archivos**: `supabase/functions/configuration-*`
  - **Criterio de aceptación**: Lectura aplica defaults, `fixed_value` y persistencia solo al cambiar defaults.
  - **Dependencias**: SQL-002.

- **FE-005**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Pestaña Configuración.
  - **Archivos**: `src/pages/ConfigurationPage.js`, `src/components/AppLayout.js`
  - **Criterio de aceptación**: Navegación muestra rueda dentada, permite editar valores no fijos y crear parámetros.
  - **Dependencias**: API-004.

- **UI-001**
  - **Estado**: Hecho
  - **Área**: UI/UX
  - **Descripción**: Aplicar colores y responsive.
  - **Archivos**: `src/styles/global.css`
  - **Criterio de aceptación**: Tabla y calendario son usables en móvil.
  - **Dependencias**: FE-001.

- **QA-001**
  - **Estado**: Hecho
  - **Área**: Testing manual
  - **Descripción**: Verificar flujo completo.
  - **Archivos**: Navegador + Supabase
  - **Criterio de aceptación**: Criterios globales comprobados.
  - **Dependencias**: FE-004.

## Nuevas tareas documentadas

- **DOC-005**
  - **Estado**: Hecho
  - **Área**: Documentación
  - **Descripción**: Documentar `limit_date`, `ticket_type`, comentarios, scoring y ordenación avanzada.
  - **Archivos**: `docs/01-requirements.md`, `docs/02-roadmap.md`, `docs/03-data-model.md`, `docs/04-api-contracts.md`, `docs/05-ui-specification.md`, `docs/06-configuration.md`, `docs/07-scoring.md`
  - **Criterio de aceptación**: Requisitos, reglas de negocio, contratos, UI, configuración y cálculo de scoring quedan trazados.
  - **Dependencias**: DOC-002, DOC-004.

- **SQL-003**
  - **Estado**: Hecho
  - **Área**: SQL
  - **Descripción**: Añadir columnas nuevas a `tasks`: `limit_date`, `ticket_type` y campo de comentarios.
  - **Archivos**: `supabase/sql/script-003.sql` o migración equivalente.
  - **Criterio de aceptación**: `limit_date` acepta `null` por defecto, `ticket_type` tiene default `Bug` y constraint `Bug/Feature/Task`, comentarios quedan persistidos en la tarea.
  - **Dependencias**: DOC-005.

- **SQL-004**
  - **Estado**: Hecho
  - **Área**: SQL
  - **Descripción**: Adaptar reglas automáticas de estado para `ticket_type = Task`.
  - **Archivos**: `supabase/sql/script-003.sql` o migración equivalente.
  - **Criterio de aceptación**: Las tareas tipo `Task` solo permiten `pr_status` `Not Finished`, `Need to Impute` e `Imputed`, y no requieren flujo `Need PR` ni despliegue.
  - **Dependencias**: SQL-003.

- **SQL-005**
  - **Estado**: Hecho
  - **Área**: SQL
  - **Descripción**: Añadir índices para filtros y ordenación por `assigned_date`, `limit_date`, `priority` y `ticket_type`.
  - **Archivos**: `supabase/sql/script-003.sql` o migración equivalente.
  - **Criterio de aceptación**: Existen índices adecuados sin romper RLS ni constraints previos.
  - **Dependencias**: SQL-003.

- **CONF-001**
  - **Estado**: Hecho
  - **Área**: Configuración
  - **Descripción**: Crear parámetros base `scoring_*` en `gestask_configuration`.
  - **Archivos**: `supabase/sql/script-003.sql` o seed equivalente.
  - **Criterio de aceptación**: Existen multiplicadores base para días pasados, prioridad, esfuerzo, orden, fecha límite, tipo y estados principales.
  - **Dependencias**: SQL-002, DOC-005.

- **API-005**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Actualizar `tasks-create` para aceptar `limit_date`, `ticket_type` y comentarios.
  - **Archivos**: `supabase/functions/tasks-create/index.ts`
  - **Criterio de aceptación**: La creación valida los nuevos campos y aplica defaults documentados.
  - **Dependencias**: SQL-003.

- **API-006**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Actualizar `tasks-update` para editar `limit_date`, `ticket_type`, comentarios y reglas PR por tipo.
  - **Archivos**: `supabase/functions/tasks-update/index.ts`
  - **Criterio de aceptación**: La edición impide combinaciones inválidas y no pierde comentarios existentes.
  - **Dependencias**: SQL-003, SQL-004.

- **API-007**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Implementar cálculo de scoring en listados.
  - **Archivos**: `supabase/functions/tasks-list/index.ts`, `supabase/functions/daily-report-get/index.ts`, `supabase/functions/_shared/configuration.ts`
  - **Criterio de aceptación**: Cada tarea devuelta incluye `scoring` calculado con configuración efectiva del usuario.
  - **Dependencias**: CONF-001, API-004.

- **API-008**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Añadir ordenación avanzada a listados de tareas.
  - **Archivos**: `supabase/functions/tasks-list/index.ts`, `supabase/functions/daily-report-get/index.ts`
  - **Criterio de aceptación**: `sort_by` y `sort_direction` validan catálogo, ordenan por criterios documentados y aplican desempate estable.
  - **Dependencias**: API-007.

- **FE-006**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Añadir `ticket_type` y `limit_date` al formulario de creación/edición de tarea.
  - **Archivos**: `src/components/TaskTable.js`, servicios de tareas relacionados.
  - **Criterio de aceptación**: El usuario puede crear y editar tipo y fecha límite, dejando fecha límite vacía si quiere.
  - **Dependencias**: API-005, API-006.

- **FE-007**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Adaptar selector PR según `ticket_type`.
  - **Archivos**: `src/components/TaskTable.js`, `src/utils/constants.js`
  - **Criterio de aceptación**: Tipo `Task` solo muestra `Not Finished`, `Need to Impute` e `Imputed`; otros tipos mantienen el catálogo completo.
  - **Dependencias**: FE-006.

- **FE-008**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Rediseñar detalle de tarea a 3 columnas y tamaño más compacto.
  - **Archivos**: `src/components/TaskTable.js`, `src/styles/global.css`
  - **Criterio de aceptación**: En escritorio se muestran 3 datos por línea y en móvil el detalle sigue siendo usable.
  - **Dependencias**: FE-006.

- **FE-009**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Añadir comentarios persistidos al final del detalle de tarea.
  - **Archivos**: `src/components/TaskTable.js`, manejadores de eventos en `src/main.js` o módulo equivalente, servicios de tareas.
  - **Criterio de aceptación**: El usuario puede añadir comentarios no vacíos, guardarlos y volver a verlos al abrir la tarea.
  - **Dependencias**: API-006, FE-008.

- **FE-010**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Mostrar scoring y controles de ordenación avanzada.
  - **Archivos**: `src/pages/BacklogPage.js`, `src/pages/DailyTasksPage.js`, `src/components/TaskTable.js`, servicios de tareas.
  - **Criterio de aceptación**: El usuario puede ordenar por orden, scoring, fecha inicio, fecha límite, prioridad, estado, tipo y demás criterios documentados.
  - **Dependencias**: API-007, API-008.

- **QA-002**
  - **Estado**: Hecho
  - **Área**: Testing manual
  - **Descripción**: Verificar flujo completo de tipos, fecha límite, comentarios, scoring y ordenación.
  - **Archivos**: Navegador + Supabase.
  - **Criterio de aceptación**: Todos los casos manuales de `docs/07-scoring.md` pasan correctamente.
  - **Dependencias**: FE-010.
  - **Nota**: Verificación completada en navegador contra Supabase con `script-003.sql` aplicado (2026-06-26).

- **DOC-006**
  - **Estado**: Hecho
  - **Área**: Documentación
  - **Descripción**: Documentar la funcionalidad `Completar tareas`.
  - **Archivos**: `docs/01-requirements.md`, `docs/02-roadmap.md`, `docs/03-data-model.md`, `docs/04-api-contracts.md`, `docs/05-ui-specification.md`, `docs/12-decisions.md`
  - **Criterio de aceptación**: Reglas de inclusión, popups, transiciones, datos futuros y contratos previstos quedan documentados sin implementación.
  - **Dependencias**: DOC-005.

- **SQL-006**
  - **Estado**: Hecho
  - **Área**: SQL
  - **Descripción**: Añadir campos de cierre de workflow a `tasks`.
  - **Archivos**: `supabase/sql/script-004.sql` o migración equivalente.
  - **Criterio de aceptación**: Existen `pr_link`, `test_cases` e `imputed_date` con tipos y nullability documentados, sin romper datos existentes.
  - **Dependencias**: DOC-006, SQL-003, SQL-004.

- **SQL-007**
  - **Estado**: Hecho
  - **Área**: SQL
  - **Descripción**: Añadir soporte de consulta eficiente para `Completar tareas`.
  - **Archivos**: `supabase/sql/script-004.sql` o migración equivalente.
  - **Criterio de aceptación**: Existen índices adecuados para consultar tareas por `user_id`, `task_status`, `pr_status` e `imputed_date` cuando aplique.
  - **Dependencias**: SQL-006.

- **API-009**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Crear endpoint `tasks-completion-list`.
  - **Archivos**: `supabase/functions/tasks-completion-list/index.ts`, código compartido si aplica.
  - **Criterio de aceptación**: Devuelve solo tareas `Done` no finalizadas: `Bug`/`Feature` no `Deployed` y `Task` no `Imputed`, sin aceptar criterios funcionales de ordenación o filtrado.
  - **Dependencias**: SQL-006, SQL-007.

- **API-010**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Crear endpoint `tasks-completion-resolve`.
  - **Archivos**: `supabase/functions/tasks-completion-resolve/index.ts`, código compartido si aplica.
  - **Criterio de aceptación**: Resuelve transiciones válidas `Need PR -> Need to Impute`, `Need to Impute -> Imputed` e `Imputed -> Deployed` con validaciones por tipo de ticket.
  - **Dependencias**: API-009.

- **FE-011**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Añadir navegación y página `Completar tareas`.
  - **Archivos**: `src/components/AppLayout.js`, `src/main.js`, `src/pages/CompletionTasksPage.js`, `src/services/taskCompletionService.js`
  - **Criterio de aceptación**: La navegación muestra `Completar tareas` y la página lista únicamente tareas devueltas por `tasks-completion-list` sin filtros ni ordenación funcional.
  - **Dependencias**: API-009.

- **FE-012**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Implementar popups de resolución de `Completar tareas`.
  - **Archivos**: `src/pages/CompletionTasksPage.js`, `src/components` si se extraen modales, `src/styles/global.css`, `src/services/taskCompletionService.js`
  - **Criterio de aceptación**: `Resolver` muestra el popup correcto para `Need PR`, `Need to Impute` e `Imputed`, permite campos opcionales donde corresponda y refresca el listado tras confirmar.
  - **Dependencias**: FE-011, API-010.

- **QA-003**
  - **Estado**: Hecho
  - **Área**: Testing manual
  - **Descripción**: Verificar flujo completo de `Completar tareas`.
  - **Archivos**: Navegador + Supabase, documentación QA futura.
  - **Criterio de aceptación**: Se valida inclusión/exclusión de tareas, transiciones por tipo, datos opcionales de PR/test cases, edición de `imputed_date` y cierre final en `Deployed`.
  - **Dependencias**: FE-012.

- **DOC-007**
  - **Estado**: Hecho
  - **Área**: Documentación
  - **Descripción**: Documentar la funcionalidad `Ordenar tareas` bajo SDD.
  - **Archivos**: `docs/01-requirements.md`, `docs/02-roadmap.md`, `docs/03-data-model.md`, `docs/04-api-contracts.md`, `docs/05-ui-specification.md`, `docs/07-scoring.md`, `docs/08-order-tasks.md`, `docs/12-decisions.md`
  - **Criterio de aceptación**: Reglas de inclusión, orden visual, algoritmo de movimiento, contrato batch, UI y QA quedan documentados sin implementación.
  - **Dependencias**: DOC-005.

- **SQL-008**
  - **Estado**: Hecho
  - **Área**: SQL
  - **Descripción**: Añadir soporte eficiente para consultar tareas ordenables.
  - **Archivos**: `supabase/sql/script-006.sql` o migración equivalente.
  - **Criterio de aceptación**: Existe índice adecuado para consultar por `user_id`, `task_status` y `order_points` sin romper RLS ni datos existentes.
  - **Dependencias**: DOC-007.

- **API-011**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Crear endpoint `tasks-order-list`.
  - **Archivos**: `supabase/functions/tasks-order-list/index.ts`
  - **Criterio de aceptación**: Devuelve solo tareas no finales con `order_points` informado, ordenadas por `order_points desc` con desempate estable.
  - **Dependencias**: DOC-007, SQL-008.

- **API-012**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Crear endpoint batch `tasks-order-update`.
  - **Archivos**: `supabase/functions/tasks-order-update/index.ts`
  - **Criterio de aceptación**: Valida payload completo, rechaza tareas no ordenables, aplica cambios sin parciales y evita una llamada por tarea.
  - **Dependencias**: API-011.

- **FE-013**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Añadir navegación, servicio y página `Ordenar tareas`.
  - **Archivos**: `src/components/AppLayout.js`, `src/main.js`, `src/pages/OrderTasksPage.js`, `src/services/taskOrderService.js`, `src/styles/global.css`
  - **Criterio de aceptación**: La navegación muestra `Ordenar tareas`, la página lista tareas ordenables y permite mover arriba/abajo con una llamada batch por operación.
  - **Dependencias**: API-011, API-012.

- **FE-014**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Implementar acción `Ordenar automaticamente`.
  - **Archivos**: `src/pages/OrderTasksPage.js`, `src/services/taskOrderService.js`
  - **Criterio de aceptación**: La acción normaliza `order_points` de `1` a `N`, envía solo los cambios necesarios en una única llamada batch y refresca la lista.
  - **Dependencias**: FE-013.

- **QA-004**
  - **Estado**: Hecho
  - **Área**: Testing manual
  - **Descripción**: Verificar flujo completo de `Ordenar tareas`.
  - **Archivos**: Navegador + Supabase, `docs/08-order-tasks.md`
  - **Criterio de aceptación**: Pasan los casos manuales de listado, subida, bajada, orden automático, errores y verificación de una única llamada batch.
  - **Dependencias**: FE-014.
  - **Nota**: Prueba manual real contra Supabase desplegado completada (2026-06-26).

- **DOC-008**
  - **Estado**: Hecho
  - **Área**: Documentación
  - **Descripción**: Documentar la funcionalidad `Horario diario` y la opción de incluir horas extra bajo SDD.
  - **Archivos**: `docs/02-roadmap.md`, `docs/05-ui-specification.md`, `docs/06-configuration.md`, `docs/09-daily-schedule.md`, `docs/12-decisions.md`
  - **Criterio de aceptación**: Quedan documentados el botón, su alternancia, el parámetro `PE_diario_extra` y el cálculo de la hora de fin efectiva.
  - **Dependencias**: DOC-005.

- **SQL-009**
  - **Estado**: Hecho
  - **Área**: SQL
  - **Descripción**: Añadir el parámetro `PE_diario_extra` al catálogo de configuración con valor por defecto `3`.
  - **Archivos**: `supabase/sql/script-009.sql`
  - **Criterio de aceptación**: El parámetro existe como `number` no fijo con `default_value = '3'` y es idempotente con `on conflict`.
  - **Dependencias**: DOC-008.

- **FE-015**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Añadir el botón de incluir horas extra en `Horario diario` y ampliar la hora de fin efectiva por `PE_diario_extra` PE.
  - **Archivos**: `src/pages/DailySchedulePage.js`, `src/utils/dailySchedule.js`, `src/main.js`, `src/styles/global.css`
  - **Criterio de aceptación**: El botón alterna entre `(+) Incluir horas` y `Mostrar menos horas`, añade/quita tareas en la franja extra y respeta el estilo definido.
  - **Dependencias**: DOC-008, SQL-009.

- **FE-016**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Excluir tareas `Undone` y `Unfinished` de todas las gráficas de la página `Rendimiento`.
  - **Archivos**: `docs/05-ui-specification.md`, `src/pages/PerformancePage.js`, `src/utils/performanceMetrics.js`
  - **Criterio de aceptación**: Las tareas `Undone`/`Unfinished` no cuentan en ninguna gráfica basada en tareas (nuevas, creadas, puntos de esfuerzo, diferencias y acumulados), con independencia de `Mostrar todo`.
  - **Dependencias**: DOC-005.

- **DOC-009**
  - **Estado**: Hecho
  - **Área**: Documentación
  - **Descripción**: Documentar el tipo de tarea `Diaria` bajo SDD y renumerar los documentos de seguimiento (`11-backlog`, `12-decisions`).
  - **Archivos**: `docs/10-daily-tasks.md`, `docs/01-requirements.md`, `docs/02-roadmap.md`, `docs/03-data-model.md`, `docs/04-api-contracts.md`, `docs/05-ui-specification.md`, `docs/09-daily-schedule.md`, `docs/12-decisions.md`
  - **Criterio de aceptación**: Quedan documentadas las reglas de obligatoriedad, la separación del resto de tareas, los contratos API, la UI y los casos de QA.
  - **Dependencias**: DOC-008.

- **SQL-011**
  - **Estado**: Hecho
  - **Área**: SQL
  - **Descripción**: Añadir `Diaria` al catálogo de `ticket_type`, `completed_at` a `daily_report_tasks`, reglas de normalización y sincronización con el parte de hoy.
  - **Archivos**: `supabase/sql/script-011.sql`
  - **Criterio de aceptación**: Las diarias quedan con `effort_points = 0`, `order_points = null`, `pr_status = Not Finished` y estado `To do`/`Done`; se añaden al parte de hoy mientras `finished_date` sea nulo; existe política RLS de actualización para `daily_report_tasks`.
  - **Dependencias**: DOC-009.

- **API-013**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Adaptar tareas y partes diarios al tipo `Diaria`.
  - **Archivos**: `supabase/functions/tasks-create/index.ts`, `supabase/functions/tasks-update/index.ts`, `supabase/functions/tasks-list/index.ts`, `supabase/functions/tasks-completion-list/index.ts`, `supabase/functions/calendar-month-get/index.ts`, `supabase/functions/daily-report-create/index.ts`, `supabase/functions/daily-report-get/index.ts`
  - **Criterio de aceptación**: Las diarias se crean sin PE/PO, no cambian de tipo, se excluyen de listados normales, completar tareas y calendario, se añaden a cada parte nuevo y `daily-report-get` las devuelve aparte en `daily_tasks`.
  - **Dependencias**: SQL-011.

- **API-014**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Crear endpoint `daily-tasks-pending`.
  - **Archivos**: `supabase/functions/daily-tasks-pending/index.ts`
  - **Criterio de aceptación**: Devuelve la fecha de hoy y todas las diarias sin realizar de cualquier parte del usuario, ignorando las posteriores a su `finished_date`.
  - **Dependencias**: SQL-011.

- **API-015**
  - **Estado**: Hecho
  - **Área**: Edge Functions
  - **Descripción**: Crear endpoint `daily-tasks-complete`.
  - **Archivos**: `supabase/functions/daily-tasks-complete/index.ts`
  - **Criterio de aceptación**: Marca o desmarca una diaria como realizada en un parte concreto validando usuario, tipo, parte y pertenencia.
  - **Dependencias**: SQL-011.

- **FE-017**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Añadir la pestaña `Diarias` con pendientes, activas, finalizadas y modal simplificado.
  - **Archivos**: `src/pages/DailyRoutinePage.js`, `src/components/DailyTasks.js`, `src/components/TaskTable.js`, `src/components/AppLayout.js`, `src/services/taskService.js`, `src/services/dailyReportService.js`, `src/main.js`, `src/styles/global.css`
  - **Criterio de aceptación**: Se pueden crear, editar, finalizar, reactivar y borrar diarias sin PE/PO, y marcar como realizadas las pendientes de cualquier día.
  - **Dependencias**: API-013, API-014, API-015.

- **FE-018**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Mostrar arriba del todo en `Horario diario` las diarias del parte con casilla de realizada.
  - **Archivos**: `src/pages/DailySchedulePage.js`, `src/components/DailyTasks.js`, `src/main.js`
  - **Criterio de aceptación**: El bloque muestra el progreso `realizadas / total` y las diarias no ocupan franjas del horario.
  - **Dependencias**: API-013, API-015.

- **FE-019**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Indicador de cabecera de tareas diarias sin realizar.
  - **Archivos**: `src/components/DailyTasks.js`, `src/components/AppLayout.js`, `src/styles/global.css`
  - **Criterio de aceptación**: Verde sin pendientes, ámbar (aviso) con pendientes solo de hoy y rojo (error) con pendientes de días anteriores; muestra detalle al pasar el ratón y navega a `Diarias`.
  - **Dependencias**: API-014.

- **QA-005**
  - **Estado**: Pendiente
  - **Área**: Testing manual
  - **Descripción**: Verificar el flujo completo de tareas `Diaria` contra Supabase con `script-011.sql` aplicado y las funciones desplegadas.
  - **Archivos**: Navegador + Supabase, `docs/10-daily-tasks.md`
  - **Criterio de aceptación**: Pasan los casos de QA manual de `docs/10-daily-tasks.md`.
  - **Dependencias**: FE-017, FE-018, FE-019.

- **FE-020**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Mostrar `Hora Jira` en el popup `Resolver` de `Need to Impute`, con botón de copiar al portapapeles.
  - **Archivos**: `src/pages/CompletionTasksPage.js`, `src/main.js`, `src/styles/global.css`
  - **Criterio de aceptación**: Con `finished_date = 2026-10-08` y 3,5 horas a imputar, el popup muestra y copia `3h 30m 08/oct/26 08:00 AM` sin cerrarse ni perder la fecha de imputación editada.
  - **Dependencias**: FE-012.

- **FE-021**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Añadir a la pestaña `Diarias` el botón `Marcar todas como realizadas` con confirmación.
  - **Archivos**: `src/pages/DailyRoutinePage.js`, `src/main.js`, `docs/10-daily-tasks.md`
  - **Criterio de aceptación**: Con pendientes de hoy y atrasadas, el botón muestra el total y pide confirmación; al cancelar no cambia nada y al aceptar se marcan todas. Si falla una, indica cuántas se marcaron y las restantes siguen pendientes.
  - **Dependencias**: API-015, FE-017.

- **FE-022**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Añadir al panel `Pendientes de imputar` de `Completar tareas` el botón `Copiar para Jira`, que copia una línea `TICKET HORA_JIRA` por cada tarea `Need to Impute`.
  - **Archivos**: `src/pages/CompletionTasksPage.js`, `src/main.js`, `docs/05-ui-specification.md`
  - **Criterio de aceptación**: Con tareas pendientes, el botón copia `ATSI0943-2500 3h 30m 08/oct/26 08:00 AM` por línea con las horas sin revisar y sin cambiar su estado. Las tareas sin ticket, fecha u horas no se copian y el panel indica cuántas son. Sin tareas `Need to Impute`, el botón no aparece.
  - **Dependencias**: FE-020.

- **FE-023**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Sustituir la barra superior de iconos por un menú lateral izquierdo plegable con nombres, secciones, indicadores, contador de `Completar tareas` y email de sesión.
  - **Archivos**: `src/components/AppLayout.js`, `src/services/layoutPreferencesService.js`, `src/main.js`, `src/styles/global.css`, `docs/05-ui-specification.md`
  - **Criterio de aceptación**: En escritorio el menú muestra icono y nombre de cada pestaña; al plegarlo quedan solo los iconos (con tooltip) y la preferencia se mantiene al navegar y al recargar. Los tooltips de los indicadores y los modales se ven por encima del menú. En móvil aparece una barra superior cuyo botón abre el menú, que se cierra al elegir pestaña, al pulsar fuera o con `Escape`, sin scroll horizontal.
  - **Dependencias**: UI-001, FE-019.

- **FE-024**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Rediseño del frontal para mejorar aspecto y usabilidad: tokens CSS con tema claro/oscuro, cabeceras de página comunes, avisos flotantes, tablas de tareas de una fila con tarjetas en móvil, filtros compactos del Backlog, selectores de periodo con carga automática, `Escape` y foco en modales y activación por teclado de filas y tarjetas.
  - **Archivos**: `src/styles/global.css`, `src/main.js`, `index.html`, `src/components/*`, `src/pages/*`, `src/services/layoutPreferencesService.js`, `docs/05-ui-specification.md`
  - **Criterio de aceptación**: Todas las pestañas se ven correctamente en tema claro y oscuro y en móvil (375 px) sin scroll horizontal de la página. El tema elegido se mantiene al recargar. Los avisos de éxito desaparecen solos y los de error se cierran con su botón. `Escape` cierra los modales y los formularios abren con el foco en el primer campo. Cambiar mes, año o fecha carga el periodo sin botón `Consultar`.
  - **Dependencias**: FE-023.

- **QA-006**
  - **Estado**: Pendiente
  - **Área**: Testing manual
  - **Descripción**: Revisar el rediseño contra Supabase real con datos propios: flujos de crear, editar y completar tareas, partes diarios, calendario y configuración en ambos temas y en móvil.
  - **Archivos**: Navegador + Supabase, `docs/05-ui-specification.md`
  - **Criterio de aceptación**: Los flujos funcionan igual que antes del rediseño y la UI cumple `docs/05-ui-specification.md`.
  - **Dependencias**: FE-024.

- **FE-025**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: Detectar la sesión caducada sin esperar a una acción: comprobarla cada 5 minutos y al volver a la pestaña, y cerrar la sesión con aviso si el servidor la rechaza o una Edge Function responde `401`.
  - **Archivos**: `src/services/sessionService.js`, `src/services/authService.js`, `src/services/apiClient.js`, `src/main.js`, `docs/04-api-contracts.md`, `docs/05-ui-specification.md`
  - **Criterio de aceptación**: Con la sesión caducada, a los 5 minutos como máximo (o al volver a la pestaña) la app muestra el login con `Tu sesión ha caducado. Vuelve a iniciar sesión.` sin que el usuario haga nada. Una acción con la sesión caducada lleva al mismo aviso, mostrado una sola vez. Sin red, la sesión se mantiene. Al volver a entrar no quedan modales ni errores anteriores. Los errores de login se ven sobre el formulario.
  - **Dependencias**: FE-001, FE-024.

- **QA-007**
  - **Estado**: Pendiente
  - **Área**: Testing manual
  - **Descripción**: Comprobar contra Supabase real que `GET /auth/v1/user` responde `401`/`403` con un token caducado y acepta peticiones desde el origen publicado (CORS).
  - **Archivos**: Navegador + Supabase, `docs/04-api-contracts.md`
  - **Criterio de aceptación**: Tras dejar caducar la sesión (o tras invalidarla cerrando sesión en Supabase), la app vuelve al login con el aviso en menos de 5 minutos y la consola no muestra errores de CORS.
  - **Dependencias**: FE-025.

- **FE-026**
  - **Estado**: Hecho
  - **Área**: Full stack
  - **Descripción**: Nuevo tipo de tarea `Call`, con el workflow de `Task`, y parámetro opcional `project-call-ticket` que rellena el ticket al elegir ese tipo.
  - **Archivos**: `supabase/sql/script-012.sql`, `supabase/functions/tasks-create`, `supabase/functions/tasks-update`, `supabase/functions/tasks-completion-list`, `supabase/functions/tasks-completion-resolve`, `supabase/functions/_shared/configuration.ts`, `src/utils/constants.js`, `src/utils/projectSettings.js`, `src/main.js`, `src/components/TaskTable.js`, `src/pages/CompletionTasksPage.js`, `src/pages/ConfigurationPage.js`, `src/pages/CalendarPage.js`, `src/styles/global.css`
  - **Criterio de aceptación**: El selector de tipo ofrece `Call`; al elegirlo el ticket pasa al valor de `project-call-ticket` y sigue editable. Las llamadas solo usan `Not Finished`, `Need to Impute` e `Imputed`. Cambiar el parámetro no modifica los tickets de las llamadas ya guardadas. Con el parámetro vacío, `Call` no cambia el ticket. Una `Call` nueva se crea en `Done` / `Need to Impute`, con `finished_date` y sin puntos de orden.
  - **Dependencias**: FE-024.

- **QA-008**
  - **Estado**: Pendiente
  - **Área**: Testing manual
  - **Descripción**: Tras aplicar `script-012.sql` y desplegar las funciones, crear y completar una tarea `Call` contra Supabase real.
  - **Archivos**: Navegador + Supabase, `docs/06-configuration.md`
  - **Criterio de aceptación**: La tarea `Call` se guarda con el ticket de llamada, se crea directamente en `Done` / `Need to Impute` con la fecha de finalización elegida, aparece en `Completar tareas` hasta imputarla y el contador `project-ticket-order` no se incrementa.
  - **Dependencias**: FE-026.

- **FE-027**
  - **Estado**: Hecho
  - **Área**: Frontend
  - **Descripción**: `Copiar para Jira` copia las líneas sin la hora (`TICKET-01 1h 03/nov/26`). La extensión de Jira (fuera del repositorio) admite la hora como opcional y usa `08:00 AM` por defecto.
  - **Archivos**: `src/pages/CompletionTasksPage.js`, `Plugin Jira/jira-format.js`
  - **Criterio de aceptación**: Con una tarea de 1 h y `finished_date = 2026-11-03`, el botón copia `TICKET-01 1h 03/nov/26`. El popup `Hora Jira` sigue mostrando `1h 03/nov/26 08:00 AM`. La extensión acepta ambas líneas en `Varias tareas` y registra las 08:00 cuando no hay hora.
  - **Dependencias**: FE-022.
