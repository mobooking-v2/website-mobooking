-- Pendaftaran calon merchant dari website marketing Mobooking.
-- Publik (anon) hanya boleh MENGIRIM data; tidak boleh membaca, mengubah, atau menghapus.
-- Tim internal membaca data lewat dashboard Supabase / service role.

create table public.merchant_registrations (
  id            bigint generated always as identity primary key,
  created_at    timestamptz not null default now(),

  business_name text not null check (char_length(btrim(business_name)) between 2 and 120),
  business_type text not null check (business_type in (
                  'salon', 'barbershop', 'cuci_kendaraan', 'acara_promosi',
                  'klinik', 'gedung_serbaguna', 'olahraga', 'lainnya')),
  city          text not null check (char_length(btrim(city)) between 2 and 80),

  owner_name    text not null check (char_length(btrim(owner_name)) between 2 and 100),
  whatsapp      text not null check (whatsapp ~ '^\+?[0-9]{9,15}$'),
  email         text not null check (char_length(email) <= 254
                                     and email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$'),

  plan_interest text not null default 'belum_tahu'
                check (plan_interest in ('free', 'pro', 'belum_tahu')),
  notes         text check (notes is null or char_length(notes) <= 1000),
  consent       boolean not null check (consent),

  -- Diisi tim sales, bukan oleh pendaftar.
  status        text not null default 'baru'
                check (status in ('baru', 'dihubungi', 'aktif', 'ditolak'))
);

comment on table public.merchant_registrations is
  'Pendaftaran calon merchant dari form website. Insert-only untuk publik.';

-- Untuk daftar tindak lanjut tim sales (terbaru per status).
create index merchant_registrations_status_created_at_idx
  on public.merchant_registrations (status, created_at desc);

-- Keamanan: RLS aktif, dan hak publik dibatasi sampai level kolom.
alter table public.merchant_registrations enable row level security;

revoke all on table public.merchant_registrations from anon, authenticated;

grant insert (business_name, business_type, city, owner_name, whatsapp, email,
              plan_interest, notes, consent)
  on table public.merchant_registrations to anon, authenticated;

create policy "Publik dapat mengirim pendaftaran"
  on public.merchant_registrations
  for insert
  to anon, authenticated
  with check (consent and status = 'baru');
