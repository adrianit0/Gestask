-- SQL-012: "Call" ticket type.
-- Calls follow the same workflow as Task (no PR): Done -> Need to Impute -> Imputed.
-- project-call-ticket: optional ticket prefilled when a task is set to Call. Changing it only
-- affects future Call tasks, because the ticket is stored on each task.

alter table public.tasks
  drop constraint if exists tasks_ticket_type_check;

alter table public.tasks
  add constraint tasks_ticket_type_check
  check (ticket_type in ('Bug', 'Feature', 'Task', 'Call', 'Diaria'));

alter table public.tasks
  drop constraint if exists tasks_ticket_type_pr_status_check;

alter table public.tasks
  add constraint tasks_ticket_type_pr_status_check
  check (ticket_type not in ('Task', 'Call') or pr_status in ('Not Finished', 'Need to Impute', 'Imputed'));

create or replace function public.normalize_task_state()
returns trigger
language plpgsql
as $$
begin
  if new.ticket_type = 'Diaria' then
    -- Daily tasks are either active ("To do") or finished ("Done"); finished_date ends the recurrence.
    new.effort_points = 0;
    new.order_points = null;
    new.pr_status = 'Not Finished';
    new.imputed_date = null;
    if new.task_status = 'Done' then
      if new.finished_date is null then
        new.finished_date = current_date;
      end if;
    else
      new.task_status = 'To do';
      new.finished_date = null;
    end if;

    return new;
  end if;

  if new.ticket_type in ('Task', 'Call') then
    if new.task_status = 'Done' then
      if new.finished_date is null then
        new.finished_date = current_date;
      end if;
      if new.pr_status in ('Not Finished', 'Need PR', 'PR Hecho', 'Deployed') then
        new.pr_status = 'Need to Impute';
      end if;
    else
      new.finished_date = null;
      new.pr_status = 'Not Finished';
      new.imputed_date = null;
    end if;

    return new;
  end if;

  if new.task_status = 'Done' then
    if new.finished_date is null then
      new.finished_date = current_date;
    end if;
    if new.pr_status = 'Not Finished' then
      new.pr_status = 'Need PR';
    elsif new.pr_status = 'PR Hecho' then
      new.pr_status = 'Need to Impute';
    end if;
  else
    new.finished_date = null;
    new.pr_status = 'Not Finished';
    new.imputed_date = null;
  end if;

  return new;
end;
$$;

insert into public.gestask_configuration(name, parameter_type, default_value, fixed_value)
values
  ('project-call-ticket', 'string', '', false),
  ('scoring_tipo_call', 'number', '1', false)
on conflict (lower(name)) do update
set
  parameter_type = excluded.parameter_type,
  default_value = excluded.default_value,
  fixed_value = excluded.fixed_value,
  updated_at = now();
