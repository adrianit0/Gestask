# Requisitos

## Funcionales
- Registro e inicio de sesión mediante Edge Functions `auth-register` y `auth-login`.
- Dashboard protegido por sesión.
- La sesión caducada se detecta sin esperar a una acción del usuario: se comprueba cada 5 minutos y al volver a la pestaña; si el servidor la rechaza, se cierra y se vuelve al login con el aviso `Tu sesión ha caducado. Vuelve a iniciar sesión.`
- Backlog CRUD básico: listar, crear, editar y cambiar estados.
- Enlace externo opcional para tickets, configurable por usuario mediante `project-external-page`. Si está en blanco no se generan enlaces.
- Numeración automática de tickets opcional mediante `project-ticket-model` y `project-ticket-order`. Si el orden está en blanco, el ticket lo escribe el usuario.
- Ticket fijo opcional para las tareas `Call` mediante `project-call-ticket`.
- Parte diario único por usuario y fecha.
- Consulta de partes diarios por fecha con modo histórico de solo lectura.
- Calendario mensual con puntos completados y tareas/tickets finalizados.
- Marcado de Laboral, Vacaciones, Festivos y Ausencia.
- Pestaña de Configuración para consultar, modificar y crear parámetros configurables.
- Placeholders para Gestor de Tiempos y Gráficas.
- Las tareas deben admitir fecha límite opcional mediante `limit_date`.
- Las tareas deben admitir tipo de ticket mediante `ticket_type` con valores `Bug`, `Feature`, `Task` y `Call`.
- El detalle de tarea debe mostrar más información reduciendo ligeramente su tamaño y usando 3 campos por línea en escritorio.
- El detalle de tarea debe permitir añadir comentarios al final, persistidos dentro de la tarea.
- Cada tarea debe exponer un valor de scoring calculado a partir de tipo, urgencia, antigüedad, esfuerzo, orden, fecha límite y otros factores configurables.
- Los listados de tareas deben permitir ordenar por puntos de orden, scoring, fecha de inicio, fecha límite, prioridad, estado y otros campos relevantes.
- Debe existir una funcionalidad nueva llamada `Completar tareas` para cerrar el workflow posterior a `Done`.
- `Completar tareas` debe mostrar solo tareas con `task_status = Done` cuyo workflow no haya finalizado: tareas `Bug` y `Feature` con `pr_status != Deployed`, y tareas `Task` o `Call` con `pr_status != Imputed`.
- `Completar tareas` no debe aplicar scoring ni permitir criterios de ordenación configurables por el usuario.
- `Completar tareas` debe mostrar siempre las tareas ordenadas por estado PR en este orden: `Need PR`, `Need to Impute`, `Imputed`, `Deployed`; dentro de cada estado, debe ordenar por `finished_date` de menor a mayor.
- Desde `Completar tareas`, el usuario debe poder resolver los pasos pendientes mediante popups guiados segun `pr_status` y `ticket_type`.
- Debe existir una pestaña nueva llamada `Ordenar tareas` para reorganizar manualmente tareas operativas mediante `order_points`.
- `Ordenar tareas` debe mostrar solo tareas con `task_status` distinto de `Done`, `Undone` y `Unfinished`, y con `order_points` informado.
- `Ordenar tareas` debe presentar las tareas de mayor a menor `order_points`.
- Desde `Ordenar tareas`, el usuario debe poder mover tareas arriba y abajo, recalculando los `order_points` afectados de forma consistente con el orden visual.
- `Ordenar tareas` debe ofrecer una acción `Ordenar automaticamente` que normaliza los `order_points` de las tareas visibles a una secuencia escalonada desde `1` hasta el número de tareas ordenables.
- Debe existir un tipo de tarea `Diaria` para tareas recurrentes que deben realizarse obligatoriamente cada día en que se crea un parte diario, mientras su `finished_date` no esté informado (ver `docs/10-daily-tasks.md`).
- Las tareas `Diaria` no tienen puntos de esfuerzo ni puntos de orden, y no se mezclan con el resto de tareas: se gestionan en la pestaña propia `Diarias`.
- `Horario diario` debe mostrar arriba del todo las tareas diarias del parte con una casilla para marcarlas como realizadas.
- La pestaña `Diarias` debe permitir marcar de una vez todas las diarias pendientes como realizadas, previa confirmación.
- El menú de navegación debe mostrar el número de tareas diarias sin realizar: como aviso si solo son del día de hoy y como error si hay alguna de días anteriores.
- La navegación debe estar en un menú lateral izquierdo que muestre icono y nombre de cada pestaña y que pueda plegarse para mostrar solo los iconos, recordando la preferencia.

