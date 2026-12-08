alter table public.sonora_sesiones add column if not exists cuenta_id uuid references auth.users(id) on delete cascade;
alter table public.sonora_cola add column if not exists cuenta_id uuid references auth.users(id) on delete set null;
create index if not exists sonora_sesiones_cuenta_idx on public.sonora_sesiones(cuenta_id) where cuenta_id is not null;
create index if not exists sonora_cola_cuenta_creado_idx on public.sonora_cola(cuenta_id,creado desc) where cuenta_id is not null;