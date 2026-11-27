-- Jalankan di Supabase: SQL Editor > New query > Run

create table if not exists customers (
  plat text primary key,
  stamps int not null default 0,
  last_order_at timestamptz,
  created_at timestamptz not null default now()
);

create table if not exists orders (
  id uuid primary key default gen_random_uuid(),
  plat text not null,
  type text not null,
  detail text,
  amount int not null default 0,
  extra jsonb not null default '{}',
  created_at timestamptz not null default now()
);

alter table customers enable row level security;
alter table orders enable row level security;

-- Hanya admin (user yang login) boleh membaca data
create policy "admin read customers" on customers for select to authenticated using (true);
create policy "admin read orders" on orders for select to authenticated using (true);

-- Pengunjung umum hanya boleh mencatat pesanan lewat fungsi ini
create or replace function record_order(p_type text, p_plat text, p_detail text, p_amount int, p_extra jsonb)
returns void language plpgsql security definer set search_path = public as $$
begin
  if length(p_plat) < 4 or length(p_plat) > 11 then raise exception 'plat tidak valid'; end if;
  if p_type not in ('wash','service') then raise exception 'tipe tidak valid'; end if;
  insert into orders(plat,type,detail,amount,extra)
    values (upper(p_plat), p_type, left(p_detail,200), greatest(p_amount,0), coalesce(p_extra,'{}'));
  insert into customers(plat,stamps,last_order_at)
    values (upper(p_plat), case when p_type='wash' then 1 else 0 end, now())
  on conflict (plat) do update
    set stamps = least(8, customers.stamps + case when p_type='wash' then 1 else 0 end),
        last_order_at = now();
end $$;

grant execute on function record_order(text,text,text,int,jsonb) to anon, authenticated;