## No funcionales
- Responsive.
- Sin claves privadas en cliente.
- RLS obligatorio.
- Errores claros.
- Código simple y extensible.
- El scoring debe calcularse de forma determinista y documentada.
- La ordenación debe ser estable cuando existan empates, usando `created_at` o `id` como desempate técnico.

## Flujos principales
- Usuario se registra o inicia sesión.
- Accede a Backlog y crea tareas.
- Cambia una tarea a `Done`; se asigna `finished_date` y `pr_status = Need PR` si procede.
- Accede a `Completar tareas` para avanzar tareas ya finalizadas por los estados `Need PR`, `Need to Impute`, `Imputed` y `Deployed` segun corresponda.
- Accede a `Ordenar tareas` para ajustar la prioridad manual de ejecución sin editar cada tarea individualmente.
- Crea un nuevo parte diario.
- Consulta días anteriores en modo histórico.
- Visualiza el calendario mensual y marca ausencias o vacaciones.
- Accede a Configuración, modifica valores propios y crea nuevos parámetros configurables.
- Crea o edita una tarea indicando opcionalmente `limit_date` y seleccionando `ticket_type`.
- Consulta el detalle de tarea, añade comentarios y guarda los cambios dentro de la tarea.
- Cambia el criterio de ordenación del backlog o de tareas diarias y el listado se actualiza respetando filtros activos.
- Reordena tareas operativas con puntos de orden y confirma la operación en una única llamada batch.

## Reglas de negocio
- Estados de tarea: `To do`, `Doing`, `Draft`, `Undone`, `Unfinished`, `Need Fix`, `Waiting`, `Done`, `Warning`.
- Estados PR generales: `Not Finished`, `Need PR`, `Need to Impute`, `Imputed`, `Deployed`.
- Estados PR para tareas con `ticket_type` `Task` o `Call`: solo `Not Finished`, `Need to Impute` e `Imputed`.
- Tipos de ticket: `Bug`, `Feature`, `Task`, `Call` y `Diaria` (este último gestionado aparte).
- Una tarea `Diaria` solo admite `task_status` `To do` o `Done`, siempre tiene `effort_points = 0`, `order_points = null` y `pr_status = Not Finished`, y no puede cambiar de tipo.
- Una tarea `Diaria` se añade a cada parte diario creado mientras `finished_date` sea nulo; su realización se registra por parte en `daily_report_tasks.completed_at`.
- Tipo de ticket por defecto: `Bug`.
- `limit_date` es opcional y por defecto debe ser `null`.
- Prioridades: `Trivial`, `Menor`, `Prioritaria`, `Crítica`, `Bloqueante`.
- Si `task_status != Done`, `pr_status` debe ser `Not Finished` y `finished_date` debe ser `null`, excepto cuando `ticket_type = Task` y el estado final permitido sea `Imputed` según la transición definida para ese tipo.
- Si `task_status` pasa a `Done` y `ticket_type` no es `Task`, `finished_date` se rellena si estaba vacía y `pr_status` pasa a `Need PR` si estaba en `Not Finished`.
- Si `ticket_type = Task`, no se requiere PR ni despliegue; al finalizar pasa a `Need to Impute` y su estado final será `Imputed` tras confirmar la imputación.
- En `Completar tareas`, una tarea `Bug` o `Feature` con `pr_status = Need PR` debe mostrar la acción `Resolver`; al confirmar, puede guardar opcionalmente un enlace al PR y, si es `Feature`, tambien test cases opcionales; despues debe pasar a `Need to Impute`.
- En `Completar tareas`, una tarea con `pr_status = Need to Impute` debe mostrar la acción `Resolver`; al confirmar, debe pedir fecha de imputación editable (`imputed_date`) con valor inicial igual a `finished_date`, mostrar ticket, título, fecha de resolución, horas a imputar y una línea `Hora Jira` copiable al portapapeles, y despues pasar a `Imputed`.
- En `Completar tareas`, si hay tareas con `pr_status = Need to Impute`, un botón `Copiar para Jira` debe copiar al portapapeles una línea `TICKET HORAS FECHA` por tarea (por ejemplo `ATSI0943-2500 3h 30m 08/oct/26`, sin hora), usando las horas a imputar sin revisar.
- En `Completar tareas`, una tarea `Bug` o `Feature` con `pr_status = Imputed` debe mostrar la acción `Resolver`; al confirmar el cierre externo de la tarea, debe pasar a `Deployed`.
- Una tarea `Task` finaliza su workflow en `Imputed`; no debe ofrecer paso de despliegue ni cierre posterior.
- Una tarea `Call` sigue el mismo workflow que `Task` (sin PR ni despliegue).
- Las llamadas se registran después de hacerse: al crear una tarea `Call` queda directamente en `task_status = Done` y `pr_status = Need to Impute`, con `finished_date` igual a la fecha indicada (por defecto, la fecha de asignación) y sin puntos de orden.
- Al elegir el tipo `Call` en el formulario, si `project-call-ticket` está informado, el ticket se sustituye por ese valor, que el usuario puede cambiar. Cambiar el ajuste no modifica los tickets de las tareas ya creadas.
- El enlace al PR, los test cases y la fecha de imputación forman parte de la información de cierre de workflow y deben poder persistirse si se desarrolla la funcionalidad.
- Solo existe un parte diario por usuario y fecha.
- Tareas válidas para parte diario: `To do`, `Doing`, `Draft`, `Need Fix`, `Waiting`, `Warning`, más las tareas `Diaria` sin `finished_date`.
- Tareas no cargadas: `Done`, `Undone`, `Unfinished`.
- Tareas ordenables manualmente: cualquier tarea con `task_status` distinto de `Done`, `Undone` y `Unfinished`, y con `order_points` no nulo.
- En `Ordenar tareas`, el listado base siempre se ordena por `order_points` descendente.
- En `Ordenar tareas`, si una tarea se mueve hacia abajo en la lista, la tarea movida toma el `order_points` de la tarea que queda justo encima de ella en la nueva posición; las tareas desplazadas entre la posición original y la nueva posición incrementan su `order_points` en `1`.
- En `Ordenar tareas`, si una tarea se mueve hacia arriba en la lista, la tarea movida toma el `order_points` de la tarea que queda justo debajo de ella en la nueva posición; las tareas desplazadas entre la nueva posición y la posición original decrementan su `order_points` en `1`.
- En `Ordenar automaticamente`, las tareas ordenables se reenumeran por `order_points` ascendente: la menor recibe `1`, la siguiente `2`, y así sucesivamente hasta la mayor.
- Las operaciones de reordenación deben enviarse preferentemente como una única operación batch con todos los cambios calculados, evitando una llamada por tarea.
- Sábados y domingos son `Finde`.
- Si un parámetro no tiene perfil de usuario, se devuelve el `default_value` sin insertar registro personalizado.
- Si `fixed_value = true`, se devuelve siempre el `default_value`, se ignora cualquier valor personalizado existente y el campo queda en solo lectura.
- Solo se persisten valores de configuración de usuario cuando difieren del valor por defecto.
- Los multiplicadores del scoring se obtienen desde configuración y sus nombres deben empezar por `scoring_`.
- Si falta un multiplicador de scoring, debe usarse un valor por defecto documentado y no romper el listado.

