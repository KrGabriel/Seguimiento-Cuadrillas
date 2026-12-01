-- =============================================================================
-- CUADRILLAS OS · Reemplazo del listado de motivos de incumplimiento
-- Ejecutar en el SQL Editor de Supabase.
-- Elimina los tipos anteriores y deja únicamente el nuevo listado.
-- Los registros existentes se reasignan al motivo más cercano del nuevo listado.
-- =============================================================================

begin;

-- Renombrar el tipo anterior para poder crear el nuevo con el mismo nombre.
alter type tipo_incumplimiento rename to tipo_incumplimiento_old;

create type tipo_incumplimiento as enum (
  'Falta de comunicación',
  'Omisión de responsabilidad',
  'Error operativo',
  'Falta de previsión',
  'Incumplimiento de procedimientos',
  'Falta de seguimiento',
  'Negligencia',
  'Error administrativo',
  'Falta de iniciativa',
  'Error operativo reiterado'
);

-- Convertir la columna al nuevo tipo, mapeando los valores históricos.
alter table public.incumplimientos
  alter column tipo_incumplimiento type tipo_incumplimiento
  using (
    case tipo_incumplimiento::text
      when 'Errores al descontar materiales en iClass' then 'Error administrativo'
      when 'Falta de optimización de materiales' then 'Falta de previsión'
      when 'Tareas sin finalizar' then 'Falta de seguimiento'
      when 'Incumplimiento de procedimientos' then 'Incumplimiento de procedimientos'
      when 'Falta de uniforme' then 'Omisión de responsabilidad'
      when 'Falta de candado de seguridad en escaleras' then 'Negligencia'
      when 'Portones abiertos' then 'Negligencia'
      -- Variantes en minúscula (por si ya se ejecutó una versión anterior).
      when 'falta de comunicacion' then 'Falta de comunicación'
      when 'omision de responsabilidad' then 'Omisión de responsabilidad'
      when 'error operativo' then 'Error operativo'
      when 'falta de prevision' then 'Falta de previsión'
      when 'incumplimiento de procedimientos' then 'Incumplimiento de procedimientos'
      when 'falta de seguimiento' then 'Falta de seguimiento'
      when 'negligencia' then 'Negligencia'
      when 'error administrativo' then 'Error administrativo'
      when 'falta de iniciativa' then 'Falta de iniciativa'
      when 'error operativo reiterado' then 'Error operativo reiterado'
      else 'Error operativo'
    end
  )::tipo_incumplimiento;

drop type tipo_incumplimiento_old;

commit;
