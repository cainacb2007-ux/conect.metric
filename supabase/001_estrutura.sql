-- Etapa 1 e 2: tabelas e regras de segurança do Mapa de Conexões
-- Rodar uma vez no SQL Editor do Supabase.

-- ===== Tabelas =====
create table if not exists igrejas (
  id          text primary key,                         -- "1".."25", "C1".."C3" (mesmo id do mapa)
  tipo        text not null default 'Igreja',          -- Igreja ou Congregação
  nome        text not null unique,
  cidade      text not null,
  endereco    text,
  lat         double precision,
  lng         double precision,
  criado_em   timestamptz not null default now()
);

create table if not exists umps (
  id          bigint generated always as identity primary key,
  igreja_id   text not null references igrejas(id) on delete cascade,
  nome        text not null,
  ativa       boolean not null default true,
  socios      int,                                      -- nº de sócios (estatística)
  unique (igreja_id)
);

-- Perfis: liga cada login a um papel (e, para presidentes, à sua UMP)
create table if not exists perfis (
  user_id     uuid primary key references auth.users(id) on delete cascade,
  nome        text not null,
  papel       text not null default 'visitante'
              check (papel in ('diretoria','presidente','visitante')),
  ump_id      bigint references umps(id)
);

-- Contatos oficiais (dado pessoal: só logados com papel adequado veem)
create table if not exists contatos (
  id          bigint generated always as identity primary key,
  ump_id      bigint not null references umps(id) on delete cascade,
  nome        text not null,
  cargo       text not null,                            -- Presidente, Secretário, Conselheiro...
  telefone    text,
  email       text,
  maior_18    boolean not null check (maior_18),        -- só maiores de idade
  consentiu_em timestamptz not null default now()
);

create table if not exists conexoes (
  id          bigint generated always as identity primary key,
  igreja_a    text not null references igrejas(id) on delete cascade,
  igreja_b    text not null references igrejas(id) on delete cascade,
  nivel       int not null check (nivel between 1 and 5),
  observacao  text,
  criado_por  uuid references auth.users(id) default auth.uid(),
  atualizado_em timestamptz not null default now(),
  check (igreja_a < igreja_b),
  unique (igreja_a, igreja_b)
);

-- ===== Funções auxiliares =====
create or replace function meu_papel() returns text
language sql stable security definer set search_path = public as $$
  select coalesce((select papel from perfis where user_id = auth.uid()), 'anonimo')
$$;

create or replace function minha_igreja() returns text
language sql stable security definer set search_path = public as $$
  select u.igreja_id from perfis p join umps u on u.id = p.ump_id where p.user_id = auth.uid()
$$;

-- ===== Segurança (Row Level Security) =====
alter table igrejas  enable row level security;
alter table umps     enable row level security;
alter table perfis   enable row level security;
alter table contatos enable row level security;
alter table conexoes enable row level security;

-- Mapa público: igrejas, UMPs e conexões podem ser lidas por todos
create policy "igrejas leitura"  on igrejas  for select using (true);
create policy "umps leitura"     on umps     for select using (true);
create policy "conexoes leitura" on conexoes for select using (true);

-- Diretoria edita tudo
create policy "igrejas diretoria"  on igrejas  for all using (meu_papel()='diretoria') with check (meu_papel()='diretoria');
create policy "umps diretoria"     on umps     for all using (meu_papel()='diretoria') with check (meu_papel()='diretoria');
create policy "conexoes diretoria" on conexoes for all using (meu_papel()='diretoria') with check (meu_papel()='diretoria');
create policy "contatos diretoria" on contatos for all using (meu_papel()='diretoria') with check (meu_papel()='diretoria');
create policy "perfis diretoria"   on perfis   for all using (meu_papel()='diretoria') with check (meu_papel()='diretoria');

-- Presidente: vê contatos de todos, edita só da própria UMP;
-- cria/edita conexões que envolvem a própria igreja
create policy "contatos presidente ver" on contatos for select using (meu_papel()='presidente');
create policy "contatos presidente editar" on contatos for all
  using (meu_papel()='presidente' and ump_id = (select ump_id from perfis where user_id=auth.uid()))
  with check (meu_papel()='presidente' and ump_id = (select ump_id from perfis where user_id=auth.uid()));
create policy "conexoes presidente" on conexoes for all
  using (meu_papel()='presidente' and minha_igreja() in (igreja_a, igreja_b))
  with check (meu_papel()='presidente' and minha_igreja() in (igreja_a, igreja_b));

-- Cada pessoa vê o próprio perfil
create policy "perfil proprio" on perfis for select using (user_id = auth.uid());