## Permisos
Cada usuario solo puede ver y modificar sus perfiles, tareas, partes diarios y estados de calendario.

Cada usuario solo puede ver y modificar sus valores propios de configuración. La creación de parámetros globales de configuración debe estar protegida.

## Casos límite y validaciones
- Email/password obligatorios.
- Título de tarea obligatorio.
- `effort_points >= 0`.
- Rechazar estados fuera de catálogo.
- Rechazar `ticket_type` fuera del catálogo.
- Rechazar `pr_status` incompatible con `ticket_type`.
- `limit_date` debe ser una fecha válida o `null`.
- Comentarios vacíos no deben crear entradas persistidas.
- Duplicado de parte diario devuelve `El parte diario está ya creado`.
- Fecha de consulta inválida devuelve 400.
- `parameter_type` de configuración debe pertenecer al catálogo de tipos primitivos permitido.
- `default_value` y `value` deben ser válidos para el `parameter_type` configurado.
- `sort_by` y `sort_direction` deben validarse contra el catálogo permitido.
- En `Completar tareas`, `pr_link` y `test_cases` son opcionales y no deben bloquear la transición a `Need to Impute`.
- En `Completar tareas`, `imputed_date` debe ser una fecha válida; si `finished_date` no existe, el popup debe usar la fecha actual como fallback documentado por la implementación.
- En `Ordenar tareas`, se deben rechazar tareas inexistentes, tareas de otro usuario, tareas sin `order_points` y tareas con estado final no ordenable.
- En `Ordenar tareas`, la operación batch debe rechazar duplicados de `id` y valores `order_points` no enteros.
