-- Schema para Sistema de Sensores IoT - Hermes Reply Fase 5
-- PostgreSQL 15+ com extensão UUID

create extension if not exists "uuid-ossp";

-- Tabela de Assets (Equipamentos/Linhas de Produção)
create table if not exists asset (
  id uuid primary key default uuid_generate_v4(),
  name text not null,
  location text
);

-- Tabela de Sensores
create table if not exists sensor (
  id uuid primary key default uuid_generate_v4(),
  asset_id uuid not null references asset(id) on delete cascade,
  name text not null,
  type text not null,
  unit text not null,
  min_value double precision,
  max_value double precision
);

-- Tabela de Leituras dos Sensores
create table if not exists reading (
  id uuid primary key default uuid_generate_v4(),
  sensor_id uuid not null references sensor(id) on delete cascade,
  ts timestamptz not null,
  value double precision not null
);

-- Índices para otimização de consultas
create index if not exists idx_reading_sensor_ts on reading(sensor_id, ts);
create index if not exists idx_reading_ts on reading(ts);

-- Comentários para documentação
comment on table asset is 'Cadastro de equipamentos e linhas de produção';
comment on table sensor is 'Metadados dos sensores vinculados aos assets';
comment on table reading is 'Leituras temporais dos sensores com timestamp UTC';

comment on column asset.id is 'Identificador único do asset';
comment on column asset.name is 'Nome do equipamento/linha';
comment on column asset.location is 'Localização física do asset';

comment on column sensor.id is 'Identificador único do sensor';
comment on column sensor.asset_id is 'Referência ao asset proprietário';
comment on column sensor.name is 'Nome identificador do sensor';
comment on column sensor.type is 'Tipo de medição (temperature, vibration, pressure)';
comment on column sensor.unit is 'Unidade de medida (°C, mm/s, bar)';
comment on column sensor.min_value is 'Valor mínimo esperado';
comment on column sensor.max_value is 'Valor máximo esperado';

comment on column reading.id is 'Identificador único da leitura';
comment on column reading.sensor_id is 'Referência ao sensor';
comment on column reading.ts is 'Timestamp da leitura em UTC';
comment on column reading.value is 'Valor numérico da medição';